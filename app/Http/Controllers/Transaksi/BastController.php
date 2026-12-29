<?php
namespace App\Http\Controllers\Transaksi;

use App\Http\Controllers\Controller;
use App\Http\Controllers\GenerateNumberController;
use App\Http\Controllers\Pengaturan\HakAksesController;
use App\Models\BAST;
use App\Models\Customer;
use App\Models\ListrikAir;
use App\Traits\LogAktivitasTrait;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use setasign\Fpdi\Tcpdf\Fpdi;
use Yajra\DataTables\Facades\DataTables;

class BastController extends Controller
{
    use LogAktivitasTrait;
    public function index(Request $request)
    {
        $permissions = HakAksesController::getUserPermissions();
        Carbon::setLocale('id');

        if ($request->ajax()) {
            $data = BAST::with(
                'customer',
                'customer.lokasi',
                'customer.kavling'
            )
                ->whereHas('customer', function ($q) {
                    $q->where('stt_arsip', 0);
                })
                ->orderByDesc('id');

            return DataTables::of($data)
                ->addIndexColumn()
                ->editColumn('tanggal_bast', function ($row) {
                    return Carbon::parse($row->tanggal_bast)->translatedFormat('d F Y');
                })
                ->addColumn('lokasi_rumah', function ($row) {
                    $lokasi  = $row->customer->lokasi->nama_kavling ?? '-';
                    $kavling = $row->customer->kavling->kode_kavling ?? '-';
                    return '<strong>' . $lokasi . '</strong><br>' . $kavling;
                })
                ->addColumn('action', function ($row) use ($permissions) {
                    $deleteUrl = route('bast.destroy', $row->id);

                    $btn = '<div class="d-flex justify-content-center">';

                    if ($permissions['edit']) {
                        // Seperti SPR/kwitansi: Cetak langsung buka PDF full-page.
                        $btn .= '<a href="' . e(route('bast.cetak', $row->id_customer)) . '" target="_blank" class="btn btn-dark btn-sm mr-2">Cetak</a>';
                    }

                    if ($permissions['hapus']) {
                        $btn .= '<form action="' . e($deleteUrl) . '" method="POST" style="display:inline;">'
                        . csrf_field()
                        . method_field('DELETE')
                            . '<button type="submit" class="delete-button btn btn-danger btn-sm">Hapus</button></form>';
                    }

                    return $btn . '</div>';
                })
                ->rawColumns(['lokasi_rumah', 'action'])
                ->make(true);
        }

        $customerList = Customer::all();

        return view('admin.transaksi.bast.index', compact('permissions', 'customerList'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'tanggal_bast' => 'required',
            'id_customer'  => 'required',
        ], [
            'tanggal_bast.required' => 'Tanggal BAST wajib diisi.',
            'id_customer.required'  => 'Customer wajib dipilih.',
        ]);

        DB::beginTransaction();
        try {

            $customer = Customer::with('lokasi')
                ->lockForUpdate()
                ->findOrFail($request->id_customer);

            $generator = new GenerateNumberController();

            $noBast = $generator->generateNomorDokumen(
                $customer->lokasi,
                'no_bast',
                BAST::class
            );

            $bast = BAST::create([
                'tanggal_bast' => $request->tanggal_bast,
                'id_customer'  => $request->id_customer,
                'no_bast'      => $noBast,
            ]);

            $this->logCreate('BAST', $bast->id);

            DB::commit();

            return response()->json([
                'success' => true,
                'no_bast' => $noBast,
            ], 200);

        } catch (\Exception $e) {

            DB::rollBack();
            Log::error($e->getMessage());

            return response()->json([
                'success' => false,
                'error'   => $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Cetak BAST sebagai PDF overlay: background kosong
     * public/templates/bast.pdf ditimpa data pakai TCPDF/FPDI (pola sama
     * seperti SPR di SPRController::cetakPdf). Tanpa Word/LibreOffice/
     * shell_exec, jadi jalan di shared hosting cPanel.
     *
     * Koordinat mm dikalibrasi dari background bast.pdf (1 hal. A4, Aptos 11):
     * titik tanggal x=37,5 y=28,9; nilai Pihak I/II mulai x=42,4 dengan titik
     * berakhir 179,47 (kolom nilai lurus, satu x untuk semua baris); Blok di
     * x=53,9-61,8, No di x=71,6-78,2 (baris Perumahan y=101,5); checkbox
     * "[    ]" di x=27,7 dengan ']' berakhir 33,16 (baris y=114,7 & 122,2);
     * TTD x=30,1-89,9 & 120,1-179,9 y=203,1. Kalau template diubah, kalibrasi
     * ulang sebelum deploy.
     *
     * Nama perumahan "Grand City Sambaliung" pada background adalah FIX —
     * tidak pernah ditimpa, jadi diarahkan ke lokasi itu saja. Hanya Blok/No
     * yang ditimpa (titik-titik sesudahnya ditutup selebar kotak isian).
     */
    public function cetakPdf($id_customer)
    {
        $customer = Customer::with(['kavlingPeta.lokasi', 'kavlingPeta.perusahaan', 'lokasiKavling'])
            ->findOrFail($id_customer);
        $bast = BAST::where('id_customer', $id_customer)->firstOrFail();
        $backgroundPath = public_path('templates/bast.pdf');
        abort_unless(file_exists($backgroundPath), 500, 'Background BAST tidak ditemukan.');

        $kavling = $customer->kavlingPeta;
        $perusahaan = $kavling?->perusahaan;
        $tanggal = Carbon::parse($bast->tanggal_bast)->locale('id');
        $hari = $bast->hari_bast ?? $tanggal->translatedFormat('l');

        $di = fn ($v) => (string) ($v ?? '');

        $pdf = new Fpdi('P', 'mm', 'A4', true, 'UTF-8', false);
        $pdf->SetTitle('BAST - ' . ($bast->no_bast ?? $customer->nama_lengkap ?? $customer->id));
        $pdf->SetAuthor('PT SAODA ENERGY LAND');
        $pdf->SetMargins(0, 0, 0);
        $pdf->SetAutoPageBreak(false, 0);
        $pdf->setPrintHeader(false);
        $pdf->setPrintFooter(false);
        $pdf->setCellPaddings(0, 0, 0, 0);
        $pdf->SetTextColor(0, 0, 0);
        $pdf->setSourceFile($backgroundPath);

        // Tutup titik-titik background dengan kotak putih sebelum nilai
        // ditulis, supaya tidak dobel seperti SPR.
        $tutup = function (float $x, float $y, float $w, float $h = 5.4) use ($pdf) {
            $pdf->SetFillColor(255, 255, 255);
            $pdf->Rect($x, $y, $w, $h, 'F');
        };

        $teks = function (float $x, float $y, string $v, float $w = 137, float $h = 4.9, bool $bold = false, bool $cover = true) use ($pdf, $tutup) {
            if (trim($v) === '') {
                return;
            }
            if ($cover) {
                $tutup($x - 0.4, $y - 0.3, $w + 0.8, $h + 0.6);
            }
            $pdf->SetFont('helvetica', $bold ? 'B' : '', 11);
            $pdf->MultiCell($w, $h, $v, 0, 'L', false, 0, $x, $y, true, 0, false, false, $h, 'T', true);
        };

        $pdf->AddPage('P', 'A4');
        $pdf->useTemplate($pdf->importPage(1), 0, 0, 210, 297);

        // "Pada hari ini, <tanggal lengkap> telah dilakukan ..."
        // Titik background x=37,5-113,07 y=28,91 — tutup, tulis tanggal
        // lengkap italic bold seperti background.
        $tanggalLengkap = $hari . ', ' . $tanggal->translatedFormat('j F Y');
        $tutup(37.1, 28.6, 76.4, 5.6);
        $pdf->SetFont('helvetica', 'BI', 11);
        $pdf->MultiCell(75.6, 4.9, $tanggalLengkap, 0, 'L', false, 0, 37.5, 28.9, true, 0, false, false, 4.9, 'T', true);

        // Pihak Pertama (developer): kolom nilai lurus x=42,4.
        $teks(42.4, 36.6, $di($perusahaan?->nama_penandatangan), 137);
        $teks(42.4, 44.2, $di($perusahaan?->jabatan_penandatangan), 137);
        $teks(42.4, 51.9, $di($perusahaan?->alamat_perusahaan), 137);

        // Pihak Kedua (konsumen): kolom nilai lurus yang sama.
        $teks(42.4, 67.1, $di($customer->nama_lengkap), 137);
        $teks(42.4, 74.3, $di($customer->nik), 137);
        $teks(42.4, 81.4, $di($customer->alamat_ktp !== null && $customer->alamat_ktp !== '' ? $customer->alamat_ktp : $customer->alamat_domisili), 137);

        // Lokasi: "Grand City Sambaliung" pada background FIX — tidak
        // ditimpa sama sekali. Hanya Blok/No yang ditimpa.
        $blok = $di($kavling?->blok);
        $noRumah = $di($kavling?->kode_kavling);
        if ($blok === '' && $noRumah !== '' && str_contains($noRumah, '-')) {
            [$blok, $noRumah] = array_pad(explode('-', $noRumah, 2), 2, '');
        } elseif ($blok !== '' && $noRumah !== '' && str_starts_with($noRumah, $blok . '-')) {
            // kode_kavling "B2-12" dengan blok "B2" terpisah — tampilkan
            // nomornya saja ("12") supaya tidak "Blok B2 No. B2-12".
            $noRumah = substr($noRumah, strlen($blok) + 1);
        }
        // Tutup titik Blok (61,85-70,87) & No (78,18-87,03) selebar kotak
        // isian — kotak terlalu sempit menyisakan titik di akhir nilai.
        $tutup(61.5, 101.2, 9.6, 5.6);
        $teks(61.9, 101.5, $blok, 8.8, 4.9, false, false);
        $tutup(77.8, 101.2, 9.6, 5.6);
        $teks(78.2, 101.5, $noRumah, 8.8, 4.9, false, false);

        // Checkbox kondisi: kedua kondisi BAST selalu terpenuhi (serah
        // terima hanya terjadi bila rumah selesai & air/listrik tersambung).
        // Kotak "[    ]" background lebar (27,70-33,16) — 'x' ditulis CENTER
        // di antara '[' (berakhir 28,84) dan ']' (mulai 32,02): titik tengah
        // = 30,43. Jangan nempel '[' seperti SPR (kotaknya lebih sempit),
        // nanti terlihat miring ke kiri.
        $centang = function (float $y) use ($pdf) {
            $pdf->SetFont('helvetica', '', 11);
            $lebarX = $pdf->GetStringWidth('x');
            $x = 30.43 - ($lebarX / 2);
            $pdf->MultiCell(3, 4.9, 'x', 0, 'L', false, 0, $x, $y, true, 0, false, false, 4.9, 'T', true);
        };
        $centang(114.7);
        $centang(122.2);

        // Nama terang tepat di atas garis titik TTD — tutup titiknya dulu
        // lalu tulis tengah supaya terlihat seperti contoh Word.
        $namaPertama = strtoupper(trim((string) ($perusahaan?->nama_penandatangan ?? '')));
        if ($namaPertama !== '') {
            $tutup(30.0, 203.0, 60.0, 5.2);
            $pdf->SetFont('helvetica', '', 11);
            $pdf->MultiCell(59.8, 4.9, $namaPertama, 0, 'C', false, 0, 30.1, 203.1, true, 0, false, false, 4.9, 'T', true);
        }
        $namaKedua = strtoupper(trim((string) ($customer->nama_lengkap ?? '')));
        if ($namaKedua !== '') {
            $tutup(120.0, 203.0, 60.0, 5.2);
            $pdf->SetFont('helvetica', '', 11);
            $pdf->MultiCell(59.8, 4.9, $namaKedua, 0, 'C', false, 0, 120.1, 203.1, true, 0, false, false, 4.9, 'T', true);
        }

        $filename = 'BAST-' . preg_replace('/[^A-Za-z0-9_-]/', '-', (string) ($bast->no_bast ?: $customer->id)) . '.pdf';
        return response($pdf->Output($filename, 'S'), 200, [
            'Content-Type' => 'application/pdf',
            'Content-Disposition' => 'inline; filename="' . $filename . '"',
        ]);
    }

    private function numberToWords($number)
    {
        $f = new \NumberFormatter("id", \NumberFormatter::SPELLOUT);
        return $f->format($number);
    }

    public function destroy($id)
    {
        $data = BAST::findOrFail($id);

        $this->logDelete('BAST', $data->id);
        $data->delete();

        return response()->json(['status' => 'success']);
    }
}

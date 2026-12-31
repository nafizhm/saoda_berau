<?php

namespace App\Http\Controllers\Transaksi;

use App\Http\Controllers\Controller;
use App\Http\Controllers\Pengaturan\HakAksesController;
use App\Models\Customer;
use App\Models\JenisBerkas;
use App\Models\MarketingOffline;
use App\Models\LokasiKavling;
use App\Models\SPR;
use App\Traits\LogAktivitasTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;
use setasign\Fpdi\Tcpdf\Fpdi;
use Yajra\DataTables\Facades\DataTables;
use Carbon\Carbon;

class SPRController extends Controller
{
    use LogAktivitasTrait;

    public function index(Request $request)
    {
        $permissions = HakAksesController::getUserPermissions();

        if ($request->ajax()) {
            $documentTypeIds = JenisBerkas::where('aktif', 1)->pluck('id');
            $data = SPR::with(['customer.lokasi', 'customer.progres', 'customer.bast', 'booking.lokasi', 'marketing', 'pemberkasan'])->orderBy('id', 'desc');

            return DataTables::of($data)
                ->addIndexColumn()
                ->addColumn('customer_nama', function ($row) {
                    return $row->nama;
                })
                ->addColumn('customer_lokasi', function ($row) {
                    $location = $row->customer?->lokasi?->nama_kavling ?? $row->booking?->lokasi?->nama_kavling;
                    $unit = trim(($row->blok ?? '').' - '.($row->no ?? ''), ' -');
                    return implode(' · ', array_filter([$location, $unit])) ?: '-';
                })
                ->addColumn('status_spr', function ($row) {
                    $stage = strtolower($row->customer?->progres?->stage_key ?? '');
                    if ($row->customer?->bast || $stage === 'bast') {
                        $status = 'Serah Terima Unit';
                        $color = '#8b5cf6';
                        $textColor = '#ffffff';
                    } elseif ($stage === 'akad') {
                        $status = 'Akad Kredit';
                        $color = '#ff0000';
                        $textColor = '#ffffff';
                    } elseif ($stage === 'sp3k') {
                        $status = 'SP3K';
                        $color = '#008000';
                        $textColor = '#ffffff';
                    } elseif ($stage === 'bank' || $row->pemberkasan?->tanggal_penyerahan) {
                        $status = 'Proses Bank';
                        $color = '#ff8000';
                        $textColor = '#212529';
                    } else {
                        $status = 'Pemberkasan';
                        $color = '#38bdf8';
                        $textColor = '#212529';
                    }

                    return '<span class="badge" style="background-color: '.$color.'; color: '.$textColor.'">'.e($status).'</span>';
                })
                ->addColumn('um_persen', fn ($row) => '—')
                ->addColumn('dok_persen', function ($row) use ($documentTypeIds) {
                    if ($documentTypeIds->isEmpty() || ! $row->pemberkasan) {
                        return '0%';
                    }

                    $completed = $documentTypeIds->filter(fn ($id) => $row->pemberkasan->hasCompletedDocument($id))->count();

                    return round($completed / $documentTypeIds->count() * 100).'%';
                })
                ->addColumn('pem_persen', fn ($row) => '—')
                ->addColumn('marketing_nama', fn ($row) => $row->marketing?->nama_marketing ?? '-')
                ->addColumn('total_format', function ($row) {
                    return 'Rp ' . number_format($row->total_yang_harus_dibayar, 0, ',', '.');
                })
                ->addColumn('cicilan_format', function ($row) {
                    return 'Rp ' . number_format($row->cicilan_per_bulan, 0, ',', '.');
                })
                ->addColumn('action', function ($row) use ($permissions) {
                    $cetakUrl = route('spr.pdf', $row->id);
                    $editUrl = route('spr.edit', $row->id);
                    $deleteUrl = route('spr.destroy', $row->id);

                    $btn = '<div class="d-flex justify-content-center">';
                    if ($permissions['edit']) {
                        $btn .= '<a class="btn btn-info btn-sm mx-1" href="' . e($editUrl) . '">Edit</a>';
                    }
                    $btn .= '<a href="' . e($cetakUrl) . '" target="_blank" class="btn btn-dark btn-sm mx-1">Cetak</a>';
                    if ($permissions['hapus']) {
                        $btn .= '<form action="' . e($deleteUrl) . '" method="POST" style="display:inline;">
                        ' . csrf_field() . method_field('DELETE') . '
                        <button type="submit" class="delete-button btn btn-danger btn-sm mx-1">Hapus</button>
                        </form>';
                    }
                    $btn .= '</div>';
                    return $btn;
                })
                ->rawColumns(['status_spr', 'action'])
                ->make(true);
        }

        return view('admin.transaksi.spr.index', compact('permissions'));
    }

    public function create(Request $request)
    {
        $request->validate(['booking_id' => 'nullable|integer|exists:pengajuan_hold,id']);
        $bookingData = null;
        if ($request->filled('booking_id')) {
            $booking = \App\Models\PengajuanHold::with('kavling')->findOrFail($request->booking_id);
            $parts = explode('-', $booking->kavling->kode_kavling ?? '', 2);
            $customerForBooking = (int) $booking->stt_reg === 2
                ? Customer::where('id_kavling', $booking->id_kavling)
                    ->where('nik', $booking->nik)
                    ->where(fn ($query) => $query->where('stt_arsip', 0)->orWhereNull('stt_arsip'))->first()
                : null;
            $isKprSubsidiTipe36 = $booking->jenis_pembelian === 'KPR'
                && \App\Support\KprSimulation::isSubsidiTipe36($booking->jenis_perumahan, $booking->kavling?->tipe_bangunan);
            $bookingData = [
                'id_booking' => $booking->id,
                'id_customer' => $customerForBooking?->id,
                'nama' => $booking->nama_lengkap, 'nik' => $booking->nik,
                'alamat' => $booking->alamat_ktp ?: $booking->alamat_domisili,
                'no_telp' => $booking->no_telp, 'pekerjaan' => $booking->pekerjaan,
                'nama_pasangan' => $booking->nama_p ?? '', 'nik_pasangan' => $booking->nik_p ?? '',
                'no_hp_pasangan' => $booking->no_hp_p ?? '', 'pekerjaan_pasangan' => $booking->pekerjaan_p ?? '',
                'lama_bekerja' => $booking->lama_bekerja, 'instansi' => $booking->instansi ?? '',
                'alamat_tempat_kerja' => $booking->alamat_tempat_kerja ?? '',
                'penghasilan_pokok' => $booking->penghasilan_pokok, 'penghasilan_lain' => $booking->penghasilan_lain,
                'cicilan_berjalan' => $booking->cicilan_berjalan, 'sisa_cicilan' => $booking->sisa_cicilan,
                'riwayat_menunggak' => $booking->riwayat_menunggak ?? '',
                'lama_bekerja_pasangan' => $booking->lama_bekerja_pasangan,
                'instansi_pasangan' => $booking->instansi_pasangan ?? '',
                'alamat_tempat_kerja_pasangan' => $booking->alamat_tempat_kerja_pasangan ?? '',
                'penghasilan_pokok_pasangan' => $booking->penghasilan_pokok_pasangan,
                'penghasilan_lain_pasangan' => $booking->penghasilan_lain_pasangan,
                'cicilan_berjalan_pasangan' => $booking->cicilan_berjalan_pasangan,
                'sisa_cicilan_pasangan' => $booking->sisa_cicilan_pasangan,
                'riwayat_menunggak_pasangan' => $booking->riwayat_menunggak_pasangan ?? '',
                'sumber_info' => $booking->sumber_info ?? '',
                'id_marketing' => $booking->id_marketing,
                'id_lokasi' => $booking->id_lokasi,
                'type_luas_tanah' => ($booking->kavling->tipe_bangunan ?? $booking->kavling->luas_bangunan ?? '') . ' / ' . ($booking->kavling->luas_tanah ?? '') . ' M²',
                'tahun_pembangunan' => now()->year,
                'id_rumah' => $booking->kavling->id_rumah_sikumbang ?? '',
                'uang_muka_user' => $isKprSubsidiTipe36
                    ? \App\Support\KprSimulation::uangMukaNetUser()
                    : ($booking->dp_kpr ?? $booking->dp_cash_b ?? 0),
                'luas_bangunan' => $booking->kavling->luas_bangunan ?? 0,
                'luas_tanah' => $booking->kavling->luas_tanah ?? 0,
                'blok' => $parts[0], 'no' => $parts[1] ?? '',
                'harga_jual' => $isKprSubsidiTipe36
                    ? \App\Support\KprSimulation::HARGA_RUMAH
                    : ($booking->total_harga ?? $booking->kavling->hrg_jual ?? 0),
                'biaya_surat_surat' => $booking->kavling->biaya_surat ?? 0,
                'peningkatan_mutu' => $booking->kavling->peningkatan_mutu ?? 0,
                'jumlah_booking_fee' => $booking->booking_fee ?? 0,
                'nominal_dp' => $booking->dp_kpr ?? $booking->dp_cash_b ?? 0,
                'cicilan_per_bulan' => $booking->cicilan_kpr ?? 0,
                'asumsi_plafon_kpr' => $isKprSubsidiTipe36
                    ? \App\Support\KprSimulation::PLAFOND
                    : ((int) ($customerForBooking?->estimasi_plafon ?? 0)),
                'sb_um' => $isKprSubsidiTipe36
                    ? \App\Support\KprSimulation::SUBSIDI_UANG_MUKA
                    : ((int) ($customerForBooking?->sbum ?? 0)),
            ];
        }
        if ($bookingData) {
            $this->ensureSprAvailable($bookingData['id_customer'], $bookingData['id_booking']);
        }
        $customerList = Customer::whereNotIn('id', SPR::whereNotNull('id_customer')->select('id_customer'))->orderBy('nama_lengkap')->get();
        $lokasiList = LokasiKavling::orderBy('nama_kavling')->get();
        $marketingList = MarketingOffline::orderBy('nama_marketing')->get();
        $bulanRomawi = [1 => 'I', 2 => 'II', 3 => 'III', 4 => 'IV', 5 => 'V', 6 => 'VI', 7 => 'VII', 8 => 'VIII', 9 => 'IX', 10 => 'X', 11 => 'XI', 12 => 'XII'];
        $nextNoSpr = str_pad((SPR::max('id') ?? 0) + 1, 3, '0', STR_PAD_LEFT) . '/SPR-GAR3/' . $bulanRomawi[now()->month] . '/' . now()->year;
        $spr = null;

        return view('admin.transaksi.spr.form', compact('customerList', 'lokasiList', 'marketingList', 'nextNoSpr', 'spr', 'bookingData'));
    }

    public function getCustomerDetail($id)
    {
        try {
            $customer = Customer::with(['lokasi', 'kavling', 'pemasukans', 'marketing'])->findOrFail($id);

            $bookingFee = (int) $customer->pemasukans()
                ->where('id_kategori_transaksi', 1)
                ->sum('nominal');

            $blok = '';
            $no = '';
            if ($customer->kavling) {
                $kode = $customer->kavling->kode_kavling ?? '';
                $parts = explode('-', $kode);
                $blok = $parts[0] ?? $kode;
                $no = $parts[1] ?? '';
            }

            return response()->json([
                'status' => 'success',
                'data' => [
                    'nama_lengkap' => $customer->nama_lengkap,
                    'alamat' => $customer->alamat_ktp ?? $customer->alamat_domisili ?? '',
                    'nik' => $customer->nik,
                    'no_telp' => $customer->no_telp,
                    'id_marketing' => $customer->id_marketing,
                    'nama_marketing' => $customer->marketing->nama_marketing ?? '',
                    'id_lokasi' => $customer->id_lokasi,
                    'type_luas_tanah' => ($customer->kavling->tipe_bangunan ?? $customer->kavling->luas_bangunan ?? '') . ' / ' . ($customer->kavling->luas_tanah ?? '') . ' M²',
                    'id_rumah' => $customer->kavling->id_rumah_sikumbang ?? '',
                    'luas_bangunan' => $customer->kavling->luas_bangunan ?? 0,
                    'luas_tanah' => $customer->kavling->luas_tanah ?? 0,
                    'blok' => $blok,
                    'no' => $no,
                    'harga_jual' => $customer->hrg_jual ?? 0,
                    'biaya_surat_surat' => $customer->biaya_surat ?? 0,
                    'peningkatan_mutu' => $customer->peningkatan_mutu ?? 0,
                    'jumlah_booking_fee' => $bookingFee,
                    'pekerjaan' => $customer->pekerjaan ?? '',
                    'nama_pasangan' => $customer->nama_p ?? '',
                    'nik_pasangan' => $customer->nik_p ?? '',
                    'no_hp_pasangan' => '',
                    'pekerjaan_pasangan' => '',
                    'agama' => $customer->agama ?? '',
                    'sb_um' => $customer->sbum ?? 0,
                ],
            ]);
        } catch (\Exception $e) {
            return response()->json(['status' => 'error', 'message' => 'Data customer tidak ditemukan.'], 404);
        }
    }

    public function store(Request $request)
    {
        $request->validate([
            'id_booking' => 'nullable|integer|exists:pengajuan_hold,id',
            'id_customer' => 'required_without:id_booking|nullable|integer|exists:customer,id',
            'no_spr' => 'nullable',
            'nama' => 'required',
            'alamat' => 'required',
            'nik' => 'nullable|string',
            'no_telp' => 'required',
            'luas_bangunan' => 'required|numeric',
            'luas_tanah' => 'required|numeric',
            'blok' => 'required',
            'no' => 'required',
            'harga_jual' => 'required|integer|min:0',
            'asumsi_plafon_kpr' => 'required|integer|min:0',
            'biaya_surat_surat' => 'required|numeric',
            'peningkatan_mutu' => 'required|numeric',
            'biaya_kelebihan_tanah' => 'nullable|numeric',
            'biaya_sudut' => 'nullable|numeric',
            'biaya_lain_lain' => 'nullable|numeric',
            'jumlah_booking_fee' => 'required|numeric',
            'cicilan_per_bulan' => 'required|numeric',
            'id_marketing' => 'nullable|integer',
            'penandatangan' => 'nullable',
            'keterangan' => 'nullable',
            'agama' => 'nullable',
            'pekerjaan' => 'nullable',
            'promo' => 'nullable',
            'perubahan_posisi' => 'nullable',
            'keterangan_booking' => 'nullable',
            'nominal_dp' => 'nullable|numeric',
            'keterangan_dp' => 'nullable',
            'nominal_biaya_posisi_unit' => 'nullable|numeric',
            'keterangan_posisi_unit' => 'nullable',
            'nominal_biaya_kpr' => 'nullable|numeric',
            'keterangan_kpr' => 'nullable',
            'nominal_blokir_angsuran' => 'nullable|numeric',
            'keterangan_blokir_angsuran' => 'nullable',
            'nominal_biaya_materai' => 'nullable|numeric',
            'keterangan_materai' => 'nullable',
            'nominal_biaya_buka_tabungan' => 'nullable|numeric',
            'keterangan_tabungan' => 'nullable',
            'keterangan_shm' => 'nullable',
            'type_luas_tanah' => 'nullable|string|max:100',
            'id_lokasi' => 'nullable|integer|exists:lokasi_kavling,id',
            'tahun_pembangunan' => 'nullable|integer|min:1900|max:2200',
            'id_rumah' => 'nullable|string|max:100',
            'uang_muka_user' => 'nullable|integer|min:0',
            'sb_um' => 'nullable|integer|min:0',
            'nama_pasangan' => 'nullable|string|max:255',
            'nik_pasangan' => 'nullable|string|max:32',
            'no_hp_pasangan' => 'nullable|string|max:32',
            'pekerjaan_pasangan' => 'nullable|string|max:255',
            'lama_bekerja' => 'nullable|integer|min:0|max:60',
            'instansi' => 'nullable|string|max:255',
            'alamat_tempat_kerja' => 'nullable|string|max:255',
            'penghasilan_pokok' => 'nullable|numeric|min:0',
            'penghasilan_lain' => 'nullable|numeric|min:0',
            'cicilan_berjalan' => 'nullable|numeric|min:0',
            'sisa_cicilan' => 'nullable|integer|min:0|max:600',
            'riwayat_menunggak' => 'nullable|in:Ya,Tidak',
            'lama_bekerja_pasangan' => 'nullable|integer|min:0|max:60',
            'instansi_pasangan' => 'nullable|string|max:255',
            'alamat_tempat_kerja_pasangan' => 'nullable|string|max:255',
            'penghasilan_pokok_pasangan' => 'nullable|numeric|min:0',
            'penghasilan_lain_pasangan' => 'nullable|numeric|min:0',
            'cicilan_berjalan_pasangan' => 'nullable|numeric|min:0',
            'sisa_cicilan_pasangan' => 'nullable|integer|min:0|max:600',
            'riwayat_menunggak_pasangan' => 'nullable|in:Ya,Tidak',
            'sumber_info' => 'nullable|in:Media Sosial,Teman / Keluarga,Brosur,Internet,Lainnya',
        ], [
            'id_customer.required' => 'Customer wajib dipilih.',
            'nama.required' => 'Nama wajib diisi.',
            'alamat.required' => 'Alamat wajib diisi.',
            'nik.required' => 'NIK wajib diisi.',
            'no_telp.required' => 'No Telp wajib diisi.',
            'luas_bangunan.required' => 'Luas Bangunan wajib diisi.',
            'luas_tanah.required' => 'Luas Tanah wajib diisi.',
            'blok.required' => 'Blok wajib diisi.',
            'no.required' => 'No wajib diisi.',
            'harga_jual.required' => 'Harga Jual wajib diisi.',
            'asumsi_plafon_kpr.required' => 'Asumsi Plafon KPR wajib diisi.',
            'biaya_surat_surat.required' => 'Biaya Surat-surat wajib diisi.',
            'peningkatan_mutu.required' => 'Peningkatan Mutu wajib diisi.',
            'jumlah_booking_fee.required' => 'Jumlah Booking Fee wajib diisi.',
            'cicilan_per_bulan.required' => 'Cicilan per Bulan wajib diisi.',
        ]);

        $financial = $this->financialFromRequest($request);

        $paymentComponents = $this->validatedPaymentComponents($request);

        DB::transaction(function () use ($request, $financial, $paymentComponents) {
            $this->ensureSprAvailable($request->id_customer, $request->id_booking, lock: true);
            $total = $this->hitungTotal($request);
    
            $spr = SPR::create([
                'id_booking' => $request->id_booking,
                'id_customer' => $request->id_customer,
                'no_spr' => $request->no_spr,
                'nama' => $request->nama,
                'alamat' => $request->alamat,
                'nik' => $request->nik,
                'no_telp' => $request->no_telp,
                'luas_bangunan' => $request->luas_bangunan,
                'luas_tanah' => $request->luas_tanah,
                'blok' => $request->blok,
                'no' => $request->no,
                'harga_jual' => $request->harga_jual,
                'komponen_pembayaran' => $paymentComponents,
                'asumsi_plafon_kpr' => $request->asumsi_plafon_kpr,
                'biaya_surat_surat' => $request->biaya_surat_surat,
                'peningkatan_mutu' => $request->peningkatan_mutu,
                'biaya_kelebihan_tanah' => $request->biaya_kelebihan_tanah,
                'biaya_sudut' => $request->biaya_sudut,
                'biaya_lain_lain' => $request->biaya_lain_lain,
                'total_yang_harus_dibayar' => $total,
                'jumlah_booking_fee' => $request->jumlah_booking_fee,
                'cicilan_per_bulan' => $request->cicilan_per_bulan,
                'id_marketing' => $request->id_marketing,
                'penandatangan' => $request->penandatangan,
                'keterangan' => $request->keterangan,
                'agama' => $request->agama,
                'pekerjaan' => $request->pekerjaan,
                'promo' => $request->promo,
                'perubahan_posisi' => $request->perubahan_posisi,
                'keterangan_booking' => $request->keterangan_booking,
                'nominal_dp' => $request->nominal_dp,
                'keterangan_dp' => $request->keterangan_dp,
                'nominal_biaya_posisi_unit' => $request->nominal_biaya_posisi_unit,
                'keterangan_posisi_unit' => $request->keterangan_posisi_unit,
                'nominal_biaya_kpr' => $request->nominal_biaya_kpr,
                'keterangan_kpr' => $request->keterangan_kpr,
                'nominal_blokir_angsuran' => $request->nominal_blokir_angsuran,
                'keterangan_blokir_angsuran' => $request->keterangan_blokir_angsuran,
                'nominal_biaya_materai' => $request->nominal_biaya_materai,
                'keterangan_materai' => $request->keterangan_materai,
                'nominal_biaya_buka_tabungan' => $request->nominal_biaya_buka_tabungan,
                'keterangan_tabungan' => $request->keterangan_tabungan,
                'keterangan_shm' => $request->keterangan_shm,
                'type_luas_tanah' => $request->type_luas_tanah,
                'id_lokasi' => $request->id_lokasi,
                'tahun_pembangunan' => $request->tahun_pembangunan,
                'id_rumah' => $request->id_rumah,
                'uang_muka_user' => $request->uang_muka_user,
                'sb_um' => $request->sb_um,
                'nama_pasangan' => $financial['nama_pasangan'],
                'nik_pasangan' => $financial['nik_pasangan'],
                'no_hp_pasangan' => $financial['no_hp_pasangan'],
                'pekerjaan_pasangan' => $financial['pekerjaan_pasangan'],
                'lama_bekerja' => $financial['lama_bekerja'],
                'instansi' => $financial['instansi'],
                'alamat_tempat_kerja' => $financial['alamat_tempat_kerja'],
                'penghasilan_pokok' => $financial['penghasilan_pokok'],
                'penghasilan_lain' => $financial['penghasilan_lain'],
                'cicilan_berjalan' => $financial['cicilan_berjalan'],
                'sisa_cicilan' => $financial['sisa_cicilan'],
                'riwayat_menunggak' => $financial['riwayat_menunggak'],
                'lama_bekerja_pasangan' => $financial['lama_bekerja_pasangan'],
                'instansi_pasangan' => $financial['instansi_pasangan'],
                'alamat_tempat_kerja_pasangan' => $financial['alamat_tempat_kerja_pasangan'],
                'penghasilan_pokok_pasangan' => $financial['penghasilan_pokok_pasangan'],
                'penghasilan_lain_pasangan' => $financial['penghasilan_lain_pasangan'],
                'cicilan_berjalan_pasangan' => $financial['cicilan_berjalan_pasangan'],
                'sisa_cicilan_pasangan' => $financial['sisa_cicilan_pasangan'],
                'riwayat_menunggak_pasangan' => $financial['riwayat_menunggak_pasangan'],
                'sumber_info' => $financial['sumber_info'],
            ]);
    
            $this->logCreate('SPR', $spr->id);
        });

        return response()->json(['status' => 'success']);
    }

    public function edit($id)
    {
        $spr = SPR::with('customer')->findOrFail($id);
        $customerList = Customer::orderBy('nama_lengkap')->get();
        $lokasiList = LokasiKavling::orderBy('nama_kavling')->get();
        $marketingList = MarketingOffline::orderBy('nama_marketing')->get();
        $nextNoSpr = $spr->no_spr;

        return view('admin.transaksi.spr.form', compact('customerList', 'lokasiList', 'marketingList', 'nextNoSpr', 'spr'));
    }

    public function update(Request $request, $id)
    {
        $spr = SPR::findOrFail($id);

        $request->validate([
            'id_customer' => ($spr->id_booking ? 'nullable' : 'required').'|integer|exists:customer,id',
            'no_spr' => 'nullable',
            'nama' => 'required',
            'alamat' => 'required',
            'nik' => 'nullable|string',
            'no_telp' => 'required',
            'luas_bangunan' => 'required|numeric',
            'luas_tanah' => 'required|numeric',
            'blok' => 'required',
            'no' => 'required',
            'harga_jual' => 'required|integer|min:0',
            'asumsi_plafon_kpr' => 'required|integer|min:0',
            'biaya_surat_surat' => 'required|numeric',
            'peningkatan_mutu' => 'required|numeric',
            'biaya_kelebihan_tanah' => 'nullable|numeric',
            'biaya_sudut' => 'nullable|numeric',
            'biaya_lain_lain' => 'nullable|numeric',
            'jumlah_booking_fee' => 'required|numeric',
            'cicilan_per_bulan' => 'required|numeric',
            'id_marketing' => 'nullable|integer',
            'penandatangan' => 'nullable',
            'keterangan' => 'nullable',
            'agama' => 'nullable',
            'pekerjaan' => 'nullable',
            'promo' => 'nullable',
            'perubahan_posisi' => 'nullable',
            'keterangan_booking' => 'nullable',
            'nominal_dp' => 'nullable|numeric',
            'keterangan_dp' => 'nullable',
            'nominal_biaya_posisi_unit' => 'nullable|numeric',
            'keterangan_posisi_unit' => 'nullable',
            'nominal_biaya_kpr' => 'nullable|numeric',
            'keterangan_kpr' => 'nullable',
            'nominal_blokir_angsuran' => 'nullable|numeric',
            'keterangan_blokir_angsuran' => 'nullable',
            'nominal_biaya_materai' => 'nullable|numeric',
            'keterangan_materai' => 'nullable',
            'nominal_biaya_buka_tabungan' => 'nullable|numeric',
            'keterangan_tabungan' => 'nullable',
            'keterangan_shm' => 'nullable',
            'type_luas_tanah' => 'nullable|string|max:100',
            'id_lokasi' => 'nullable|integer|exists:lokasi_kavling,id',
            'tahun_pembangunan' => 'nullable|integer|min:1900|max:2200',
            'id_rumah' => 'nullable|string|max:100',
            'uang_muka_user' => 'nullable|integer|min:0',
            'sb_um' => 'nullable|integer|min:0',
            'nama_pasangan' => 'nullable|string|max:255',
            'nik_pasangan' => 'nullable|string|max:32',
            'no_hp_pasangan' => 'nullable|string|max:32',
            'pekerjaan_pasangan' => 'nullable|string|max:255',
            'lama_bekerja' => 'nullable|integer|min:0|max:60',
            'instansi' => 'nullable|string|max:255',
            'alamat_tempat_kerja' => 'nullable|string|max:255',
            'penghasilan_pokok' => 'nullable|numeric|min:0',
            'penghasilan_lain' => 'nullable|numeric|min:0',
            'cicilan_berjalan' => 'nullable|numeric|min:0',
            'sisa_cicilan' => 'nullable|integer|min:0|max:600',
            'riwayat_menunggak' => 'nullable|in:Ya,Tidak',
            'lama_bekerja_pasangan' => 'nullable|integer|min:0|max:60',
            'instansi_pasangan' => 'nullable|string|max:255',
            'alamat_tempat_kerja_pasangan' => 'nullable|string|max:255',
            'penghasilan_pokok_pasangan' => 'nullable|numeric|min:0',
            'penghasilan_lain_pasangan' => 'nullable|numeric|min:0',
            'cicilan_berjalan_pasangan' => 'nullable|numeric|min:0',
            'sisa_cicilan_pasangan' => 'nullable|integer|min:0|max:600',
            'riwayat_menunggak_pasangan' => 'nullable|in:Ya,Tidak',
            'sumber_info' => 'nullable|in:Media Sosial,Teman / Keluarga,Brosur,Internet,Lainnya',
        ]);

        $financial = $this->financialFromRequest($request, $spr);

        $paymentComponents = $this->validatedPaymentComponents($request);

        DB::transaction(function () use ($request, $spr, $financial, $paymentComponents) {
            $this->ensureSprAvailable($request->id_customer, $spr->id_booking, $spr->id, lock: true);
            $total = $this->hitungTotal($request);
    
            $spr->update([
                'id_customer' => $request->id_customer,
                'no_spr' => $request->no_spr,
                'nama' => $request->nama,
                'alamat' => $request->alamat,
                'nik' => $request->nik,
                'no_telp' => $request->no_telp,
                'luas_bangunan' => $request->luas_bangunan,
                'luas_tanah' => $request->luas_tanah,
                'blok' => $request->blok,
                'no' => $request->no,
                'harga_jual' => $request->harga_jual,
                'komponen_pembayaran' => $paymentComponents,
                'asumsi_plafon_kpr' => $request->asumsi_plafon_kpr,
                'biaya_surat_surat' => $request->biaya_surat_surat,
                'peningkatan_mutu' => $request->peningkatan_mutu,
                'biaya_kelebihan_tanah' => $request->biaya_kelebihan_tanah,
                'biaya_sudut' => $request->biaya_sudut,
                'biaya_lain_lain' => $request->biaya_lain_lain,
                'total_yang_harus_dibayar' => $total,
                'jumlah_booking_fee' => $request->jumlah_booking_fee,
                'cicilan_per_bulan' => $request->cicilan_per_bulan,
                'id_marketing' => $request->id_marketing,
                'penandatangan' => $request->penandatangan,
                'keterangan' => $request->keterangan,
                'agama' => $request->agama,
                'pekerjaan' => $request->pekerjaan,
                'promo' => $request->promo,
                'perubahan_posisi' => $request->perubahan_posisi,
                'keterangan_booking' => $request->keterangan_booking,
                'nominal_dp' => $request->nominal_dp,
                'keterangan_dp' => $request->keterangan_dp,
                'nominal_biaya_posisi_unit' => $request->nominal_biaya_posisi_unit,
                'keterangan_posisi_unit' => $request->keterangan_posisi_unit,
                'nominal_biaya_kpr' => $request->nominal_biaya_kpr,
                'keterangan_kpr' => $request->keterangan_kpr,
                'nominal_blokir_angsuran' => $request->nominal_blokir_angsuran,
                'keterangan_blokir_angsuran' => $request->keterangan_blokir_angsuran,
                'nominal_biaya_materai' => $request->nominal_biaya_materai,
                'keterangan_materai' => $request->keterangan_materai,
                'nominal_biaya_buka_tabungan' => $request->nominal_biaya_buka_tabungan,
                'keterangan_tabungan' => $request->keterangan_tabungan,
                'keterangan_shm' => $request->keterangan_shm,
                'type_luas_tanah' => $request->type_luas_tanah,
                'id_lokasi' => $request->id_lokasi,
                'tahun_pembangunan' => $request->tahun_pembangunan,
                'id_rumah' => $request->id_rumah,
                'uang_muka_user' => $request->uang_muka_user,
                'sb_um' => $request->sb_um,
                'nama_pasangan' => $financial['nama_pasangan'],
                'nik_pasangan' => $financial['nik_pasangan'],
                'no_hp_pasangan' => $financial['no_hp_pasangan'],
                'pekerjaan_pasangan' => $financial['pekerjaan_pasangan'],
                'lama_bekerja' => $financial['lama_bekerja'],
                'instansi' => $financial['instansi'],
                'alamat_tempat_kerja' => $financial['alamat_tempat_kerja'],
                'penghasilan_pokok' => $financial['penghasilan_pokok'],
                'penghasilan_lain' => $financial['penghasilan_lain'],
                'cicilan_berjalan' => $financial['cicilan_berjalan'],
                'sisa_cicilan' => $financial['sisa_cicilan'],
                'riwayat_menunggak' => $financial['riwayat_menunggak'],
                'lama_bekerja_pasangan' => $financial['lama_bekerja_pasangan'],
                'instansi_pasangan' => $financial['instansi_pasangan'],
                'alamat_tempat_kerja_pasangan' => $financial['alamat_tempat_kerja_pasangan'],
                'penghasilan_pokok_pasangan' => $financial['penghasilan_pokok_pasangan'],
                'penghasilan_lain_pasangan' => $financial['penghasilan_lain_pasangan'],
                'cicilan_berjalan_pasangan' => $financial['cicilan_berjalan_pasangan'],
                'sisa_cicilan_pasangan' => $financial['sisa_cicilan_pasangan'],
                'riwayat_menunggak_pasangan' => $financial['riwayat_menunggak_pasangan'],
                'sumber_info' => $financial['sumber_info'],
            ]);
    
            $this->logEdit('SPR', $spr->id);
        });

        return response()->json(['status' => 'success']);
    }


    /**
     * Nilai finansial SPR diambil dari Booking (pengajuan_hold) bila SPR
     * dibuat dari booking — bukan lagi dari isian halaman SPR (pengisian
     * dipindah ke form Booking frontend). SPR manual (tanpa booking)
     * mengambil pasangan dari Customer dan finansial dibiarkan dari request
     * lama bila ada, supaya data lama tetap bisa disimpan.
     * Urutan: booking > customer (pasangan saja) > nilai tersimpan (update).
     */
    private function financialFromRequest(Request $request, ?SPR $spr = null): array
    {
        $empty = [
            'nama_pasangan' => null, 'nik_pasangan' => null, 'no_hp_pasangan' => null,
            'pekerjaan_pasangan' => null, 'lama_bekerja' => null, 'instansi' => null,
            'alamat_tempat_kerja' => null, 'penghasilan_pokok' => null, 'penghasilan_lain' => null,
            'cicilan_berjalan' => null, 'sisa_cicilan' => null, 'riwayat_menunggak' => null,
            'lama_bekerja_pasangan' => null, 'instansi_pasangan' => null,
            'alamat_tempat_kerja_pasangan' => null, 'penghasilan_pokok_pasangan' => null,
            'penghasilan_lain_pasangan' => null, 'cicilan_berjalan_pasangan' => null,
            'sisa_cicilan_pasangan' => null, 'riwayat_menunggak_pasangan' => null,
            'sumber_info' => null,
        ];

        $bookingId = $request->input('id_booking') ?: $spr?->id_booking;
        if ($bookingId) {
            $booking = \App\Models\PengajuanHold::find($bookingId);
            if ($booking) {
                return [
                    'nama_pasangan' => $booking->nama_p ?: null,
                    'nik_pasangan' => $booking->nik_p ?: null,
                    'no_hp_pasangan' => $booking->no_hp_p ?: null,
                    'pekerjaan_pasangan' => $booking->pekerjaan_p ?: null,
                    'lama_bekerja' => $booking->lama_bekerja,
                    'instansi' => $booking->instansi ?: null,
                    'alamat_tempat_kerja' => $booking->alamat_tempat_kerja ?: null,
                    'penghasilan_pokok' => $booking->penghasilan_pokok,
                    'penghasilan_lain' => $booking->penghasilan_lain,
                    'cicilan_berjalan' => $booking->cicilan_berjalan,
                    'sisa_cicilan' => $booking->sisa_cicilan,
                    'riwayat_menunggak' => $booking->riwayat_menunggak ?: null,
                    'lama_bekerja_pasangan' => $booking->lama_bekerja_pasangan,
                    'instansi_pasangan' => $booking->instansi_pasangan ?: null,
                    'alamat_tempat_kerja_pasangan' => $booking->alamat_tempat_kerja_pasangan ?: null,
                    'penghasilan_pokok_pasangan' => $booking->penghasilan_pokok_pasangan,
                    'penghasilan_lain_pasangan' => $booking->penghasilan_lain_pasangan,
                    'cicilan_berjalan_pasangan' => $booking->cicilan_berjalan_pasangan,
                    'sisa_cicilan_pasangan' => $booking->sisa_cicilan_pasangan,
                    'riwayat_menunggak_pasangan' => $booking->riwayat_menunggak_pasangan ?: null,
                    'sumber_info' => $booking->sumber_info ?: null,
                ];
            }
        }

        if ($spr) {
            // Edit SPR lama tanpa booking: pertahankan nilai tersimpan,
            // jangan sampai terhapus oleh form read-only.
            return array_merge($empty, $spr->only(array_keys($empty)));
        }

        // SPR manual dari Customer: pasangan dari customer, finansial kosong
        // (diisi dari Booking, bukan dari halaman SPR).
        $values = $empty;
        if ($request->input('id_customer')) {
            $customer = Customer::find($request->input('id_customer'));
            if ($customer) {
                $values['nama_pasangan'] = $customer->nama_p ?: null;
                $values['nik_pasangan'] = $customer->nik_p ?: null;
            }
        }
        return $values;
    }

    public function destroy($id)
    {
        $spr = SPR::findOrFail($id);

        $this->logDelete('SPR', $spr->id);
        $spr->delete();

        return response()->json(['status' => 'success']);
    }


    /**
     * Cetak SPR sebagai PDF: background kosong public/templates/spr.pdf
     * ditimpa data SPR pakai TCPDF/FPDI (pola sama seperti kwitansi di
     * PembayaranController::cetak). Tanpa Word/LibreOffice/shell_exec.
     *
     * Koordinat mm dikalibrasi dari background spr.pdf: nilai pemohon mulai
     * x = 28,5-33,4 setelah label, kolom pasangan x = 106,9 dgn nilai x = 118,5,
     * seksi pekerjaan mulai x = 61,9, pasangan x = 152,1, tanda tangan
     * x = 53,8/146,8 (hal.1) dan 52,4/142,4 (hal.3). Kalau template diubah,
     * kalibrasi ulang sebelum deploy.
     */
    public function cetakPdf($id)
    {
        $spr = SPR::with(['customer.lokasi', 'booking.lokasi'])->findOrFail($id);
        $backgroundPath = public_path('templates/spr.pdf');
        abort_unless(file_exists($backgroundPath), 500, 'Background SPR tidak ditemukan.');

        $tanggal = ($spr->created_at ?? now())->locale('id');
        $bulan = [1 => 'I', 2 => 'II', 3 => 'III', 4 => 'IV', 5 => 'V', 6 => 'VI', 7 => 'VII', 8 => 'VIII', 9 => 'IX', 10 => 'X', 11 => 'XI', 12 => 'XII'];

        $namaPasangan = $spr->nama_pasangan ?: ($spr->customer?->nama_p ?? $spr->booking?->nama_p ?? '');
        $nikPasangan = $spr->nik_pasangan ?: ($spr->customer?->nik_p ?? $spr->booking?->nik_p ?? '');
        $pekerjaanPasangan = $spr->pekerjaan_pasangan ?: '';
        $uang = fn ($v) => $v === null || $v === '' ? '' : number_format((int) $v, 0, ',', '.');
        $sumber = (string) ($spr->sumber_info ?? '');

        $di = fn ($v) => (string) ($v ?? '');
        $nilaiPasangan = fn ($v, $fallback) => $v !== null && $v !== '' ? (string) $v : (string) ($fallback ?? '');

        $pdf = new Fpdi('P', 'mm', 'A4', true, 'UTF-8', false);
        $pdf->SetTitle('SPR - ' . ($spr->nama ?? $spr->id));
        $pdf->SetAuthor('PT SAODA ENERGY LAND');
        $pdf->SetMargins(0, 0, 0);
        $pdf->SetAutoPageBreak(false, 0);
        $pdf->setPrintHeader(false);
        $pdf->setPrintFooter(false);
        $pdf->setCellPaddings(0, 0, 0, 0);
        $pdf->SetTextColor(0, 0, 0);
        $pdf->setSourceFile($backgroundPath);

        // Tutup dulu placeholder background (titik-titik / teks bawaan) dengan
        // kotak putih sebelum nilai ditulis, supaya tidak dobel/garuk seperti
        // contoh Word: area isian di spr.pdf memang kosong setelah ditutup.
        $tutup = function (float $x, float $y, float $w, float $h = 4.6) use ($pdf) {
            $pdf->SetFillColor(255, 255, 255);
            $pdf->Rect($x, $y, $w, $h, 'F');
        };

        $teks = function (float $x, float $y, string $v, float $w = 86, float $h = 4.4, bool $wrap = false, bool $cover = false, string $align = 'L') use ($pdf, $tutup) {
            if (trim($v) === '') {
                return;
            }
            if ($cover) {
                $tutup($x - 0.4, $y - 0.3, $w + 0.8, $h + 0.6);
            }
            $pdf->SetFont('helvetica', '', 10);
            $align = $align === 'C' ? 'C' : 'L';
            $pdf->MultiCell($w, $h, $v, 0, $align, false, 0, $x, $y, true, 0, false, $wrap, $h, 'T', true);
        };

        // Uang: "Rp" background menempel ke label kiri ("Harga Jual: Rp"),
        // sedangkan nominal ditulis di kolom lurus — jadi Rp terlihat jauh
        // ke kiri dan angka menggantung. Tutup Rp lama, tulis "Rp <nominal>"
        // (1 spasi) sebagai satu kesatuan di kolom nominal.
        // $rpX/$rpY = kotak Rp background yang ditutup (x0, y0 dari spr.pdf).
        $uangTeks = function (float $rpX, float $rpY, float $x, float $y, string $v, float $w) use ($pdf, $tutup) {
            if (trim($v) === '') {
                return;
            }
            $tutup($rpX - 0.3, $rpY - 0.3, 4.7, 5.0);
            $pdf->SetFont('helvetica', '', 10);
            $pdf->MultiCell($w, 4.4, 'Rp ' . $v, 0, 'L', false, 0, $x, $y, true, 0, false, false, 4.4, 'T', true);
        };

        // Centang "[   ]" ditulis CENTER di antara '[' dan ']' background
        // (seperti BAST): $tengah = titik tengah ruang dalam kotak, posisi
        // x dihitung dari GetStringWidth('x')/2 supaya benar-benar center.
        // Menulis nempel '[' ("[x ]") terlihat miring ke kiri.
        $centang = function (float $tengah, float $y, bool $on) use ($pdf) {
            if (! $on) {
                return;
            }
            $pdf->SetFont('helvetica', '', 10);
            $x = $tengah - ($pdf->GetStringWidth('x') / 2);
            $pdf->MultiCell(3, 4.4, 'x', 0, 'L', false, 0, $x, $y, true, 0, false, false, 4.4, 'T', true);
        };

        // ---------- Halaman 1 ----------
        $pdf->AddPage('P', 'A4');
        $pdf->useTemplate($pdf->importPage(1), 0, 0, 210, 297);

        $teks(24.8, 26.1, $di($spr->no_spr) !== '' ? $di($spr->no_spr) : '...../SPR/' . $bulan[$tanggal->month] . '/' . $tanggal->year, 96, 4.4, false, true);
        $teks(138.4, 26.1, $tanggal->translatedFormat('j F Y'), 54, 4.4, false, true);

        // Semua nilai satu kolom lurus seperti Rincian Pekerjaan: pemohon
        // x=34,6 (label terpanjang "Pekerjaan:" berakhir 33,12 + 1,5),
        // pasangan x=124,6 (berakhir 123,11 + 1,5). Jangan per-baris.
        $teks(34.6, 45.8, $di($spr->nama), 70);
        $teks(124.6, 45.8, $di($namaPasangan), 68);
        $teks(34.6, 51.3, $di($spr->nik), 70);
        $teks(124.6, 51.3, $di($nikPasangan), 68);
        $teks(34.6, 56.8, $di($spr->no_telp), 70);
        $teks(124.6, 56.8, $di($spr->no_hp_pasangan), 68);
        $teks(34.6, 62.2, $di($spr->pekerjaan), 70);
        $teks(124.6, 61.9, $di($pekerjaanPasangan), 68);
        $teks(34.6, 67.7, $di($spr->alamat), 160, 4.4, true);

        $perumahan = LokasiKavling::find($spr->id_lokasi)?->nama_kavling
            ?? $spr->customer?->lokasi?->nama_kavling ?? $spr->booking?->lokasi?->nama_kavling;
        // Background sudah berisi "Grand City Sambaliung" — tutup dulu, baru
        // tulis nama dari data supaya tidak dobel (kasus SPR #3: lokasi
        // Green Anugerah, background tetap Sambaliung).
        if ($perumahan !== null && trim((string) $perumahan) !== '') {
            $tutup(46.5, 81.7, 120, 5.0);
            $teks(46.9, 82.0, (string) $perumahan, 145);
        }

        $tipeRumah = $spr->type_luas_tanah
            ? explode('/', $spr->type_luas_tanah)[0]
            : (string) ($spr->luas_bangunan ?? '');
        $teks(37.4, 87.5, trim($tipeRumah), 14);
        $teks(62.2, 87.5, $di($spr->blok), 25);
        $teks(95.9, 87.5, $di($spr->no), 28);
        $teks(131.3, 87.5, $di($spr->luas_bangunan) !== '' ? $spr->luas_bangunan . ' m²' : '', 29);
        $teks(167.0, 87.5, $di($spr->luas_tanah) !== '' ? $spr->luas_tanah . ' m²' : '', 28);

        // Rp ditulis ulang nempel ke nominal di kolom lurus (46,0 / 136,5):
        // kotak Rp background yang ditutup: Harga Jual 34,39@101,67, Uang Muka
        // 125,64@101,67, SBUM 27,98@107,14, KPR Bank 123,18@107,14 (spr.pdf).
        $uangTeks(34.4, 101.7, 46.0, 101.7, $uang($spr->harga_jual), 58);
        $uangTeks(125.6, 101.7, 136.5, 101.7, $uang($spr->uang_muka_user ?? $spr->nominal_dp), 57);
        $uangTeks(28.0, 107.1, 46.0, 107.1, $uang($spr->sb_um), 58);
        $uangTeks(123.2, 107.1, 136.5, 107.1, $uang($spr->asumsi_plafon_kpr), 57);

        // Nama tepat di atas garis titik background — tutup titiknya dulu
        // lalu tulis tengah supaya terlihat seperti contoh Word.
        $tutup(41.2, 154.9, 40.4, 4.6);
        $teks(41.2, 154.9, strtoupper(trim((string) $namaPasangan)), 40.4, 4.4, false, false, 'C');
        $tutup(134.1, 154.9, 41.2, 4.6);
        $teks(134.1, 154.9, strtoupper(trim((string) $spr->nama)), 41.2, 4.4, false, false, 'C');

        // ---------- Halaman 2 ----------
        $pdf->AddPage('P', 'A4');
        $pdf->useTemplate($pdf->importPage(2), 0, 0, 210, 297);

        // Kolom sama dengan halaman 1 (34,6 / 124,6) supaya lurus antar-baris.
        $teks(34.6, 42.7, $di($spr->nama), 70);
        $teks(124.6, 42.7, $di($namaPasangan), 68);
        $teks(34.6, 48.2, $di($spr->nik), 70);
        $teks(124.6, 48.2, $di($nikPasangan), 68);
        $teks(34.6, 53.7, $di($spr->no_telp), 70);
        $teks(124.6, 53.7, $di($spr->no_hp_pasangan), 68);
        $teks(34.6, 59.2, $di($spr->alamat), 160, 4.4, true);

        $teks(62.1, 78.9, $di($spr->pekerjaan), 41);
        $teks(152.1, 78.9, $di($pekerjaanPasangan), 41);
        // "Tahun" background (x=61,9 & 151,9) ditutup dulu, lalu nilai +
        // Tahun ditulis sekali jalan seperti contoh Word ("5 Tahun") —
        // kalau hanya nilai yang ditulis, huruf T background tertimpa.
        $tutup(61.5, 84.1, 12, 5.0);
        $teks(62.1, 84.4, trim($di($spr->lama_bekerja) . ' Tahun'), 20);
        $tutup(151.5, 84.1, 12, 5.0);
        $teks(152.1, 84.4, trim($nilaiPasangan($spr->lama_bekerja_pasangan, '') . ' Tahun'), 20);
        $teks(62.1, 89.9, $di($spr->instansi), 41, 4.4, true);
        $teks(152.1, 89.9, $di($spr->instansi_pasangan), 41, 4.4, true);
        $teks(62.1, 95.3, $di($spr->alamat_tempat_kerja), 41, 8.8, true);
        $teks(152.1, 95.3, $di($spr->alamat_tempat_kerja_pasangan), 41, 8.8, true);

        // Rp ditulis ulang nempel ke nominal di kolom Rincian Pekerjaan
        // (62,1 / 152,1) supaya satu garis lurus dan Rp tidak jauh ke kiri:
        // kotak Rp background: Pokok 47,37/137,36@115,08, Lain 44,37/134,37
        // @120,55, Cicilan Berjalan 42,68/132,67@126,02 (spr.pdf).
        $uangTeks(47.4, 115.1, 62.1, 115.1, $uang($spr->penghasilan_pokok), 41);
        $uangTeks(137.4, 115.1, 152.1, 115.1, $uang($spr->penghasilan_pokok_pasangan), 41);
        $uangTeks(44.4, 120.6, 62.1, 120.6, $uang($spr->penghasilan_lain), 41);
        $uangTeks(134.4, 120.6, 152.1, 120.6, $uang($spr->penghasilan_lain_pasangan), 41);
        $uangTeks(42.7, 126.0, 62.1, 126.0, $uang($spr->cicilan_berjalan), 41);
        $uangTeks(132.7, 126.0, 152.1, 126.0, $uang($spr->cicilan_berjalan_pasangan), 41);
        // "Bulan" background ditutup lalu ditulis ulang bersama angkanya
        // ("12 Bulan") seperti Lama Bekerja — kalau tidak, jarak angka ke
        // Bulan beda antara 1 dan 2 digit ("12 Bulan" vs "0   Bulan").
        $tutup(61.5, 131.2, 10, 5.0);
        $teks(62.1, 131.5, trim($di($spr->sisa_cicilan) . ' Bulan'), 20);
        $tutup(151.5, 131.2, 10, 5.0);
        $teks(152.1, 131.5, trim($nilaiPasangan($spr->sisa_cicilan_pasangan, '') . ' Bulan'), 20);

        // Titik tengah ruang dalam kotak "[   ]" background (spr.pdf):
        // riwayat Ya pemohon 65,95 / Tidak 78,20; pasangan 155,94 / 168,19
        // (inner 64,88-67,02 dst., lebar 2,13 mm). y = origin 140,27 - 4,4.
        $centang(65.95, 136.9, ($spr->riwayat_menunggak ?? null) === 'Ya');
        $centang(78.20, 136.9, ($spr->riwayat_menunggak ?? null) === 'Tidak');
        $centang(155.94, 136.9, ($spr->riwayat_menunggak_pasangan ?? null) === 'Ya');
        $centang(168.19, 136.9, ($spr->riwayat_menunggak_pasangan ?? null) === 'Tidak');

        // Sumber info tengah: 19,05 / 55,05 / 91,04 / 127,05 / 163,14 (spr.pdf).
        $centang(19.05, 151.1, $sumber === 'Media Sosial');
        $centang(55.05, 151.1, $sumber === 'Teman / Keluarga');
        $centang(91.04, 151.1, $sumber === 'Brosur');
        $centang(127.05, 151.1, $sumber === 'Internet');
        $centang(163.14, 151.1, $sumber === 'Lainnya');

        // ---------- Halaman 3 ----------
        $pdf->AddPage('P', 'A4');
        $pdf->useTemplate($pdf->importPage(3), 0, 0, 210, 297);

        $tutup(39.8, 92.5, 40.4, 4.6);
        $teks(39.8, 92.5, strtoupper(trim((string) $namaPasangan)), 40.4, 4.4, false, false, 'C');
        $tutup(129.8, 92.5, 40.4, 4.6);
        $teks(129.8, 92.5, strtoupper(trim((string) $spr->nama)), 40.4, 4.4, false, false, 'C');

        $filename = 'SPR-' . $spr->id . '.pdf';
        return response($pdf->Output($filename, 'S'), 200, [
            'Content-Type' => 'application/pdf',
            'Content-Disposition' => 'inline; filename="' . $filename . '"',
        ]);
    }

    private function appendPaymentComponentsToWord(string $path, array $components): void
    {
        if ($components === []) {
            return;
        }

        $zip = new \ZipArchive;
        if ($zip->open($path) !== true) {
            throw new \RuntimeException('Dokumen SPR tidak dapat dibuka.');
        }
        try {
            $xml = $zip->getFromName('word/document.xml');
            $document = new \DOMDocument;
            if ($xml === false || ! $document->loadXML($xml, LIBXML_NONET)) {
                throw new \RuntimeException('Isi dokumen SPR tidak valid.');
            }
            $namespace = 'http://schemas.openxmlformats.org/wordprocessingml/2006/main';
            $xpath = new \DOMXPath($document);
            $xpath->registerNamespace('w', $namespace);
            $after = $xpath->query('//w:p[.//w:t[contains(., "Nilai KPR")]]')->item(0);
            if (! $after) {
                throw new \RuntimeException('Bagian komponen pembayaran tidak ditemukan pada template SPR.');
            }
            $paragraphProperties = $xpath->query('./w:pPr', $after)->item(0);
            $runProperties = $xpath->query('.//w:rPr', $after)->item(0);
            foreach ($components as $component) {
                $paragraph = $document->createElementNS($namespace, 'w:p');
                if ($paragraphProperties) {
                    $paragraph->appendChild($paragraphProperties->cloneNode(true));
                }
                $run = $document->createElementNS($namespace, 'w:r');
                if ($runProperties) {
                    $run->appendChild($runProperties->cloneNode(true));
                }
                $text = $document->createElementNS($namespace, 'w:t');
                $text->nodeValue = $component['nama'].': '.\App\Support\SprMoney::format($component['nominal']);
                $run->appendChild($text);
                $paragraph->appendChild($run);
                $after->parentNode->insertBefore($paragraph, $after->nextSibling);
                $after = $paragraph;
            }
            if (! $zip->addFromString('word/document.xml', $document->saveXML())) {
                throw new \RuntimeException('Komponen pembayaran gagal ditambahkan ke dokumen SPR.');
            }
        } finally {
            $zip->close();
        }
    }

    private function ensureSprAvailable($customerId, $bookingId = null, $exceptId = null, bool $lock = false): void
    {
        if ($lock) {
            if ($customerId) {
                Customer::whereKey($customerId)->lockForUpdate()->firstOrFail();
            }
            if ($bookingId) {
                \App\Models\PengajuanHold::whereKey($bookingId)->lockForUpdate()->firstOrFail();
            }
        }
        foreach (['id_customer' => $customerId, 'id_booking' => $bookingId] as $field => $value) {
            if (!$value) {
                continue;
            }
            $query = SPR::where($field, $value)->when($exceptId, fn ($query) => $query->where('id', '<>', $exceptId));
            if ($query->exists()) {
                throw ValidationException::withMessages([
                    $field => 'Customer ini sudah memiliki SPR. Hapus SPR yang ada terlebih dahulu sebelum membuat SPR baru.',
                ]);
            }
        }
    }

    private function validatedPaymentComponents(Request $request): array
    {
        $data = $request->validate([
            'komponen_pembayaran' => ['sometimes', 'array', 'max:20'],
            'komponen_pembayaran.*.nama' => ['required', 'string', 'max:100'],
            'komponen_pembayaran.*.nominal' => ['required', 'integer', 'min:1'],
        ]);

        $components = array_values(array_map(fn ($item) => [
            'nama' => trim($item['nama']),
            'nominal' => (int) $item['nominal'],
        ], $data['komponen_pembayaran'] ?? []));
        foreach ($components as $index => $component) {
            if ($component['nama'] === '') {
                throw ValidationException::withMessages([
                    "komponen_pembayaran.$index.nama" => 'Nama komponen pembayaran wajib diisi.',
                ]);
            }
        }
        $total = (int) ($request->uang_muka_user ?? 0)
            + (int) ($request->sb_um ?? 0)
            + (int) ($request->asumsi_plafon_kpr ?? 0)
            + array_sum(array_column($components, 'nominal'));
        $price = (int) $request->harga_jual;

        if ($total !== $price) {
            throw ValidationException::withMessages([
                'komponen_pembayaran' => 'Total komponen pembayaran harus sama dengan Harga Jual. Selisih Rp '
                    .number_format(abs($price - $total), 0, ',', '.').'.',
            ]);
        }

        return $components;
    }

    private function hitungTotal(Request $request)
    {
        return (int) $request->jumlah_booking_fee
            + (int) ($request->nominal_dp ?? 0)
            + (int) ($request->nominal_biaya_posisi_unit ?? 0)
            + (int) ($request->nominal_biaya_kpr ?? 0)
            + (int) ($request->nominal_blokir_angsuran ?? 0)
            + (int) ($request->nominal_biaya_materai ?? 0)
            + (int) ($request->nominal_biaya_buka_tabungan ?? 0)
            + (int) $request->peningkatan_mutu
            + 4000000;
    }
}

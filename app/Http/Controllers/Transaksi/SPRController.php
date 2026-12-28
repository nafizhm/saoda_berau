<?php

namespace App\Http\Controllers\Transaksi;

use App\Http\Controllers\Controller;
use App\Http\Controllers\Pengaturan\HakAksesController;
use App\Models\Customer;
use App\Models\MarketingOffline;
use App\Models\LokasiKavling;
use App\Models\SPR;
use App\Traits\LogAktivitasTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;
use PhpOffice\PhpWord\TemplateProcessor;
use Yajra\DataTables\Facades\DataTables;
use Carbon\Carbon;

class SPRController extends Controller
{
    use LogAktivitasTrait;

    public function index(Request $request)
    {
        $permissions = HakAksesController::getUserPermissions();

        if ($request->ajax()) {
            $data = SPR::with(['customer.lokasi', 'booking.lokasi', 'marketing', 'pemberkasan'])->orderBy('id', 'desc');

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
                ->addColumn('status_spr', fn ($row) => $row->pemberkasan?->tanggal_penyerahan ? 'Proses Bank' : 'Pemberkasan')
                ->addColumn('um_persen', fn ($row) => '—')
                ->addColumn('dok_persen', fn ($row) => '—')
                ->addColumn('pem_persen', fn ($row) => '—')
                ->addColumn('marketing_nama', fn ($row) => $row->marketing?->nama_marketing ?? '-')
                ->addColumn('total_format', function ($row) {
                    return 'Rp ' . number_format($row->total_yang_harus_dibayar, 0, ',', '.');
                })
                ->addColumn('cicilan_format', function ($row) {
                    return 'Rp ' . number_format($row->cicilan_per_bulan, 0, ',', '.');
                })
                ->addColumn('action', function ($row) use ($permissions) {
                    $cetakUrl = route('spr.cetak', $row->id);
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
                ->rawColumns(['action'])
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
                'no_hp_pasangan' => '', 'pekerjaan_pasangan' => '',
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
            'harga_jual' => 'required|numeric',
            'asumsi_plafon_kpr' => 'required|numeric',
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
            'uang_muka_user' => 'nullable|numeric',
            'sb_um' => 'nullable|numeric',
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

        DB::transaction(function () use ($request) {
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
                'nama_pasangan' => $request->nama_pasangan,
                'nik_pasangan' => $request->nik_pasangan,
                'no_hp_pasangan' => $request->no_hp_pasangan,
                'pekerjaan_pasangan' => $request->pekerjaan_pasangan,
                'lama_bekerja' => $request->lama_bekerja,
                'instansi' => $request->instansi,
                'alamat_tempat_kerja' => $request->alamat_tempat_kerja,
                'penghasilan_pokok' => $request->penghasilan_pokok,
                'penghasilan_lain' => $request->penghasilan_lain,
                'cicilan_berjalan' => $request->cicilan_berjalan,
                'sisa_cicilan' => $request->sisa_cicilan,
                'riwayat_menunggak' => $request->riwayat_menunggak,
                'lama_bekerja_pasangan' => $request->lama_bekerja_pasangan,
                'instansi_pasangan' => $request->instansi_pasangan,
                'alamat_tempat_kerja_pasangan' => $request->alamat_tempat_kerja_pasangan,
                'penghasilan_pokok_pasangan' => $request->penghasilan_pokok_pasangan,
                'penghasilan_lain_pasangan' => $request->penghasilan_lain_pasangan,
                'cicilan_berjalan_pasangan' => $request->cicilan_berjalan_pasangan,
                'sisa_cicilan_pasangan' => $request->sisa_cicilan_pasangan,
                'riwayat_menunggak_pasangan' => $request->riwayat_menunggak_pasangan,
                'sumber_info' => $request->sumber_info,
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
            'harga_jual' => 'required|numeric',
            'asumsi_plafon_kpr' => 'required|numeric',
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
            'uang_muka_user' => 'nullable|numeric',
            'sb_um' => 'nullable|numeric',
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

        DB::transaction(function () use ($request, $spr) {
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
                'nama_pasangan' => $request->nama_pasangan,
                'nik_pasangan' => $request->nik_pasangan,
                'no_hp_pasangan' => $request->no_hp_pasangan,
                'pekerjaan_pasangan' => $request->pekerjaan_pasangan,
                'lama_bekerja' => $request->lama_bekerja,
                'instansi' => $request->instansi,
                'alamat_tempat_kerja' => $request->alamat_tempat_kerja,
                'penghasilan_pokok' => $request->penghasilan_pokok,
                'penghasilan_lain' => $request->penghasilan_lain,
                'cicilan_berjalan' => $request->cicilan_berjalan,
                'sisa_cicilan' => $request->sisa_cicilan,
                'riwayat_menunggak' => $request->riwayat_menunggak,
                'lama_bekerja_pasangan' => $request->lama_bekerja_pasangan,
                'instansi_pasangan' => $request->instansi_pasangan,
                'alamat_tempat_kerja_pasangan' => $request->alamat_tempat_kerja_pasangan,
                'penghasilan_pokok_pasangan' => $request->penghasilan_pokok_pasangan,
                'penghasilan_lain_pasangan' => $request->penghasilan_lain_pasangan,
                'cicilan_berjalan_pasangan' => $request->cicilan_berjalan_pasangan,
                'sisa_cicilan_pasangan' => $request->sisa_cicilan_pasangan,
                'riwayat_menunggak_pasangan' => $request->riwayat_menunggak_pasangan,
                'sumber_info' => $request->sumber_info,
            ]);
    
            $this->logEdit('SPR', $spr->id);
        });

        return response()->json(['status' => 'success']);
    }

    public function destroy($id)
    {
        $spr = SPR::findOrFail($id);

        $this->logDelete('SPR', $spr->id);
        $spr->delete();

        return response()->json(['status' => 'success']);
    }


    public function cetak($id)
    {
        $spr = SPR::with(['customer.lokasi', 'booking.lokasi'])->findOrFail($id);

        return view('admin.transaksi.spr.cetak', compact('spr'));
    }

    /**
     * Pratinjau SPR sebagai PDF hasil render Word atas file .docx yang sama.
     * PDF dihasilkan sekali per SPR dan disimpan; file Word template tetap
     * menjadi sumber kebenaran (proses word() tidak diubah).
     */
    public function previewPdf($id)
    {
        $spr = SPR::findOrFail($id);
        $dir = storage_path('app/spr-preview');
        if (! is_dir($dir)) {
            mkdir($dir, 0755, true);
        }
        $pdf = $dir . '/spr-' . $spr->id . '.pdf';
        $docx = $dir . '/spr-' . $spr->id . '.docx';

        $templatePath = public_path('templates/spr-template.docx');
        $templateMtime = file_exists($templatePath) ? filemtime($templatePath) : 0;
        if (! file_exists($pdf) || filemtime($pdf) < max($spr->updated_at?->timestamp ?? 0, $templateMtime)) {
            $this->renderWordToPdf($spr, $docx, $pdf);
        }

        return response()->file($pdf, [
            'Content-Type' => 'application/pdf',
            'Content-Disposition' => 'inline; filename="SPR-' . $spr->id . '.pdf"',
        ]);
    }

    private function renderWordToPdf(SPR $spr, string $docxPath, string $pdfPath): void
    {
        // 1) Isi template Word persis seperti download Word.
        $wordResponse = $this->word(new Request, $spr->id);
        $filledDocx = $wordResponse->getFile()->getPathname();
        copy($filledDocx, $docxPath);

        // 2) Konversi ke PDF mengikuti Word yang terpasang (render persis file aslinya).
        //    Urutan yang terbukti jalan di Word 16.x: satu blok tell, variabel dokumen di
        //    dalamnya, display alerts none (tanpa dialog), close lewat variabel yang sama.
        if (PHP_OS_FAMILY === 'Darwin' && is_dir('/Applications/Microsoft Word.app')) {
            $pdfAsText = str_replace('\\', '\\\\', $pdfPath);
            $script = tempnam(sys_get_temp_dir(), 'sprword') . '.scpt';
            file_put_contents($script, <<<APPLESCRIPT
tell application "Microsoft Word"
	set display alerts to alerts none
	open POSIX file "{$docxPath}"
	delay 1
	set theDoc to active document
	save as theDoc file name "{$pdfAsText}" file format format PDF
	close theDoc saving no
end tell
APPLESCRIPT
            );
            $cmd = 'osascript ' . escapeshellarg($script) . ' 2>&1';
            exec($cmd, $out, $code);
            @unlink($script);
            if ($code !== 0 || ! file_exists($pdfPath)) {
                throw new \RuntimeException('Gagal membuat pratinjau PDF dari Word: ' . implode(' ', $out));
            }

            return;
        }

        if (PHP_OS_FAMILY === 'Darwin' && file_exists('/Applications/LibreOffice.app/Contents/MacOS/soffice')) {
            $cmd = '/Applications/LibreOffice.app/Contents/MacOS/soffice --headless --convert-to pdf --outdir '
                . escapeshellarg(dirname($pdfPath)) . ' ' . escapeshellarg($docxPath) . ' 2>&1';
            exec($cmd, $out, $code);
            $generated = dirname($docxPath) . '/' . pathinfo($docxPath, PATHINFO_FILENAME) . '.pdf';
            if ($code === 0 && file_exists($generated) && $generated !== $pdfPath) {
                rename($generated, $pdfPath);
            }
            if (file_exists($pdfPath)) {
                return;
            }
        }

        $soffice = trim((string) shell_exec('command -v soffice libreoffice 2>/dev/null | head -n 1'));
        if ($soffice !== '') {
            $cmd = $soffice . ' --headless --convert-to pdf --outdir '
                . escapeshellarg(dirname($pdfPath)) . ' ' . escapeshellarg($docxPath) . ' 2>&1';
            exec($cmd, $out, $code);
            $generated = dirname($docxPath) . '/' . pathinfo($docxPath, PATHINFO_FILENAME) . '.pdf';
            if ($code === 0 && file_exists($generated) && $generated !== $pdfPath) {
                rename($generated, $pdfPath);
            }
            if (file_exists($pdfPath)) {
                return;
            }
        }

        throw new \RuntimeException('Tidak ada converter Word/LibreOffice untuk pratinjau PDF di server ini. Silakan pakai tombol Unduh Word.');
    }


    public function word(Request $request, $id)
    {
        $spr = SPR::with(['customer.lokasi', 'booking.lokasi'])->findOrFail($id);
        $tanggal = ($spr->created_at ?? now())->locale('id');
        $bulan = [1 => 'I', 2 => 'II', 3 => 'III', 4 => 'IV', 5 => 'V', 6 => 'VI', 7 => 'VII', 8 => 'VIII', 9 => 'IX', 10 => 'X', 11 => 'XI', 12 => 'XII'];
        $template = new TemplateProcessor(public_path('templates/spr-template.docx'));

        $customer = $spr->customer;
        $booking = $spr->booking;
        $namaPasangan = $spr->nama_pasangan ?: ($customer?->nama_p ?? $booking?->nama_p ?? '');
        $nikPasangan = $spr->nik_pasangan ?: ($customer?->nik_p ?? $booking?->nik_p ?? '');
        $pekerjaanPasangan = $spr->pekerjaan_pasangan ?: '';
        $uang = fn ($v) => $v === null || $v === '' ? '' : number_format((int) $v, 0, ',', '.');
        // Placeholder checkbox di template menempati spasi di dalam "[ ]", jadi isinya hanya "x" atau kosong.
        $check = fn (bool $on) => $on ? 'x' : '';
        $sumber = (string) ($spr->sumber_info ?? '');

        $values = [
            'no_spr' => $spr->no_spr ?: '...../SPR/' . $bulan[$tanggal->month] . '/' . $tanggal->year,
            'tanggal' => $tanggal->translatedFormat('j F Y'),
            'nama' => $spr->nama, 'nik' => $spr->nik ?? '', 'no_telp' => $spr->no_telp,
            'pekerjaan' => $spr->pekerjaan ?? '', 'alamat' => $spr->alamat,
            'nama_pasangan' => $namaPasangan, 'nik_pasangan' => $nikPasangan,
            'no_hp_pasangan' => $spr->no_hp_pasangan ?? '', 'pekerjaan_pasangan' => $pekerjaanPasangan,
            'perumahan' => LokasiKavling::find($spr->id_lokasi)?->nama_kavling
                ?? $spr->customer?->lokasi?->nama_kavling ?? $spr->booking?->lokasi?->nama_kavling ?? '-',
            'tipe_rumah' => $spr->type_luas_tanah
                ? explode('/', $spr->type_luas_tanah)[0] ?? $spr->type_luas_tanah
                : (string) ($spr->luas_bangunan ?? ''),
            'blok' => $spr->blok ?? '', 'no' => $spr->no ?? '',
            'lb' => $spr->luas_bangunan !== null && $spr->luas_bangunan !== '' ? (string) $spr->luas_bangunan : '',
            'lt' => $spr->luas_tanah !== null && $spr->luas_tanah !== '' ? (string) $spr->luas_tanah : '',
            'harga_jual' => $uang($spr->harga_jual),
            'uang_muka' => $uang($spr->uang_muka_user ?? $spr->nominal_dp),
            'sbum' => $uang($spr->sb_um),
            'plafon' => $uang($spr->asumsi_plafon_kpr),
            'lama_bekerja' => $spr->lama_bekerja !== null && $spr->lama_bekerja !== '' ? (string) $spr->lama_bekerja : '',
            'instansi' => $spr->instansi ?? '',
            'alamat_tempat_kerja' => $spr->alamat_tempat_kerja ?? '',
            'penghasilan_pokok' => $uang($spr->penghasilan_pokok),
            'penghasilan_lain' => $uang($spr->penghasilan_lain),
            'cicilan_berjalan' => $uang($spr->cicilan_berjalan),
            'sisa_cicilan' => $spr->sisa_cicilan !== null && $spr->sisa_cicilan !== '' ? (string) $spr->sisa_cicilan : '',
            'riwayat_menunggak_ya' => $check($spr->riwayat_menunggak === 'Ya'),
            'riwayat_menunggak_tidak' => $check($spr->riwayat_menunggak === 'Tidak'),
            'lama_bekerja_pasangan' => $spr->lama_bekerja_pasangan !== null && $spr->lama_bekerja_pasangan !== '' ? (string) $spr->lama_bekerja_pasangan : '',
            'instansi_pasangan' => $spr->instansi_pasangan ?? '',
            'alamat_tempat_kerja_pasangan' => $spr->alamat_tempat_kerja_pasangan ?? '',
            'penghasilan_pokok_pasangan' => $uang($spr->penghasilan_pokok_pasangan),
            'penghasilan_lain_pasangan' => $uang($spr->penghasilan_lain_pasangan),
            'cicilan_berjalan_pasangan' => $uang($spr->cicilan_berjalan_pasangan),
            'sisa_cicilan_pasangan' => $spr->sisa_cicilan_pasangan !== null && $spr->sisa_cicilan_pasangan !== '' ? (string) $spr->sisa_cicilan_pasangan : '',
            'riwayat_menunggak_pasangan_ya' => $check($spr->riwayat_menunggak_pasangan === 'Ya'),
            'riwayat_menunggak_pasangan_tidak' => $check($spr->riwayat_menunggak_pasangan === 'Tidak'),
            'sumber_info_media_sosial' => $check($sumber === 'Media Sosial'),
            'sumber_info_teman' => $check($sumber === 'Teman / Keluarga'),
            'sumber_info_brosur' => $check($sumber === 'Brosur'),
            'sumber_info_internet' => $check($sumber === 'Internet'),
            'sumber_info_lainnya' => $check($sumber === 'Lainnya'),
            'nama_ttd' => strtoupper(trim((string) $spr->nama)),
            'nama_pasangan_ttd' => strtoupper(trim((string) $namaPasangan)),
        ];
        foreach ($values as $key => $value) {
            $template->setValue($key, htmlspecialchars((string) $value, ENT_XML1 | ENT_QUOTES, 'UTF-8'));
        }
        $path = $template->save();
        if ($request->boolean('inline')) {
            return response()->file($path, [
                'Content-Type' => 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
            ])->deleteFileAfterSend(true);
        }

        return response()->download($path, 'SPR-' . $spr->id . '.docx')->deleteFileAfterSend(true);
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

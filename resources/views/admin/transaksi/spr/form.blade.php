@extends('admin.layout_admin')
@section('content')
<main class="content-wrapper p-3 p-lg-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h1 class="h4 mb-0">{{ $spr ? 'Edit SPR' : 'Tambah SPR' }}</h1>
        <a href="{{ route('spr.index') }}" class="btn btn-outline-secondary btn-sm">Kembali</a>
    </div>
    <div class="card">
        <form id="formData">
            @csrf
            <input type="hidden" name="id_booking" id="id_booking" value="{{ $bookingData['id_booking'] ?? $spr?->id_booking }}">
            <input type="hidden" id="primary_id" name="primary_id">
            <div class="card-body">
                <div class="form-group row" @if(!empty($bookingData) || $spr?->id_booking) hidden @endif>
                    <label for="id_customer" class="col-sm-3 col-form-label">Customer</label>
                    <div class="col-sm-8">
                        <select name="id_customer" id="id_customer" class="form-control select-customer">
                            <option value=""></option>
                            @foreach ($customerList as $c)
                                <option value="{{ $c->id }}">{{ $c->nama_lengkap }} ({{ $c->nik }})</option>
                            @endforeach
                        </select>
                    </div>
                </div>
                <h6 class="font-weight-bold mt-3">Surat Pesanan Rumah</h6>
                @foreach (['no_spr' => 'Nomor Surat', 'nama' => 'Nama Lengkap ( Sesuai KTP )', 'alamat' => 'Alamat Lengkap', 'no_telp' => 'No. HP'] as $field => $label)
                    <div class="form-group row">
                        <label for="{{ $field }}" class="col-sm-3 col-form-label">{{ $label }}</label>
                        <div class="col-sm-8">
                            <input type="text" name="{{ $field }}" id="{{ $field }}" class="form-control" required>
                        </div>
                    </div>
                @endforeach
                <hr>
                <h6 class="font-weight-bold mb-3">Tanah dan Bangunan</h6>
                <div class="form-group row">
                    <label for="id_lokasi" class="col-sm-3 col-form-label">Perumahan</label>
                    <div class="col-sm-8">
                        <select name="id_lokasi" id="id_lokasi" class="form-control" required>
                            <option value="">Pilih Perumahan</option>
                            @foreach ($lokasiList as $lokasi)
                                <option value="{{ $lokasi->id }}">{{ $lokasi->nama_kavling }}</option>
                            @endforeach
                        </select>
                    </div>
                </div>
                @foreach (['type_luas_tanah' => 'Type / Luas Tanah', 'blok' => 'Blok', 'no' => 'No', 'tahun_pembangunan' => 'Tahun Pembangunan', 'id_rumah' => 'ID Rumah'] as $field => $label)
                    <div class="form-group row">
                        <label for="{{ $field }}" class="col-sm-3 col-form-label">{{ $label }}</label>
                        <div class="col-sm-8">
                            <input type="text" name="{{ $field }}" id="{{ $field }}" class="form-control" value="{{ $field === 'tahun_pembangunan' ? now()->year : '' }}" required>
                        </div>
                    </div>
                @endforeach
                <hr>
                <h6 class="font-weight-bold mb-3">Harga Pesanan</h6>
                @php
                    $hargaDefaults = [
                        'harga_jual' => \App\Support\KprSimulation::HARGA_RUMAH,
                        'uang_muka_user' => \App\Support\KprSimulation::uangMukaNetUser(),
                        'sb_um' => \App\Support\KprSimulation::SUBSIDI_UANG_MUKA,
                        'asumsi_plafon_kpr' => \App\Support\KprSimulation::PLAFOND,
                    ];
                @endphp
                <div class="spr-price-highlight rounded p-3 mb-4">
                    <div class="form-group row mb-0">
                        <label for="harga_jual" class="col-sm-3 col-form-label font-weight-bold">Harga Jual</label>
                        <div class="col-sm-8">
                            <div class="input-group">
                                <div class="input-group-prepend"><span class="input-group-text">Rp</span></div>
                                <input type="text" inputmode="numeric" name="harga_jual" id="harga_jual" class="form-control rupiah font-weight-bold" value="{{ $sppr ? '' : number_format($hargaDefaults['harga_jual'], 0, ',', '.') }}" required>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="d-flex align-items-center justify-content-between mb-2">
                    <h6 class="font-weight-bold mb-0">Komponen Pembayaran</h6>
                    <button type="button" class="btn btn-outline-primary btn-sm" id="add-payment-component"><i class="fas fa-plus mr-1" aria-hidden="true"></i> Tambah Komponen</button>
                </div>
                <p class="text-muted small mb-3">Jumlah semua komponen pembayaran harus sama dengan Harga Jual.</p>
                @foreach (['uang_muka_user' => 'Uang Muka User', 'sb_um' => 'Subsidi Bantuan Uang Muka (SBUM)', 'asumsi_plafon_kpr' => 'Nilai KPR ( Plafond )'] as $field => $label)
                    <div class="form-group row">
                        <label for="{{ $field }}" class="col-sm-3 col-form-label">{{ $label }}</label>
                        <div class="col-sm-8">
                            <div class="input-group">
                                <div class="input-group-prepend"><span class="input-group-text">Rp</span></div>
                                <input type="text" inputmode="numeric" name="{{ $field }}" id="{{ $field }}" class="form-control rupiah" value="{{ $spr ? '' : number_format($hargaDefaults[$field], 0, ',', '.') }}" required>
                            </div>
                        </div>
                    </div>
                @endforeach
<<<<<<< HEAD:resources/views/admin/transaksi/sppr/form.blade.php
                <div id="extra-payment-components"></div>
                <template id="payment-component-template">
                    <div class="form-group row payment-component-row">
                        <label class="col-sm-3 col-form-label">Komponen Tambahan</label>
                        <div class="col-sm-8">
                            <div class="row">
                                <div class="col-md-5 mb-2 mb-md-0">
                                    <input type="text" name="komponen_pembayaran[__INDEX__][nama]" class="form-control payment-component-name" placeholder="Nama komponen" maxlength="100" required aria-label="Nama komponen pembayaran">
                                </div>
                                <div class="col-md-5 mb-2 mb-md-0">
                                    <div class="input-group">
                                        <div class="input-group-prepend"><span class="input-group-text">Rp</span></div>
                                        <input type="text" inputmode="numeric" name="komponen_pembayaran[__INDEX__][nominal]" class="form-control rupiah payment-component-nominal" placeholder="Nominal" required aria-label="Nominal komponen pembayaran">
                                    </div>
                                </div>
                                <div class="col-md-2"><button type="button" class="btn btn-outline-danger remove-payment-component" aria-label="Hapus komponen pembayaran"><i class="fas fa-trash" aria-hidden="true"></i></button></div>
                            </div>
                        </div>
                    </div>
                </template>
                <div class="row mb-2">
                    <div class="col-sm-3 font-weight-bold">Total Komponen</div>
                    <div class="col-sm-8 font-weight-bold" id="payment-component-total" aria-live="polite">Rp 0</div>
                </div>
                <div class="row mb-4">
                    <div class="col-sm-3">Selisih dari Harga Jual</div>
                    <div class="col-sm-8" id="payment-component-balance" aria-live="polite"></div>
                </div>
                <input type="hidden" name="nik" id="nik" value="{{ $sppr?->nik ?? $bookingData['nik'] ?? '' }}">
                <input type="hidden" name="luas_bangunan" id="luas_bangunan" value="{{ $sppr?->luas_bangunan ?? $bookingData['luas_bangunan'] ?? 0 }}">
                <input type="hidden" name="luas_tanah" id="luas_tanah" value="{{ $sppr?->luas_tanah ?? $bookingData['luas_tanah'] ?? 0 }}">
                <input type="hidden" name="pekerjaan" id="pekerjaan" value="{{ $sppr?->pekerjaan ?? $bookingData['pekerjaan'] ?? '' }}">
                <input type="hidden" name="biaya_surat_surat" id="biaya_surat_surat" class="rupiah" value="{{ $sppr?->biaya_surat_surat ?? $bookingData['biaya_surat_surat'] ?? 0 }}">
                <input type="hidden" name="biaya_kelebihan_tanah" id="biaya_kelebihan_tanah" class="rupiah" value="{{ $sppr?->biaya_kelebihan_tanah ?? $bookingData['biaya_kelebihan_tanah'] ?? 0 }}">
                <input type="hidden" name="biaya_sudut" id="biaya_sudut" class="rupiah" value="{{ $sppr?->biaya_sudut ?? $bookingData['biaya_sudut'] ?? 0 }}">
                <input type="hidden" name="biaya_lain_lain" id="biaya_lain_lain" class="rupiah" value="{{ $sppr?->biaya_lain_lain ?? $bookingData['biaya_lain_lain'] ?? 0 }}">
                <input type="hidden" name="cicilan_per_bulan" id="cicilan_per_bulan" class="rupiah" value="{{ $sppr?->cicilan_per_bulan ?? $bookingData['cicilan_per_bulan'] ?? 0 }}">
                <input type="hidden" name="jumlah_booking_fee" id="jumlah_booking_fee" class="rupiah" value="{{ $sppr?->jumlah_booking_fee ?? $bookingData['jumlah_booking_fee'] ?? 0 }}">
                <input type="hidden" name="keterangan_booking" id="keterangan_booking" value="{{ $sppr?->keterangan_booking ?? $bookingData['keterangan_booking'] ?? '' }}">
                <input type="hidden" name="nominal_dp" id="nominal_dp" class="rupiah" value="{{ $sppr?->nominal_dp ?? $bookingData['nominal_dp'] ?? 0 }}">
                <input type="hidden" name="keterangan_dp" id="keterangan_dp" value="{{ $sppr?->keterangan_dp ?? $bookingData['keterangan_dp'] ?? '' }}">
                <input type="hidden" name="nominal_biaya_posisi_unit" id="nominal_biaya_posisi_unit" class="rupiah" value="{{ $sppr?->nominal_biaya_posisi_unit ?? $bookingData['nominal_biaya_posisi_unit'] ?? 0 }}">
                <input type="hidden" name="keterangan_posisi_unit" id="keterangan_posisi_unit" value="{{ $sppr?->keterangan_posisi_unit ?? $bookingData['keterangan_posisi_unit'] ?? '' }}">
                <input type="hidden" name="nominal_biaya_kpr" id="nominal_biaya_kpr" class="rupiah" value="{{ $sppr?->nominal_biaya_kpr ?? $bookingData['nominal_biaya_kpr'] ?? 0 }}">
                <input type="hidden" name="keterangan_kpr" id="keterangan_kpr" value="{{ $sppr?->keterangan_kpr ?? $bookingData['keterangan_kpr'] ?? '' }}">
                <input type="hidden" name="nominal_blokir_angsuran" id="nominal_blokir_angsuran" class="rupiah" value="{{ $sppr?->nominal_blokir_angsuran ?? $bookingData['nominal_blokir_angsuran'] ?? 0 }}">
                <input type="hidden" name="keterangan_blokir_angsuran" id="keterangan_blokir_angsuran" value="{{ $sppr?->keterangan_blokir_angsuran ?? $bookingData['keterangan_blokir_angsuran'] ?? '' }}">
                <input type="hidden" name="nominal_biaya_materai" id="nominal_biaya_materai" class="rupiah" value="{{ $sppr?->nominal_biaya_materai ?? $bookingData['nominal_biaya_materai'] ?? 0 }}">
                <input type="hidden" name="keterangan_materai" id="keterangan_materai" value="{{ $sppr?->keterangan_materai ?? $bookingData['keterangan_materai'] ?? '' }}">
                <input type="hidden" name="nominal_biaya_buka_tabungan" id="nominal_biaya_buka_tabungan" class="rupiah" value="{{ $sppr?->nominal_biaya_buka_tabungan ?? $bookingData['nominal_biaya_buka_tabungan'] ?? 0 }}">
                <input type="hidden" name="keterangan_tabungan" id="keterangan_tabungan" value="{{ $sppr?->keterangan_tabungan ?? $bookingData['keterangan_tabungan'] ?? '' }}">
                <input type="hidden" name="peningkatan_mutu" id="peningkatan_mutu" class="rupiah" value="{{ $sppr?->peningkatan_mutu ?? $bookingData['peningkatan_mutu'] ?? 0 }}">
                <input type="hidden" name="keterangan_shm" id="keterangan_shm" value="{{ $sppr?->keterangan_shm ?? $bookingData['keterangan_shm'] ?? '' }}">
                <input type="hidden" name="id_marketing" id="id_marketing" value="{{ $sppr?->id_marketing ?? $bookingData['id_marketing'] ?? '' }}">
                <input type="hidden" name="penandatangan" id="penandatangan" value="{{ $sppr?->penandatangan ?? $bookingData['penandatangan'] ?? '' }}">
                <input type="hidden" name="keterangan" id="keterangan" value="{{ $sppr?->keterangan ?? $bookingData['keterangan'] ?? '' }}">
=======
                <hr>
                <h6 class="font-weight-bold mb-3">Data Pasangan</h6>
                @foreach (['nama_pasangan' => 'Nama Pasangan', 'nik_pasangan' => 'NIK Pasangan', 'no_hp_pasangan' => 'No. HP Pasangan', 'pekerjaan_pasangan' => 'Pekerjaan Pasangan'] as $field => $label)
                    <div class="form-group row">
                        <label for="{{ $field }}" class="col-sm-3 col-form-label">{{ $label }}</label>
                        <div class="col-sm-8">
                            <input type="text" name="{{ $field }}" id="{{ $field }}" class="form-control" value="{{ $spr?->$field ?? ($bookingData[$field] ?? '') }}">
                        </div>
                    </div>
                @endforeach
                <hr>
                <h6 class="font-weight-bold mb-3">Rincian Pekerjaan &amp; Penghasilan Pemohon</h6>
                <div class="form-group row">
                    <label for="lama_bekerja" class="col-sm-3 col-form-label">Lama Bekerja (Tahun)</label>
                    <div class="col-sm-8"><input type="number" min="0" max="60" name="lama_bekerja" id="lama_bekerja" class="form-control" value="{{ $spr?->lama_bekerja ?? '' }}"></div>
                </div>
                <div class="form-group row">
                    <label for="instansi" class="col-sm-3 col-form-label">Instansi / Perusahaan / Usaha</label>
                    <div class="col-sm-8"><input type="text" name="instansi" id="instansi" class="form-control" value="{{ $spr?->instansi ?? '' }}"></div>
                </div>
                <div class="form-group row">
                    <label for="alamat_tempat_kerja" class="col-sm-3 col-form-label">Alamat Tempat Kerja</label>
                    <div class="col-sm-8"><input type="text" name="alamat_tempat_kerja" id="alamat_tempat_kerja" class="form-control" value="{{ $spr?->alamat_tempat_kerja ?? '' }}"></div>
                </div>
                @foreach (['penghasilan_pokok' => 'Penghasilan Pokok', 'penghasilan_lain' => 'Penghasilan Lain', 'cicilan_berjalan' => 'Cicilan Berjalan'] as $field => $label)
                    <div class="form-group row">
                        <label for="{{ $field }}" class="col-sm-3 col-form-label">{{ $label }}</label>
                        <div class="col-sm-8">
                            <div class="input-group">
                                <div class="input-group-prepend"><span class="input-group-text">Rp</span></div>
                                <input type="text" inputmode="numeric" name="{{ $field }}" id="{{ $field }}" class="form-control rupiah" value="{{ isset($spr?->$field) && $spr?->$field !== null && $spr?->$field !== '' ? number_format((int) $spr->$field, 0, ',', '.') : '' }}">
                            </div>
                        </div>
                    </div>
                @endforeach
                <div class="form-group row">
                    <label for="sisa_cicilan" class="col-sm-3 col-form-label">Sisa Cicilan (Bulan)</label>
                    <div class="col-sm-8"><input type="number" min="0" max="600" name="sisa_cicilan" id="sisa_cicilan" class="form-control" value="{{ $spr?->sisa_cicilan ?? '' }}"></div>
                </div>
                <div class="form-group row">
                    <label for="riwayat_menunggak" class="col-sm-3 col-form-label">Riwayat Menunggak</label>
                    <div class="col-sm-8">
                        <select name="riwayat_menunggak" id="riwayat_menunggak" class="form-control">
                            <option value=""></option>
                            <option value="Tidak" {{ (($spr?->riwayat_menunggak ?? '') === 'Tidak') ? 'selected' : '' }}>Tidak</option>
                            <option value="Ya" {{ (($spr?->riwayat_menunggak ?? '') === 'Ya') ? 'selected' : '' }}>Ya</option>
                        </select>
                    </div>
                </div>
                <hr>
                <h6 class="font-weight-bold mb-3">Rincian Pekerjaan &amp; Penghasilan Pasangan</h6>
                <div class="form-group row">
                    <label for="lama_bekerja_pasangan" class="col-sm-3 col-form-label">Lama Bekerja (Tahun)</label>
                    <div class="col-sm-8"><input type="number" min="0" max="60" name="lama_bekerja_pasangan" id="lama_bekerja_pasangan" class="form-control" value="{{ $spr?->lama_bekerja_pasangan ?? '' }}"></div>
                </div>
                <div class="form-group row">
                    <label for="instansi_pasangan" class="col-sm-3 col-form-label">Instansi / Perusahaan / Usaha</label>
                    <div class="col-sm-8"><input type="text" name="instansi_pasangan" id="instansi_pasangan" class="form-control" value="{{ $spr?->instansi_pasangan ?? '' }}"></div>
                </div>
                <div class="form-group row">
                    <label for="alamat_tempat_kerja_pasangan" class="col-sm-3 col-form-label">Alamat Tempat Kerja</label>
                    <div class="col-sm-8"><input type="text" name="alamat_tempat_kerja_pasangan" id="alamat_tempat_kerja_pasangan" class="form-control" value="{{ $spr?->alamat_tempat_kerja_pasangan ?? '' }}"></div>
                </div>
                @foreach (['penghasilan_pokok_pasangan' => 'Penghasilan Pokok Pasangan', 'penghasilan_lain_pasangan' => 'Penghasilan Lain Pasangan', 'cicilan_berjalan_pasangan' => 'Cicilan Berjalan Pasangan'] as $field => $label)
                    <div class="form-group row">
                        <label for="{{ $field }}" class="col-sm-3 col-form-label">{{ $label }}</label>
                        <div class="col-sm-8">
                            <div class="input-group">
                                <div class="input-group-prepend"><span class="input-group-text">Rp</span></div>
                                <input type="text" inputmode="numeric" name="{{ $field }}" id="{{ $field }}" class="form-control rupiah" value="{{ isset($spr?->$field) && $spr?->$field !== null && $spr?->$field !== '' ? number_format((int) $spr->$field, 0, ',', '.') : '' }}">
                            </div>
                        </div>
                    </div>
                @endforeach
                <div class="form-group row">
                    <label for="sisa_cicilan_pasangan" class="col-sm-3 col-form-label">Sisa Cicilan Pasangan (Bulan)</label>
                    <div class="col-sm-8"><input type="number" min="0" max="600" name="sisa_cicilan_pasangan" id="sisa_cicilan_pasangan" class="form-control" value="{{ $spr?->sisa_cicilan_pasangan ?? '' }}"></div>
                </div>
                <div class="form-group row">
                    <label for="riwayat_menunggak_pasangan" class="col-sm-3 col-form-label">Riwayat Menunggak Pasangan</label>
                    <div class="col-sm-8">
                        <select name="riwayat_menunggak_pasangan" id="riwayat_menunggak_pasangan" class="form-control">
                            <option value=""></option>
                            <option value="Tidak" {{ (($spr?->riwayat_menunggak_pasangan ?? '') === 'Tidak') ? 'selected' : '' }}>Tidak</option>
                            <option value="Ya" {{ (($spr?->riwayat_menunggak_pasangan ?? '') === 'Ya') ? 'selected' : '' }}>Ya</option>
                        </select>
                    </div>
                </div>
                <div class="form-group row">
                    <label for="sumber_info" class="col-sm-3 col-form-label">Mendapat Informasi Perumahan Dari</label>
                    <div class="col-sm-8">
                        <select name="sumber_info" id="sumber_info" class="form-control">
                            <option value=""></option>
                            @foreach (['Media Sosial', 'Teman / Keluarga', 'Brosur', 'Internet', 'Lainnya'] as $opt)
                                <option value="{{ $opt }}" {{ (($spr?->sumber_info ?? '') === $opt) ? 'selected' : '' }}>{{ $opt }}</option>
                            @endforeach
                        </select>
                    </div>
                </div>
                <input type="hidden" name="nik" id="nik" value="{{ $spr?->nik ?? $bookingData['nik'] ?? '' }}">
                <input type="hidden" name="luas_bangunan" id="luas_bangunan" value="{{ $spr?->luas_bangunan ?? $bookingData['luas_bangunan'] ?? 0 }}">
                <input type="hidden" name="luas_tanah" id="luas_tanah" value="{{ $spr?->luas_tanah ?? $bookingData['luas_tanah'] ?? 0 }}">
                <input type="hidden" name="pekerjaan" id="pekerjaan" value="{{ $spr?->pekerjaan ?? $bookingData['pekerjaan'] ?? '' }}">
                <input type="hidden" name="biaya_surat_surat" id="biaya_surat_surat" class="rupiah" value="{{ $spr?->biaya_surat_surat ?? $bookingData['biaya_surat_surat'] ?? 0 }}">
                <input type="hidden" name="biaya_kelebihan_tanah" id="biaya_kelebihan_tanah" class="rupiah" value="{{ $spr?->biaya_kelebihan_tanah ?? $bookingData['biaya_kelebihan_tanah'] ?? 0 }}">
                <input type="hidden" name="biaya_sudut" id="biaya_sudut" class="rupiah" value="{{ $spr?->biaya_sudut ?? $bookingData['biaya_sudut'] ?? 0 }}">
                <input type="hidden" name="biaya_lain_lain" id="biaya_lain_lain" class="rupiah" value="{{ $spr?->biaya_lain_lain ?? $bookingData['biaya_lain_lain'] ?? 0 }}">
                <input type="hidden" name="cicilan_per_bulan" id="cicilan_per_bulan" class="rupiah" value="{{ $spr?->cicilan_per_bulan ?? $bookingData['cicilan_per_bulan'] ?? 0 }}">
                <input type="hidden" name="jumlah_booking_fee" id="jumlah_booking_fee" class="rupiah" value="{{ $spr?->jumlah_booking_fee ?? $bookingData['jumlah_booking_fee'] ?? 0 }}">
                <input type="hidden" name="keterangan_booking" id="keterangan_booking" value="{{ $spr?->keterangan_booking ?? $bookingData['keterangan_booking'] ?? '' }}">
                <input type="hidden" name="nominal_dp" id="nominal_dp" class="rupiah" value="{{ $spr?->nominal_dp ?? $bookingData['nominal_dp'] ?? 0 }}">
                <input type="hidden" name="keterangan_dp" id="keterangan_dp" value="{{ $spr?->keterangan_dp ?? $bookingData['keterangan_dp'] ?? '' }}">
                <input type="hidden" name="nominal_biaya_posisi_unit" id="nominal_biaya_posisi_unit" class="rupiah" value="{{ $spr?->nominal_biaya_posisi_unit ?? $bookingData['nominal_biaya_posisi_unit'] ?? 0 }}">
                <input type="hidden" name="keterangan_posisi_unit" id="keterangan_posisi_unit" value="{{ $spr?->keterangan_posisi_unit ?? $bookingData['keterangan_posisi_unit'] ?? '' }}">
                <input type="hidden" name="nominal_biaya_kpr" id="nominal_biaya_kpr" class="rupiah" value="{{ $spr?->nominal_biaya_kpr ?? $bookingData['nominal_biaya_kpr'] ?? 0 }}">
                <input type="hidden" name="keterangan_kpr" id="keterangan_kpr" value="{{ $spr?->keterangan_kpr ?? $bookingData['keterangan_kpr'] ?? '' }}">
                <input type="hidden" name="nominal_blokir_angsuran" id="nominal_blokir_angsuran" class="rupiah" value="{{ $spr?->nominal_blokir_angsuran ?? $bookingData['nominal_blokir_angsuran'] ?? 0 }}">
                <input type="hidden" name="keterangan_blokir_angsuran" id="keterangan_blokir_angsuran" value="{{ $spr?->keterangan_blokir_angsuran ?? $bookingData['keterangan_blokir_angsuran'] ?? '' }}">
                <input type="hidden" name="nominal_biaya_materai" id="nominal_biaya_materai" class="rupiah" value="{{ $spr?->nominal_biaya_materai ?? $bookingData['nominal_biaya_materai'] ?? 0 }}">
                <input type="hidden" name="keterangan_materai" id="keterangan_materai" value="{{ $spr?->keterangan_materai ?? $bookingData['keterangan_materai'] ?? '' }}">
                <input type="hidden" name="nominal_biaya_buka_tabungan" id="nominal_biaya_buka_tabungan" class="rupiah" value="{{ $spr?->nominal_biaya_buka_tabungan ?? $bookingData['nominal_biaya_buka_tabungan'] ?? 0 }}">
                <input type="hidden" name="keterangan_tabungan" id="keterangan_tabungan" value="{{ $spr?->keterangan_tabungan ?? $bookingData['keterangan_tabungan'] ?? '' }}">
                <input type="hidden" name="peningkatan_mutu" id="peningkatan_mutu" class="rupiah" value="{{ $spr?->peningkatan_mutu ?? $bookingData['peningkatan_mutu'] ?? 0 }}">
                <input type="hidden" name="keterangan_shm" id="keterangan_shm" value="{{ $spr?->keterangan_shm ?? $bookingData['keterangan_shm'] ?? '' }}">
                <input type="hidden" name="id_marketing" id="id_marketing" value="{{ $spr?->id_marketing ?? $bookingData['id_marketing'] ?? '' }}">
                <input type="hidden" name="penandatangan" id="penandatangan" value="{{ $spr?->penandatangan ?? $bookingData['penandatangan'] ?? '' }}">
                <input type="hidden" name="keterangan" id="keterangan" value="{{ $spr?->keterangan ?? $bookingData['keterangan'] ?? '' }}">
>>>>>>> 63302ca2f03dc664f5ac888266b7fe9577bc099a:resources/views/admin/transaksi/spr/form.blade.php

                        </div>
                        <div class="card-footer d-flex justify-content-end">
                            <a href="{{ route('spr.index') }}" class="btn btn-secondary mr-2">Batal</a>
                            <button type="submit" class="btn btn-primary ms-1" id="submitBtn">
                                <span class="spinner-border spinner-border-sm mx-1 d-none" role="status"
                                    aria-hidden="true"></span>
                                <span class="button-text">Simpan</span>
                            </button>
                        </div>
                    </form>
    </div>
</main>
@endsection
@push('css')
<style>
    .spr-price-highlight { background: #e8f2ff; border: 1px solid #82b2f1; color: #174c8e; }
    .spr-price-highlight .input-group-text { background: #d6e8ff; border-color: #82b2f1; color: #174c8e; }
    .spr-price-highlight .form-control { border-color: #82b2f1; color: #174c8e; }
</style>
@endpush
@push('scripts')
<script>
    var audio = new Audio('{{ asset('audio/notification.ogg') }}');
    let paymentComponentIndex = 0;

    function addPaymentComponent(component = {}) {
        const template = document.getElementById('payment-component-template').innerHTML;
        const wrapper = document.createElement('div');
        wrapper.innerHTML = template.replaceAll('__INDEX__', paymentComponentIndex++);
        const row = wrapper.firstElementChild;
        row.querySelector('.payment-component-name').value = component.nama || '';
        row.querySelector('.payment-component-nominal').value = component.nominal ? formatNumber(component.nominal) : '';
        document.getElementById('extra-payment-components').appendChild(row);
        updatePaymentSummary();
    }

    function paymentDifference() {
        const fixedTotal = ['uang_muka_user', 'sb_um', 'asumsi_plafon_kpr']
            .reduce((total, field) => total + unformatNumber($('#' + field).val()), 0);
        let extraTotal = 0;
        $('.payment-component-nominal').each(function () {
            extraTotal += unformatNumber(this.value);
        });
        const total = fixedTotal + extraTotal;
        const difference = unformatNumber($('#harga_jual').val()) - total;
        $('#payment-component-total').text('Rp ' + formatNumber(total));
        const $balance = $('#payment-component-balance');
        $balance.toggleClass('text-success', difference === 0).toggleClass('text-danger', difference !== 0);
        $balance.text(difference === 0 ? 'Sesuai dengan Harga Jual' :
            (difference > 0 ? 'Kurang Rp ' : 'Lebih Rp ') + formatNumber(Math.abs(difference)));
        return difference;
    }

    function updatePaymentSummary() {
        paymentDifference();
    }

    $(function () {
        $('.select-customer').select2({ theme: 'bootstrap4', width: '100%', placeholder: 'Pilih data' });
<<<<<<< HEAD:resources/views/admin/transaksi/sppr/form.blade.php
        const isEditing = @json((bool) $sppr);
        const initialData = @json($sppr ?? $bookingData ?? null);
        (initialData?.komponen_pembayaran || []).forEach(addPaymentComponent);
=======
        const isEditing = @json((bool) $spr);
        const initialData = @json($spr ?? $bookingData ?? null);
>>>>>>> 63302ca2f03dc664f5ac888266b7fe9577bc099a:resources/views/admin/transaksi/spr/form.blade.php
        if (initialData) {
            Object.entries(initialData).forEach(function ([key, value]) {
                const input = document.getElementById(key);
                if (input && value !== null) {
                    input.value = input.classList.contains('rupiah') ? formatNumber(value) : value;
                }
            });
            if (isEditing) {
                $('#primary_id').val(initialData.id);
                $('#id_customer').val(initialData.id_customer).trigger('change.select2').prop('disabled', true);
            } else {
                $('#no_spr').val(@json($nextNoSpr));
                hitungTotal();
            }
            $('#id_lokasi').val(initialData.id_lokasi || '').trigger('change');
            $('#uang_muka_user').val(formatNumber(initialData.uang_muka_user ?? initialData.nominal_dp ?? 0));
            $('#id_marketing').trigger('change.select2');
            updatePaymentSummary();
        } else {
<<<<<<< HEAD:resources/views/admin/transaksi/sppr/form.blade.php
            $('#no_sppr').val(@json($nextNoSppr));
            hitungTotal();
=======
            $('#no_spr').val(@json($nextNoSpr));
>>>>>>> 63302ca2f03dc664f5ac888266b7fe9577bc099a:resources/views/admin/transaksi/spr/form.blade.php
        }
    });
        $(document).on('click', '#add-payment-component', function () {
            addPaymentComponent();
            $('.payment-component-name').last().trigger('focus');
        });

        $(document).on('click', '.remove-payment-component', function () {
            $(this).closest('.payment-component-row').remove();
            updatePaymentSummary();
        });

        $(document).on('change', '#id_customer', function() {
            let id = $(this).val();
            $('#extra-payment-components').empty();
            if (!id) {
                $('#nama, #alamat, #nik, #no_telp, #luas_bangunan, #luas_tanah, #blok, #no, #harga_jual, #biaya_surat_surat, #peningkatan_mutu').val('');
                $('#total_yang_harus_dibayar, #cicilan_per_bulan, #asumsi_plafon_kpr, #biaya_kelebihan_tanah, #biaya_sudut, #biaya_lain_lain').val('');
                $('#agama, #pekerjaan, #type_luas_tanah, #id_rumah, #uang_muka_user, #sb_um').val('');
                $('#harga_jual, #uang_muka_user, #sb_um, #asumsi_plafon_kpr').each(function () {
                    this.value = this.defaultValue;
                });
                $('#id_lokasi').val('').trigger('change');
                $('#id_marketing').val('').trigger('change');
                hitungTotal();
                return;
            }

            const url = '{{ route('spr.get-customer-detail', ':id') }}'.replace(':id', id);
            $.get(url, function(res) {
                if (res.status === 'success') {
                    let d = res.data;
                    $('#nama').val(d.nama_lengkap || '');
                    $('#alamat').val(d.alamat || '');
                    $('#nik').val(d.nik || '');
                    $('#no_telp').val(d.no_telp || '');
                    $('#luas_bangunan').val(d.luas_bangunan || 0);
                    $('#luas_tanah').val(d.luas_tanah || 0);
                    $('#blok').val(d.blok || '');
                    $('#no').val(d.no || '');
                    $('#harga_jual').val(formatNumber(d.harga_jual) || '');
                    $('#biaya_surat_surat').val(formatNumber(d.biaya_surat_surat) || '');
                    $('#peningkatan_mutu').val(formatNumber(d.peningkatan_mutu) || '');
                    $('#jumlah_booking_fee').val(formatNumber(d.jumlah_booking_fee) || '');
                    $('#pekerjaan').val(d.pekerjaan || '');
                    $('#agama').val(d.agama || '');
                    $('#id_lokasi').val(d.id_lokasi || '').trigger('change');
                    $('#type_luas_tanah').val(d.type_luas_tanah || '');
                    $('#id_rumah').val(d.id_rumah || '');
                    $('#sb_um').val(formatNumber(d.sb_um || 0));
                    if (!$('#primary_id').val()) {
                        if (d.id_marketing) {
                            $('#id_marketing').val(d.id_marketing).trigger('change');
                        } else {
                            $('#id_marketing').val('').trigger('change');
                        }
                    }
                    hitungTotal();
                }
            });
        });

        $(document).on('input', '.rupiah', function() {
            let value = $(this).val().replace(/\D/g, '');
            $(this).val(value ? formatRupiah(value) : '');
            hitungTotal();
        });

        function hitungTotal() {
            let hargaJual = unformatNumber($('#harga_jual').val());
            let asumsiPlafon = unformatNumber($('#asumsi_plafon_kpr').val());
            let peningkatanMutu = unformatNumber($('#peningkatan_mutu').val());
            let total = hargaJual - (asumsiPlafon + peningkatanMutu);
            $('#total_yang_harus_dibayar').val(formatNumber(total));
            updatePaymentSummary();
        }

        function formatRupiah(angka) {
            let number_string = angka.replace(/\D/g, ''),
                split = number_string.split(''),
                sisa = split.length % 3,
                rupiah = split.slice(0, sisa).join(''),
                ribuan = split.slice(sisa).join('').match(/\d{3}/g);

            if (ribuan) {
                let separator = sisa ? '.' : '';
                rupiah += separator + ribuan.join('.');
            }
            return rupiah;
        }

        function formatNumber(num) {
            if (!num && num !== 0) return '';
            return num.toString().replace(/\B(?=(\d{3})+(?!\d))/g, '.');
        }

        function unformatNumber(str) {
            if (!str) return 0;
            return parseInt(str.replace(/\./g, '')) || 0;
        }

        $('#formData').on('submit', function(e) {
            e.preventDefault();

            if (paymentDifference() !== 0) {
                toastr.error('Total komponen pembayaran harus sama dengan Harga Jual.');
                return;
            }

            let submitBtn = $('#submitBtn');
            let spinner = submitBtn.find('.spinner-border');
            let btnText = submitBtn.find('.button-text');

            spinner.removeClass('d-none');
            btnText.text('Menyimpan...');
            submitBtn.prop('disabled', true);

            let id = $('#primary_id').val();
            let url = id ? '{{ route('spr.update', ['spr' => ':id']) }}'.replace(':id', id) :
                '{{ route('spr.store') }}';
            let method = id ? 'PUT' : 'POST';

            $('.is-invalid').removeClass('is-invalid');
            $('.invalid-feedback').remove();

            let formData = new FormData(this);

            if (id) {
                formData.set('id_customer', $('#id_customer').val());
            }

            let rupiahFields = ['harga_jual', 'asumsi_plafon_kpr', 'biaya_surat_surat', 'peningkatan_mutu',
                'biaya_kelebihan_tanah', 'biaya_sudut', 'biaya_lain_lain', 'total_yang_harus_dibayar',
                'jumlah_booking_fee', 'cicilan_per_bulan', 'nominal_dp', 'nominal_biaya_posisi_unit',
                'nominal_biaya_kpr', 'nominal_blokir_angsuran', 'nominal_biaya_materai', 'nominal_biaya_buka_tabungan'
                , 'uang_muka_user', 'sb_um'
            ];
            rupiahFields.forEach(function(field) {
                let val = $('#' + field).val();
                formData.set(field, unformatNumber(val));
            });
            $('.payment-component-nominal').each(function () {
                formData.set(this.name, unformatNumber(this.value));
            });

            formData.append('_method', method);

            $.ajax({
                url: url,
                method: 'POST',
                data: formData,
                contentType: false,
                processData: false,
                success: function(response) {
                    window.location.href = '{{ route('spr.index') }}';
                },
                error: function(xhr) {
                    spinner.addClass('d-none');
                    btnText.text('Simpan');
                    submitBtn.prop('disabled', false);
                    if (xhr.status !== 422) { toastr.error('Gagal menyimpan data. Silakan coba lagi.'); }
                    if (xhr.status === 422) {
                        audio.play();
                        toastr.error(Object.values(xhr.responseJSON.errors).flat().join(" "), "GAGAL!", {
                            progressBar: true,
                            timeOut: 3500,
                            positionClass: "toast-bottom-right",
                        });

                        let errors = xhr.responseJSON.errors;
                        $.each(errors, function(key, val) {
                            let input = $('#' + key);
                            input.addClass('is-invalid');
                            input.parent().find('.invalid-feedback').remove();
                            input.parent().append(
                                '<span class="invalid-feedback" role="alert"><strong>' +
                                val[0] + '</strong></span>'
                            );
                        });

                        spinner.addClass('d-none');
                        btnText.text('Simpan');
                        submitBtn.prop('disabled', false);
                    }
                }
            });
        });


</script>
@endpush

<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SPR extends Model
{
    protected $table = 'spr';
    protected $primaryKey = 'id';

    protected $fillable = [
        'id_booking',
        'id_customer',
        'no_spr',
        'nama',
        'alamat',
        'nik',
        'no_telp',
        'luas_bangunan',
        'luas_tanah',
        'blok',
        'no',
        'harga_jual',
        'komponen_pembayaran',
        'asumsi_plafon_kpr',
        'biaya_surat_surat',
        'peningkatan_mutu',
        'biaya_kelebihan_tanah',
        'biaya_sudut',
        'biaya_lain_lain',
        'total_yang_harus_dibayar',
        'jumlah_booking_fee',
        'cicilan_per_bulan',
        'id_marketing',
        'penandatangan',
        'keterangan',
        'agama',
        'pekerjaan',
        'promo',
        'perubahan_posisi',
        'keterangan_booking',
        'nominal_dp',
        'keterangan_dp',
        'nominal_biaya_posisi_unit',
        'keterangan_posisi_unit',
        'nominal_biaya_kpr',
        'keterangan_kpr',
        'nominal_blokir_angsuran',
        'keterangan_blokir_angsuran',
        'nominal_biaya_materai',
        'keterangan_materai',
        'nominal_biaya_buka_tabungan',
        'keterangan_tabungan',
        'keterangan_shm',
        'type_luas_tanah',
        'id_lokasi',
        'tahun_pembangunan',
        'id_rumah',
        'uang_muka_user',
        'sb_um',
        'nama_pasangan',
        'nik_pasangan',
        'no_hp_pasangan',
        'pekerjaan_pasangan',
        'lama_bekerja',
        'instansi',
        'alamat_tempat_kerja',
        'penghasilan_pokok',
        'penghasilan_lain',
        'cicilan_berjalan',
        'sisa_cicilan',
        'riwayat_menunggak',
        'lama_bekerja_pasangan',
        'instansi_pasangan',
        'alamat_tempat_kerja_pasangan',
        'penghasilan_pokok_pasangan',
        'penghasilan_lain_pasangan',
        'cicilan_berjalan_pasangan',
        'sisa_cicilan_pasangan',
        'riwayat_menunggak_pasangan',
        'sumber_info',
    ];

    protected $casts = [
        'komponen_pembayaran' => 'array',
        'uang_muka_user' => 'integer',
        'sb_um' => 'integer',
        'luas_bangunan' => 'integer',
        'luas_tanah' => 'integer',
        'harga_jual' => 'integer',
        'asumsi_plafon_kpr' => 'integer',
        'biaya_surat_surat' => 'integer',
        'peningkatan_mutu' => 'integer',
        'biaya_kelebihan_tanah' => 'integer',
        'biaya_sudut' => 'integer',
        'biaya_lain_lain' => 'integer',
        'total_yang_harus_dibayar' => 'integer',
        'jumlah_booking_fee' => 'integer',
        'cicilan_per_bulan' => 'integer',
        'id_marketing' => 'integer',
        'nominal_dp' => 'integer',
        'nominal_biaya_posisi_unit' => 'integer',
        'nominal_biaya_kpr' => 'integer',
        'nominal_blokir_angsuran' => 'integer',
        'nominal_biaya_materai' => 'integer',
        'nominal_biaya_buka_tabungan' => 'integer',
        'lama_bekerja' => 'integer',
        'penghasilan_pokok' => 'integer',
        'penghasilan_lain' => 'integer',
        'cicilan_berjalan' => 'integer',
        'sisa_cicilan' => 'integer',
        'lama_bekerja_pasangan' => 'integer',
        'penghasilan_pokok_pasangan' => 'integer',
        'penghasilan_lain_pasangan' => 'integer',
        'cicilan_berjalan_pasangan' => 'integer',
        'sisa_cicilan_pasangan' => 'integer',
    ];

    public function customer()
    {
        return $this->belongsTo(Customer::class, 'id_customer');
    }

    public function marketing()
    {
        return $this->belongsTo(MarketingOffline::class, 'id_marketing');
    }

    public function booking()
    {
        return $this->belongsTo(PengajuanHold::class, 'id_booking');
    }

    public function pemberkasan()
    {
        return $this->hasOne(PersyaratanLegal::class, 'id_customer', 'id_customer');
    }
}

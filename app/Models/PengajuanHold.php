<?php
namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class PengajuanHold extends Model
{
    use HasFactory;

    protected $table = 'pengajuan_hold';

    protected $fillable = [
        'is_archived',
        'no_registrasi',
        'tgl_booking',
        'nama_lengkap',
        'nik',
        'no_telp',
        'email',
        'alamat_ktp',
        'alamat_domisili',
        'jenis_kelamin',
        'tempat_lahir',
        'tgl_lahir',
        'npwp',
        'pekerjaan',
        'status_pernikahan',
        'nama_p',
        'nik_p',
        'no_hp_p',
        'pekerjaan_p',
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
        'no_bpjs_kes',
        'nama_saudara',
        'no_telp_saudara',
        'kontak_darurat_1',
        'nama_pemilik_kontak_darurat_1',
        'keterangan_kontak_darurat_1',
        'kontak_darurat_2',
        'nama_pemilik_kontak_darurat_2',
        'keterangan_kontak_darurat_2',
        'kontak_darurat_3',
        'nama_pemilik_kontak_darurat_3',
        'keterangan_kontak_darurat_3',
        'kontak_darurat_4',
        'nama_pemilik_kontak_darurat_4',
        'keterangan_kontak_darurat_4',
        'kontak_darurat_5',
        'nama_pemilik_kontak_darurat_5',
        'keterangan_kontak_darurat_5',

        'foto_ktp',
        'foto_npwp',
        'foto_kk',
        'foto_bpjs',
        'foto_pemohon',
        'foto_ktp_p',
        'booking_fee',
        'id_bank',
        'id_metode_bayar',
        'file_bukti',
        'file_spr',
        'berkas_booking',
        'id_marketing',
        'id_lokasi',
        'id_kavling',
        'total_harga',
        'jenis_perumahan',
        'jenis_pembelian',
        'pembayaran_cash',
        'an_surat_cash',
        'dp_cash_b',
        'termin_x_cash_b',
        'dp_kpr',
        'lama_cicilan_kpr',
        'cicilan_kpr',
        'tgl_tempo_cicilan_1',
        'an_surat_kpr',
        'stt_reg',
    ];

    protected $casts = [
        'berkas_booking' => 'array',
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

    public $timestamps = false;

    public function getRincianBiayaAttribute()
    {
        return $this->kavling->rincian_biaya ?? [];
    }

    public function marketing()
    {
        return $this->belongsTo(MarketingOffline::class, 'id_marketing');
    }

    public function lokasi()
    {
        return $this->belongsTo(LokasiKavling::class, 'id_lokasi');
    }

    public function kavling()
    {
        return $this->belongsTo(KavlingPeta::class, 'id_kavling');
    }
}

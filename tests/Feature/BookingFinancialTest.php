<?php

namespace Tests\Feature;

use App\Models\PengajuanHold;
use App\Models\SPR;
use App\Models\User;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Tests\TestCase;

class BookingFinancialTest extends TestCase
{
    protected function setUp(): void
    {
        parent::setUp();
        foreach ([
            'customer' => ['nama_lengkap', 'nik', 'id_status_progres', 'nama_p', 'nik_p', 'id_kavling', 'stt_arsip'],
            'progres_list_penjualan' => ['stage_key', 'status_progres'],
            'jenis_berkas' => ['nama', 'aktif', 'urutan'],
            'marketing_offline' => ['nama_marketing'],
            'lokasi_kavling' => ['nama_kavling', 'nama_singkat'],
            'kavling_peta' => ['id_lokasi', 'id_perusahaan', 'kode_kavling', 'blok', 'tipe_bangunan', 'luas_bangunan', 'luas_tanah', 'hrg_jual', 'rincian_biaya'],
            'konfigurasi' => [],
            'konfigurasi_media' => ['jenis_data', 'stt_aktif', 'nama_file'],
            'menu' => ['route_name', 'id_parent', 'urutan', 'kategori'],
            'hak_akses' => ['id_user', 'id_menu', 'lihat', 'tambah', 'edit', 'hapus'],
            'log_aktivitas_pengguna' => ['id_user', 'user_name', 'aktivitas'],
            'persyaratan_legal' => ['id_customer', 'tanggal_penyerahan', 'petugas_penerima', 'status_jenis_berkas', 'file_jenis_berkas'],
            'bast' => ['id_customer', 'tanggal_bast'],
        ] as $name => $fields) {
            Schema::create($name, function (Blueprint $table) use ($fields) {
                $table->id();
                foreach ($fields as $field) {
                    $table->string($field)->nullable();
                }
            });
        }
        // Tabel booking mengikuti migration baru (kolom finansial nullable).
        Schema::create('pengajuan_hold', function (Blueprint $table) {
            $table->id();
            foreach ([
                'no_registrasi', 'tgl_booking', 'nama_lengkap', 'nik', 'no_telp', 'email',
                'alamat_ktp', 'alamat_domisili', 'jenis_kelamin', 'tempat_lahir', 'tgl_lahir',
                'npwp', 'pekerjaan', 'status_pernikahan', 'nama_p', 'nik_p', 'no_hp_p', 'pekerjaan_p',
                'nama_saudara', 'no_telp_saudara', 'no_bpjs_kes', 'kontak_darurat_1',
                'nama_pemilik_kontak_darurat_1', 'keterangan_kontak_darurat_1', 'kontak_darurat_2',
                'nama_pemilik_kontak_darurat_2', 'keterangan_kontak_darurat_2', 'kontak_darurat_3',
                'nama_pemilik_kontak_darurat_3', 'keterangan_kontak_darurat_3', 'kontak_darurat_4',
                'nama_pemilik_kontak_darurat_4', 'keterangan_kontak_darurat_4', 'kontak_darurat_5',
                'nama_pemilik_kontak_darurat_5', 'keterangan_kontak_darurat_5',
                'foto_ktp', 'foto_npwp', 'foto_kk', 'foto_bpjs', 'foto_pemohon', 'foto_ktp_p',
                'file_bukti', 'file_spr', 'berkas_booking',
                'lama_bekerja', 'instansi', 'alamat_tempat_kerja', 'penghasilan_pokok',
                'penghasilan_lain', 'cicilan_berjalan', 'sisa_cicilan', 'riwayat_menunggak',
                'lama_bekerja_pasangan', 'instansi_pasangan', 'alamat_tempat_kerja_pasangan',
                'penghasilan_pokok_pasangan', 'penghasilan_lain_pasangan', 'cicilan_berjalan_pasangan',
                'sisa_cicilan_pasangan', 'riwayat_menunggak_pasangan', 'sumber_info',
                'jenis_perumahan', 'jenis_pembelian', 'an_surat_cash', 'an_surat_kpr',
            ] as $field) {
                $table->string($field)->nullable();
            }
            $table->integer('booking_fee')->nullable();
            $table->integer('total_harga')->nullable();
            $table->integer('id_marketing')->default(0);
            $table->integer('id_lokasi')->nullable();
            $table->integer('id_kavling')->nullable();
            $table->integer('dp_kpr')->nullable();
            $table->integer('lama_cicilan_kpr')->nullable();
            $table->integer('cicilan_kpr')->nullable();
            $table->date('tgl_tempo_cicilan_1')->nullable();
            $table->integer('stt_reg')->default(1);
            $table->boolean('is_archived')->default(false);
            $table->timestamps();
        });
        Schema::create('berkas_booking', function (Blueprint $table) {
            $table->id();
            $table->string('nama')->nullable();
            $table->string('aktif')->nullable();
            $table->integer('urutan')->nullable();
            $table->timestamps();
        });
        Schema::create('spr', function (Blueprint $table) {
            $table->id();
            foreach ((new SPR)->getFillable() as $field) {
                $table->text($field)->nullable();
            }
            $table->timestamps();
        });

        DB::table('lokasi_kavling')->insert(['id' => 1, 'nama_kavling' => 'Green Anugerah Regency 3', 'nama_singkat' => 'GAR3']);
        // harga dari rincian_biaya JSON seperti data asli (sum > 0)
        DB::table('kavling_peta')->insert([
            'id' => 1, 'id_lokasi' => 1, 'kode_kavling' => 'A1-05', 'blok' => 'A1',
            'tipe_bangunan' => '36', 'luas_bangunan' => 36, 'luas_tanah' => 91,
            'rincian_biaya' => json_encode([['nama' => 'Harga Rumah', 'nilai' => 182000000]]),
        ]);

        DB::table('menu')->insert(['id' => 1, 'route_name' => 'spr.index']);
        DB::table('hak_akses')->insert(['id_user' => 1, 'id_menu' => 1, 'lihat' => 1, 'tambah' => 1, 'edit' => 1, 'hapus' => 1]);
        $user = new User;
        $user->id = 1;
        $user->username = 'tester';
        $this->actingAs($user);
    }

    private function bookingPayload(array $overrides = []): array
    {
        return array_merge([
            'nama_lengkap' => 'Pelanggan Booking',
            'nik' => '3201010101800001',
            'tempat_lahir' => 'Berau',
            'tgl_lahir' => '1990-01-01',
            'jenis_kelamin' => 'Laki-laki',
            'no_telp' => '08123456789',
            'alamat_ktp' => 'Jl. Merdeka No. 1',
            'alamat_domisili' => 'Jl. Merdeka No. 1',
            'status_pernikahan' => 'Menikah',
            'nama_p' => 'Pasangan Booking',
            'nik_p' => '3201010202800002',
            'id_lokasi' => 1,
            'id_kavling' => 1,
            'total_harga' => 182000000,
            'id_marketing' => 0,
            'jenis_perumahan' => 'Subsidi',
            'jenis_pembelian' => 'KPR',
            'booking_fee' => 1000000,
            'lama_cicilan_kpr' => 240,
            'cicilan_kpr' => 1176891,
        ], $overrides);
    }

    public function test_booking_saves_financial_fields_from_frontend(): void
    {
        $r = $this->postJson(route('store.booking'), $this->bookingPayload([
            'lama_bekerja' => 5,
            'instansi' => 'PT Contoh',
            'alamat_tempat_kerja' => 'Jl. Merdeka',
            'penghasilan_pokok' => '5.000.000',
            'penghasilan_lain' => '1.000.000',
            'cicilan_berjalan' => '500.000',
            'sisa_cicilan' => 12,
            'riwayat_menunggak' => 'Tidak',
            'no_hp_p' => '08129876543',
            'pekerjaan_p' => 'Guru',
            'lama_bekerja_pasangan' => 3,
            'instansi_pasangan' => 'SDN 1',
            'alamat_tempat_kerja_pasangan' => 'Jl. Pendidikan',
            'penghasilan_pokok_pasangan' => '3.000.000',
            'penghasilan_lain_pasangan' => '500.000',
            'cicilan_berjalan_pasangan' => '0',
            'sisa_cicilan_pasangan' => 0,
            'riwayat_menunggak_pasangan' => 'Ya',
            'sumber_info' => 'Brosur',
        ]));
        $r->assertOk()->assertJsonPath('status', 'success');

        $this->assertDatabaseHas('pengajuan_hold', [
            'nama_lengkap' => 'Pelanggan Booking',
            'lama_bekerja' => 5,
            'instansi' => 'PT Contoh',
            'penghasilan_pokok' => 5000000,
            'penghasilan_lain' => 1000000,
            'cicilan_berjalan' => 500000,
            'sisa_cicilan' => 12,
            'riwayat_menunggak' => 'Tidak',
            'no_hp_p' => '08129876543',
            'pekerjaan_p' => 'Guru',
            'penghasilan_pokok_pasangan' => 3000000,
            'sisa_cicilan_pasangan' => 0,
            'riwayat_menunggak_pasangan' => 'Ya',
            'sumber_info' => 'Brosur',
        ]);
    }

    public function test_booking_without_financial_fields_still_succeeds(): void
    {
        $this->postJson(route('store.booking'), $this->bookingPayload())
            ->assertOk()->assertJsonPath('status', 'success');

        $this->assertDatabaseHas('pengajuan_hold', ['nama_lengkap' => 'Pelanggan Booking']);
        $this->assertNull(PengajuanHold::firstOrFail()->penghasilan_pokok);
    }

    public function test_spr_created_from_booking_inherits_financial_values(): void
    {
        $booking = PengajuanHold::create([
            'nama_lengkap' => 'Pelanggan Booking',
            'nik' => '3201010101800001',
            'no_telp' => '08123456789',
            'alamat_ktp' => 'Jl. Merdeka No. 1',
            'nama_p' => 'Pasangan Booking',
            'nik_p' => '3201010202800002',
            'no_hp_p' => '08129876543',
            'pekerjaan_p' => 'Guru',
            'lama_bekerja' => 5,
            'instansi' => 'PT Contoh',
            'alamat_tempat_kerja' => 'Jl. Merdeka',
            'penghasilan_pokok' => 5000000,
            'penghasilan_lain' => 1000000,
            'cicilan_berjalan' => 500000,
            'sisa_cicilan' => 12,
            'riwayat_menunggak' => 'Tidak',
            'lama_bekerja_pasangan' => 3,
            'instansi_pasangan' => 'SDN 1',
            'alamat_tempat_kerja_pasangan' => 'Jl. Pendidikan',
            'penghasilan_pokok_pasangan' => 3000000,
            'penghasilan_lain_pasangan' => 0,
            'cicilan_berjalan_pasangan' => 0,
            'sisa_cicilan_pasangan' => 0,
            'riwayat_menunggak_pasangan' => 'Ya',
            'sumber_info' => 'Brosur',
            'id_lokasi' => 1,
            'id_kavling' => 1,
            'total_harga' => 182000000,
            'booking_fee' => 1000000,
            'stt_reg' => 1,
        ]);

        // Form SPR dari booking ini menampilkan nilai read-only, bukan input.
        $this->get(route('spr.create', ['booking_id' => $booking->id]))->assertOk()
            ->assertViewHas('bookingData', fn ($d) => $d['penghasilan_pokok'] === 5000000
                && $d['no_hp_pasangan'] === '08129876543'
                && $d['sumber_info'] === 'Brosur')
            ->assertDontSee('name="penghasilan_pokok"', false)
            ->assertDontSee('name="lama_bekerja"', false)
            ->assertDontSee('name="sumber_info"', false);

        // Request SPR sengaja mengirim nilai palsu — harus diabaikan,
        // yang tersimpan adalah nilai booking.
        $r2 = $this->postJson(route('spr.store'), [
            'id_booking' => $booking->id,
            'nama' => 'Pelanggan Booking', 'alamat' => 'Jl. Merdeka No. 1', 'nik' => '3201010101800001',
            'no_telp' => '08123456789', 'luas_bangunan' => 36, 'luas_tanah' => 91,
            'blok' => 'A1', 'no' => '05', 'harga_jual' => 182000000, 'asumsi_plafon_kpr' => 150000000,
            'biaya_surat_surat' => 0, 'peningkatan_mutu' => 0, 'jumlah_booking_fee' => 1000000,
            'cicilan_per_bulan' => 2000000, 'id_lokasi' => 1,
            'penghasilan_pokok' => 999999999,
            'sumber_info' => 'Internet',
            // total komponen (uang_muka 0 + sb_um 0 + plafon 150.000.000 = 150jt)
            // harus sama harga jual 182jt -> tambah komponen 32jt
            'komponen_pembayaran' => [['nama' => 'Pembayaran Tambahan', 'nominal' => 32000000]],
        ]);
        $r2->assertOk()->assertJsonPath('status', 'success');

        $this->assertDatabaseHas('spr', [
            'id_booking' => $booking->id,
            'penghasilan_pokok' => 5000000,
            'penghasilan_lain' => 1000000,
            'cicilan_berjalan' => 500000,
            'sisa_cicilan' => 12,
            'riwayat_menunggak' => 'Tidak',
            'nama_pasangan' => 'Pasangan Booking',
            'no_hp_pasangan' => '08129876543',
            'pekerjaan_pasangan' => 'Guru',
            'penghasilan_pokok_pasangan' => 3000000,
            'riwayat_menunggak_pasangan' => 'Ya',
            'sumber_info' => 'Brosur',
        ]);
    }
}

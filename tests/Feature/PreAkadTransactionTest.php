<?php

namespace Tests\Feature;

use App\Models\User;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Tests\TestCase;

class PreAkadTransactionTest extends TestCase
{
    protected function setUp(): void
    {
        parent::setUp();

        foreach ([
            'customer' => ['nama_lengkap', 'id_status_progres', 'stt_arsip', 'id_kavling'],
            'detail_akad' => ['id_customer', 'status'],
            'kavling_peta' => ['kode_kavling'],
            'pengajuan_hold' => ['id_kavling', 'stt_reg'],
            'bank' => [], 'bank_kpr' => [], 'metode_bayar' => [],
            'konfigurasi' => [], 'konfigurasi_media' => ['jenis_data', 'stt_aktif', 'nama_file'],
            'menu' => ['route_name', 'id_parent', 'urutan', 'kategori'],
            'hak_akses' => ['id_user', 'id_menu', 'lihat', 'tambah', 'edit', 'hapus'],
        ] as $name => $fields) {
            Schema::create($name, function (Blueprint $table) use ($fields) {
                $table->id();
                foreach ($fields as $field) {
                    $table->string($field)->nullable();
                }
            });
        }

        DB::table('customer')->insert([
            ['id' => 1, 'nama_lengkap' => 'Belum Akad', 'id_status_progres' => 2, 'stt_arsip' => 0],
            ['id' => 2, 'nama_lengkap' => 'Akad Belum Selesai', 'id_status_progres' => 4, 'stt_arsip' => 0],
            ['id' => 3, 'nama_lengkap' => 'Sudah Akad', 'id_status_progres' => 4, 'stt_arsip' => 0],
            ['id' => 4, 'nama_lengkap' => 'Progres Akad', 'id_status_progres' => 3, 'stt_arsip' => 0],
            ['id' => 5, 'nama_lengkap' => 'Diarsipkan', 'id_status_progres' => 7, 'stt_arsip' => 1],
        ]);
        DB::table('detail_akad')->insert([
            ['id_customer' => 2, 'status' => 1],
            ['id_customer' => 3, 'status' => 2],
        ]);

        foreach (['pindah-unit.index', 'ganti-nama.index', 'pembelian-cancel.index'] as $index => $route) {
            DB::table('menu')->insert(['id' => $index + 1, 'route_name' => $route]);
            DB::table('hak_akses')->insert(['id_user' => 1, 'id_menu' => $index + 1, 'lihat' => 1, 'tambah' => 1]);
        }

        $user = new User;
        $user->id = 1;
        $user->username = 'tester';
        $this->actingAs($user);
    }

    public function test_create_lists_only_customers_without_completed_akad(): void
    {
        foreach (['pindah-unit.index', 'ganti-nama.index', 'pembelian-cancel.index'] as $route) {
            $this->get(route($route))->assertOk()->assertViewHas('customers', function ($customers) {
                return $customers->pluck('id')->all() === [1, 2];
            });
        }
    }

    public function test_direct_submissions_reject_customers_who_have_completed_akad(): void
    {
        $cases = [
            ['pindah-unit.store', 'id_customer', [
                'tgl_pindah' => '2026-12-27', 'id_kavling_baru' => 1, 'keterangan_pindah' => 'Pindah',
            ]],
            ['ganti-nama.store', 'id_customer_lama', [
                'tgl_ganti' => '2026-12-27', 'keterangan_ganti' => 'Ganti', 'nama_lengkap' => 'Nama Baru',
                'nik' => '123', 'tempat_lahir' => 'Berau', 'tgl_lahir' => '1990-01-01',
                'jenis_kelamin' => 'L', 'no_telp' => '0812', 'alamat_domisili' => 'Berau',
            ]],
            ['pembelian-cancel.store', 'id_customer', [
                'tgl_batal' => '2026-12-27', 'keterangan_batal' => 'Batal', 'biaya_admin' => 0, 'jumlah_bayar' => 0,
            ]],
        ];

        foreach ($cases as [$route, $field, $payload]) {
            $this->postJson(route($route), $payload + [$field => 3])
                ->assertUnprocessable()->assertJsonValidationErrors($field);
            $this->postJson(route($route), $payload + [$field => 4])
                ->assertUnprocessable()->assertJsonValidationErrors($field);
        }
    }
}

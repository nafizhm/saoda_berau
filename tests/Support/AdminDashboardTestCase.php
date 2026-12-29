<?php

namespace Tests\Support;

use App\Models\User;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Tests\TestCase;

abstract class AdminDashboardTestCase extends TestCase
{
    protected function setUp(): void
    {
        parent::setUp();

        Schema::create('users', function (Blueprint $table) {
            $table->id();
            $table->string('username');
        });
        Schema::create('menu', function (Blueprint $table) {
            $table->id();
            $table->integer('id_parent')->default(0);
            $table->string('title');
            $table->string('route_name')->nullable();
            $table->string('icon')->nullable();
            $table->integer('urutan')->default(0);
            $table->string('kategori')->nullable();
            foreach (['lihat', 'tambah', 'edit', 'hapus'] as $permission) {
                $table->integer($permission)->default(0);
            }
        });
        Schema::create('hak_akses', function (Blueprint $table) {
            $table->id();
            $table->integer('id_user');
            $table->integer('id_menu');
            foreach (['beranda', 'lihat', 'tambah', 'edit', 'hapus'] as $permission) {
                $table->integer($permission)->default(0);
            }
        });
        Schema::create('konfigurasi', function (Blueprint $table) {
            $table->id();
            $table->string('nama_perusahaan')->nullable();
            $table->string('alamat')->nullable();
            $table->string('nama_penandatangan_1')->nullable();
            $table->string('jabatan_penandatangan_1')->nullable();
        });
        Schema::create('konfigurasi_media', function (Blueprint $table) {
            $table->id();
            $table->string('jenis_data')->nullable();
            $table->integer('stt_aktif')->nullable();
            $table->string('nama_file')->nullable();
        });

        DB::table('users')->insert([['id' => 1, 'username' => 'admin-test'], ['id' => 2, 'username' => 'other-test']]);
        $user = new User;
        $user->id = 1;
        $user->username = 'admin-test';
        $this->actingAs($user);
    }
}

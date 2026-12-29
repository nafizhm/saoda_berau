<?php

namespace Tests\Feature;

use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Tests\Support\AdminDashboardTestCase;

class BookingSprButtonTest extends AdminDashboardTestCase
{
    protected function setUp(): void
    {
        parent::setUp();
        Schema::create('pengajuan_hold', function (Blueprint $table) {
            $table->id();
            $table->boolean('is_archived')->default(false);
            $table->string('nama_lengkap');
            $table->string('nik')->nullable();
            $table->string('no_telp')->nullable();
            $table->integer('stt_reg');
            $table->integer('id_marketing')->nullable();
            $table->integer('id_lokasi')->nullable();
            $table->integer('id_kavling')->nullable();
        });
        Schema::create('sppr', function (Blueprint $table) {
            $table->id();
            $table->integer('id_booking')->nullable();
            $table->string('nama')->nullable();
            $table->string('nik')->nullable();
        });
        DB::table('menu')->insert(['id' => 1, 'title' => 'Booking', 'route_name' => 'pengajuan-hold.index', 'kategori' => 'penjualan', 'lihat' => 1]);
        DB::table('menu')->insert(['id' => 2, 'title' => 'SPR', 'route_name' => 'sppr.index', 'kategori' => 'penjualan', 'lihat' => 1, 'tambah' => 1]);
        DB::table('hak_akses')->insert(['id_user' => 1, 'id_menu' => 1, 'lihat' => 1]);
        DB::table('hak_akses')->insert(['id_user' => 1, 'id_menu' => 2, 'lihat' => 1, 'tambah' => 1]);
    }

    private function bookingActions()
    {
        return collect($this->getJson(route('pengajuan-hold.index'), ['X-Requested-With' => 'XMLHttpRequest'])
            ->assertOk()->json('data'))->keyBy('id')->map(fn ($row) => $row['action']);
    }

    public function test_create_button_is_hidden_for_booking_with_existing_spr_or_matching_name(): void
    {
        DB::table('pengajuan_hold')->insert([
            ['id' => 1, 'nama_lengkap' => 'Ani', 'nik' => '111', 'stt_reg' => 2],
            ['id' => 2, 'nama_lengkap' => 'Budi', 'nik' => '222', 'stt_reg' => 2],
            ['id' => 3, 'nama_lengkap' => 'Cici', 'nik' => '333', 'stt_reg' => 2],
        ]);
        DB::table('sppr')->insert(['id_booking' => 1, 'nama' => 'Nama Lama', 'nik' => null]);
        DB::table('sppr')->insert(['id_booking' => null, 'nama' => '  BUDI  ', 'nik' => null]);

        $actions = $this->bookingActions();
        $this->assertStringNotContainsString('Buat SPR', $actions[1]);
        $this->assertStringNotContainsString('Buat SPR', $actions[2]);
        $this->assertStringContainsString('Buat SPR', $actions[3]);
    }

    public function test_same_name_with_different_nik_keeps_create_button(): void
    {
        DB::table('pengajuan_hold')->insert(['id' => 1, 'nama_lengkap' => 'Budi', 'nik' => '444', 'stt_reg' => 2]);
        DB::table('sppr')->insert(['nama' => 'Budi', 'nik' => '222']);

        $this->assertStringContainsString('Buat SPR', $this->bookingActions()[1]);
    }
}

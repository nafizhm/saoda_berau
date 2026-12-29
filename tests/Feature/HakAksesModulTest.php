<?php

namespace Tests\Feature;

use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Tests\Support\AdminDashboardTestCase;

class HakAksesModulTest extends AdminDashboardTestCase
{
    protected function setUp(): void
    {
        parent::setUp();
        Schema::table('users', fn (Blueprint $table) => $table->integer('role')->nullable());
        DB::table('users')->where('id', 2)->update(['role' => 4]);
        Schema::create('log_aktivitas_pengguna', function (Blueprint $table) {
            $table->id();
            $table->integer('id_user');
            $table->string('user_name');
            $table->text('aktivitas');
        });
        foreach ([
            ['id' => 1, 'title' => 'Hak Akses', 'route_name' => 'hak-akses.index', 'kategori' => 'pengaturan', 'lihat' => 1, 'edit' => 1],
            ['id' => 2, 'title' => 'Penjualan', 'route_name' => 'beranda.index', 'kategori' => 'penjualan', 'lihat' => 1, 'tambah' => 1, 'edit' => 1, 'hapus' => 1],
            ['id' => 3, 'id_parent' => 2, 'title' => 'Booking', 'route_name' => 'pengajuan-hold.index', 'kategori' => 'penjualan', 'lihat' => 1, 'tambah' => 1, 'edit' => 1, 'hapus' => 1],
            ['id' => 4, 'title' => 'Keuangan', 'route_name' => 'keuangan-dashboard.index', 'kategori' => 'keuangan', 'lihat' => 1],
        ] as $menu) {
            DB::table('menu')->insert($menu);
        }
        DB::table('hak_akses')->insert(['id_user' => 1, 'id_menu' => 1, 'lihat' => 1, 'edit' => 1]);
        foreach ([2, 3, 4] as $menuId) {
            DB::table('hak_akses')->insert(['id_user' => 2, 'id_menu' => $menuId, 'lihat' => 1, 'tambah' => 1, 'edit' => 1, 'hapus' => 1]);
        }
    }

    public function test_menus_are_grouped_under_module_icons(): void
    {
        $this->get(route('hak-akses.index'))->assertOk()->assertSee('Izinkan modul');
        $this->get(route('modul.index'))->assertOk()->assertDontSee('href="'.route('modul.penjualan').'"', false);
        $html = $this->get(route('admin.getHakAkses', ['id_user' => 2]))->assertOk()->json('html');
        $this->assertStringContainsString('data-module="penjualan"', $html);
        $this->assertStringContainsString('data-module="keuangan"', $html);
        $this->assertStringContainsString('fa-chart-line', $html);
        $this->assertStringContainsString('fa-wallet', $html);
    }

    public function test_disabling_module_clears_all_its_menu_permissions(): void
    {
        $this->putJson(route('admin.updateHakAkses'), [
            'id_user' => 2,
            'module_access' => ['penjualan' => 0, 'keuangan' => 1, 'pengaturan' => 0],
            'menu_permissions' => [
                1 => ['lihat' => 1, 'edit' => 1],
                2 => ['lihat' => 1, 'tambah' => 1, 'edit' => 1, 'hapus' => 1],
                3 => ['lihat' => 1, 'tambah' => 1, 'edit' => 1, 'hapus' => 1],
                4 => ['lihat' => 1],
            ],
        ])->assertOk();

        foreach ([2, 3] as $menuId) {
            $this->assertDatabaseHas('hak_akses', ['id_user' => 2, 'id_menu' => $menuId, 'lihat' => 0, 'tambah' => 0, 'edit' => 0, 'hapus' => 0]);
        }
        $this->assertDatabaseHas('hak_akses', ['id_user' => 2, 'id_menu' => 4, 'lihat' => 1]);
        $this->assertDatabaseHas('hak_akses', ['id_user' => 1, 'id_menu' => 1, 'lihat' => 1, 'edit' => 1]);

        DB::table('menu')->insert(['id' => 5, 'title' => 'Menu Baru', 'route_name' => 'menu-baru.index', 'kategori' => 'penjualan', 'lihat' => 1]);
        $this->get(route('admin.getHakAkses', ['id_user' => 2]))->assertOk();
        $this->assertDatabaseHas('hak_akses', ['id_user' => 2, 'id_menu' => 5, 'lihat' => 0]);
        $this->actingAs(\App\Models\User::findOrFail(2))
            ->get(route('modul.penjualan'))->assertForbidden();
    }

    public function test_disabling_parent_menu_clears_child_even_when_child_is_submitted_as_allowed(): void
    {
        $this->putJson(route('admin.updateHakAkses'), [
            'id_user' => 2,
            'module_access' => ['penjualan' => 1, 'keuangan' => 1, 'pengaturan' => 0],
            'menu_permissions' => [
                2 => ['lihat' => 0],
                3 => ['lihat' => 1, 'tambah' => 1, 'edit' => 1, 'hapus' => 1],
                4 => ['lihat' => 1],
            ],
        ])->assertOk();

        $this->assertDatabaseHas('hak_akses', ['id_user' => 2, 'id_menu' => 3, 'lihat' => 0, 'tambah' => 0, 'edit' => 0, 'hapus' => 0]);
    }

    public function test_user_without_edit_permission_cannot_change_module_access(): void
    {
        DB::table('hak_akses')->where('id_user', 1)->where('id_menu', 1)->update(['edit' => 0]);
        $this->putJson(route('admin.updateHakAkses'), [
            'id_user' => 2,
            'module_access' => ['penjualan' => 0],
            'menu_permissions' => [2 => ['lihat' => 0]],
        ])->assertForbidden();
        $this->assertDatabaseHas('hak_akses', ['id_user' => 2, 'id_menu' => 2, 'lihat' => 1]);
    }
}

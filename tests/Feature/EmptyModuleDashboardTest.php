<?php

namespace Tests\Feature;

use Illuminate\Support\Facades\DB;
use Tests\Support\AdminDashboardTestCase;

class EmptyModuleDashboardTest extends AdminDashboardTestCase
{
    protected function setUp(): void
    {
        parent::setUp();
        foreach (['laporan', 'legalitas', 'pengaturan'] as $category) {
            $id = DB::table('menu')->insertGetId([
                'title' => $category,
                'route_name' => 'modul.'.$category,
                'kategori' => $category,
                'lihat' => 1,
            ]);
            DB::table('hak_akses')->insert(['id_user' => 1, 'id_menu' => $id, 'lihat' => 1]);
        }
    }

    public function test_module_entry_pages_only_show_their_heading_in_the_main_content(): void
    {
        foreach (['laporan' => 'Modul Laporan', 'legalitas' => 'Modul Legalitas', 'pengaturan' => 'Modul Pengaturan Aplikasi'] as $module => $title) {
            $response = $this->get(route('modul.'.$module));
            $response->assertOk()->assertSessionHas('active_module', $module);

            preg_match('/<main\b[^>]*>(.*?)<\/main>/s', $response->getContent(), $matches);
            $this->assertArrayHasKey(1, $matches);
            $this->assertSame($title, trim(strip_tags($matches[1])));
            $this->assertStringNotContainsString('module-home__grid', $matches[1]);
        }
    }
}

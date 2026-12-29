<?php

namespace App\Http\Controllers;

use App\Models\Menu;
use Illuminate\Http\Request;

class ModulController extends Controller
{
    private function ensureModuleAccess(string $category): void
    {
        abort_unless(Menu::query()->join('hak_akses', 'hak_akses.id_menu', '=', 'menu.id')
            ->where('menu.kategori', $category)
            ->where('hak_akses.id_user', auth()->id())->where('hak_akses.lihat', 1)
            ->exists(), 403);
    }

    public function index(Request $request)
    {
        $request->session()->forget('active_module');

        return view('admin.modul.index');
    }

    public function pengaturan(Request $request)
    {
        $this->ensureModuleAccess('pengaturan');
        $request->session()->put('active_module', 'pengaturan');

        return view('admin.pengaturan.dashboard');
    }

    public function masterData(Request $request)
    {
        $this->ensureModuleAccess('master_data');
        $request->session()->put('active_module', 'master_data');

        return redirect()->route('master-data-dashboard.index');
    }

    public function keuangan(Request $request)
    {
        $this->ensureModuleAccess('keuangan');
        $request->session()->put('active_module', 'keuangan');

        return redirect()->route('keuangan-dashboard.index');
    }

    public function penjualan(Request $request)
    {
        $this->ensureModuleAccess('penjualan');
        $request->session()->put('active_module', 'penjualan');

        return redirect()->route('beranda.index');
    }

    public function legalitas(Request $request)
    {
        $this->ensureModuleAccess('legalitas');
        $request->session()->put('active_module', 'legalitas');

        return view('admin.modul.dashboard', ['title' => 'Modul Legalitas']);
    }

    public function laporan(Request $request)
    {
        $this->ensureModuleAccess('laporan');
        $request->session()->put('active_module', 'laporan');

        return view('admin.modul.dashboard', ['title' => 'Modul Laporan']);
    }
}

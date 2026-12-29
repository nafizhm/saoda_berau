<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    private const TABLES = [
        'barang_keluar_detail', 'barang_masuk_lampiran', 'barang_masuk_pembayaran',
        'barang_masuk_detail', 'pengajuan_barang_detail', 'master_project_detail',
        'master_project_pekerjaan', 'pembayaran_jasa', 'pembayaran_tukang',
        'jasa_custom', 'setting_proyek', 'mutasi_stok', 'history_barang',
        'log_harga_barang', 'hutang_supplier', 'input_po_pembayaran',
        'input_po_detail', 'barang_keluar', 'barang_masuk', 'pengajuan_barang',
        'input_po', 'master_project', 'barang', 'supplier', 'satuan', 'tukang',
        'hak_akses_proyek', 'menu_proyek', 'migrations_proyek',
    ];

    private const REPORT_ROUTES = [
        'material.laporan', 'pengeluaran-barang.index', 'pemasukan-barang.index',
        'pemakaian-per-unit.index', 'pemakaian-per-proyek.index', 'stok-barang.index',
    ];

    public function up(): void
    {
        if (Schema::hasTable('menu')) {
            $menuIds = DB::table('menu')
                ->whereIn('kategori', ['proyek', 'material'])
                ->orWhereIn('route_name', self::REPORT_ROUTES)
                ->pluck('id');

            if ($menuIds->isNotEmpty()) {
                if (Schema::hasTable('hak_akses')) {
                    DB::table('hak_akses')->whereIn('id_menu', $menuIds)->delete();
                }
                DB::table('menu')->whereIn('id', $menuIds)->delete();
            }
        }

        Schema::disableForeignKeyConstraints();
        try {
            foreach (self::TABLES as $table) {
                Schema::dropIfExists($table);
            }
        } finally {
            Schema::enableForeignKeyConstraints();
        }
    }

    public function down(): void
    {
        // Deleted module data cannot be reconstructed by rolling back.
    }
};

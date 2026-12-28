<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // Tabel: sppr -> spr
        if (Schema::hasTable('sppr') && ! Schema::hasTable('spr')) {
            Schema::rename('sppr', 'spr');
        }

        // Kolom: no_sppr -> no_spr
        if (Schema::hasTable('spr') && Schema::hasColumn('spr', 'no_sppr') && ! Schema::hasColumn('spr', 'no_spr')) {
            Schema::table('spr', function (Blueprint $table) {
                $table->renameColumn('no_sppr', 'no_spr');
            });
        }

        // Kolom lampiran booking: file_sppr -> file_spr
        if (Schema::hasTable('pengajuan_hold') && Schema::hasColumn('pengajuan_hold', 'file_sppr') && ! Schema::hasColumn('pengajuan_hold', 'file_spr')) {
            Schema::table('pengajuan_hold', function (Blueprint $table) {
                $table->renameColumn('file_sppr', 'file_spr');
            });
        }
        if (Schema::hasTable('pengajuan_hold_tempo') && Schema::hasColumn('pengajuan_hold_tempo', 'file_sppr') && ! Schema::hasColumn('pengajuan_hold_tempo', 'file_spr')) {
            Schema::table('pengajuan_hold_tempo', function (Blueprint $table) {
                $table->renameColumn('file_sppr', 'file_spr');
            });
        }

        // Master berkas booking: kode file_sppr -> file_spr
        if (Schema::hasTable('berkas_booking')) {
            DB::table('berkas_booking')
                ->where('kode', 'file_sppr')
                ->update(['kode' => 'file_spr', 'nama' => 'File SPR']);
        }

        // Menu: route_name sppr.index -> spr.index, judul SPPR -> SPR
        if (Schema::hasTable('menu')) {
            DB::table('menu')
                ->where('route_name', 'sppr.index')
                ->update(['route_name' => 'spr.index']);
            DB::table('menu')
                ->where('title', 'SPPR')
                ->update(['title' => 'SPR']);
        }
    }

    public function down(): void
    {
        if (Schema::hasTable('menu')) {
            DB::table('menu')
                ->where('route_name', 'spr.index')
                ->update(['route_name' => 'sppr.index']);
        }

        if (Schema::hasTable('berkas_booking')) {
            DB::table('berkas_booking')
                ->where('kode', 'file_spr')
                ->update(['kode' => 'file_sppr', 'nama' => 'File SPPR']);
        }

        if (Schema::hasTable('pengajuan_hold_tempo') && Schema::hasColumn('pengajuan_hold_tempo', 'file_spr')) {
            Schema::table('pengajuan_hold_tempo', function (Blueprint $table) {
                $table->renameColumn('file_spr', 'file_sppr');
            });
        }
        if (Schema::hasTable('pengajuan_hold') && Schema::hasColumn('pengajuan_hold', 'file_spr')) {
            Schema::table('pengajuan_hold', function (Blueprint $table) {
                $table->renameColumn('file_spr', 'file_sppr');
            });
        }

        if (Schema::hasTable('spr') && Schema::hasColumn('spr', 'no_spr') && ! Schema::hasColumn('spr', 'no_sppr')) {
            Schema::table('spr', function (Blueprint $table) {
                $table->renameColumn('no_spr', 'no_sppr');
            });
        }

        if (Schema::hasTable('spr') && ! Schema::hasTable('sppr')) {
            Schema::rename('spr', 'sppr');
        }
    }
};

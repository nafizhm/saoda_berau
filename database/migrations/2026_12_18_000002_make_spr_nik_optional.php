<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // Tabel lama bernama `sppr` sebelum rename ke `spr`.
        $table = Schema::hasTable('spr') ? 'spr' : 'sppr';
        Schema::table($table, function (Blueprint $table) {
            $table->string('nik', 20)->nullable()->change();
        });
    }

    public function down(): void
    {
        // Keep existing SPR records with no NIK when reverting this migration.
        $tableName = Schema::hasTable('spr') ? 'spr' : 'sppr';
        \Illuminate\Support\Facades\DB::table($tableName)->whereNull('nik')->update(['nik' => '']);
        Schema::table($tableName, function (Blueprint $table) {
            $table->string('nik', 20)->nullable(false)->change();
        });
    }
};

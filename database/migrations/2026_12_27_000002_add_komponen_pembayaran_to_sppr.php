<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('sppr', function (Blueprint $table) {
            $table->json('komponen_pembayaran')->nullable()->after('asumsi_plafon_kpr');
        });
    }

    public function down(): void
    {
        Schema::table('sppr', fn (Blueprint $table) => $table->dropColumn('komponen_pembayaran'));
    }
};

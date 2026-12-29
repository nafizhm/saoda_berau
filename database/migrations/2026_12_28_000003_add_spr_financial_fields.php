<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('spr', function (Blueprint $table) {
            $columns = [
                'nama_pasangan' => 'string',
                'nik_pasangan' => 'string',
                'no_hp_pasangan' => 'string',
                'pekerjaan_pasangan' => 'string',
                'lama_bekerja' => 'integer',
                'instansi' => 'string',
                'alamat_tempat_kerja' => 'string',
                'penghasilan_pokok' => 'unsignedBigInteger',
                'penghasilan_lain' => 'unsignedBigInteger',
                'cicilan_berjalan' => 'unsignedBigInteger',
                'sisa_cicilan' => 'integer',
                'riwayat_menunggak' => 'string',
                'lama_bekerja_pasangan' => 'integer',
                'instansi_pasangan' => 'string',
                'alamat_tempat_kerja_pasangan' => 'string',
                'penghasilan_pokok_pasangan' => 'unsignedBigInteger',
                'penghasilan_lain_pasangan' => 'unsignedBigInteger',
                'cicilan_berjalan_pasangan' => 'unsignedBigInteger',
                'sisa_cicilan_pasangan' => 'integer',
                'riwayat_menunggak_pasangan' => 'string',
                'sumber_info' => 'string',
            ];

            foreach ($columns as $name => $type) {
                if (Schema::hasColumn('spr', $name)) {
                    continue;
                }
                match ($type) {
                    'integer' => $table->integer($name)->nullable(),
                    'unsignedBigInteger' => $table->unsignedBigInteger($name)->nullable(),
                    default => $table->string($name)->nullable(),
                };
            }
        });
    }

    public function down(): void
    {
        Schema::table('spr', function (Blueprint $table) {
            $table->dropColumn([
                'nama_pasangan', 'nik_pasangan', 'no_hp_pasangan', 'pekerjaan_pasangan',
                'lama_bekerja', 'instansi', 'alamat_tempat_kerja', 'penghasilan_pokok',
                'penghasilan_lain', 'cicilan_berjalan', 'sisa_cicilan', 'riwayat_menunggak',
                'lama_bekerja_pasangan', 'instansi_pasangan', 'alamat_tempat_kerja_pasangan',
                'penghasilan_pokok_pasangan', 'penghasilan_lain_pasangan',
                'cicilan_berjalan_pasangan', 'sisa_cicilan_pasangan', 'riwayat_menunggak_pasangan',
                'sumber_info',
            ]);
        });
    }
};

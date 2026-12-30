<?php

use App\Support\KprSimulation;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // 1) Kolom KPR belum ada di pengajuan_hold / tempo (hanya di model).
        Schema::table('pengajuan_hold', function (Blueprint $table) {
            if (! Schema::hasColumn('pengajuan_hold', 'dp_kpr')) {
                $table->unsignedBigInteger('dp_kpr')->nullable()->after('termin_x_cash_b');
            }
            if (! Schema::hasColumn('pengajuan_hold', 'lama_cicilan_kpr')) {
                $table->integer('lama_cicilan_kpr')->nullable()->after('dp_kpr');
            }
            if (! Schema::hasColumn('pengajuan_hold', 'cicilan_kpr')) {
                $table->unsignedBigInteger('cicilan_kpr')->nullable()->after('lama_cicilan_kpr');
            }
            if (! Schema::hasColumn('pengajuan_hold', 'tgl_tempo_cicilan_1')) {
                $table->date('tgl_tempo_cicilan_1')->nullable()->after('cicilan_kpr');
            }
        });

        if (Schema::hasTable('pengajuan_hold_tempo')) {
            Schema::table('pengajuan_hold_tempo', function (Blueprint $table) {
                if (! Schema::hasColumn('pengajuan_hold_tempo', 'dp_kpr')) {
                    $table->unsignedBigInteger('dp_kpr')->nullable()->after('termin_x_cash_b');
                }
                if (! Schema::hasColumn('pengajuan_hold_tempo', 'lama_cicilan_kpr')) {
                    $table->integer('lama_cicilan_kpr')->nullable()->after('dp_kpr');
                }
                if (! Schema::hasColumn('pengajuan_hold_tempo', 'cicilan_kpr')) {
                    $table->unsignedBigInteger('cicilan_kpr')->nullable()->after('lama_cicilan_kpr');
                }
                if (! Schema::hasColumn('pengajuan_hold_tempo', 'tgl_tempo_cicilan_1')) {
                    $table->date('tgl_tempo_cicilan_1')->nullable()->after('cicilan_kpr');
                }
            });
        }

        // 2) Komponen master "Biaya Akad" (kode_unik: biaya_akad).
        if (Schema::hasTable('komponen_biaya')
            && ! DB::table('komponen_biaya')->where('nama', 'Biaya Akad')->exists()
            && ! DB::table('komponen_biaya')->where('kode_unik', 'biaya_akad')->exists()) {
            DB::table('komponen_biaya')->insert([
                'kode_unik'  => 'biaya_akad',
                'nama'       => 'Biaya Akad',
                'deskripsi'  => 'Biaya akad KPR subsidi',
                'urutan'     => ((int) DB::table('komponen_biaya')->max('urutan')) + 1,
                'wajib'      => false,
                'aktif'      => true,
                'satuan'     => 'Rp',
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }

        // 3) Harga Tipe 36 Subsidi untuk SEMUA kavling (fresh: belum ada customer).
        DB::table('kavling_peta')
            ->orderBy('id')
            ->chunkById(200, function ($rows) {
                foreach ($rows as $row) {
                    $existing = json_decode($row->rincian_biaya ?? 'null', true);
                    $existing = is_array($existing) ? $existing : [];
                    // Cocokkan nama komponen tanpa peduli huruf besar/kecil,
                    // mis. data lama "HARGA RUMAH" harus diganti, bukan diduplikasi.
                    $items = collect($existing)->keyBy(
                        fn ($item) => mb_strtolower(trim((string) ($item['nama'] ?? '')))
                    );

                    $items->put('harga rumah', [
                        'nama'  => 'Harga Rumah',
                        'nilai' => KprSimulation::HARGA_RUMAH,
                    ]);
                    $items->put('biaya akad', [
                        'nama'  => 'Biaya Akad',
                        'nilai' => KprSimulation::BIAYA_AKAD,
                    ]);

                    // Pertahankan urutan item yang sudah ada; komponen baru menempel di akhir.
                    $ordered = [];
                    foreach ($existing as $item) {
                        $nama = $item['nama'] ?? null;
                        $key  = mb_strtolower(trim((string) $nama));
                        if ($nama !== null && $items->has($key)) {
                            $ordered[] = $items->pull($key);
                        }
                    }
                    $ordered = array_merge($ordered, $items->values()->all());

                    DB::table('kavling_peta')->where('id', $row->id)->update([
                        'rincian_biaya'  => json_encode($ordered),
                        'hrg_jual'       => KprSimulation::HARGA_RUMAH,
                        'tipe_bangunan'  => 36,
                    ]);
                }
            });
    }

    public function down(): void
    {
        // Data harga tidak dikembalikan (migration ini menetapkan harga baru sistem).
        // Hanya kolom KPR & komponen Biaya Akad yang dihapus.
        Schema::table('pengajuan_hold', function (Blueprint $table) {
            foreach (['dp_kpr', 'lama_cicilan_kpr', 'cicilan_kpr', 'tgl_tempo_cicilan_1'] as $column) {
                if (Schema::hasColumn('pengajuan_hold', $column)) {
                    $table->dropColumn($column);
                }
            }
        });

        if (Schema::hasTable('pengajuan_hold_tempo')) {
            Schema::table('pengajuan_hold_tempo', function (Blueprint $table) {
                foreach (['dp_kpr', 'lama_cicilan_kpr', 'cicilan_kpr', 'tgl_tempo_cicilan_1'] as $column) {
                    if (Schema::hasColumn('pengajuan_hold_tempo', $column)) {
                        $table->dropColumn($column);
                    }
                }
            });
        }

        if (Schema::hasTable('komponen_biaya')) {
            DB::table('komponen_biaya')->where('kode_unik', 'biaya_akad')->delete();
        }
    }
};

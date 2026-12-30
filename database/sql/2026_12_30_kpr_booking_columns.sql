-- Patch untuk database yang belum menjalankan migration
-- 2026_12_28_000001_set_tipe36_subsidi_pricing.
-- Jalankan sekali via phpMyAdmin / client MySQL bila tidak bisa menjalankan
-- `php artisan migrate --force` di server.
-- Menambahkan kolom KPR yang dipakai form /booking dan verifikasi admin.

ALTER TABLE `pengajuan_hold`
    ADD COLUMN `dp_kpr` BIGINT UNSIGNED NULL AFTER `termin_x_cash_b`,
    ADD COLUMN `lama_cicilan_kpr` INT NULL AFTER `dp_kpr`,
    ADD COLUMN `cicilan_kpr` BIGINT UNSIGNED NULL AFTER `lama_cicilan_kpr`,
    ADD COLUMN `tgl_tempo_cicilan_1` DATE NULL AFTER `cicilan_kpr`;

ALTER TABLE `pengajuan_hold_tempo`
    ADD COLUMN `dp_kpr` BIGINT UNSIGNED NULL AFTER `termin_x_cash_b`,
    ADD COLUMN `lama_cicilan_kpr` INT NULL AFTER `dp_kpr`,
    ADD COLUMN `cicilan_kpr` BIGINT UNSIGNED NULL AFTER `lama_cicilan_kpr`,
    ADD COLUMN `tgl_tempo_cicilan_1` DATE NULL AFTER `cicilan_kpr`;

INSERT INTO `komponen_biaya`
    (`kode_unik`, `nama`, `deskripsi`, `urutan`, `wajib`, `aktif`, `satuan`, `created_at`, `updated_at`)
SELECT
    'biaya_akad',
    'Biaya Akad',
    'Biaya akad KPR subsidi',
    (SELECT COALESCE(MAX(`urutan`), 0) + 1 FROM `komponen_biaya`),
    0,
    1,
    'Rp',
    NOW(),
    NOW()
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM `komponen_biaya`
    WHERE `nama` = 'Biaya Akad' OR `kode_unik` = 'biaya_akad'
);

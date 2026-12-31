-- =====================================================================
-- Migration manual (phpMyAdmin) — setara dengan
-- database/migrations/2026_12_31_000001_add_booking_financial_fields_to_pengajuan_hold.php
--
-- Tambah 19 kolom finansial ke tabel `pengajuan_hold` (isian Booking baru:
-- Rincian Pekerjaan & Penghasilan pemohon + pasangan). Semua nullable,
-- jadi data booking lama tidak terganggu. Aman dijalankan 2x (IF NOT
-- EXISTS) — baris yang sudah ada dilewati.
--
-- Cara pakai: phpMyAdmin -> pilih database aplikasi -> tab SQL ->
-- paste isi file ini -> Go. TIDAK perlu terminal / artisan migrate.
-- =====================================================================

ALTER TABLE `pengajuan_hold`
  ADD COLUMN IF NOT EXISTS `no_hp_p` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pekerjaan_p` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `lama_bekerja` int DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `instansi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `alamat_tempat_kerja` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `penghasilan_pokok` bigint unsigned DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `penghasilan_lain` bigint unsigned DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cicilan_berjalan` bigint unsigned DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `sisa_cicilan` int DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `riwayat_menunggak` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `lama_bekerja_pasangan` int DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `instansi_pasangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `alamat_tempat_kerja_pasangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `penghasilan_pokok_pasangan` bigint unsigned DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `penghasilan_lain_pasangan` bigint unsigned DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cicilan_berjalan_pasangan` bigint unsigned DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `sisa_cicilan_pasangan` int DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `riwayat_menunggak_pasangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `sumber_info` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL;

-- Tandai migration ini sudah dijalankan (supaya `php artisan migrate`
-- nanti tidak mencoba menambah kolom yang sama lagi).
INSERT IGNORE INTO `migrations` (`migration`, `batch`)
VALUES ('2026_12_31_000001_add_booking_financial_fields_to_pengajuan_hold', (SELECT COALESCE(MAX(batch), 0) + 1 FROM `migrations` AS m));

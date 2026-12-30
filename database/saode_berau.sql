
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `akad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `akad` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tgl_akad` date NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_akad` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `akad` WRITE;
/*!40000 ALTER TABLE `akad` DISABLE KEYS */;
/*!40000 ALTER TABLE `akad` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `aktifitas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aktifitas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_user` int unsigned DEFAULT NULL,
  `aktivitas` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `aktifitas_id_user_index` (`id_user`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `aktifitas` WRITE;
/*!40000 ALTER TABLE `aktifitas` DISABLE KEYS */;
/*!40000 ALTER TABLE `aktifitas` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `balik_nama`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `balik_nama` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_kavling` int NOT NULL,
  `id_lokasi` int NOT NULL,
  `id_customer` int NOT NULL,
  `nama_pengganti` varchar(225) NOT NULL,
  `stt_balik` enum('sudah','belum') NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `balik_nama` WRITE;
/*!40000 ALTER TABLE `balik_nama` DISABLE KEYS */;
/*!40000 ALTER TABLE `balik_nama` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `bank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bank` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_rek` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pemilik_rek` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `bank` WRITE;
/*!40000 ALTER TABLE `bank` DISABLE KEYS */;
INSERT INTO `bank` VALUES (9,'PATTY CASH',NULL,NULL),(10,'REKENING GIRO BRI',NULL,NULL),(11,'REKENING GIRO BANK SYARIAH NASIONAL',NULL,NULL),(12,'REKENING PRIBADI',NULL,NULL),(13,'REKENING GIRO BANK BTN',NULL,NULL),(22,'REKENING GIRO BANK MANDIRI',NULL,NULL);
/*!40000 ALTER TABLE `bank` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `bank_kpr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bank_kpr` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `bank_kpr` WRITE;
/*!40000 ALTER TABLE `bank_kpr` DISABLE KEYS */;
INSERT INTO `bank_kpr` VALUES (1,'BRI'),(2,'MANDIRI'),(4,'BTN'),(5,'BNI');
/*!40000 ALTER TABLE `bank_kpr` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `bast`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bast` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_customer` int NOT NULL,
  `tanggal_bast` date NOT NULL,
  `no_bast` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `bast` WRITE;
/*!40000 ALTER TABLE `bast` DISABLE KEYS */;
/*!40000 ALTER TABLE `bast` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `berkas_booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `berkas_booking` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `kode` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `urutan` int unsigned NOT NULL DEFAULT '0',
  `wajib` tinyint(1) NOT NULL DEFAULT '0',
  `aktif` tinyint(1) NOT NULL DEFAULT '1',
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `berkas_booking_kode_unique` (`kode`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `berkas_booking` WRITE;
/*!40000 ALTER TABLE `berkas_booking` DISABLE KEYS */;
INSERT INTO `berkas_booking` VALUES (1,'foto_pemohon','Foto Pemohon',1,0,1,NULL),(2,'foto_ktp','Foto KTP',2,1,1,NULL),(3,'foto_npwp','Foto NPWP',3,0,1,NULL),(4,'foto_kk','Foto KK',4,0,1,NULL),(5,'foto_bpjs','Foto BPJS',5,0,1,NULL),(6,'foto_ktp_p','Foto KTP Pasangan',6,0,0,NULL),(7,'file_bukti','Bukti Transfer Booking',7,0,0,NULL),(8,'file_spr','File SPR',8,0,0,NULL);
/*!40000 ALTER TABLE `berkas_booking` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `bphtb_ssp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bphtb_ssp` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_lokasi` int NOT NULL,
  `id_kavling` int NOT NULL,
  `status_bphtb` enum('ada','tidak ada') NOT NULL,
  `status_ssp` enum('ada','tidak ada') NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `bphtb_ssp` WRITE;
/*!40000 ALTER TABLE `bphtb_ssp` DISABLE KEYS */;
/*!40000 ALTER TABLE `bphtb_ssp` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `content`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `content` (
  `id` int NOT NULL AUTO_INCREMENT,
  `jenis_content` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `judul` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url_item` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `artikel` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(155) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `content` WRITE;
/*!40000 ALTER TABLE `content` DISABLE KEYS */;
/*!40000 ALTER TABLE `content` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_customer` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_verif` timestamp NULL DEFAULT NULL,
  `id_lokasi` int DEFAULT NULL,
  `id_kavling` int DEFAULT NULL,
  `hrg_jual` bigint DEFAULT NULL,
  `biaya_surat` bigint DEFAULT NULL,
  `peningkatan_mutu` bigint DEFAULT NULL,
  `total_harga` bigint DEFAULT NULL,
  `estimasi_plafon` bigint DEFAULT '0',
  `sbum` bigint DEFAULT '0',
  `id_status_progres` int DEFAULT NULL,
  `nama_lengkap` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nik` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jenis_kelamin` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tempat_lahir` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `alamat_ktp` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `alamat_domisili` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status_pernikahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_p` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nik_p` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_bpjs_kes` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_saudara` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_telp_saudara` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jenis_perumahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_telp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `npwp` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pekerjaan` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_marketing` int DEFAULT NULL,
  `jenis_pembelian` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `an_surat_cash` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `termin_x_cash_b` int DEFAULT '0',
  `stt_arsip` int NOT NULL DEFAULT '0',
  `kontak_darurat_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_darurat_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_darurat_3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_darurat_4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_darurat_5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `customer_tempo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_tempo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_customer` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_verif` timestamp NULL DEFAULT NULL,
  `id_lokasi` int DEFAULT NULL,
  `id_kavling` int DEFAULT NULL,
  `hrg_jual` bigint DEFAULT NULL,
  `biaya_surat` bigint DEFAULT NULL,
  `peningkatan_mutu` bigint DEFAULT NULL,
  `total_harga` bigint DEFAULT NULL,
  `id_status_progres` int DEFAULT NULL,
  `nama_lengkap` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nik` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jenis_kelamin` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tempat_lahir` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `alamat_ktp` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `alamat_domisili` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status_pernikahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_p` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nik_p` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_bpjs_kes` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_saudara` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_telp_saudara` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jenis_perumahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_telp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `npwp` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pekerjaan` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_marketing` int DEFAULT NULL,
  `jenis_pembelian` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `an_surat_cash` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `termin_x_cash_b` int DEFAULT '0',
  `stt_arsip` int NOT NULL DEFAULT '0',
  `id_user` int NOT NULL,
  `id_customer` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `customer_tempo` WRITE;
/*!40000 ALTER TABLE `customer_tempo` DISABLE KEYS */;
/*!40000 ALTER TABLE `customer_tempo` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `detail_akad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_akad` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_akad` int NOT NULL,
  `id_customer` int NOT NULL,
  `id_persyaratan` int NOT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_akad` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto_akad` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `detail_akad` WRITE;
/*!40000 ALTER TABLE `detail_akad` DISABLE KEYS */;
/*!40000 ALTER TABLE `detail_akad` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `document_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_templates` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `engine` enum('docx','pdf','html') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'docx',
  `konten` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `document_templates_kode_unique` (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `document_templates` WRITE;
/*!40000 ALTER TABLE `document_templates` DISABLE KEYS */;
/*!40000 ALTER TABLE `document_templates` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `foto_progres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `foto_progres` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_progres_pembangunan` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_kavling` int NOT NULL,
  `file_foto` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `foto_progres` WRITE;
/*!40000 ALTER TABLE `foto_progres` DISABLE KEYS */;
/*!40000 ALTER TABLE `foto_progres` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ganti_nama`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ganti_nama` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tgl_ganti` date NOT NULL,
  `id_customer_lama` int NOT NULL,
  `id_customer_baru` int NOT NULL,
  `biaya_ganti_nama` int NOT NULL,
  `lampiran_bukti` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan_ganti` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ganti_nama` WRITE;
/*!40000 ALTER TABLE `ganti_nama` DISABLE KEYS */;
/*!40000 ALTER TABLE `ganti_nama` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ganti_namas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ganti_namas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ganti_namas` WRITE;
/*!40000 ALTER TABLE `ganti_namas` DISABLE KEYS */;
/*!40000 ALTER TABLE `ganti_namas` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `hak_akses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hak_akses` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_user` int NOT NULL,
  `id_menu` int NOT NULL,
  `lihat` int NOT NULL,
  `beranda` int NOT NULL DEFAULT '0',
  `tambah` int NOT NULL,
  `edit` int NOT NULL,
  `hapus` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=294 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `hak_akses` WRITE;
/*!40000 ALTER TABLE `hak_akses` DISABLE KEYS */;
INSERT INTO `hak_akses` VALUES (1,1,3,1,1,1,1,1),(2,1,5,1,1,1,1,1),(3,1,6,1,1,1,1,1),(4,1,7,1,1,1,1,1),(5,1,8,1,1,1,1,1),(6,1,13,1,1,1,1,1),(7,1,14,1,1,1,1,1),(9,1,17,1,1,1,1,1),(10,1,19,1,1,1,1,1),(11,1,20,1,1,1,1,1),(12,1,23,1,1,1,1,1),(13,1,24,1,1,1,1,1),(14,1,25,1,1,1,1,1),(15,1,26,1,1,1,1,1),(16,1,27,1,1,1,1,1),(17,1,28,1,1,1,1,1),(18,1,29,1,1,1,1,1),(19,1,31,1,1,1,1,1),(20,1,32,1,1,1,1,1),(21,1,35,1,1,1,1,1),(22,1,45,1,1,1,1,1),(23,1,46,1,1,1,1,1),(24,1,47,1,1,1,1,1),(25,1,48,1,1,1,1,1),(26,1,49,1,1,1,1,1),(27,1,50,1,1,1,1,1),(28,1,51,1,1,1,1,1),(29,1,52,1,1,1,1,1),(30,1,53,1,1,1,1,1),(31,1,56,1,1,1,1,1),(32,1,57,1,1,1,1,1),(33,1,61,1,1,1,1,1),(34,1,64,1,1,1,1,1),(35,1,65,1,1,1,1,1),(36,1,66,1,1,1,1,1),(37,1,67,1,1,1,1,1),(38,1,69,1,1,1,1,1),(40,1,72,1,1,1,1,1),(41,1,73,1,1,1,1,1),(42,1,75,1,1,1,1,1),(43,1,77,1,1,1,1,1),(47,1,82,1,1,1,1,1),(50,1,86,1,1,1,1,1),(51,1,87,1,1,1,1,1),(52,1,88,1,1,1,1,1),(53,1,90,1,1,1,1,1),(54,1,91,1,1,1,1,1),(55,1,92,1,1,1,1,1),(56,1,93,1,1,1,1,1),(57,1,96,1,1,1,1,1),(58,1,97,1,1,1,1,1),(59,1,98,1,0,1,1,1),(60,1,99,1,0,0,0,0),(61,48,1,1,0,0,0,0),(62,48,3,1,0,0,0,0),(63,48,4,1,0,0,1,0),(64,48,5,1,0,0,1,1),(65,48,6,1,0,1,1,1),(66,48,7,0,0,0,0,0),(67,48,8,1,0,1,1,1),(68,48,10,1,0,0,0,0),(69,48,11,1,0,0,0,0),(70,48,12,1,0,0,0,0),(71,48,13,0,0,0,0,0),(72,48,14,0,0,0,0,0),(73,48,16,1,0,1,1,1),(74,48,17,0,0,0,0,0),(75,48,19,0,0,0,0,0),(76,48,20,1,0,0,0,0),(77,48,21,1,0,0,0,0),(78,48,22,1,0,0,0,0),(79,48,23,1,0,1,1,1),(80,48,24,1,0,1,1,1),(81,48,25,1,0,1,1,1),(82,48,26,1,0,1,1,1),(83,48,27,1,0,1,1,1),(84,48,28,1,0,1,1,1),(85,48,29,1,0,0,0,0),(86,48,31,1,0,0,0,0),(87,48,32,1,0,0,0,1),(88,48,35,1,0,1,1,1),(89,48,37,1,0,1,1,1),(90,48,38,1,0,1,1,1),(91,48,39,1,0,1,1,1),(92,48,40,1,0,1,1,1),(93,48,41,1,0,1,1,1),(94,48,42,1,0,1,1,1),(95,48,43,1,0,1,1,1),(96,48,44,1,0,1,1,1),(97,48,45,1,0,1,1,1),(98,48,46,1,0,1,1,1),(99,48,47,1,0,1,1,1),(100,48,48,1,0,1,1,1),(101,48,49,1,0,1,1,1),(102,48,50,1,0,1,1,1),(103,48,51,1,0,1,1,1),(104,48,52,1,0,1,1,1),(105,48,53,1,0,0,0,0),(106,48,54,1,0,1,1,1),(107,48,55,1,0,1,1,1),(108,48,56,1,0,1,1,1),(109,48,57,1,0,1,1,1),(110,48,58,1,0,1,1,1),(111,48,59,1,0,1,1,1),(112,48,60,1,0,1,1,1),(113,48,61,1,0,1,1,1),(114,48,64,1,0,0,1,0),(115,48,65,0,0,1,1,1),(116,48,66,1,0,1,1,1),(117,48,67,1,0,0,1,0),(118,48,69,1,0,1,1,1),(119,48,71,1,0,1,1,1),(120,48,72,1,0,1,1,1),(121,48,73,1,0,1,1,1),(122,48,74,1,0,1,1,1),(123,48,75,1,0,1,1,1),(127,48,82,1,0,1,1,1),(129,48,86,1,0,1,1,1),(130,48,91,1,0,0,0,0),(131,48,92,0,0,1,1,1),(132,48,97,1,0,1,1,1),(133,48,96,1,0,0,0,0),(134,48,99,1,0,0,0,0),(135,48,77,0,0,0,0,0),(136,48,87,0,0,0,0,0),(137,48,88,0,0,0,0,0),(138,48,90,0,0,0,0,0),(139,48,93,0,0,0,0,0),(140,48,98,0,0,0,0,0),(141,50,47,1,0,1,1,1),(142,50,48,1,0,1,1,1),(143,50,49,1,0,1,1,1),(144,50,50,1,0,1,1,1),(145,50,51,1,0,1,1,1),(146,50,52,1,0,1,1,1),(147,50,53,1,0,0,0,0),(148,50,61,1,0,1,1,1),(149,50,88,1,0,0,0,0),(150,50,14,1,0,0,0,0),(151,50,17,1,0,0,0,0),(152,1,100,1,0,0,1,0),(153,48,100,1,0,0,1,0),(154,1,101,1,0,0,0,0),(155,48,101,1,0,0,0,0),(231,1,127,1,0,0,0,0),(232,48,127,1,0,0,0,0),(233,50,127,1,0,0,0,0),(234,1,128,1,0,0,0,0),(235,48,128,1,0,0,0,0),(236,50,128,1,0,0,0,0),(237,49,3,0,0,0,0,0),(238,49,5,0,0,0,0,0),(239,49,6,0,0,0,0,0),(240,49,7,0,0,0,0,0),(241,49,8,0,0,0,0,0),(242,49,13,0,0,0,0,0),(243,49,14,0,0,0,0,0),(244,49,17,0,0,0,0,0),(245,49,19,0,0,0,0,0),(246,49,20,0,0,0,0,0),(247,49,23,0,0,0,0,0),(248,49,24,0,0,0,0,0),(249,49,25,0,0,0,0,0),(250,49,26,0,0,0,0,0),(251,49,27,0,0,0,0,0),(252,49,28,0,0,0,0,0),(253,49,29,0,0,0,0,0),(254,49,31,0,0,0,0,0),(255,49,32,0,0,0,0,0),(256,49,35,0,0,0,0,0),(257,49,45,0,0,0,0,0),(258,49,46,0,0,0,0,0),(259,49,47,0,0,0,0,0),(260,49,48,0,0,0,0,0),(261,49,49,0,0,0,0,0),(262,49,50,0,0,0,0,0),(263,49,51,0,0,0,0,0),(264,49,52,0,0,0,0,0),(265,49,53,0,0,0,0,0),(266,49,56,0,0,0,0,0),(267,49,57,0,0,0,0,0),(268,49,61,0,0,0,0,0),(269,49,64,0,0,0,0,0),(270,49,65,0,0,0,0,0),(271,49,66,0,0,0,0,0),(272,49,67,0,0,0,0,0),(273,49,69,0,0,0,0,0),(274,49,72,0,0,0,0,0),(275,49,73,0,0,0,0,0),(276,49,75,0,0,0,0,0),(277,49,77,0,0,0,0,0),(278,49,82,0,0,0,0,0),(279,49,86,0,0,0,0,0),(280,49,87,0,0,0,0,0),(281,49,88,0,0,0,0,0),(282,49,90,0,0,0,0,0),(283,49,91,0,0,0,0,0),(284,49,92,0,0,0,0,0),(285,49,93,0,0,0,0,0),(286,49,96,0,0,0,0,0),(287,49,97,0,0,0,0,0),(288,49,98,0,0,0,0,0),(289,49,99,0,0,0,0,0),(290,49,100,0,0,0,0,0),(291,49,101,0,0,0,0,0),(292,49,127,0,0,0,0,0),(293,49,128,0,0,0,0,0);
/*!40000 ALTER TABLE `hak_akses` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `hutang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hutang` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tanggal_hutang` date NOT NULL,
  `id_bank` int NOT NULL,
  `deskripsi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nominal` int NOT NULL,
  `lampiran` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int NOT NULL,
  `terbayar` int NOT NULL,
  `sisa_bayar` int NOT NULL,
  `tgl_pelunasan` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `hutang` WRITE;
/*!40000 ALTER TABLE `hutang` DISABLE KEYS */;
/*!40000 ALTER TABLE `hutang` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `invoice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tgl_invoice` date NOT NULL,
  `no_invoice` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_customer` int NOT NULL,
  `id_kavling` int NOT NULL,
  `nama_customer` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_telp` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `perumahan` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_kavling` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah` int NOT NULL,
  `ppn` int NOT NULL,
  `ppn_nominal` int NOT NULL,
  `total` int NOT NULL,
  `stt_bayar` int NOT NULL,
  `stt_delete_inv` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `invoice` WRITE;
/*!40000 ALTER TABLE `invoice` DISABLE KEYS */;
/*!40000 ALTER TABLE `invoice` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `jenis_berkas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jenis_berkas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `singkatan` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `urutan` int unsigned NOT NULL DEFAULT '0',
  `aktif` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jenis_berkas_nama_unique` (`nama`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `jenis_berkas` WRITE;
/*!40000 ALTER TABLE `jenis_berkas` DISABLE KEYS */;
INSERT INTO `jenis_berkas` VALUES (1,'IPH','IPH',1,1),(2,'SHGB','SHGB',2,1),(3,'SSP','SSP',3,1),(4,'BPHTB','BPHTB',4,1),(5,'SIKUMBANG','SKB',5,1),(6,'SIKASEP','SKP',6,1),(7,'FOTO SIKASEP','FSI',7,1),(8,'TRILOGI','TRI',8,1),(9,'Slip Gaj3','SG',2,1);
/*!40000 ALTER TABLE `jenis_berkas` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `kategori_transaksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kategori_transaksi` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_kategori` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stt_fix` int DEFAULT NULL,
  `kelompok_akun` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `saldo_normal` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `kategori_transaksi` WRITE;
/*!40000 ALTER TABLE `kategori_transaksi` DISABLE KEYS */;
INSERT INTO `kategori_transaksi` VALUES (2,'201','gaji','PENGELUARAN',0,NULL,NULL),(4,'001','Booking','PEMASUKAN',0,NULL,NULL),(5,'002','Biaya Kantor','PEMASUKAN',0,NULL,NULL),(6,'003','Biaya Akad KPR','PEMASUKAN',0,NULL,NULL),(7,'004','Biaya Penambahan','PEMASUKAN',0,NULL,NULL),(8,'005','Pembayaran Cicilan DP','PEMASUKAN',0,NULL,NULL),(9,'3100','Saldo Awal','PEMASUKAN',0,NULL,NULL),(10,'1191','Transfer Masuk Antar Rekening','PEMASUKAN',0,NULL,NULL),(11,'4100','Penerimaan Air dan Sampah','PEMASUKAN',0,NULL,NULL),(12,'4200','Penerimaan Rumah dan KPR','PEMASUKAN',0,NULL,NULL),(13,'4300','Penerimaan Administrasi Pelanggan','PEMASUKAN',0,NULL,NULL),(14,'4400','Penerimaan Bunga dan Bagi Hasil','PEMASUKAN',0,NULL,NULL),(15,'4999','Penerimaan Lainnya - Perlu Review','PEMASUKAN',0,NULL,NULL),(16,'1192','Transfer Keluar Antar Rekening','PENGELUARAN',0,NULL,NULL),(17,'6100','Biaya Administrasi Bank','PENGELUARAN',0,NULL,NULL),(18,'6200','Biaya Gaji dan Upah','PENGELUARAN',0,NULL,NULL),(19,'6300','Biaya Konsumsi','PENGELUARAN',0,NULL,NULL),(20,'6400','Biaya Kendaraan dan BBM','PENGELUARAN',0,NULL,NULL),(21,'6500','Biaya Komunikasi dan Utilitas','PENGELUARAN',0,NULL,NULL),(22,'5100','Pembelian Material Proyek','PENGELUARAN',0,NULL,NULL),(23,'6600','Biaya Sosial dan Donasi','PENGELUARAN',0,NULL,NULL),(24,'5999','Pengeluaran Lainnya - Perlu Review','PENGELUARAN',0,NULL,NULL),(25,'110101','Kas Kecil','PENGELUARAN',0,'ASET','DEBIT'),(26,'110102','Bank Operasional','PENGELUARAN',0,'ASET','DEBIT'),(27,'110301','Persediaan Tanah untuk Pengembangan','PENGELUARAN',0,'ASET','DEBIT'),(28,'110302','Persediaan Material Gudang','PENGELUARAN',0,'ASET','DEBIT'),(29,'110303','Persediaan Rumah dalam Pembangunan','PENGELUARAN',0,'ASET','DEBIT'),(30,'110304','Persediaan Rumah Siap Jual','PENGELUARAN',0,'ASET','DEBIT'),(31,'110305','Pembangunan Berjalan - Material','PENGELUARAN',0,'ASET','DEBIT'),(32,'110306','Pembangunan Berjalan - Upah Tukang Harian','PENGELUARAN',0,'ASET','DEBIT'),(33,'110307','Pembangunan Berjalan - Jasa Borongan','PENGELUARAN',0,'ASET','DEBIT'),(34,'110308','Pembangunan Berjalan - Infrastruktur dan Fasilitas','PENGELUARAN',0,'ASET','DEBIT'),(35,'110309','Pembangunan Berjalan - Perizinan dan Legal','PENGELUARAN',0,'ASET','DEBIT'),(36,'110401','Uang Muka Supplier Material','PENGELUARAN',0,'ASET','DEBIT'),(37,'110402','Uang Muka Tukang','PENGELUARAN',0,'ASET','DEBIT'),(38,'110403','Uang Muka Pemborong','PENGELUARAN',0,'ASET','DEBIT'),(39,'110404','Biaya Dibayar di Muka','PENGELUARAN',0,'ASET','DEBIT'),(40,'120101','Peralatan dan Inventaris Kantor','PENGELUARAN',0,'ASET','DEBIT'),(41,'120102','Kendaraan Operasional','PENGELUARAN',0,'ASET','DEBIT'),(42,'120103','Peralatan Pembangunan','PENGELUARAN',0,'ASET','DEBIT'),(43,'110201','Piutang Penjualan Rumah','PEMASUKAN',0,'ASET','DEBIT'),(44,'110202','Piutang Cicilan Uang Muka Customer','PEMASUKAN',0,'ASET','DEBIT'),(45,'110203','Piutang Pencairan KPR Bank','PEMASUKAN',0,'ASET','DEBIT'),(46,'110204','Piutang Retensi Pencairan KPR','PEMASUKAN',0,'ASET','DEBIT'),(47,'110205','Piutang Karyawan dan Kasbon','PEMASUKAN',0,'ASET','DEBIT'),(48,'210101','Hutang Supplier Material','PENGELUARAN',0,'LIABILITAS','KREDIT'),(49,'210102','Hutang Upah Tukang','PENGELUARAN',0,'LIABILITAS','KREDIT'),(50,'210103','Hutang Termin Pemborong','PENGELUARAN',0,'LIABILITAS','KREDIT'),(51,'210104','Hutang Fee Marketing','PENGELUARAN',0,'LIABILITAS','KREDIT'),(52,'210105','Hutang Retensi Pemborong','PENGELUARAN',0,'LIABILITAS','KREDIT'),(53,'210106','Hutang Pajak','PENGELUARAN',0,'LIABILITAS','KREDIT'),(54,'210107','Uang Muka Penjualan dan Booking Customer','PEMASUKAN',0,'LIABILITAS','KREDIT'),(55,'210108','Titipan Biaya Legal dan KPR Customer','PEMASUKAN',0,'LIABILITAS','KREDIT'),(56,'220101','Pinjaman Bank dan Pembiayaan Proyek','PEMASUKAN',0,'LIABILITAS','KREDIT'),(57,'310101','Setoran Modal Pemilik','PEMASUKAN',0,'EKUITAS','KREDIT'),(58,'310103','Saldo Laba','PEMASUKAN',0,'EKUITAS','KREDIT'),(59,'310102','Penarikan Modal Pemilik','PENGELUARAN',0,'EKUITAS','DEBIT'),(60,'410101','Penjualan Rumah Tunai','PEMASUKAN',0,'PENDAPATAN','KREDIT'),(61,'410102','Penjualan Rumah melalui KPR','PEMASUKAN',0,'PENDAPATAN','KREDIT'),(62,'410103','Penjualan Kavling Tanah','PEMASUKAN',0,'PENDAPATAN','KREDIT'),(63,'410104','Pendapatan Peningkatan Mutu dan Tambah Bangunan','PEMASUKAN',0,'PENDAPATAN','KREDIT'),(64,'410105','Pendapatan Administrasi Penjualan','PEMASUKAN',0,'PENDAPATAN','KREDIT'),(65,'410106','Pendapatan Denda dan Pembatalan','PEMASUKAN',0,'PENDAPATAN','KREDIT'),(66,'710101','Pendapatan Bunga Bank','PEMASUKAN',0,'PENDAPATAN','KREDIT'),(67,'510101','Harga Pokok Tanah Unit Terjual','PENGELUARAN',0,'HARGA_POKOK','DEBIT'),(68,'510102','Harga Pokok Material Unit Terjual','PENGELUARAN',0,'HARGA_POKOK','DEBIT'),(69,'510103','Harga Pokok Upah Tukang Unit Terjual','PENGELUARAN',0,'HARGA_POKOK','DEBIT'),(70,'510104','Harga Pokok Jasa Borongan Unit Terjual','PENGELUARAN',0,'HARGA_POKOK','DEBIT'),(71,'510105','Harga Pokok Infrastruktur dan Fasilitas Unit Terjual','PENGELUARAN',0,'HARGA_POKOK','DEBIT'),(72,'510106','Harga Pokok Perizinan dan Legal Unit Terjual','PENGELUARAN',0,'HARGA_POKOK','DEBIT'),(73,'610101','Beban Gaji dan Tunjangan Karyawan','PENGELUARAN',0,'BEBAN','DEBIT'),(74,'610102','Beban Sewa Kantor','PENGELUARAN',0,'BEBAN','DEBIT'),(75,'610103','Beban Listrik Air dan Internet Kantor','PENGELUARAN',0,'BEBAN','DEBIT'),(76,'610104','Beban ATK dan Administrasi Kantor','PENGELUARAN',0,'BEBAN','DEBIT'),(77,'610105','Beban Transportasi BBM dan Perjalanan Dinas','PENGELUARAN',0,'BEBAN','DEBIT'),(78,'610106','Beban Konsumsi dan Rapat','PENGELUARAN',0,'BEBAN','DEBIT'),(79,'610107','Beban Pemeliharaan Kendaraan dan Peralatan','PENGELUARAN',0,'BEBAN','DEBIT'),(80,'610108','Beban Keamanan dan Kebersihan','PENGELUARAN',0,'BEBAN','DEBIT'),(81,'610109','Beban Jasa Profesional dan Konsultan','PENGELUARAN',0,'BEBAN','DEBIT'),(82,'610110','Beban Penyusutan Aset Tetap','PENGELUARAN',0,'BEBAN','DEBIT'),(83,'620101','Beban Fee Marketing Internal','PENGELUARAN',0,'BEBAN','DEBIT'),(84,'620102','Beban Komisi Agen dan Broker','PENGELUARAN',0,'BEBAN','DEBIT'),(85,'620103','Beban Iklan dan Promosi Perumahan','PENGELUARAN',0,'BEBAN','DEBIT'),(86,'620104','Beban Pameran dan Acara Pemasaran','PENGELUARAN',0,'BEBAN','DEBIT'),(87,'630101','Beban Administrasi dan Provisi Bank','PENGELUARAN',0,'BEBAN','DEBIT'),(88,'630102','Beban Bunga Pinjaman','PENGELUARAN',0,'BEBAN','DEBIT'),(89,'630103','Beban Pajak Penghasilan Penjualan Properti','PENGELUARAN',0,'BEBAN','DEBIT'),(90,'630104','Beban Pemeliharaan dan Garansi Rumah','PENGELUARAN',0,'BEBAN','DEBIT');
/*!40000 ALTER TABLE `kategori_transaksi` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `kavling_peta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kavling_peta` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_lokasi` int NOT NULL,
  `nama_cluster` varchar(100) DEFAULT NULL,
  `id_perusahaan` int NOT NULL DEFAULT '0',
  `kode_kavling` varchar(15) DEFAULT NULL,
  `panjang` double(12,2) DEFAULT NULL,
  `lebar` double(12,2) DEFAULT NULL,
  `luas_tanah` double(11,1) DEFAULT NULL,
  `tipe_bangunan` double(11,1) DEFAULT NULL,
  `luas_bangunan` double(11,1) DEFAULT NULL,
  `rincian_biaya` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `hrg_jual` bigint DEFAULT NULL,
  `id_rumah_sikumbang` varchar(50) DEFAULT NULL,
  `jenis_map` varchar(15) DEFAULT NULL,
  `map` mediumtext,
  `matrik` varchar(250) DEFAULT NULL,
  `keterangan` mediumtext,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1855 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `kavling_peta` WRITE;
/*!40000 ALTER TABLE `kavling_peta` DISABLE KEYS */;
INSERT INTO `kavling_peta` VALUES (1604,1,'C',2,'C-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','10510,34537 9729,35603 10597,36244 11383,35179 ','matrix(0.799267 0.600976 -0.600976 0.799267 7785.29 5279.44)',NULL),(1605,1,'C',2,'C-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','11411,35200 10625,36265 11496,36908 12281,35840 ','matrix(0.799267 0.600976 -0.600976 0.799267 8678.18 5931.88)',NULL),(1606,1,'C',2,'C-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','12309,35861 11524,36929 12391,37568 13179,36501 ','matrix(0.799267 0.600976 -0.600976 0.799267 9579.89 6602.58)',NULL),(1607,1,'C',2,'C-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','13207,36522 12419,37589 13286,38229 14075,37160 ','matrix(0.799267 0.600976 -0.600976 0.799267 10472.4 7261.12)',NULL),(1608,1,'R',2,'R-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','6663,35276 7632,33817 7199,33527 6232,34975 ','matrix(0.587785 -0.809017 0.809017 0.587785 -23115.8 37651.6)',NULL),(1609,1,'R',2,'R-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','7132,35603 8107,34133 7662,33836 6692,35296 ','matrix(0.587785 -0.809017 0.809017 0.587785 -22659.4 37974.3)',NULL),(1610,1,'R',2,'R-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','8136,34153 7161,35623 7588,35921 8574,34446 ','matrix(0.587785 -0.809017 0.809017 0.587785 -22181.6 38288.8)',NULL),(1611,1,'R',2,'R-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','13786,40123 14199,40450 15269,39083 14864,38762 ','matrix(0.587785 -0.809017 0.809017 0.587785 -15523.7 42860.4)',NULL),(1612,1,'R',2,'R-05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','14226,40471 14636,40795 15715,39435 15297,39104 ','matrix(0.587785 -0.809017 0.809017 0.587785 -15078.8 43211.5)',NULL),(1613,1,'R',2,'R-06',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','14663,40817 15084,41149 16160,39787 15743,39457 ','matrix(0.587785 -0.809017 0.809017 0.587785 -14637 43557.9)',NULL),(1614,1,'D',2,'D-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','14725,35571 13759,36884 14291,37275 15255,35960 ','matrix(0.587785 -0.809017 0.809017 0.587785 -15540.9 39673.2)',NULL),(1615,1,'D',2,'D-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','13730,36863 14696,35550 14178,35171 13213,36483 ','matrix(0.587785 -0.809017 0.809017 0.587785 -16103.8 39271.5)',NULL),(1616,1,'D',2,'D-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','13185,36462 14150,35150 13649,34783 12685,36094 ','matrix(0.587785 -0.809017 0.809017 0.587785 -16631.3 38873.8)',NULL),(1617,1,'D',2,'D-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','12656,36073 13621,34762 13096,34377 12132,35687 ','matrix(0.587785 -0.809017 0.809017 0.587785 -17174.3 38479.3)',NULL),(1618,1,'D',2,'D-05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','12104,35666 13068,34356 12566,33989 11603,35298 ','matrix(0.587785 -0.809017 0.809017 0.587785 -17713.8 38089.1)',NULL),(1619,1,'D',2,'D-06',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','11575,35277 12538,33968 12021,33589 11058,34897 ','matrix(0.587785 -0.809017 0.809017 0.587785 -18250.5 37687.6)',NULL),(1620,1,'D',2,'D-07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','11030,34876 11992,33568 11490,33200 10531,34509 ','matrix(0.587785 -0.809017 0.809017 0.587785 -18775 37302.8)',NULL),(1621,1,'D',2,'D-08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','10502,34488 11462,33179 10971,32819 10007,34123 ','matrix(0.587785 -0.809017 0.809017 0.587785 -19315.1 36906.5)',NULL),(1622,1,'D',2,'D-09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','12012,32410 12975,31095 12473,30728 11510,32042 ','matrix(0.587785 -0.809017 0.809017 0.587785 -17803.5 34820.8)',NULL),(1623,1,'D',2,'D-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','12559,32811 13522,31496 13003,31116 12040,32430 ','matrix(0.587785 -0.809017 0.809017 0.587785 -17266.1 35214.8)',NULL),(1624,1,'D',2,'D-11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','13100,33207 14063,31892 13551,31517 12588,32831 ','matrix(0.587785 -0.809017 0.809017 0.587785 -16716.5 35603.4)',NULL),(1625,1,'D',2,'D-12',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','13634,33598 14597,32284 14091,31913 13128,33227 ','matrix(0.587785 -0.809017 0.809017 0.587785 -16196.2 36010.2)',NULL),(1626,1,'D',2,'D-13',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','14175,33995 15138,32680 14625,32305 13662,33619 ','matrix(0.587785 -0.809017 0.809017 0.587785 -15648.4 36401.2)',NULL),(1627,1,'D',2,'D-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','14707,34384 15670,33070 15167,32701 14204,34016 ','matrix(0.587785 -0.809017 0.809017 0.587785 -15114 36797.1)',NULL),(1628,1,'D',2,'D-15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','15258,34788 16221,33474 15699,33091 14735,34405 ','matrix(0.587785 -0.809017 0.809017 0.587785 -14570.8 37201.2)',NULL),(1629,1,'D',2,'D-16',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','16250,33495 15287,34809 15786,35175 16749,33861 ','matrix(0.587785 -0.809017 0.809017 0.587785 -14030.7 37589.6)',NULL),(1630,1,'E',2,'E-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','17234,32152 16271,33466 16770,33832 17733,32518 ','matrix(0.587785 -0.809017 0.809017 0.587785 -13041.5 36236.1)',NULL),(1631,1,'E',2,'E-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','16242,33446 17205,32131 16682,31748 15719,33062 ','matrix(0.587785 -0.809017 0.809017 0.587785 -13591.8 35845.5)',NULL),(1632,1,'E',2,'E-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','15691,33042 16654,31727 16151,31359 15188,32673 ','matrix(0.587785 -0.809017 0.809017 0.587785 -14123.4 35445.6)',NULL),(1633,1,'E',2,'E-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','15159,32652 16122,31338 15609,30962 14646,32276 ','matrix(0.587785 -0.809017 0.809017 0.587785 -14662.3 35055.1)',NULL),(1634,1,'E',2,'E-05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','14618,32255 15581,30941 15075,30570 14112,31885 ','matrix(0.587785 -0.809017 0.809017 0.587785 -15198.5 34668.3)',NULL),(1635,1,'E',2,'E-06',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','14083,31864 15046,30549 14534,30174 13571,31489 ','matrix(0.587785 -0.809017 0.809017 0.587785 -15735.2 34267.7)',NULL),(1636,1,'E',2,'E-07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','13543,31468 14506,30154 13987,29773 13024,31088 ','matrix(0.587785 -0.809017 0.809017 0.587785 -16267 33879.4)',NULL),(1637,1,'E',2,'E-08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','12996,31067 13959,29753 13457,29385 12494,30699 ','matrix(0.587785 -0.809017 0.809017 0.587785 -16818.5 33472.9)',NULL),(1638,1,'E',2,'E-09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','14519,29006 15489,27682 14958,27293 13988,28617 ','matrix(0.587785 -0.809017 0.809017 0.587785 -15303 31395.5)',NULL),(1639,1,'E',2,'E-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','15052,29397 16022,28073 15518,27703 14547,29027 ','matrix(0.587785 -0.809017 0.809017 0.587785 -14758.3 31795.4)',NULL),(1640,1,'E',2,'E-11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','15609,29805 16579,28482 16050,28094 15081,29418 ','matrix(0.587785 -0.809017 0.809017 0.587785 -14207.5 32185.1)',NULL),(1641,1,'E',2,'E-12',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','16140,30194 17109,28871 16607,28503 15638,29826 ','matrix(0.587785 -0.809017 0.809017 0.587785 -13680.8 32596.9)',NULL),(1642,1,'E',2,'E-13',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','16675,30586 17644,29264 17137,28892 16168,30215 ','matrix(0.587785 -0.809017 0.809017 0.587785 -13138.1 32984.5)',NULL),(1643,1,'E',2,'E-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','17210,30979 18179,29657 17673,29285 16703,30607 ','matrix(0.587785 -0.809017 0.809017 0.587785 -12605.2 33379.7)',NULL),(1644,1,'E',2,'E-15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','17748,31373 18717,30051 18208,29677 17239,30999 ','matrix(0.587785 -0.809017 0.809017 0.587785 -12066.9 33780.6)',NULL),(1645,1,'E',2,'E-16',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','18280,31762 19248,30441 18745,30072 17777,31394 ','matrix(0.587785 -0.809017 0.809017 0.587785 -11531.5 34165.8)',NULL),(1646,1,'E',2,'E-17',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','19277,30462 18309,31783 18832,32167 19800,30846 ','matrix(0.587785 -0.809017 0.809017 0.587785 -10978 34573)',NULL),(1647,1,'F',2,'F-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','20266,29112 19298,30434 19821,30817 20789,29496 ','matrix(0.587785 -0.809017 0.809017 0.587785 -9995.79 33202.7)',NULL),(1648,1,'F',2,'F-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','19269,30413 20238,29092 19735,28722 18766,30044 ','matrix(0.587785 -0.809017 0.809017 0.587785 -10547.9 32809.9)',NULL),(1649,1,'F',2,'F-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','18738,30023 19706,28701 19197,28327 18228,29649 ','matrix(0.587785 -0.809017 0.809017 0.587785 -11072.5 32414.3)',NULL),(1650,1,'F',2,'F-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','18200,29628 19169,28306 18662,27934 17693,29256 ','matrix(0.587785 -0.809017 0.809017 0.587785 -11611 32023.1)',NULL),(1651,1,'F',2,'F-05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','17665,29235 18634,27913 18128,27541 17158,28864 ','matrix(0.587785 -0.809017 0.809017 0.587785 -12144.3 31637.6)',NULL),(1652,1,'F',2,'F-06',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','17130,28843 18099,27520 17598,27151 16628,28474 ','matrix(0.587785 -0.809017 0.809017 0.587785 -12676.1 31239.7)',NULL),(1653,1,'F',2,'F-07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','16600,28454 17569,27131 17041,26742 16071,28066 ','matrix(0.587785 -0.809017 0.809017 0.587785 -13207.5 30850.7)',NULL),(1654,1,'F',2,'F-08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','16043,28045 17013,26722 16508,26351 15538,27675 ','matrix(0.587785 -0.809017 0.809017 0.587785 -13765 30438.9)',NULL),(1655,1,'F',2,'F-09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','15510,27654 16480,26330 15950,25940 14979,27264 ','matrix(0.587785 -0.809017 0.809017 0.587785 -14307.6 30037.1)',NULL),(1656,1,'F',2,'F-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','17010,25616 17984,24289 17468,23911 16495,25237 ','matrix(0.587785 -0.809017 0.809017 0.587785 -12799.3 28002.6)',NULL),(1657,1,'F',2,'F-11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','17551,26013 18525,24685 18012,24309 17038,25637 ','matrix(0.587785 -0.809017 0.809017 0.587785 -12251 28390.4)',NULL),(1658,1,'F',2,'F-12',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','18105,26420 19080,25092 18554,24706 17579,26033 ','matrix(0.587785 -0.809017 0.809017 0.587785 -11720.1 28805.3)',NULL),(1659,1,'F',2,'F-13',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','18643,26814 19618,25486 19109,25112 18134,26441 ','matrix(0.587785 -0.809017 0.809017 0.587785 -11163.9 29202.7)',NULL),(1660,1,'F',2,'F-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','19163,27196 20139,25867 19647,25506 18671,26835 ','matrix(0.587785 -0.809017 0.809017 0.587785 -10637.2 29593.2)',NULL),(1661,1,'F',2,'F-15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','19709,27597 20685,26267 20167,25887 19191,27217 ','matrix(0.587785 -0.809017 0.809017 0.587785 -10102.2 29991.5)',NULL),(1662,1,'F',2,'F-16',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','20247,27991 21223,26661 20713,26288 19737,27618 ','matrix(0.587785 -0.809017 0.809017 0.587785 -9559.44 30382.1)',NULL),(1663,1,'F',2,'F-17',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','20789,28389 21765,27058 21252,26682 20275,28012 ','matrix(0.587785 -0.809017 0.809017 0.587785 -9007.44 30788.1)',NULL),(1664,1,'F',2,'F-18',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21794,27079 20817,28410 21329,28786 22307,27455 ','matrix(0.587785 -0.809017 0.809017 0.587785 -8478.76 31173.3)',NULL),(1665,1,'G',2,'G-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22791,25720 21815,27051 22327,27426 23305,26095 ','matrix(0.587785 -0.809017 0.809017 0.587785 -7507.28 29843.9)',NULL),(1666,1,'G',2,'G-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21786,27030 22763,25699 22249,25323 21272,26654 ','matrix(0.587785 -0.809017 0.809017 0.587785 -8060.02 29452.1)',NULL),(1667,1,'G',2,'G-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21244,26633 22220,25302 21710,24930 20734,26259 ','matrix(0.587785 -0.809017 0.809017 0.587785 -8590.51 29053.6)',NULL),(1668,1,'G',2,'G-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','20706,26239 21682,24909 21163,24530 20188,25859 ','matrix(0.587785 -0.809017 0.809017 0.587785 -9135.29 28659.3)',NULL),(1669,1,'G',2,'G-05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','20159,25838 21135,24509 20643,24149 19668,25478 ','matrix(0.587785 -0.809017 0.809017 0.587785 -9667.16 28276.2)',NULL),(1670,1,'G',2,'G-06',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','19639,25457 20614,24129 20104,23756 19129,25084 ','matrix(0.587785 -0.809017 0.809017 0.587785 -10195.8 27882)',NULL),(1671,1,'G',2,'G-07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','19101,25063 20076,23735 19549,23350 18574,24677 ','matrix(0.587785 -0.809017 0.809017 0.587785 -10730.5 27492.1)',NULL),(1672,1,'G',2,'G-08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','18546,24657 19520,23329 19007,22954 18033,24281 ','matrix(0.587785 -0.809017 0.809017 0.587785 -11291.7 27079.1)',NULL),(1673,1,'G',2,'G-09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','18005,24260 18979,22933 18463,22556 17489,23882 ','matrix(0.587785 -0.809017 0.809017 0.587785 -11831.3 26681)',NULL),(1674,1,'G',2,'G-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','19535,22166 20499,20859 19985,20480 19021,21787 ','matrix(0.587785 -0.809017 0.809017 0.587785 -10306.4 24595.5)',NULL),(1675,1,'G',2,'G-11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','20080,22567 21043,21261 20527,20880 19564,22187 ','matrix(0.587785 -0.809017 0.809017 0.587785 -9757.3 24986.1)',NULL),(1676,1,'G',2,'G-12',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','20619,22965 21582,21658 21072,21281 20108,22588 ','matrix(0.587785 -0.809017 0.809017 0.587785 -9232.5 25398.7)',NULL),(1677,1,'G',2,'G-13',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21150,23357 22114,22050 21611,21679 20647,22986 ','matrix(0.587785 -0.809017 0.809017 0.587785 -8687.35 25790.3)',NULL),(1678,1,'G',2,'G-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21686,23752 22649,22445 22142,22071 21178,23378 ','matrix(0.587785 -0.809017 0.809017 0.587785 -8156.12 26186.3)',NULL),(1679,1,'G',2,'G-15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22240,24160 23203,22853 22678,22466 21714,23773 ','matrix(0.587785 -0.809017 0.809017 0.587785 -7609.55 26595.4)',NULL),(1680,1,'G',2,'G-16',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22772,24553 23736,23246 23232,22874 22268,24181 ','matrix(0.587785 -0.809017 0.809017 0.587785 -7065.76 26989)',NULL),(1681,1,'G',2,'G-17',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','23313,24951 24277,23645 23764,23267 22800,24574 ','matrix(0.587785 -0.809017 0.809017 0.587785 -6517.21 27394.7)',NULL),(1682,1,'G',2,'G-18',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','24305,23665 23341,24972 23846,25345 24810,24038 ','matrix(0.587785 -0.809017 0.809017 0.587785 -5992.86 27779)',NULL),(1683,1,'H',2,'H-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','25304,22310 24326,23637 24831,24010 25811,22680 ','matrix(0.587785 -0.809017 0.809017 0.587785 -4979.5 26410.2)',NULL),(1684,1,'H',2,'H-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','24297,23616 25276,22289 24762,21914 23785,23238 ','matrix(0.587785 -0.809017 0.809017 0.587785 -5528.47 26020)',NULL),(1685,1,'H',2,'H-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','23757,23217 24733,21893 24228,21524 23253,22846 ','matrix(0.587785 -0.809017 0.809017 0.587785 -6056.07 25622.6)',NULL),(1686,1,'H',2,'H-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','23224,22825 24199,21503 23672,21118 22699,22437 ','matrix(0.587785 -0.809017 0.809017 0.587785 -6602.35 25226.1)',NULL),(1687,1,'H',2,'H-05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22670,22417 23643,21097 23134,20725 22163,22042 ','matrix(0.587785 -0.809017 0.809017 0.587785 -7146.45 24833)',NULL),(1688,1,'H',2,'H-06',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22135,22022 23106,20705 22601,20336 21632,21651 ','matrix(0.587785 -0.809017 0.809017 0.587785 -7680.18 24434)',NULL),(1689,1,'H',2,'H-07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21603,21630 22573,20315 22060,19941 21092,21253 ','matrix(0.587785 -0.809017 0.809017 0.587785 -8204.35 24050.7)',NULL),(1690,1,'H',2,'H-08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21064,21232 22031,19920 21514,19542 20548,20852 ','matrix(0.587785 -0.809017 0.809017 0.587785 -8759.93 23640.7)',NULL),(1691,1,'H',2,'H-09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','20520,20831 21485,19521 20970,19145 20006,20452 ','matrix(0.587785 -0.809017 0.809017 0.587785 -9300.84 23240.5)',NULL),(1692,1,'H',2,'H-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21503,18368 22466,17052 21971,16689 21008,18005 ','matrix(0.587785 -0.809017 0.809017 0.587785 -8310.78 20780.7)',NULL),(1693,1,'H',2,'H-11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22050,18769 23013,17453 22495,17073 21531,18389 ','matrix(0.587785 -0.809017 0.809017 0.587785 -7769.72 21163)',NULL),(1694,1,'H',2,'H-12',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22589,19164 23552,17848 23042,17474 22078,18790 ','matrix(0.587785 -0.809017 0.809017 0.587785 -7243.8 21573.9)',NULL),(1695,1,'H',2,'H-13',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','23127,19558 24091,18243 23581,17869 22617,19184 ','matrix(0.587785 -0.809017 0.809017 0.587785 -6695.28 21965.5)',NULL),(1696,1,'H',2,'H-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','23686,19967 24649,18652 24119,18264 23156,19579 ','matrix(0.587785 -0.809017 0.809017 0.587785 -6148.89 22370.1)',NULL),(1697,1,'H',2,'H-15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','24203,20346 25166,19031 24678,18673 23714,19988 ','matrix(0.587785 -0.809017 0.809017 0.587785 -5609.22 22771.6)',NULL),(1698,1,'H',2,'H-16',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','24747,20744 25710,19429 25195,19052 24232,20367 ','matrix(0.587785 -0.809017 0.809017 0.587785 -5078.26 23153.3)',NULL),(1699,1,'H',2,'H-17',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','25283,21137 26246,19822 25738,19450 24775,20765 ','matrix(0.587785 -0.809017 0.809017 0.587785 -4526.45 23558.9)',NULL),(1700,1,'H',2,'H-18',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','25819,21530 26782,20215 26274,19843 25311,21158 ','matrix(0.587785 -0.809017 0.809017 0.587785 -4003.16 23939.9)',NULL),(1701,1,'H',2,'H-19',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','26810,20236 25847,21551 26368,21932 27331,20618 ','matrix(0.587785 -0.809017 0.809017 0.587785 -3457.21 24336.6)',NULL),(1702,1,'I',2,'I-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','27794,18893 26831,20208 27352,20589 28314,19275 ','matrix(0.587785 -0.809017 0.809017 0.587785 -2439.52 22942.5)',NULL),(1703,1,'I',2,'I-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','26803,20187 27765,18872 27258,18500 26295,19815 ','matrix(0.587785 -0.809017 0.809017 0.587785 -2992.9 22549.3)',NULL),(1704,1,'I',2,'I-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','26267,19794 27229,18479 26722,18107 25759,19422 ','matrix(0.587785 -0.809017 0.809017 0.587785 -3519 22153.2)',NULL),(1705,1,'I',2,'I-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','25731,19401 26694,18086 26179,17709 25216,19024 ','matrix(0.587785 -0.809017 0.809017 0.587785 -4060.93 21760.2)',NULL),(1706,1,'I',2,'I-05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','25187,19003 26150,17688 25662,17330 24698,18645 ','matrix(0.587785 -0.809017 0.809017 0.587785 -4589.34 21378.9)',NULL),(1707,1,'I',2,'I-06',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','24670,18624 25633,17309 25103,16920 24140,18235 ','matrix(0.587785 -0.809017 0.809017 0.587785 -5126.49 20977.7)',NULL),(1708,1,'I',2,'I-07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','24111,18214 25075,16899 24565,16525 23601,17841 ','matrix(0.587785 -0.809017 0.809017 0.587785 -5663.01 20585.6)',NULL),(1709,1,'I',2,'I-08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','23573,17820 24536,16504 24026,16130 23063,17446 ','matrix(0.587785 -0.809017 0.809017 0.587785 -6214.34 20179)',NULL),(1710,1,'I',2,'I-09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','23034,17425 23998,16109 23479,15729 22516,17045 ','matrix(0.587785 -0.809017 0.809017 0.587785 -6753.86 19780.1)',NULL),(1711,1,'I',2,'I-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22487,17024 23451,15708 22956,15345 21992,16661 ','matrix(0.587785 -0.809017 0.809017 0.587785 -7290.32 19387.1)',NULL),(1712,1,'I',2,'I-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','26570,10825 26045,10472 25147,11834 25661,12179 ','matrix(0.587785 -0.809017 0.809017 0.587785 -4153.42 14528.2)',NULL),(1713,1,'I',2,'I-11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','27128,11199 26600,10844 25690,12199 26218,12554 ','matrix(0.587785 -0.809017 0.809017 0.587785 -3596.98 14891.6)',NULL),(1714,1,'I',2,'I-12',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','27685,11573 27157,11219 26248,12573 26775,12927 ','matrix(0.587785 -0.809017 0.809017 0.587785 -3056.75 15278.8)',NULL),(1715,1,'I',2,'I-13',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','28234,11942 27714,11592 26804,12947 27324,13296 ','matrix(0.587785 -0.809017 0.809017 0.587785 -2493.86 15647.1)',NULL),(1716,1,'I',2,'I-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','28779,12307 28264,11961 27354,13316 27869,13662 ','matrix(0.587785 -0.809017 0.809017 0.587785 -1949.14 16017)',NULL),(1717,1,'I',2,'I-15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','29336,12681 28808,12327 27898,13682 28426,14036 ','matrix(0.587785 -0.809017 0.809017 0.587785 -1396.71 16394.1)',NULL),(1718,1,'I',2,'I-16',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','29893,13055 29365,12701 28455,14056 28983,14410 ','matrix(0.587785 -0.809017 0.809017 0.587785 -838.957 16761.3)',NULL),(1719,1,'I',2,'I-17',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','30454,13431 29923,13075 29012,14430 29543,14787 ','matrix(0.587785 -0.809017 0.809017 0.587785 -268.2 17146.6)',NULL),(1720,1,'I',2,'I-18',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','31011,13805 30483,13451 29572,14806 30100,15161 ','matrix(0.587785 -0.809017 0.809017 0.587785 277.754 17510)',NULL),(1721,1,'I',2,'I-19',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','31554,14170 31040,13825 30130,15181 30643,15526 ','matrix(0.587785 -0.809017 0.809017 0.587785 831.104 17878.5)',NULL),(1722,1,'J',2,'J-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','31060,13796 31573,14140 32484,12784 31970,12440 ','matrix(0.587785 -0.809017 0.809017 0.587785 1721.94 16517.5)',NULL),(1723,1,'J',2,'J-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','30502,13422 31031,13776 31941,12420 31413,12066 ','matrix(0.587785 -0.809017 0.809017 0.587785 1160.92 16153)',NULL),(1724,1,'J',2,'J-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','29942,13045 30473,13402 31384,12046 30853,11690 ','matrix(0.587785 -0.809017 0.809017 0.587785 611.915 15774.9)',NULL),(1725,1,'J',2,'J-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','29385,12671 29913,13026 30823,11670 30295,11316 ','matrix(0.587785 -0.809017 0.809017 0.587785 50.7618 15402.5)',NULL),(1726,1,'J',2,'J-05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','28828,12298 29356,12652 30266,11297 29738,10943 ','matrix(0.587785 -0.809017 0.809017 0.587785 -504.692 15036)',NULL),(1727,1,'J',2,'J-06',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','28283,11932 28799,12278 29709,10923 29193,10577 ','matrix(0.587785 -0.809017 0.809017 0.587785 -1054.82 14659.5)',NULL),(1728,1,'J',2,'J-07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','27734,11563 28254,11912 29164,10558 28644,10208 ','matrix(0.587785 -0.809017 0.809017 0.587785 -1589.91 14302.5)',NULL),(1729,1,'J',2,'J-08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','27177,11190 27705,11544 28615,10189 28087,9835 ','matrix(0.587785 -0.809017 0.809017 0.587785 -2155.86 13919.6)',NULL),(1730,1,'J',2,'J-09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','26619,10815 27148,11170 28058,9815 27529,9461 ','matrix(0.587785 -0.809017 0.809017 0.587785 -2709.91 13544.8)',NULL),(1731,1,'J',2,'J-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','26065,10443 26590,10795 27500,9441 26964,9082 ','matrix(0.587785 -0.809017 0.809017 0.587785 -3267.45 13167.3)',NULL),(1732,1,'J',2,'J-11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','28916,7312 28393,6962 27492,8317 28006,8663 ','matrix(0.587785 -0.809017 0.809017 0.587785 -1839.92 11031.5)',NULL),(1733,1,'J',2,'J-12',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','29469,7682 28945,7331 28035,8683 28558,9035 ','matrix(0.587785 -0.809017 0.809017 0.587785 -1308.78 11415.2)',NULL),(1734,1,'J',2,'J-13',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','30022,8052 29499,7702 28587,9055 29110,9406 ','matrix(0.587785 -0.809017 0.809017 0.587785 -746.325 11783)',NULL),(1735,1,'J',2,'J-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','30579,8425 30051,8072 29139,9426 29666,9781 ','matrix(0.587785 -0.809017 0.809017 0.587785 -194.348 12157.7)',NULL),(1736,1,'J',2,'J-15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','31139,8799 30608,8444 29695,9800 30225,10157 ','matrix(0.587785 -0.809017 0.809017 0.587785 365.258 12539.6)',NULL),(1737,1,'J',2,'J-16',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','31690,9168 31168,8819 30254,10177 30775,10527 ','matrix(0.587785 -0.809017 0.809017 0.587785 920.925 12905.2)',NULL),(1738,1,'J',2,'J-17',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','32248,9542 31719,9188 30804,10547 31332,10903 ','matrix(0.587785 -0.809017 0.809017 0.587785 1487.2 13287.4)',NULL),(1739,1,'J',2,'J-18',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','32802,9913 32278,9561 31361,10922 31885,11275 ','matrix(0.587785 -0.809017 0.809017 0.587785 2030.06 13648.6)',NULL),(1740,1,'J',2,'J-19',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','33361,10286 32832,9932 31914,11295 32442,11650 ','matrix(0.587785 -0.809017 0.809017 0.587785 2589.07 14020.8)',NULL),(1741,1,'J',2,'J-20',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','33905,10650 33390,10306 32471,11670 32985,12016 ','matrix(0.587785 -0.809017 0.809017 0.587785 3138.34 14389.8)',NULL),(1742,1,'K',2,'K-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','33410,10277 33924,10621 34844,9256 34328,8913 ','matrix(0.587785 -0.809017 0.809017 0.587785 4083.98 13010.1)',NULL),(1743,1,'K',2,'K-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','32851,9903 33380,10257 34299,8893 33769,8541 ','matrix(0.587785 -0.809017 0.809017 0.587785 3521.43 12646.8)',NULL),(1744,1,'K',2,'K-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','32297,9532 32822,9884 33740,8521 33214,8171 ','matrix(0.587785 -0.809017 0.809017 0.587785 2974.54 12272.2)',NULL),(1745,1,'K',2,'K-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','31739,9159 32268,9513 33184,8152 32654,7799 ','matrix(0.587785 -0.809017 0.809017 0.587785 2415.49 11903.5)',NULL),(1746,1,'K',2,'K-05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','31188,8790 31710,9139 32625,7780 32102,7432 ','matrix(0.587785 -0.809017 0.809017 0.587785 1861.88 11540.4)',NULL),(1747,1,'K',2,'K-06',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','30628,8415 31158,8770 32073,7413 31541,7059 ','matrix(0.587785 -0.809017 0.809017 0.587785 1306.52 11162.6)',NULL),(1748,1,'K',2,'K-07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','30071,8042 30599,8396 31512,7040 30983,6688 ','matrix(0.587785 -0.809017 0.809017 0.587785 759.567 10799.8)',NULL),(1749,1,'K',2,'K-08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','29518,7673 30042,8023 30954,6668 30429,6320 ','matrix(0.587785 -0.809017 0.809017 0.587785 191.407 10417.5)',NULL),(1750,1,'K',2,'K-09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','28965,7302 29489,7653 30400,6300 29875,5951 ','matrix(0.587785 -0.809017 0.809017 0.587785 -358.923 10047.4)',NULL),(1751,1,'K',2,'K-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','28413,6933 28935,7283 29845,5931 29314,5578 ','matrix(0.587785 -0.809017 0.809017 0.587785 -913.498 9675.02)',NULL),(1752,1,'A',2,'A-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','7218,33498 8594,34416 8946,33889 7571,32970 ','matrix(0.829038 0.559193 -0.559193 0.829038 3801.03 3765.95)',NULL),(1753,1,'A',2,'A-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','7590,32941 8965,33860 9319,33330 7943,32411 ','matrix(0.829038 0.559193 -0.559193 0.829038 4168.16 3197.91)',NULL),(1754,1,'A',2,'A-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','7963,32382 9339,33301 9685,32783 8309,31864 ','matrix(0.829038 0.559193 -0.559193 0.829038 4540.94 2654.3)',NULL),(1755,1,'A',2,'A-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','8329,31834 9704,32753 10059,32223 8683,31304 ','matrix(0.829038 0.559193 -0.559193 0.829038 4908.27 2098.54)',NULL),(1756,1,'A',2,'A-05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','8702,31275 10078,32194 10431,31666 9055,30747 ','matrix(0.829038 0.559193 -0.559193 0.829038 5273.44 1542.19)',NULL),(1757,1,'A',2,'A-06',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','9074,30718 10450,31637 10802,31110 9426,30191 ','matrix(0.829038 0.559193 -0.559193 0.829038 5651.74 986.588)',NULL),(1758,1,'A',2,'A-07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','9445,30162 10822,31081 11172,30557 9795,29638 ','matrix(0.829038 0.559193 -0.559193 0.829038 6012.32 442.916)',NULL),(1759,1,'A',2,'A-08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','9815,29608 11191,30528 11549,29992 10173,29072 ','matrix(0.829038 0.559193 -0.559193 0.829038 6397.52 -128.606)',NULL),(1760,1,'A',2,'A-09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','10192,29043 11569,29963 11911,29450 10535,28530 ','matrix(0.829038 0.559193 -0.559193 0.829038 6768.03 -679.016)',NULL),(1761,1,'A',2,'A-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','10554,28501 11931,29421 12283,28893 10907,27973 ','matrix(0.829038 0.559193 -0.559193 0.829038 7135.81 -1229.65)',NULL),(1762,1,'A',2,'A-11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','10926,27944 12303,28864 12649,28346 11272,27426 ','matrix(0.829038 0.559193 -0.559193 0.829038 7515.16 -1776.35)',NULL),(1763,1,'A',2,'A-12',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','11292,27397 12669,28317 13033,27771 11655,26851 ','matrix(0.829038 0.559193 -0.559193 0.829038 7875.86 -2353.74)',NULL),(1764,1,'A',2,'A-13',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','11675,26822 13052,27742 13396,27227 12018,26306 ','matrix(0.829038 0.559193 -0.559193 0.829038 8252.64 -2903.84)',NULL),(1765,1,'A',2,'A-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','12038,26277 13416,27198 13768,26671 12389,25750 ','matrix(0.829038 0.559193 -0.559193 0.829038 8617.43 -3456.28)',NULL),(1766,1,'A',2,'A-15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','12409,25721 13787,26642 14135,26121 12756,25199 ','matrix(0.829038 0.559193 -0.559193 0.829038 8979.02 -4007.75)',NULL),(1767,1,'A',2,'A-16',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','12776,25170 14155,26092 14511,25559 13131,24637 ','matrix(0.829038 0.559193 -0.559193 0.829038 9356.9 -4563.2)',NULL),(1768,1,'A',2,'A-17',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','13150,24608 14530,25530 14886,24997 13506,24074 ','matrix(0.829038 0.559193 -0.559193 0.829038 9722.18 -5114.38)',NULL),(1769,1,'A',2,'A-18',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M13526 24045l1380 922 353 -528 -1377 -921c-119,176 -238,352 -356,527z','matrix(0.829038 0.559193 -0.559193 0.829038 10107.8 -5685.68)',NULL),(1770,1,'A',2,'A-19',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','13901,23489 15279,24409 15628,23887 14253,22969 ','matrix(0.829038 0.559193 -0.559193 0.829038 10480.8 -6236.44)',NULL),(1771,1,'A',2,'A-20',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M14273 22940l1374 918 360 -538 -1372 -916c-121,178 -241,357 -362,536z','matrix(0.829038 0.559193 -0.559193 0.829038 10856.9 -6796.04)',NULL),(1772,1,'A',2,'A-21',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M14655 22375l1371 916 347 -520 -1368 -915c-117,173 -233,346 -350,519z','matrix(0.829038 0.559193 -0.559193 0.829038 11233.1 -7353.53)',NULL),(1773,1,'A',2,'A-22',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M15024 21827l1369 915 352 -528 -1366 -913c-118,176 -236,351 -355,526z','matrix(0.829038 0.559193 -0.559193 0.829038 11598.6 -7916.17)',NULL),(1774,1,'A',2,'A-23',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M15399 21272l1366 913 355 -532 -1364 -912c-119,177 -238,354 -357,531z','matrix(0.829038 0.559193 -0.559193 0.829038 11976.5 -8464.99)',NULL),(1775,1,'A',2,'A-24',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M15775 20712l1365 912 344 -515 -1364 -911c-114,171 -230,343 -345,514z','matrix(0.829038 0.559193 -0.559193 0.829038 12344.2 -9019.51)',NULL),(1776,1,'A',2,'A-25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M16140 20169l1363 910 354 -529 -1363 -911c-118,177 -236,353 -354,530z','matrix(0.829038 0.559193 -0.559193 0.829038 12705.5 -9569.06)',NULL),(1777,1,'A',2,'A-26',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M16513 19610l1364 911 353 -529 -1364 -912c-117,177 -235,354 -353,530z','matrix(0.829038 0.559193 -0.559193 0.829038 13085.4 -10127)',NULL),(1778,1,'A',2,'A-27',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M16886 19051l1364 911 353 -529 -1366 -912c-117,177 -234,353 -351,530z','matrix(0.829038 0.559193 -0.559193 0.829038 13448.2 -10675)',NULL),(1779,1,'A',2,'A-28',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M17257 18491l1366 913 350 -524 -1369 -914c-116,175 -231,350 -347,525z','matrix(0.829038 0.559193 -0.559193 0.829038 13830.1 -11243.9)',NULL),(1780,1,'A',2,'A-29',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M17623 17936l1369 915 356 -532 -1364 -911c-120,176 -240,352 -361,528z','matrix(0.829038 0.559193 -0.559193 0.829038 14201.7 -11796.2)',NULL),(1781,1,'A',2,'A-30',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M18004 17379l1363 910 348 -520 -1360 -908c-117,172 -234,345 -351,518z','matrix(0.829038 0.559193 -0.559193 0.829038 14576.3 -12351.7)',NULL),(1782,1,'A',2,'A-31',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M18832 16151l1358 907 358 -535 -1357 -907c-120,179 -239,357 -359,535z','matrix(0.829038 0.559193 -0.559193 0.829038 15408.9 -13590.1)',NULL),(1783,1,'A',2,'A-32',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M19210 15587l1357 906 354 -530 -1357 -906c-118,176 -236,353 -354,530z','matrix(0.829038 0.559193 -0.559193 0.829038 15779.2 -14162.5)',NULL),(1784,1,'A',2,'A-33',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M19583 15027l1358 907 351 -526 -1359 -907c-116,175 -233,351 -350,526z','matrix(0.829038 0.559193 -0.559193 0.829038 16154.6 -14710.7)',NULL),(1785,1,'A',2,'A-34',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M19953 14471l1359 908 352 -528 -1361 -909c-116,177 -233,353 -350,529z','matrix(0.829038 0.559193 -0.559193 0.829038 16523.1 -15269.5)',NULL),(1786,1,'A',2,'A-35',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M20323 13913l1361 909 349 -523 -1363 -911c-115,175 -231,350 -347,525z','matrix(0.829038 0.559193 -0.559193 0.829038 16885.1 -15823.2)',NULL),(1787,1,'A',2,'A-36',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','20690,13359 22053,14270 22412,13732 21047,12820 ','matrix(0.829038 0.559193 -0.559193 0.829038 17264.6 -16382.9)',NULL),(1788,1,'A',2,'A-37',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'path','M21066 12791l1365 912 352 -527 -1367 -914 -9 13c-114,172 -227,344 -341,516z','matrix(0.829038 0.559193 -0.559193 0.829038 17628.5 -16933.9)',NULL),(1789,1,'A',2,'A-38',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21435,12233 22803,13147 23151,12626 21784,11713 ','matrix(0.829038 0.559193 -0.559193 0.829038 18008.5 -17498.9)',NULL),(1790,1,'A',2,'A-39',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21804,11684 23170,12597 23519,12075 22153,11162 ','matrix(0.829038 0.559193 -0.559193 0.829038 18377.5 -18046.1)',NULL),(1791,1,'A',2,'A-40',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22172,11133 23538,12046 23888,11523 22522,10611 ','matrix(0.829038 0.559193 -0.559193 0.829038 18747.1 -18598.5)',NULL),(1792,1,'A',2,'A-41',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22542,10582 23907,11494 24265,10958 22901,10046 ','matrix(0.829038 0.559193 -0.559193 0.829038 19122.4 -19157.1)',NULL),(1793,1,'A',2,'A-42',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22920,10017 24285,10929 24634,10406 23270,9495 ','matrix(0.829038 0.559193 -0.559193 0.829038 19490.6 -19725.7)',NULL),(1794,1,'A',2,'A-43',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','23290,9466 24653,10377 25010,9843 23647,8932 ','matrix(0.829038 0.559193 -0.559193 0.829038 19866.9 -20273.6)',NULL),(1795,1,'A',2,'A-44',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','23667,8903 25030,9813 25379,9290 24017,8380 ','matrix(0.829038 0.559193 -0.559193 0.829038 20237.7 -20833.6)',NULL),(1796,1,'A',2,'A-45',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','24037,8351 25399,9261 25751,8733 24390,7823 ','matrix(0.829038 0.559193 -0.559193 0.829038 20601.1 -21386.4)',NULL),(1797,1,'A',2,'A-46',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','24409,7794 25771,8704 26123,8177 24762,7268 ','matrix(0.829038 0.559193 -0.559193 0.829038 20979.8 -21941.7)',NULL),(1798,1,'A',2,'A-47',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','24782,7239 26142,8148 26494,7622 25134,6713 ','matrix(0.829038 0.559193 -0.559193 0.829038 21341.4 -22485.9)',NULL),(1799,1,'A',2,'A-48',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','25153,6684 26513,7593 26867,7064 25507,6155 ','matrix(0.829038 0.559193 -0.559193 0.829038 21725.4 -23054.6)',NULL),(1800,1,'A',2,'A-49',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','25527,6126 26886,7034 27238,6508 25880,5600 ','matrix(0.829038 0.559193 -0.559193 0.829038 22098.8 -23608.5)',NULL),(1801,1,'A',2,'A-50',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','25899,5571 27258,6478 27606,5957 26248,5049 ','matrix(0.829038 0.559193 -0.559193 0.829038 22469.9 -24163)',NULL),(1802,1,'A',2,'A-51',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','26268,5020 27626,5927 27972,5409 26615,4502 ','matrix(0.829038 0.559193 -0.559193 0.829038 22839.1 -24712.4)',NULL),(1803,1,'A',2,'A-52',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','26635,4473 27992,5380 28351,4842 26994,3936 ','matrix(0.829038 0.559193 -0.559193 0.829038 23206.4 -25279.7)',NULL),(1804,1,'A',2,'A-53',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','27014,3907 28370,4813 28720,4289 27364,3384 ','matrix(0.829038 0.559193 -0.559193 0.829038 23584.1 -25829.7)',NULL),(1805,1,'B',2,'B-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','16572,39266 15277,38242 14886,38735 16182,39760 ','matrix(0.777146 0.62932 -0.62932 0.777146 14062.7 8829.33)',NULL),(1806,1,'B',2,'B-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','16990,38738 15695,37714 15299,38214 16594,39239 ','matrix(0.777146 0.62932 -0.62932 0.777146 14474.3 8293.35)',NULL),(1807,1,'B',2,'B-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','17397,38223 16103,37199 15717,37687 17012,38711 ','matrix(0.777146 0.62932 -0.62932 0.777146 14889.7 7782.45)',NULL),(1808,1,'B',2,'B-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','17821,37687 16527,36664 16125,37172 17419,38195 ','matrix(0.777146 0.62932 -0.62932 0.777146 15302.4 7254.93)',NULL),(1809,1,'B',2,'B-05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','18233,37166 16940,36143 16549,36637 17843,37660 ','matrix(0.777146 0.62932 -0.62932 0.777146 15713.7 6728.31)',NULL),(1810,1,'B',2,'B-06',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','18650,36639 17357,35617 16962,36116 18255,37138 ','matrix(0.777146 0.62932 -0.62932 0.777146 16135.5 6205.1)',NULL),(1811,1,'B',2,'B-07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','19068,36111 17776,35089 17379,35590 18671,36612 ','matrix(0.777146 0.62932 -0.62932 0.777146 16542.6 5691.23)',NULL),(1812,1,'B',2,'B-08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','19477,35594 18185,34572 17797,35062 19089,36083 ','matrix(0.777146 0.62932 -0.62932 0.777146 16968.5 5154.72)',NULL),(1813,1,'B',2,'B-09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','19892,35068 18601,34048 18207,34545 19498,35566 ','matrix(0.777146 0.62932 -0.62932 0.777146 17381.9 4636.51)',NULL),(1814,1,'B',2,'B-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','20309,34541 19019,33521 18623,34020 19914,35041 ','matrix(0.777146 0.62932 -0.62932 0.777146 17798.6 4109.84)',NULL),(1815,1,'B',2,'B-11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','20724,34017 19434,32997 19040,33493 20331,34514 ','matrix(0.777146 0.62932 -0.62932 0.777146 18223.6 3590.62)',NULL),(1816,1,'B',2,'B-12',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21132,33500 19843,32481 19456,32970 20745,33989 ','matrix(0.777146 0.62932 -0.62932 0.777146 18623.8 3052.02)',NULL),(1817,1,'B',2,'B-13',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21552,32969 20264,31950 19865,32453 21154,33473 ','matrix(0.777146 0.62932 -0.62932 0.777146 19041.1 2538.84)',NULL),(1818,1,'B',2,'B-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','21963,32449 20675,31431 20285,31923 21574,32942 ','matrix(0.777146 0.62932 -0.62932 0.777146 19453.8 2011.33)',NULL),(1819,1,'B',2,'B-15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22382,31920 21095,30902 20697,31403 21985,32422 ','matrix(0.777146 0.62932 -0.62932 0.777146 19862 1488.53)',NULL),(1820,1,'B',2,'B-16',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','22795,31398 21508,30380 21116,30874 22404,31892 ','matrix(0.777146 0.62932 -0.62932 0.777146 20285.3 963.568)',NULL),(1821,1,'B',2,'B-17',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','23204,30880 21918,29863 21530,30353 22816,31370 ','matrix(0.777146 0.62932 -0.62932 0.777146 20686.3 457.307)',NULL),(1822,1,'B',2,'B-18',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','23627,30345 22342,29328 21940,29835 23226,30853 ','matrix(0.777146 0.62932 -0.62932 0.777146 21115 -82.7567)',NULL),(1823,1,'B',2,'B-19',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','24036,29828 22751,28812 22363,29301 23649,30318 ','matrix(0.777146 0.62932 -0.62932 0.777146 21532.3 -605.817)',NULL),(1824,1,'B',2,'B-20',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','24454,29299 23170,28284 22773,28784 24058,29800 ','matrix(0.777146 0.62932 -0.62932 0.777146 21946.4 -1129.19)',NULL),(1825,1,'B',2,'B-21',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','24872,28771 23588,27755 23192,28256 24476,29272 ','matrix(0.777146 0.62932 -0.62932 0.777146 22365.4 -1657.77)',NULL),(1826,1,'B',2,'B-22',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','25286,28248 24002,27233 23610,27728 24894,28743 ','matrix(0.777146 0.62932 -0.62932 0.777146 22777.8 -2194.83)',NULL),(1827,1,'B',2,'B-23',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','25697,27728 24414,26714 24024,27206 25308,28220 ','matrix(0.777146 0.62932 -0.62932 0.777146 23193.1 -2705.48)',NULL),(1828,1,'B',2,'B-24',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','26115,27200 24833,26186 24436,26686 25719,27701 ','matrix(0.777146 0.62932 -0.62932 0.777146 23604.8 -3231.71)',NULL),(1829,1,'B',2,'B-25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','26523,26683 25242,25669 24854,26158 26137,27172 ','matrix(0.777146 0.62932 -0.62932 0.777146 24011.4 -3752.49)',NULL),(1830,1,'B',2,'B-26',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','26942,26154 25661,25141 25264,25642 26545,26655 ','matrix(0.777146 0.62932 -0.62932 0.777146 24432.4 -4274.68)',NULL),(1831,1,'B',2,'B-27',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','27364,25620 26083,24608 25683,25113 26964,26126 ','matrix(0.777146 0.62932 -0.62932 0.777146 24842.5 -4792.38)',NULL),(1832,1,'B',2,'B-28',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','27771,25106 26492,24094 26122,24559 26105,24580 27385,25593 ','matrix(0.777146 0.62932 -0.62932 0.777146 25269.4 -5329.86)',NULL),(1833,1,'B',2,'B-29',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','28191,24574 26914,23563 26514,24067 27793,25078 ','matrix(0.777146 0.62932 -0.62932 0.777146 25684.9 -5849.73)',NULL),(1834,1,'B',2,'B-30',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','28609,24045 27333,23036 26936,23536 28213,24546 ','matrix(0.777146 0.62932 -0.62932 0.777146 26105 -6379.89)',NULL),(1835,1,'B',2,'B-31',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','29015,23532 27740,22524 27355,23009 28631,24018 ','matrix(0.777146 0.62932 -0.62932 0.777146 26518.3 -6900.26)',NULL),(1836,1,'B',2,'B-32',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','30306,21766 28967,20878 28623,21399 29961,22285 ','matrix(0.829038 0.559193 -0.559193 0.829038 25169.4 -8339.81)',NULL),(1837,1,'B',2,'B-33',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','30678,21203 29339,20315 28987,20849 30325,21736 ','matrix(0.829038 0.559193 -0.559193 0.829038 25540.8 -8886.36)',NULL),(1838,1,'B',2,'B-34',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','31050,20643 29710,19754 29359,20286 30698,21174 ','matrix(0.829038 0.559193 -0.559193 0.829038 25910.2 -9450.43)',NULL),(1839,1,'B',2,'B-35',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','31415,20092 30074,19203 29729,19725 31069,20613 ','matrix(0.829038 0.559193 -0.559193 0.829038 26270.6 -10004.7)',NULL),(1840,1,'B',2,'B-36',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','31789,19527 30448,18638 30094,19173 31435,20062 ','matrix(0.829038 0.559193 -0.559193 0.829038 26646.5 -10561.9)',NULL),(1841,1,'B',2,'B-37',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','32163,18963 30821,18073 30467,18608 31809,19498 ','matrix(0.829038 0.559193 -0.559193 0.829038 27010.3 -11115.5)',NULL),(1842,1,'B',2,'B-38',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','32520,18425 31187,17518 30840,18043 32183,18933 ','matrix(0.829038 0.559193 -0.559193 0.829038 27386.8 -11686.9)',NULL),(1843,1,'B',2,'B-39',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','32903,17847 31558,16956 31206,17489 32540,18395 ','matrix(0.829038 0.559193 -0.559193 0.829038 27762 -12234)',NULL),(1844,1,'B',2,'B-40',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','33272,17290 31927,16398 31578,16927 32922,17818 ','matrix(0.829038 0.559193 -0.559193 0.829038 28133.5 -12803.1)',NULL),(1845,1,'B',2,'B-41',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','34534,15483 33209,14539 32841,15059 34165,16002 ','matrix(0.829038 0.559193 -0.559193 0.829038 29397.8 -14641)',NULL),(1846,1,'B',2,'B-42',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','34922,14938 33595,13993 33229,14510 34555,15454 ','matrix(0.829038 0.559193 -0.559193 0.829038 29780.5 -15197.9)',NULL),(1847,1,'B',2,'B-43',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','35313,14390 33984,13443 33615,13965 34943,14910 ','matrix(0.829038 0.559193 -0.559193 0.829038 30172.4 -15735.7)',NULL),(1848,1,'B',2,'B-44',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','35703,13842 34372,12895 34005,13415 35333,14361 ','matrix(0.829038 0.559193 -0.559193 0.829038 30559.5 -16286.5)',NULL),(1849,1,'B',2,'B-45',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','36089,13300 34757,12351 34393,12866 35723,13814 ','matrix(0.829038 0.559193 -0.559193 0.829038 30939.2 -16830.3)',NULL),(1850,1,'B',2,'B-46',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','36474,12759 35140,11810 34778,12322 36110,13271 ','matrix(0.829038 0.559193 -0.559193 0.829038 31330.8 -17371.5)',NULL),(1851,1,'B',2,'B-47',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','36864,12212 35529,11261 35161,11781 36494,12731 ','matrix(0.829038 0.559193 -0.559193 0.829038 31707.3 -17904.8)',NULL),(1852,1,'B',2,'B-48',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','37252,11667 35915,10715 35549,11233 36884,12183 ','matrix(0.829038 0.559193 -0.559193 0.829038 32106.9 -18463.5)',NULL),(1853,1,'B',2,'B-49',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','37633,11132 36294,10179 35935,10687 37272,11639 ','matrix(0.829038 0.559193 -0.559193 0.829038 32491.4 -19000.7)',NULL),(1854,1,'B',2,'B-50',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'polygon','38032,10571 36692,9617 36315,10151 37653,11104 ','matrix(0.829038 0.559193 -0.559193 0.829038 32881.7 -19550.6)',NULL);
/*!40000 ALTER TABLE `kavling_peta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `komponen_biaya`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `komponen_biaya` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `kode_unik` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `urutan` int NOT NULL DEFAULT '0',
  `wajib` tinyint(1) NOT NULL DEFAULT '0',
  `aktif` tinyint(1) NOT NULL DEFAULT '1',
  `satuan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Rp',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `komponen_biaya_kode_unik_unique` (`kode_unik`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `komponen_biaya` WRITE;
/*!40000 ALTER TABLE `komponen_biaya` DISABLE KEYS */;
INSERT INTO `komponen_biaya` VALUES (2,'harga_rumah','HARGA RUMAH','',2,0,1,'Rp','2026-09-18 09:13:05','2026-09-18 09:13:05'),(6,'harga_rumah_6ac0fe605daf2','Harga Rumah','',3,0,1,'Rp','2026-10-03 13:08:48','2026-10-03 13:08:48');
/*!40000 ALTER TABLE `komponen_biaya` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `konfigurasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konfigurasi` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama_perusahaan` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `telp` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `hape` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `npwp_perusahaan` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `front_page` int NOT NULL,
  `folder_svg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `konfigurasi` WRITE;
/*!40000 ALTER TABLE `konfigurasi` DISABLE KEYS */;
INSERT INTO `konfigurasi` VALUES (1,'PUTERA ANUGERAH PROPERTINDO','Jl. Gedung Kirana Two Tower Lt.10 Unit A, Kelapa Gading,  Jakarta Utara, DKI Jakarta','global.konstruksi.abadi@gmail.com','081223555819','081211435527','',0,'/home/sidd4282/public_html/property.aplikasikavling.com');
/*!40000 ALTER TABLE `konfigurasi` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `konfigurasi_media`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konfigurasi_media` (
  `id` int NOT NULL AUTO_INCREMENT,
  `jenis_data` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_file` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `urutan` int NOT NULL,
  `jenis_download` int NOT NULL,
  `stt_aktif` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `konfigurasi_media` WRITE;
/*!40000 ALTER TABLE `konfigurasi_media` DISABLE KEYS */;
INSERT INTO `konfigurasi_media` VALUES (1,'Logo Login','Logo yang ditampilkan pada halaman login','JDqhkWXPv8RhzVYIuwRGduIjN.png',1,0,1),(4,'Logo Rekap','Logo Cetak Rekap pada menu pembayaran','cVsCSqwxFuJxdG9nBvfR1lndP.jpg',4,0,0),(5,'Background Rekap','Background Cetak Rekap pada menu pembayaran	','Screenshot 2025-11-25 200919.webp',5,0,0),(6,'fav icon','Icon kecil yang ditampilkan pada tab browser','O4i1lNXmQe9DPjYgbPpFSeine.png',3,0,1),(14,'Background booking','Background yang ada di tampilan booking','bXjiXfrzNQZ70VYeV82n9l41r.png',4,0,1),(15,'Background login','Background yang ditampilkan pada halaman login','3IotLM719kGWZrkY0s1sdH2IQ.png',5,0,1),(16,'Logo Aplikasi','Logo yang ditampilkan pada sidebar aplikasi setelah login','Gqfg03bQ1e54Lau7GTQUvf8GP.png',2,0,1);
/*!40000 ALTER TABLE `konfigurasi_media` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `konfigurasi_wa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konfigurasi_wa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `api_key` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `number_key` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `konfigurasi_wa` WRITE;
/*!40000 ALTER TABLE `konfigurasi_wa` DISABLE KEYS */;
/*!40000 ALTER TABLE `konfigurasi_wa` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `legal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `legal` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_kavling` int NOT NULL,
  `ukuran` int NOT NULL,
  `luas` int NOT NULL,
  `no_shm` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `atas_nama` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_pengajuan` date NOT NULL,
  `tgl_proses` date NOT NULL,
  `tgl_release` date NOT NULL,
  `tgl_serah_terima` date NOT NULL,
  `tgl_data` date NOT NULL,
  `status_legal` int NOT NULL,
  `lampiran` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stt_legal` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `legal` WRITE;
/*!40000 ALTER TABLE `legal` DISABLE KEYS */;
/*!40000 ALTER TABLE `legal` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `level_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `level_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `level_user` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `level_user` WRITE;
/*!40000 ALTER TABLE `level_user` DISABLE KEYS */;
INSERT INTO `level_user` VALUES (1,'Marketing'),(2,'Admin'),(3,'Manager'),(4,'Super Admin');
/*!40000 ALTER TABLE `level_user` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `listrik_air`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listrik_air` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_lokasi` int NOT NULL,
  `id_kavling` int NOT NULL,
  `norek_listrik` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto_listrik` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_listrik_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `norek_air` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto_air` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_air_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `listrik_air` WRITE;
/*!40000 ALTER TABLE `listrik_air` DISABLE KEYS */;
/*!40000 ALTER TABLE `listrik_air` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `log_aktivitas_pengguna`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_aktivitas_pengguna` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_user` int NOT NULL,
  `user_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `aktivitas` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=238 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `log_aktivitas_pengguna` WRITE;
/*!40000 ALTER TABLE `log_aktivitas_pengguna` DISABLE KEYS */;
/*!40000 ALTER TABLE `log_aktivitas_pengguna` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `lokasi_kavling`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lokasi_kavling` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama_kavling` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_singkat` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `urutan` int NOT NULL,
  `no_kwitansi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_bast` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_ppjb` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `reset_nomor` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `lokasi_kavling` WRITE;
/*!40000 ALTER TABLE `lokasi_kavling` DISABLE KEYS */;
INSERT INTO `lokasi_kavling` VALUES (1,'SAODA BERAU','SAODA','Berau',1,'0000/SAODA/MM/YYYY','0000/SAODA/MM/YYYY','0000/SAODA/MM/YYYY',2);
/*!40000 ALTER TABLE `lokasi_kavling` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `lokasi_kavling_perusahaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lokasi_kavling_perusahaan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_lokasi` int NOT NULL,
  `id_perusahaan` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `lokasi_kavling_perusahaan` WRITE;
/*!40000 ALTER TABLE `lokasi_kavling_perusahaan` DISABLE KEYS */;
INSERT INTO `lokasi_kavling_perusahaan` VALUES (31,1,2);
/*!40000 ALTER TABLE `lokasi_kavling_perusahaan` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `marketing_offline`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marketing_offline` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_marketing` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_marketing` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_kelamin` int NOT NULL,
  `alamat` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_telp` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pekerjaan` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sosmed` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_bank` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_rekening` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `atas_nama` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int NOT NULL,
  `foto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `marketing_offline` WRITE;
/*!40000 ALTER TABLE `marketing_offline` DISABLE KEYS */;
INSERT INTO `marketing_offline` VALUES (1,'M-0001','Borman',1,'Jl. Jelarai Raya, Tanjung Selor Hilir, Tanjung Selor, Bulungan, Kalimantan Utara',NULL,'082352456468','Karyawan Swasta','joe_brm88','Mandiri','','',1,''),(2,'M-0002','Heru',1,'',NULL,'78907890890','asdf','','','','',1,'');
/*!40000 ALTER TABLE `marketing_offline` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `master_svg`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `master_svg` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_lokasi` int NOT NULL,
  `header_xml` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `header_svg` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `polygon_svg` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `path_svg` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `footer_svg` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lebar` int NOT NULL,
  `tinggi` int NOT NULL,
  `ukuran_dashboard` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `master_svg` WRITE;
/*!40000 ALTER TABLE `master_svg` DISABLE KEYS */;
INSERT INTO `master_svg` VALUES (7,1,'<?xml version=\"1.0\" encoding=\"UTF-8\"?>','<svg xmlns=\"http://www.w3.org/2000/svg\" xml:space=\"preserve\" width=\"[[lebar]]\" height=\"[[tinggi]]\" version=\"1.1\" style=\"shape-rendering:geometricPrecision; text-rendering:geometricPrecision; image-rendering:optimizeQuality; fill-rule:evenodd; clip-rule:evenodd\" viewBox=\"0 0 40000 45000\">\n <defs>\n  <font id=\"FontID0\" horiz-adv-x=\"667\" font-variant=\"normal\" style=\"fill-rule:nonzero\" font-style=\"normal\" font-weight=\"400\">\n	<font-face font-family=\"Arial\">\n		<font-face-src>\n			<font-face-name name=\"Arial\" />\n		</font-face-src>\n	</font-face>\n   <missing-glyph><path d=\"M0 0z\" /></missing-glyph>\n   <glyph unicode=\"D\" horiz-adv-x=\"722\" d=\"M76.9967 0l0 716.002 246.687 0c55.6658,0 98.1504,-3.33073 127.489,-10.1694 40.9964,-9.49614 76.0045,-26.6813 104.989,-51.3429 37.8428,-31.9963 66.0123,-72.6384 84.6857,-122.316 18.8151,-49.6776 28.1695,-106.513 28.1695,-170.328 0,-54.3548 -6.34257,-102.509 -19.0277,-144.497 -12.6497,-42.024 -28.9845,-76.8549 -48.8272,-104.351 -19.9844,-27.4963 -41.6696,-49.1461 -65.3391,-64.843 -23.4923,-15.8033 -51.9807,-27.8152 -85.3235,-36.0003 -33.4845,-8.14967 -71.8234,-12.1536 -115.158,-12.1536l-258.345 0zm94.9968 84.0125l152.682 0c47.1618,0 84.1542,4.32287 110.977,13.1458 26.8585,8.85834 48.1894,21.1891 64.1698,37.1696 22.3584,22.5002 39.8271,52.8311 52.3351,90.8511 12.508,37.9846 18.8505,83.977 18.8505,138.155 0,75.0124 -12.3308,132.662 -36.8507,172.986 -24.4844,40.3586 -54.3193,67.3588 -89.5046,81.0006 -25.3348,9.85047 -66.1541,14.6694 -122.493,14.6694l-150.167 0 0 -547.977z\" />\n   <glyph unicode=\"3\" horiz-adv-x=\"556\" d=\"M41.9885 189.994l88.0164 12.0119c10.1694,-49.9965 27.1774,-85.9967 51.3429,-108.001 24.1655,-22.0041 53.8233,-32.9884 88.9731,-32.9884 41.6696,0 76.8549,14.3151 105.166,42.9807 28.3467,28.6656 42.52,64.1698 42.52,106.513 0,40.3232 -13.1812,73.6659 -39.6854,99.9929 -26.327,26.1498 -59.8115,39.331 -100.666,39.331 -16.6537,0 -37.3113,-3.33073 -62.1501,-9.85047l9.81504 77.0321c5.8465,-0.673234 10.6654,-1.02757 14.1733,-1.02757 37.6657,0 71.3273,9.85047 101.517,29.3388 29.9766,19.5238 45.0004,49.5004 45.0004,90.0007 0,32.1735 -11.0198,58.8548 -32.8467,80.0085 -21.8269,21.1537 -49.9965,31.6774 -84.5085,31.6774 -34.3349,0 -62.8233,-10.8426 -85.6424,-32.5278 -22.8545,-21.6498 -37.5239,-54.1422 -44.0082,-97.4771l-88.0164 15.9804c10.8426,58.9965 35.1853,104.847 73.347,137.34 37.9846,32.4924 85.5007,48.6854 142.159,48.6854 39.0121,0 75.0124,-8.36227 107.824,-25.1931 33.0239,-16.6537 58.1816,-39.4728 75.5085,-68.3155 17.5041,-29.0199 26.1852,-59.6698 26.1852,-92.1621 0,-30.827 -8.36227,-58.8548 -24.8388,-84.1896 -16.6891,-25.3348 -41.3507,-45.4964 -73.8431,-60.4847 42.3429,-9.6733 75.1541,-30.012 98.6819,-60.8391 23.3151,-30.6498 34.9727,-69.3431 34.9727,-115.513 0,-62.469 -22.8191,-115.654 -68.3155,-159.167 -45.6736,-43.4767 -103.324,-65.1619 -172.986,-65.1619 -62.8588,0 -115.017,18.8505 -156.509,56.339 -41.6696,37.5239 -65.3391,85.9967 -71.1856,145.667z\" />\n   <glyph unicode=\"R\" horiz-adv-x=\"722\" d=\"M79.0164 0l0 716.002 317.306 0c63.8509,0 112.359,-6.4843 145.525,-19.3466 33.1656,-12.8269 59.6698,-35.5042 79.477,-67.9966 19.8427,-32.4924 29.6931,-68.4927 29.6931,-107.824 0,-50.8469 -16.5119,-93.6858 -49.3587,-128.517 -32.8113,-34.831 -83.481,-56.8351 -152.151,-66.3312 25.1577,-11.9765 44.15,-23.9884 57.154,-35.6459 27.6734,-25.3348 53.8233,-57.1894 78.3431,-95.3511l123.84 -194.99 -118.347 0 -94.6779 148.997c-27.4963,43.1578 -50.3154,76.0045 -68.1383,98.8236 -18.0001,22.8545 -34.016,38.6932 -48.1894,47.835 -13.9962,9.00007 -28.4884,15.3426 -43.1578,19.0277 -10.6654,2.16143 -28.1695,3.33073 -52.654,3.33073l-109.666 0 0 -318.014 -94.9968 0zm94.9968 400.007l203.317 0c43.335,0 76.9967,4.50004 101.339,13.5001 24.3427,8.8229 42.8389,23.1734 55.3469,42.9807 12.6497,19.6655 18.9923,40.9964 18.9923,64.1698 0,33.8388 -12.1891,61.8312 -36.6735,83.6581 -24.4844,21.8624 -63.1777,32.6695 -116.009,32.6695l-226.313 0 0 -236.978z\" />\n   <glyph unicode=\"0\" horiz-adv-x=\"556\" d=\"M41.9885 353.341c0,84.5085 8.68117,152.824 26.0081,204.486 17.5041,51.839 43.335,91.6661 77.6699,119.517 34.1577,27.8152 77.351,41.6696 129.332,41.6696 38.3389,0 72.0006,-7.68904 101.162,-23.1734 29.0199,-15.5198 53.0083,-37.8428 71.6817,-67.0045 18.6734,-29.0199 33.3073,-64.4887 44.0082,-106.335 10.8072,-41.8468 16.1576,-98.3275 16.1576,-169.159 0,-84.0125 -8.68117,-152.009 -25.8309,-203.671 -17.1852,-51.839 -43.0161,-91.6661 -77.351,-119.658 -34.1577,-28.0278 -77.4927,-42.024 -129.828,-42.024 -68.847,0 -122.989,24.5199 -162.32,73.6659 -47.1618,60.0241 -70.6895,157.182 -70.6895,291.687zm90.0007 -0.354333c0,-117.816 13.6773,-196.159 41.1736,-234.817 27.4963,-38.835 61.5123,-58.1816 101.835,-58.1816 40.3232,0 74.3392,19.5238 101.835,58.3587 27.4963,38.9767 41.1736,117.143 41.1736,234.64 0,117.851 -13.6773,196.194 -41.1736,234.852 -27.3191,38.835 -61.654,58.1461 -102.828,58.1461 -40.3232,0 -72.6738,-17.1497 -96.8393,-51.3075 -30.1538,-43.5122 -45.1775,-124.194 -45.1775,-241.691z\" />\n   <glyph unicode=\"A\" horiz-adv-x=\"667\" d=\"M-1.49284 0l274.653 715.988 104.183 0 291.649 -715.988 -108.001 0 -82.8238 217.007 -301.496 0 -77.685 -217.007 -100.479 0zm205.983 294.003l244.021 0 -74.6706 198.49c-22.5074,60.3451 -39.5028,110.183 -51.3306,149.513 -9.84698,-46.6799 -23.0241,-92.4985 -39.5028,-137.829l-78.5175 -210.174z\" />\n   <glyph unicode=\"-\" horiz-adv-x=\"333\" d=\"M31.0042 215.01l0 87.981 271.986 0 0 -87.981 -271.986 0z\" />\n   <glyph unicode=\"L\" horiz-adv-x=\"556\" d=\"M73.0055 0l0 715.988 94.9961 0 0 -631.987 351.994 0 0 -84.0008 -446.99 0z\" />\n   <glyph unicode=\"I\" horiz-adv-x=\"277\" d=\"M93.0125 0l0 716.002 94.9968 0 0 -716.002 -94.9968 0z\" />\n   <glyph unicode=\"8\" horiz-adv-x=\"556\" d=\"M177.486 388.172c-36.4964,13.3229 -63.4966,32.4924 -81.1424,57.154 -17.5041,24.8388 -26.327,54.4965 -26.327,89.0086 0,52.1579 18.6379,95.8472 55.9847,131.316 37.4885,35.5042 87.166,53.3626 149.316,53.3626 62.3627,0 112.678,-18.1773 150.698,-54.4965 37.9846,-36.3546 56.9768,-80.5046 56.9768,-132.698 0,-33.1656 -8.64574,-62.1501 -26.0081,-86.67 -17.3269,-24.6616 -43.6539,-43.6539 -79.1581,-56.9768 43.8311,-14.3505 76.9967,-37.3468 99.8512,-69.3431 22.8191,-31.8191 34.3349,-69.8391 34.3349,-114.166 0,-61.158 -21.6852,-112.501 -64.843,-154.171 -43.335,-41.6696 -100.17,-62.5044 -170.682,-62.5044 -70.4769,0 -127.312,20.8348 -170.647,62.6816 -43.1578,41.8468 -64.843,94.0047 -64.843,156.509 0,46.4886 11.8347,85.5007 35.5042,116.824 23.6695,31.5002 57.3312,52.8311 100.985,64.1698zm-17.4686 149.316c0,-33.9806 10.8072,-61.654 32.3152,-83.1621 21.6852,-21.508 49.9965,-32.3152 85.1818,-32.3152 34.1577,0 61.8312,10.6654 83.3038,31.9963 21.508,21.3309 32.1735,47.4807 32.1735,78.4849 0,32.3506 -10.9843,59.4926 -33.1656,81.4967 -22.0041,22.0041 -49.8193,33.0239 -83.3392,33.0239 -33.8034,0 -61.654,-10.8426 -83.6581,-32.3506 -21.8269,-21.508 -32.8113,-47.1618 -32.8113,-77.1738zm-29.0199 -330.983c0,-25.1577 5.8465,-49.3232 17.5041,-72.851 11.6576,-23.3151 29.3388,-41.4925 53.0083,-54.3193 23.4923,-12.8269 48.8272,-19.3466 75.6502,-19.3466 42.3429,0 76.9967,13.5001 104.174,40.5003 27.1774,27.0002 40.6775,61.3351 40.6775,103.005 0,42.3429 -13.9962,77.351 -41.8468,104.989 -27.9923,27.6734 -63.3194,41.5279 -105.839,41.5279 -41.6696,0 -75.8274,-13.6773 -102.828,-40.9964 -27.0002,-27.3545 -40.5003,-61.5123 -40.5003,-102.509z\" />\n   <glyph unicode=\"F\" horiz-adv-x=\"610\" d=\"M81.9928 0l0 716.002 482.992 0 0 -84.0125 -387.995 0 0 -222.982 336.014 0 0 -84.0125 -336.014 0 0 -324.995 -94.9968 0z\" />\n   <glyph unicode=\"5\" horiz-adv-x=\"556\" d=\"M41.9885 188.009l92.0204 6.98037c6.83864,-44.8232 22.6419,-78.4849 47.339,-101.162 24.6616,-22.5002 54.8154,-33.8388 90.3196,-33.8388 42.8389,0 78.662,16.0159 107.824,47.835 29.0199,31.9963 43.5122,74.3392 43.5122,126.993 0,50.1736 -13.819,89.6818 -41.6696,118.666 -27.8506,29.0199 -64.6659,43.5122 -110.517,43.5122 -28.4884,0 -54.0004,-6.4843 -76.6423,-19.4883 -22.5002,-13.004 -40.1814,-29.8349 -53.1855,-50.4925l-82.9849 11.9765 68.9887 368.011 355.007 0 0 -84.0125 -284.849 0 -38.1617 -193.147c42.8389,30.1538 87.8393,45.1421 134.859,45.1421 62.3273,0 114.981,-21.6498 157.82,-64.9848 42.8389,-43.335 64.347,-99.0008 64.347,-166.997 0,-64.843 -18.8505,-120.828 -56.5162,-167.99 -45.8153,-58.0044 -108.497,-87.0243 -187.832,-87.0243 -64.9848,0 -117.993,18.3545 -159.167,54.8508 -41.1736,36.4964 -64.6659,84.8274 -70.5124,145.17z\" />\n   <glyph unicode=\"2\" horiz-adv-x=\"556\" d=\"M503.012 84.0125l0 -84.0125 -474.027 0c-0.6378,21.1537 2.83467,41.4925 10.3465,61.158 12.1536,32.1735 31.6774,63.9926 58.5005,95.174 26.823,31.1813 65.1619,67.1816 115.017,108.001 77.4927,63.8509 130.147,114.343 157.643,151.655 27.6734,37.3468 41.4925,72.6738 41.4925,106.017 0,34.831 -12.4725,64.1698 -37.4885,88.1582 -24.9805,23.8466 -57.6501,35.8231 -97.8315,35.8231 -42.4846,0 -76.5006,-12.6497 -102.013,-37.9846 -25.4766,-25.1577 -38.3035,-60.1658 -38.6578,-104.989l-90.0007 9.00007c6.1654,67.3234 29.516,118.666 69.8391,153.993 40.5003,35.327 94.6779,53.0083 162.852,53.0083 68.6344,0 123.166,-19.0277 163.135,-57.1894 40.1814,-38.1617 60.1658,-85.5007 60.1658,-141.84 0,-28.6656 -5.81107,-56.8351 -17.6458,-84.4731 -11.6576,-27.8506 -31.1813,-57.0123 -58.3233,-87.6621 -27.3545,-30.5081 -72.5321,-72.6738 -135.533,-126.001 -52.8311,-44.3626 -86.8117,-74.3392 -101.8,-90.1779 -15.0237,-15.8387 -27.3545,-31.6774 -37.1696,-47.6579l351.499 0z\" />\n   <glyph unicode=\"C\" horiz-adv-x=\"722\" d=\"M586.989 251.152l94.9968 -23.9884c-19.8072,-77.8471 -55.4886,-136.985 -106.973,-177.84 -51.5201,-40.8192 -114.521,-61.3351 -189.001,-61.3351 -76.9967,0 -139.678,15.6615 -188.009,47.1618 -48.3311,31.3585 -85.0046,76.8549 -110.162,136.348 -25.1577,59.6698 -37.8428,123.485 -37.8428,191.836 0,74.5163 14.1733,139.501 42.6618,194.99 28.5238,55.5241 69.0242,97.6897 121.501,126.497 52.5122,28.8427 110.339,43.1933 173.34,43.1933 71.6817,0 131.847,-18.1773 180.497,-54.6737 48.8272,-36.4964 82.8432,-87.6621 102.013,-153.674l-93.0125 -22.0041c-16.5119,52.0162 -40.6775,90.0007 -72.1777,113.67 -31.5002,23.8466 -71.1502,35.6814 -118.985,35.6814 -54.8508,0 -100.843,-13.1812 -137.659,-39.5082 -36.8507,-26.327 -62.8588,-61.8312 -77.6699,-106.158 -14.9883,-44.5043 -22.5002,-90.355 -22.5002,-137.517 0,-60.8391 8.8229,-113.989 26.5041,-159.344 17.6458,-45.4964 45.1421,-79.3353 82.4888,-101.835 37.3468,-22.5002 77.6699,-33.6617 121.182,-33.6617 52.9729,0 97.6543,15.3426 134.328,45.8508 36.6735,30.6498 61.4769,76.0045 74.4809,136.312z\" />\n   <glyph unicode=\"N\" horiz-adv-x=\"722\" d=\"M75.9912 0l0 715.988 97.3502 0 375.65 -561.996 0 561.996 91.0057 0 0 -715.988 -97.3215 0 -375.678 561.996 0 -561.996 -91.0057 0z\" />\n   <glyph unicode=\"K\" horiz-adv-x=\"666\" d=\"M72.9927 0l0 716.002 94.9968 0 0 -355.007 355.68 355.007 128.34 0 -300.333 -290.341 313.337 -425.661 -125.009 0 -254.837 361.349 -117.178 -113.351 0 -247.998 -94.9968 0z\" />\n   <glyph unicode=\"H\" horiz-adv-x=\"722\" d=\"M81.0006 0l0 716.002 94.9968 0 0 -295.018 369.995 0 0 295.018 94.9968 0 0 -716.002 -94.9968 0 0 337.007 -369.995 0 0 -337.007 -94.9968 0z\" />\n   <glyph unicode=\"7\" horiz-adv-x=\"556\" d=\"M46.9846 622.989l0 84.0125 463.008 0 0 -67.9966c-45.4964,-48.5083 -90.8157,-112.997 -135.497,-193.502 -44.8232,-80.5046 -79.3353,-163.348 -103.82,-248.494 -17.5041,-59.8469 -28.8427,-125.682 -33.6617,-197.009l-90.0007 0c0.992134,56.339 11.9765,124.513 33.1656,204.344 21.1537,79.9731 51.3075,157.005 90.8157,231.167 39.5082,74.162 81.4967,136.666 126.001,187.478l-350.011 0z\" />\n   <glyph unicode=\"E\" horiz-adv-x=\"666\" d=\"M79.0164 0l0 716.002 516.973 0 0 -84.0125 -421.976 0 0 -220.006 394.976 0 0 -83.977 -394.976 0 0 -243.994 438.984 0 0 -84.0125 -533.981 0z\" />\n   <glyph unicode=\"4\" horiz-adv-x=\"556\" d=\"M323.01 0l0 171.001 -310.999 0 0 81.0006 326.979 464 72.0006 0 0 -464 97.0165 0 0 -81.0006 -97.0165 0 0 -171.001 -87.981 0zm0 252.002l0 321.983 -224.506 -321.983 224.506 0z\" />\n   <glyph unicode=\"B\" horiz-adv-x=\"666\" d=\"M72.9927 0l0 716.002 268.691 0c54.6382,0 98.4693,-7.15754 131.635,-21.6852 33.0239,-14.4922 58.8548,-36.8153 77.5282,-66.969 18.8151,-30.012 28.1695,-61.5123 28.1695,-94.5007 0,-30.5081 -8.36227,-59.3509 -24.8388,-86.3511 -16.5119,-27.0002 -41.5279,-48.8272 -75.0124,-65.4808 43.335,-12.6851 76.6778,-34.3349 99.8512,-65.0202 23.3151,-30.5081 34.9727,-66.6501 34.9727,-108.32 0,-33.6617 -7.15754,-64.843 -21.3309,-93.6858 -14.1733,-28.8073 -31.642,-50.9886 -52.4768,-66.6501 -20.8348,-15.5198 -47.0201,-27.3545 -78.3431,-35.327 -31.5002,-8.00794 -70.0163,-12.0119 -115.654,-12.0119l-273.191 0zm94.9968 414.995l154.844 0c41.9885,0 72.1777,2.83467 90.3196,8.32684 24.1655,7.19297 42.3429,19.1694 54.4965,35.8586 12.1891,16.6537 18.3545,37.4885 18.3545,62.6462 0,23.8466 -5.66934,44.8232 -17.1852,62.8233 -11.3032,18.1773 -27.638,30.6853 -48.8272,37.3468 -21.1537,6.66147 -57.5083,9.9922 -108.816,9.9922l-143.186 0 0 -216.994zm0 -330.983l178.336 0c30.6853,0 52.1579,1.1693 64.6659,3.47247 21.6852,3.86224 40.0043,10.3465 54.6737,19.5238 14.6694,9.1418 26.6813,22.5002 36.1775,40.0043 9.49614,17.5041 14.1733,37.6657 14.1733,60.4847 0,26.823 -6.83864,49.9965 -20.6931,69.8391 -13.6418,19.8427 -32.6695,33.6617 -56.9768,41.6696 -24.1655,8.00794 -59.1737,11.9765 -104.67,11.9765l-165.686 0 0 -246.97z\" />\n   <glyph unicode=\"1\" horiz-adv-x=\"556\" d=\"M372.015 0l-88.0164 0 0 560.343c-21.1537,-20.3387 -49.0043,-40.5003 -83.3392,-60.6619 -34.3349,-20.197 -65.3391,-35.3625 -92.6582,-45.3547l0 85.0046c49.1815,22.9962 92.1621,50.9886 129.013,84.0125 36.8153,32.8113 63.0005,64.6659 78.3077,95.67l56.6934 0 0 -719.014z\" />\n   <glyph unicode=\"9\" horiz-adv-x=\"556\" d=\"M54.9926 166.005l84.0125 6.98037c7.15754,-39.6499 20.8348,-68.3155 40.9964,-86.1385 20.1616,-17.8584 45.9925,-26.8585 77.6699,-26.8585 27.0002,0 50.6697,6.1654 71.1502,18.6734 20.5159,12.3308 37.1696,28.8427 49.9965,49.6776 12.8623,20.6576 23.6695,48.65 32.5278,83.8353 8.8229,35.1499 13.1458,71.0084 13.1458,107.505 0,3.8268 -0.141733,9.81504 -0.496067,17.6458 -17.5041,-27.9923 -41.4925,-50.8114 -71.8234,-68.1738 -30.3309,-17.4686 -63.3548,-26.1498 -98.6819,-26.1498 -59.1737,0 -109.17,21.508 -150.167,64.4887 -40.8192,42.8389 -61.3351,99.4968 -61.3351,169.832 0,72.6738 21.3309,130.997 64.1698,175.36 42.6618,44.15 96.1661,66.3312 160.69,66.3312 46.3114,0 88.8314,-12.508 127.489,-37.6657 38.4806,-25.0159 67.6777,-60.6973 87.6621,-107.186 19.9844,-46.3114 30.012,-113.493 30.012,-201.332 0,-91.4889 -9.85047,-164.34 -29.6931,-218.482 -19.8072,-54.3548 -49.5004,-95.5283 -88.6542,-123.84 -39.1539,-28.3467 -85.0046,-42.52 -137.659,-42.52 -56.0201,0 -101.658,15.5198 -137.162,46.6657 -35.327,31.1813 -56.6934,75.0124 -63.8509,131.351zm359.011 315.817c0,50.3508 -13.3229,90.355 -40.0043,119.836 -26.5041,29.516 -58.8194,44.3271 -96.8393,44.3271 -39.331,0 -73.3116,-15.8033 -101.977,-47.6579 -28.8427,-31.8191 -43.1933,-73.1699 -43.1933,-123.84 0,-45.4964 13.6773,-82.4888 40.8547,-110.836 27.3191,-28.4884 61.3351,-42.6618 101.835,-42.6618 40.6421,0 73.9848,14.1733 100.17,42.6618 26.1498,28.3467 39.1539,67.8549 39.1539,118.17z\" />\n   <glyph unicode=\"J\" horiz-adv-x=\"500\" d=\"M28.9955 203.342l85.0056 11.6556c2.32538,-54.8331 12.4882,-92.3262 30.6606,-112.652 18.1724,-20.182 43.4932,-30.3448 75.6754,-30.3448 23.6557,0 44.1535,5.51201 61.3212,16.3351 17.1676,10.9953 29.1677,25.8376 35.6846,44.498 6.4881,18.6605 9.64603,48.6608 9.64603,89.6564l0 493.498 95.0248 0 0 -487.813c0,-59.8283 -7.1771,-106.164 -21.6748,-139.178 -14.4977,-32.8424 -37.3496,-57.8187 -68.8428,-75.1586 -31.3209,-17.1676 -68.1538,-25.8376 -110.326,-25.8376 -62.8427,0 -110.843,18.0002 -144.174,54.1728 -33.3305,36.1726 -49.321,89.8286 -48.0005,161.169z\" />\n   <glyph unicode=\"G\" horiz-adv-x=\"777\" d=\"M411.984 280.986l0 84.0125 303.026 0 0 -265.325c-46.524,-36.9924 -94.5007,-65.0202 -144.001,-83.6581 -49.5004,-18.6734 -100.347,-28.0278 -152.328,-28.0278 -70.3352,0 -134.186,15.0237 -191.694,45.1775 -57.3312,30.012 -100.808,73.6659 -129.97,130.501 -29.3388,57.0123 -44.0082,120.651 -44.0082,190.844 0,69.662 14.4922,134.647 43.6539,195.167 29.1616,60.3076 71.0084,105.166 125.682,134.328 54.6382,29.3388 117.639,44.0082 189.001,44.0082 51.6618,0 98.5047,-8.36227 140.316,-25.1931 41.8468,-16.8308 74.6581,-40.146 98.3275,-69.9809 23.8466,-30.012 41.8468,-69.1659 54.1776,-117.355l-85.5007 -23.3151c-10.8426,36.3192 -24.1655,64.9848 -40.0043,85.9967 -15.9804,20.8348 -38.6578,37.4885 -68.3155,49.9965 -29.516,12.508 -62.3627,18.8505 -98.5047,18.8505 -43.1578,0 -80.5046,-6.6969 -112.182,-19.8427 -31.5002,-13.1812 -56.8351,-30.5081 -76.3234,-52.1579 -19.3466,-21.508 -34.3349,-45.1775 -45.0004,-70.8313 -18.1773,-44.5043 -27.3191,-92.5165 -27.3191,-144.355 0,-63.9926 10.9843,-117.497 32.8113,-160.655 22.0041,-43.0161 54.0004,-75.0124 95.8472,-95.8472 41.9885,-20.8348 86.4928,-31.3231 133.655,-31.3231 40.9964,0 81.0006,8.00794 120.013,23.8466 38.9767,15.9804 68.4927,32.8113 88.6542,50.9886l0 134.151 -210.013 0z\" />\n   <glyph unicode=\"6\" horiz-adv-x=\"556\" d=\"M499.008 540.996l-87.0243 -6.98037c-7.83077,34.4766 -18.9923,59.6343 -33.4845,75.3313 -23.8466,25.1577 -53.3272,37.6657 -88.3353,37.6657 -28.1695,0 -53.15,-7.83077 -74.6581,-23.5277 -27.6734,-20.1616 -49.3232,-49.5004 -65.5163,-88.1582 -15.9804,-38.835 -24.3073,-94.0047 -24.9805,-165.509 21.1537,32.1735 47.1618,56.1973 77.8116,71.6817 30.6853,15.6615 62.6816,23.4923 96.3433,23.4923 58.6776,0 108.674,-21.6498 149.989,-64.8076 41.1736,-43.1933 61.8312,-98.859 61.8312,-167.352 0,-45.0004 -9.63787,-86.67 -28.9845,-125.328 -19.4883,-38.6578 -45.9925,-68.1738 -80.0085,-88.6542 -33.8388,-20.5159 -72.3195,-30.8624 -115.336,-30.8624 -73.1699,0 -132.981,27.0002 -179.328,80.8589 -46.1697,53.8233 -69.3431,142.655 -69.3431,266.317 0,138.332 25.6892,238.998 76.8549,301.821 44.646,54.6737 104.812,82.0282 180.675,82.0282 56.3036,0 102.65,-15.8387 138.651,-47.339 36.0003,-31.5002 57.6855,-75.0124 64.843,-130.678zm-360.003 -308.979c0,-30.3664 6.4843,-59.3509 19.3112,-87.0243 12.8623,-27.6734 30.8624,-48.65 53.6815,-63.1422 22.9962,-14.5277 47.339,-21.8624 73.1699,-21.8624 37.4885,0 69.4848,15.0237 95.9889,45.0004 26.5041,30.012 39.8271,70.6895 39.8271,122.174 0,49.5004 -13.1458,88.5125 -39.331,117.001 -26.1498,28.4884 -59.4926,42.8389 -99.9929,42.8389 -39.6499,0 -73.4888,-14.3505 -101.162,-42.8389 -27.6734,-28.4884 -41.4925,-65.8352 -41.4925,-112.147z\" />\n  </font>\n  <style type=\"text/css\">\n   \n    @font-face { font-family:\"Arial\";font-variant:normal;font-style:normal;font-weight:normal;src:url(\"#FontID0\") format(svg)}\n    .fil3 {fill:#332C2B}\n    .fil1 {fill:#FEFEFE;fill-rule:nonzero}\n    .fil4 {fill:#EEEEEF;fill-rule:nonzero}\n    .fil2 {fill:#C9E4CC;fill-rule:nonzero}\n    .fil0 {fill:black;fill-rule:nonzero}\n    .fnt1 {font-weight:normal;font-size:282.22px;font-family:\'Arial\'}\n    .fnt0 {font-weight:normal;font-size:348.33px;font-family:\'Arial\'}\n   \n  </style>\n </defs>\n <g id=\"Layer_x0020_1\">\n  <metadata id=\"CorelCorpID_0Corel-Layer\" />\n  <g id=\"_2177887447856\">\n   <path class=\"fil0\" d=\"M1486 31850l4744 3664c3554,2459 7086,4931 10624,7414l-21 29 -6476 -4545 -4152 -2863 -4741 -3671 22 -28zm5655 3802l0 1 -30 -20 1 -1 -929 -648 10 -14 5060 -7578c1727,-2592 3461,-5169 5205,-7750 734,-1115 1460,-2199 2214,-3299l2706 -4087 7266 -10845c3476,2587 6952,5174 10425,7765l-5433 7630 -3852 5810 -14694 18581c-2650,-1847 -5300,-3696 -7949,-5545zm-622 4052l1196 -1814 38 -319 -2345 -1651 -4464 -3363 22 -28 4468 3359 2356 1666 -41 349 -1200 1821 -30 -20zm10031 3875l-7493 -5049 -512 130 -712 438 -734 1126 -30 -19 739 -1133c241,-148 482,-296 723,-445 178,-45 355,-90 532,-135l7506 5058 -19 29z\" />\n   <path class=\"fil1\" d=\"M13563 40089l14729 -18626 4170 -6177 4064 -5767 -7646 -5111 -21132 31624 433 303 444 -672c1636,1203 3271,2406 4907,3609l-395 520 426 297z\" />\n   <path class=\"fil0\" d=\"M33630 12671l-6665 -4450c689,-1028 1377,-2056 2066,-3085 2252,1506 4505,3012 6757,4519l-2144 3026 -14 -10zm-24713 22555l1876 -2815c1728,1274 3457,2548 5185,3821 -699,882 -1397,1764 -2095,2647 -1659,-1212 -3318,-2425 -4976,-3639l10 -14zm2174 -3267l2045 -3072c1827,1346 3655,2692 5482,4037l-2322 2892c-1739,-1280 -3477,-2561 -5214,-3843l9 -14zm2333 -3517l2070 -3085c1910,1402 3821,2803 5731,4204 -776,981 -1554,1961 -2331,2941 -1827,-1348 -3654,-2697 -5480,-4046l10 -14zm2366 -3516l2065 -3084c1994,1477 3989,2953 5983,4429 -752,972 -1504,1944 -2257,2914 -1933,-1415 -3868,-2829 -5800,-4245l9 -14zm2374 -3538l2039 -3080c2100,1547 4199,3094 6299,4640 -777,963 -1554,1925 -2332,2887 -2005,-1477 -4010,-2956 -6015,-4433l9 -14zm10742 -1863l-6334 -4678 -2024 3049 6266 4575 1101 -1434 991 -1512zm-6043 -5201l1453 -2156c2198,1471 4394,2944 6590,4417 -544,827 -1089,1653 -1634,2480 -2139,-1576 -4278,-3152 -6418,-4727l9 -14zm1762 -2611l2034 -3072c2228,1494 4455,2988 6681,4484 -709,1015 -1417,2030 -2126,3046 -2198,-1483 -4398,-2964 -6599,-4444l10 -14z\" />\n   <path class=\"fil2\" d=\"M27384 3354l1356 906 76 -113c2657,1778 5314,3557 7970,5337l-74 104 1341 955 968 -1360 -10368 -7722 -1269 1893zm-16582 29108l-1847 2770 4921 3599 2052 -2593 -5126 -3776zm2343 -3525l-2015 3027 5160 3804 2278 -2838 -5423 -3993zm2358 -3530l-2041 3040 5425 4007 2288 -2886 -5672 -4161zm2360 -3514l-2034 3039 5745 4205 2215 -2859 -5926 -4385zm2349 -3534l-2010 3035 5962 4393 2287 -2832 -6239 -4596zm2366 -3551l6376 4708 -1013 1542 -1120 1461c-2107,-1538 -4214,-3077 -6321,-4615 688,-1035 1376,-2071 2063,-3107l15 11zm1747 -2591l-1423 2112 6361 4686 1595 -2421 -6533 -4377zm-10630 27964l12399 -15644 2439 -3076 3849 -5801 4355 -6166 -7912 -5299 -21208 31746 102 71 21151 -31653c2569,1716 5138,3432 7705,5151l-4090 5792 -4164 6181 -14729 18627 103 71zm-5377 -3751l342 -536c1545,1141 3091,2281 4637,3420l-303 379 114 79 375 -493 -4849 -3566 -424 642 108 75zm4648 3243l281 -352 -4578 -3377 -322 506 4619 3223zm13703 -30983l-2005 3028 6541 4404 2086 -2988 -6622 -4444zm345 -479l6621 4422 2103 -2968 -6698 -4480 -2026 3026z\" />\n   <path class=\"fil0\" d=\"M33590 12466l-6389 -4303c625,-928 1249,-1858 1873,-2787 2162,1437 4323,2874 6484,4312 -651,929 -1303,1858 -1954,2787l-14 -9zm-24428 22741l1659 -2541c1634,1198 3268,2397 4903,3594 -633,804 -1265,1608 -1898,2412 -1558,-1149 -3116,-2300 -4673,-3451l9 -14zm2169 -3273l1845 -2798c1723,1263 3446,2526 5169,3787 -694,881 -1389,1763 -2082,2645 -1648,-1206 -3295,-2412 -4941,-3620l9 -14zm4231 -6322l5416 3980c-698,886 -1397,1771 -2095,2656 -1744,-1277 -3487,-2554 -5229,-3833 630,-938 1262,-1876 1893,-2814l15 11zm440 -713l1888 -2805c1912,1396 3822,2794 5734,4191 -702,894 -1404,1788 -2107,2683 -1841,-1352 -3683,-2703 -5524,-4055l9 -14zm2389 -3554l1877 -2756c1995,1456 3990,2914 5985,4370 -697,887 -1395,1774 -2093,2661 -1927,-1421 -3853,-2841 -5779,-4261l10 -14zm2334 -3524l1872 -2783c2048,1501 4095,3002 6141,4504l-1059 1590 -910 1137c-2017,-1479 -4035,-2957 -6053,-4434l9 -14zm3676 -5411l6304 4213c-493,734 -988,1469 -1482,2204 -2043,-1500 -4087,-2997 -6132,-4494 432,-644 863,-1289 1295,-1933l15 10zm2346 -3516l6340 4253c-641,924 -1281,1848 -1921,2772 -2105,-1415 -4210,-2829 -6316,-4243 627,-930 1255,-1861 1882,-2792l15 10z\" />\n   <g transform=\"matrix(0.799715 0.60038 -0.60038 0.799715 2054.45 4899.07)\">\n    <text x=\"20000\" y=\"22500\" class=\"fil3 fnt0\">JALAN</text>\n   </g>\n   <g transform=\"matrix(0.799715 0.60038 -0.60038 0.799715 9220.25 9968.17)\">\n    <text x=\"20000\" y=\"22500\" class=\"fil3 fnt0\">JALAN</text>\n   </g>\n   <path class=\"fil2\" d=\"M18374 16832l1360 908 436 -653 -1357 -907c-146,217 -292,435 -439,652zm9089 -8535l1821 -2739 -200 -133 -1834 2729 213 143zm-13360 28884l-789 1069 506 373 1854 -2356 -391 -286 -985 1344 -195 -144zm-4581 -2461l1421 -1922 -113 -82 -1308 2004zm8239 -2181l-1947 2657 442 323 2039 -2589 -534 -391zm-6279 -518l1947 -2657 -244 -178 -1815 2753 112 82zm9335 -2504l-1957 2670 16 12 2052 -2600 -111 -82zm-6857 -921l1961 -2676 -365 -269 -1854 2756 258 189zm9373 -2480l-1975 2691 153 112 2063 -2627 -241 -176zm-6867 -899l1968 -2682 -535 -391 -1858 2761 425 312zm9374 -2516l-1965 2665 278 205 2050 -2605 -363 -265zm-6847 -935l1948 -2642 -665 -485 -1847 2712 564 415zm9350 -2470l-1946 2657 366 268 894 -1107 1033 -1563 -347 -255zm-7364 -1311l1949 -2661 -322 -236 -1842 2739 215 158zm9677 -1353l-6260 -4183 -1257 1875 6075 4452 1442 -2144zm1857 -3828l-1841 2741 484 325 1882 -2714 -525 -352zm-7396 -990l1818 -2752 -193 -129 -1843 2734 218 147zm9756 -2539l-1859 2761 581 391 1913 -2730 -635 -422zm-4931 13040l-1338 -887 -40 60 -802 1009 1275 1008 718 -908 187 -282zm4203 -6285l-1324 -942 -416 587 -458 693 1345 892 315 -474 538 -756z\" />\n  </g>\n  <polygon class=\"fil4\" points=\"9700,35582 10481,34516 9986,34152 9201,35213 \" />\n  <polygon class=\"fil4\" points=\"14613,40822 13764,40151 13724,40201 \" />\n  ','<g xmlns=\"http://www.w3.org/2000/svg\">\n   <polygon class=\"fil4\" points=\"[[1]]\" style=\"fill:[[2]]\" />\n   <g transform=\"[[3]]\">\n    <text x=\"20000\" y=\"22500\" class=\"fil3 fnt1\">[[4]]</text>\n   </g>\n  </g>\n  ','<g xmlns=\"http://www.w3.org/2000/svg\">\n   <path class=\"fil4\" d=\"[[1]]\" style=\"fill:[[2]]\" />\n   <g transform=\"[[3]]\">\n    <text x=\"20000\" y=\"22500\" class=\"fil3 fnt1\">[[4]]</text>\n   </g>\n  </g>\n  ','</g>\n</svg>',400,450,100);
/*!40000 ALTER TABLE `master_svg` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_parent` int NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `route_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `urutan` int NOT NULL,
  `lihat` int NOT NULL,
  `tambah` int NOT NULL,
  `edit` int NOT NULL,
  `hapus` int NOT NULL,
  `kategori` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'penjualan',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (3,0,'Siteplan','#','fas fa-map-marked-alt',1001,1,0,0,0,'penjualan'),(5,0,'Booking','pengajuan-hold.index','fa-bookmark',30,1,0,1,1,'penjualan'),(6,0,'Pembayaran','pembayaran.index','fa-money-bill-wave',1,1,1,1,1,'keuangan'),(7,0,'Transaksi','#','fas fa-tag',1002,1,0,0,0,'penjualan'),(8,0,'Customer','#','fas fa-users',1005,1,1,1,1,'penjualan'),(13,0,'Legal','#','fa-scale-balanced',1006,1,0,0,0,'penjualan'),(14,0,'Keuangan','#','fas fa-money-bill',7,1,0,0,0,'keuangan'),(17,0,'Master Data','#','fas fa-database',11,1,0,0,0,'master_data'),(19,0,'Pengaturan','#','fas fa-cogs',11,1,0,0,0,'pengaturan'),(20,0,'Siteplan Penjualan','siteplan-penjualan.index','fa-map-location-dot',20,1,0,0,0,'penjualan'),(23,0,'Proses Bank','wawancara.index','fa-building-columns',60,1,1,1,1,'penjualan'),(24,0,'SP3K','acc-bank.index','fa-file-circle-check',70,1,1,1,1,'penjualan'),(25,0,'Akad','akad.index','fa-handshake',80,1,1,1,1,'penjualan'),(26,0,'Pindah Unit','pindah-unit.index','fa-arrows-rotate',90,1,1,1,1,'penjualan'),(27,0,'Pembelian Cancel','pembelian-cancel.index','fa-ban',1003,1,1,1,1,'penjualan'),(28,0,'Ganti Nama','ganti-nama.index','fa-user-pen',100,1,1,1,1,'penjualan'),(29,0,'Customer','customer.index','fa-users',1,1,1,1,1,'master_data'),(31,0,'Upload File','upload-file.index','fa-cloud-arrow-up',1003,1,1,1,1,'penjualan'),(32,0,'Arsip Customer','arsip-customer.index','fa-box-archive',5,1,0,0,1,'master_data'),(35,0,'Marketing','marketing-offline.index','fa-user-tie',0,1,1,1,1,'master_data'),(45,0,'Listrik & Air','listrik-air.index','fa-plug',2,1,1,1,1,'legalitas'),(46,0,'Pemberkasan','pengajuan-berkas.index','fa-folder-open',50,1,1,1,1,'penjualan'),(47,0,'Pemasukan','pemasukan.index','fa-arrow-down-long',4,1,1,1,1,'keuangan'),(48,0,'Pengeluaran','pengeluaran.index','fa-arrow-up-long',5,1,1,1,1,'keuangan'),(49,0,'Hutang','hutang.index','fa-money-bill-transfer',6,1,1,1,1,'keuangan'),(50,0,'Piutang','piutang.index','fa-file-invoice-dollar',7,1,1,1,1,'keuangan'),(51,0,'COA','kategori-transaksi.index','fa-book',9,1,1,1,1,'keuangan'),(52,0,'Transfer Antar Rekening','mutasi-saldo.index','fa-right-left',8,1,1,1,1,'keuangan'),(53,0,'Laporan Keuangan','laporan-arus-kas.index','fa-chart-line',10,1,0,0,0,'keuangan'),(56,0,'Lokasi Perumahan','lokasi-kavling.index','fa-location-dot',1,1,1,1,1,'master_data'),(57,0,'Stok Unit','kavling.index','fa-house',2,1,1,1,1,'master_data'),(61,0,'Bank Transaksi','bank-transaksi.index','fa-building-columns',7,1,1,1,1,'master_data'),(64,0,'Pengaturan Aplikasi','pengaturan-profil.index','fa-sliders',1,1,1,1,1,'pengaturan'),(65,0,'Pengaturan Media','pengaturan-media.index','fa-images',99,0,1,1,1,'pengaturan'),(66,0,'Pengaturan Pengguna','pengaturan-pengguna.index','fa-users-gear',2,1,1,1,1,'pengaturan'),(67,0,'Hak Akses','hak-akses.index','fa-user-shield',3,1,0,1,0,'pengaturan'),(69,0,'List Penjualan','list-penjualan.index','fa-list-check',5,1,1,1,1,'pengaturan'),(72,0,'Perusahaan','perusahaan.index','fa-building',3,1,1,1,1,'master_data'),(73,0,'Bank KPR','bank-kpr.index','fa-landmark',8,1,1,1,1,'master_data'),(75,0,'Notaris','notaris.index','fa-scale-balanced',10,1,1,1,1,'master_data'),(77,0,'Log Aktivitas','log-aktivitas.index','fa-clock-rotate-left',6,1,0,0,0,'pengaturan'),(82,0,'BPHTB & SSP','bphtb-ssp.index','fa-file-invoice',3,1,1,1,1,'legalitas'),(86,0,'SPR','spr.index','fa-file-signature',40,1,1,1,1,'penjualan'),(87,0,'Kategori Retensi','retensi.index','fa-shield-halved',3,1,1,1,1,'keuangan'),(88,0,'Retensi','keuangan-retensi.index','fa-vault',2,1,0,0,0,'keuangan'),(90,0,'BAST','bast.index','fa-key',85,1,1,1,1,'penjualan'),(91,0,'Beranda','beranda.index','fa-gauge-high',10,1,0,0,0,'penjualan'),(92,0,'Mutasi Transaksi','#','fas fa-exchange-alt',1004,1,1,1,1,'penjualan'),(93,0,'Jenis Berkas','jenis-berkas.index','fa-file-lines',100,1,1,1,1,'pengaturan'),(96,0,'Cetak berkas','cetak-berkas','fas fa-print',1003,1,0,0,0,'penjualan'),(97,0,'Pengaturan Template','pengaturan-template.index','fa-file-word',3,1,1,1,1,'pengaturan'),(98,0,'Berkas Booking','berkas-booking.index','fa-file-circle-plus',102,1,1,1,1,'master_data'),(99,0,'Laporan','laporan.index','fa-chart-column',8,1,0,0,0,'laporan'),(100,0,'Manajemen Menu','manajemen-menu.index','fa-sitemap',100,1,0,1,0,'pengaturan'),(101,0,'Dashboard','laporan-dashboard.index','fa-chart-pie',0,1,0,0,0,'laporan'),(127,0,'Dashboard','master-data-dashboard.index','fa-chart-simple',-1,1,0,0,0,'master_data'),(128,0,'Dashboard','keuangan-dashboard.index','fa-chart-simple',0,1,0,0,0,'keuangan');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `menu_panduan_aplikasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_panduan_aplikasi` (
  `id` int NOT NULL AUTO_INCREMENT,
  `judul` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `link_yt` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `menu_panduan_aplikasi` WRITE;
/*!40000 ALTER TABLE `menu_panduan_aplikasi` DISABLE KEYS */;
INSERT INTO `menu_panduan_aplikasi` VALUES (1,'Cara Login Aplikasi','https://youtu.be/1tuArib7Q_g','Panduan langkah awal login ke dalam aplikasi'),(2,'Panduan Cara Ganti Password','','Panduan mengganti password akun pengguna'),(3,'Panduan Pengaturan Profile Aplikasi','https://youtu.be/NfEt6n0mNhI','Panduan mengatur dan memperbarui data profil pengguna'),(4,'Penjelasan Menu Siteplan','https://youtu.be/qif2sXy3Q9A','Penjelasan fungsi dan penggunaan menu siteplan'),(5,'Panduan Booking Unit oleh Marketing','https://youtu.be/MpeVVoaysBM','Panduan proses booking unit oleh marketing'),(6,'Verifikasi Pengajuan Booking / Hold','https://youtu.be/PfftDN_RGvw','Panduan verifikasi pengajuan booking atau hold unit'),(7,'Menu Data Customer, Edit Dan Cetak','https://youtu.be/2IlV-7I6Rk8','Panduan pengelolaan data customer termasuk edit dan cetak'),(8,'Penjelasan Dashboard','https://youtu.be/BHjrMHMqZiQ','Penjelasan tampilan dan fungsi dashboard aplikasi'),(9,'Pengajuan Komplen Customer','https://youtu.be/qNilx7ssoFc','Panduan pengajuan dan penanganan komplen customer'),(10,'Ganti Nama Customer','https://youtu.be/WoLX7cWz6SE','Panduan proses penggantian nama customer'),(11,'Panduan Pengisisan Wawancara & SP3K','https://youtu.be/mlm4NIGnZy8','Panduan pengisian data wawancara dan SP3K'),(12,'Panduan Pindah Lokasi Unit','https://youtu.be/Qp-ZlYh4OpI','Panduan proses pemindahan lokasi unit'),(13,'Serat Terima Kunci','https://youtu.be/HQTf3Pr9XWI','Panduan proses serah terima kunci kepada customer'),(14,'Pembelian Cancel','https://youtu.be/M4t-ZkIWT7I','Panduan pembatalan pembelian unit'),(15,'BAST (Berita Acara Serah Terima)','https://youtu.be/9B8ZgiR-ssA','Panduan pembuatan dan pengelolaan berita acara serah terima'),(16,'Input Rekening Listrik dan Air','https://youtu.be/tGLKqG82ND8','Panduan input data rekening listrik dan air'),(17,'Pengisian kelengkapan Legalitas','https://youtu.be/ZPznKZM4cC0','Panduan pengisian dokumen dan kelengkapan legalitas'),(18,'Pengaturan List Penjualan','https://youtu.be/9G7ZCAKxvCo','Panduan pengaturan dan manajemen list penjualan'),(19,'Pengaturan Pengguna dan Hak Akses','https://youtu.be/ZKo-adVzBGA','Panduan pengaturan pengguna serta hak akses sistem'),(20,'Data Notaris','','Pengelolaan data notaris'),(21,'Data Bank KPR','','Pengelolaan data bank KPR');
/*!40000 ALTER TABLE `menu_panduan_aplikasi` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `metode_bayar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `metode_bayar` (
  `id` int NOT NULL AUTO_INCREMENT,
  `jenis_bayar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `metode_bayar` WRITE;
/*!40000 ALTER TABLE `metode_bayar` DISABLE KEYS */;
INSERT INTO `metode_bayar` VALUES (1,'CASH'),(2,'TRANSFER'),(3,'QRIS');
/*!40000 ALTER TABLE `metode_bayar` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=96 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2026_07_05_130000_create_pemasukan_retensi_table',1),(2,'2026_07_05_120000_create_retensi_table_and_menu',2),(3,'2026_06_12_102911_add_estimasi_plafon_to_customer_table',3),(4,'2026_06_12_103000_add_sbum_to_customer_table',4),(5,'2026_07_05_140000_add_keuangan_retensi_menu',5),(6,'2026_07_05_150000_add_rincian_biaya_to_pengajuan_hold_table',6),(7,'2026_07_05_000003_create_komponen_biaya_table',7),(8,'2026_07_05_000004_add_rincian_biaya_to_kavling_peta_table',8),(9,'2026_07_05_000005_add_id_komponen_biaya_to_piutang_table',9),(10,'2026_07_05_000001_create_document_templates_table',10),(11,'2026_07_05_000002_add_upload_template_menu',11),(12,'2026_07_06_130440_rename_hrg_jual_to_harga_jual',12),(13,'2026_07_14_100000_add_fields_to_sppr_table',13),(14,'2026_07_26_070000_remove_op_bangunan_jalan_saluran_modules',14),(15,'2026_07_26_071000_remove_inventory_master_menus_and_tables',15),(16,'2026_07_26_072000_remove_unit_ready_modules',16),(17,'2026_07_26_074000_add_bast_menu_to_transaksi',17),(18,'2026_07_26_075000_remove_prospek_module',18),(19,'2026_07_26_080000_remove_serah_terima_kunci_and_aduan_customer_modules',19),(20,'2026_07_26_081000_add_beranda_menu',20),(21,'2026_07_26_082000_move_hold_and_payment_menus',21),(22,'2026_07_26_083000_move_marketing_and_remove_freelance',22),(23,'2026_07_26_084000_remove_konten_menu',23),(24,'2026_07_26_085000_rename_pengajuan_hold_menu_to_booking',24),(25,'2026_07_26_090000_add_mutasi_transaksi_menu_and_reorder_transaksi',25),(26,'2026_07_26_091000_merge_profile_and_media_settings_menu',26),(27,'2026_07_26_092000_update_application_media_settings',27),(28,'2026_09_22_000000_add_receipt_fields_to_pengeluaran_table',28),(29,'2026_09_22_010000_create_jenis_berkas_and_dynamic_legal_fields',29),(30,'2026_09_30_120000_add_payment_details_to_pengajuan_hold_table',30),(31,'2026_09_30_130000_drop_status_from_kavling_peta_table',31),(32,'2026_10_01_000000_add_cetak_berkas_menu',32),(33,'2026_10_03_000001_fix_rundu_siteplan_location',33),(34,'2026_10_03_000002_reorganize_cetak_berkas_menu',34),(35,'2026_10_03_000000_remove_legacy_upload_template_module',35),(36,'2026_10_03_010000_remove_unused_lokasi_kavling_fields',36),(37,'2026_10_03_120000_remove_dashboard_menu',37),(38,'2026_10_03_220000_assign_all_menus_to_user_one',38),(39,'2026_10_03_210000_cleanup_duplicate_menus',39),(40,'2026_10_09_000000_add_booking_emergency_contacts',40),(41,'2026_10_09_010000_create_berkas_booking',41),(42,'2026_10_09_020000_add_laporan_menu',42),(43,'2026_10_09_030000_add_legal_document_files',43),(44,'2026_10_22_000001_add_foto_akad_to_detail_akad_table',44),(45,'2026_10_22_000002_add_nama_petugas_to_wawancara_table',45),(46,'2026_10_22_000003_add_bank_submission_to_wawancara',46),(47,'2026_11_20_000001_preserve_finance_amount_decimals',47),(48,'2026_11_29_000001_add_menu_management',48),(49,'2026_11_29_000002_promote_settings_menus',49),(50,'2026_11_29_000003_promote_master_data_menus',50),(51,'2026_11_29_000004_promote_finance_menus',51),(52,'2026_11_29_000005_assign_remaining_menus_to_sales',52),(53,'2026_11_29_000006_update_module_menu_assignments',53),(54,'2026_11_29_000007_move_customer_menus_to_master_data',54),(55,'2026_11_29_000008_move_utility_and_tax_menus_to_legal',55),(56,'2026_11_29_000009_move_legal_siteplan_menus',56),(57,'2026_11_29_000010_remove_duplicate_siteplan_menus',57),(58,'2026_11_29_000011_move_report_menu_to_reports',58),(59,'2026_11_29_000012_move_template_settings_to_settings',59),(60,'2026_11_29_000013_order_sales_menus',60),(61,'2026_11_29_000014_order_handover_after_credit_agreement',61),(62,'2026_11_29_000015_rename_sales_process_menus',62),(63,'2026_11_29_000016_add_reports_dashboard',63),(64,'2026_11_29_000017_assign_sidebar_icons',64),(65,'2026_11_29_000018_link_spr_to_booking',65),(66,'2026_11_29_000019_add_manual_booking_archive',66),(67,'2026_11_29_000020_add_siteplan_color_modes',67),(68,'2026_11_29_000021_move_document_types_to_settings',68),(69,'2026_11_29_000022_add_document_type_abbreviation',69),(70,'2026_11_29_000023_add_legal_bank_handover',70),(71,'2026_11_29_000024_link_existing_booking_spr_customers',71),(72,'2026_11_29_000025_sync_sent_documents_to_bank_process',72),(73,'2026_11_29_000026_add_bank_and_notes_to_legal_handover',73),(74,'2026_11_29_000027_add_kode_akad_to_akad',74),(75,'2026_11_30_000001_reorder_keuangan_menus',75),(76,'2026_11_30_000002_add_singkatan_to_retensi_table',76),(77,'2026_12_01_000001_add_material_module_menus',77),(78,'2026_12_01_000002_add_material_dashboard_menu',78),(79,'2026_12_01_000003_add_proyek_module_menus',79),(80,'2026_12_02_000001_add_master_data_dashboard_and_move_perusahaan',80),(81,'2026_12_02_000002_move_material_project_and_report_menus',81),(82,'2026_12_02_000003_promote_warehouse_submenus',82),(83,'2026_12_02_000004_add_pengajuan_item_approval',83),(84,'2026_12_02_000005_link_barang_masuk_to_pengajuan',84),(85,'2026_12_02_000006_create_hutang_supplier',85),(86,'2026_12_02_000007_add_keuangan_dashboard_menu',86),(87,'2026_12_02_000008_add_property_coa',87),(88,'2026_12_18_000001_add_spr_document_fields',88),(89,'2026_12_18_000002_make_spr_nik_optional',89),(90,'2026_12_19_000001_add_bukti_tanda_terima_to_persyaratan_legal',90),(91,'2026_12_23_000001_add_angsuran_and_convert_sp3k_tenor_to_months',91),(92,'2026_12_27_000001_remove_proyek_material_modules',92),(93,'2026_12_27_000002_add_komponen_pembayaran_to_sppr',93),(94,'2026_12_28_000002_rename_sppr_to_spr',94),(95,'2026_12_28_000003_add_spr_financial_fields',95);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `mutasi_saldo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mutasi_saldo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tanggal` date NOT NULL,
  `rekening_asal` int NOT NULL,
  `rekening_tujuan` int NOT NULL,
  `nominal` int NOT NULL,
  `lampiran` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mutasi_saldo` WRITE;
/*!40000 ALTER TABLE `mutasi_saldo` DISABLE KEYS */;
/*!40000 ALTER TABLE `mutasi_saldo` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `notaris`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notaris` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama_notaris` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat_notaris` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `telp_notaris` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan_notaris` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `notaris` WRITE;
/*!40000 ALTER TABLE `notaris` DISABLE KEYS */;
INSERT INTO `notaris` VALUES (1,'IRMA ANGREANI SIMATUPANG, S.H., M.Kn','JL. JELARAI RAYA RT.047, TANJUNG SELOR HILIR, TANJUNG SELOR, BULUNGAN, KALIMANTAN UTARA 77212','085296917176','AKAD BTN, BRI, BNI'),(2,'ANTHONY WIJAYA, S.H., M.Kn','JL. SENGKAWIT , TANJUNG SELOR HILIR, TANJUNG SELOR, BULUNGAN, KALIMANTAN UTARA 77212','081219981666','AKAD BTN, BRI, BNI');
/*!40000 ALTER TABLE `notaris` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `pemasukan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pemasukan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_hutang` int NOT NULL DEFAULT '0',
  `id_bank` int NOT NULL DEFAULT '0',
  `id_metode_bayar` int DEFAULT '1',
  `id_piutang` int NOT NULL DEFAULT '0',
  `id_mutasi` int NOT NULL DEFAULT '0',
  `id_customer` int NOT NULL DEFAULT '0',
  `id_lokasi` int NOT NULL DEFAULT '0',
  `id_pindah_unit` int NOT NULL DEFAULT '0',
  `id_ganti_nama` int NOT NULL DEFAULT '0',
  `no_kwitansi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal` date NOT NULL,
  `nominal` decimal(20,2) NOT NULL,
  `lampiran` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_kategori_transaksi` int NOT NULL,
  `keterangan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan_kategori` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `pemasukan` WRITE;
/*!40000 ALTER TABLE `pemasukan` DISABLE KEYS */;
/*!40000 ALTER TABLE `pemasukan` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `pemasukan_retensi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pemasukan_retensi` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_pemasukan` bigint unsigned NOT NULL,
  `id_retensi` bigint unsigned NOT NULL,
  `nominal` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `pemasukan_retensi` WRITE;
/*!40000 ALTER TABLE `pemasukan_retensi` DISABLE KEYS */;
/*!40000 ALTER TABLE `pemasukan_retensi` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `pembelian_cancel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pembelian_cancel` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tgl_batal` date NOT NULL,
  `id_customer` int NOT NULL,
  `keterangan_batal` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `biaya_admin` bigint NOT NULL,
  `jumlah_bayar` bigint NOT NULL,
  `id_bank` int DEFAULT NULL,
  `id_bank_tujuan` int DEFAULT NULL,
  `no_rekening` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `atas_nama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lampiran_bukti` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `pembelian_cancel` WRITE;
/*!40000 ALTER TABLE `pembelian_cancel` DISABLE KEYS */;
/*!40000 ALTER TABLE `pembelian_cancel` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `pengajuan_hold`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengajuan_hold` (
  `id` int NOT NULL AUTO_INCREMENT,
  `no_registrasi` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_booking` date DEFAULT NULL,
  `nama_lengkap` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nik` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_telp` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat_ktp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat_domisili` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `jenis_kelamin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tempat_lahir` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `npwp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pekerjaan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_pernikahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_p` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nik_p` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_bpjs_kes` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_saudara` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_telp_saudara` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_ktp` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_npwp` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_kk` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_bpjs` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_pemohon` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_ktp_p` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `booking_fee` bigint DEFAULT NULL,
  `file_bukti` varchar(74) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_spr` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_marketing` int NOT NULL,
  `id_lokasi` int NOT NULL,
  `id_kavling` int NOT NULL,
  `total_harga` bigint NOT NULL,
  `jenis_perumahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jenis_pembelian` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `an_surat_cash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `termin_x_cash_b` bigint NOT NULL DEFAULT '0',
  `dp_kpr` bigint unsigned DEFAULT NULL,
  `lama_cicilan_kpr` int DEFAULT NULL,
  `cicilan_kpr` bigint unsigned DEFAULT NULL,
  `tgl_tempo_cicilan_1` date DEFAULT NULL,
  `stt_reg` int NOT NULL COMMENT '1=pending\r\n2=disetujui\r\n3=ditolak',
  `id_bank` bigint unsigned DEFAULT NULL,
  `id_metode_bayar` bigint unsigned DEFAULT NULL,
  `kontak_darurat_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_darurat_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_darurat_3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_darurat_4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_darurat_5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `berkas_booking` json DEFAULT NULL,
  `is_archived` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `pengajuan_hold_is_archived_index` (`is_archived`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `pengajuan_hold` WRITE;
/*!40000 ALTER TABLE `pengajuan_hold` DISABLE KEYS */;
/*!40000 ALTER TABLE `pengajuan_hold` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `pengajuan_hold_tempo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengajuan_hold_tempo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `no_registrasi` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_booking` date DEFAULT NULL,
  `nama_lengkap` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nik` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_telp` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat_ktp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat_domisili` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `jenis_kelamin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tempat_lahir` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `npwp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pekerjaan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_pernikahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_p` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nik_p` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_bpjs_kes` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_saudara` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_telp_saudara` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_ktp` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_npwp` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_kk` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_bpjs` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_pemohon` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_ktp_p` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `booking_fee` bigint DEFAULT NULL,
  `file_bukti` varchar(74) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_marketing` int NOT NULL,
  `id_lokasi` int NOT NULL,
  `id_kavling` int NOT NULL,
  `hrg_jual` bigint DEFAULT NULL,
  `biaya_surat` bigint NOT NULL,
  `peningkatan_mutu` bigint NOT NULL,
  `total_harga` bigint NOT NULL,
  `jenis_perumahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jenis_pembelian` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `an_surat_cash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `termin_x_cash_b` bigint NOT NULL DEFAULT '0',
  `dp_kpr` bigint unsigned DEFAULT NULL,
  `lama_cicilan_kpr` int DEFAULT NULL,
  `cicilan_kpr` bigint unsigned DEFAULT NULL,
  `tgl_tempo_cicilan_1` date DEFAULT NULL,
  `stt_reg` int NOT NULL COMMENT '1=pending\r\n2=disetujui\r\n3=ditolak',
  `id_pengajuan_hold` int NOT NULL,
  `id_user` int NOT NULL,
  `kontak_darurat_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_darurat_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_darurat_3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_darurat_4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_darurat_5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_pemilik_kontak_darurat_5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_kontak_darurat_5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `berkas_booking` json DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `pengajuan_hold_tempo` WRITE;
/*!40000 ALTER TABLE `pengajuan_hold_tempo` DISABLE KEYS */;
/*!40000 ALTER TABLE `pengajuan_hold_tempo` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `pengeluaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengeluaran` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_hutang` int NOT NULL DEFAULT '0',
  `id_piutang` int NOT NULL DEFAULT '0',
  `id_po` int NOT NULL DEFAULT '0',
  `id_mutasi` int NOT NULL DEFAULT '0',
  `id_pembelian_cancel` int NOT NULL DEFAULT '0',
  `tanggal` date NOT NULL,
  `no_tanda_terima` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `diterima_dari` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_penerima` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_bank` int NOT NULL DEFAULT '0',
  `nominal` decimal(20,2) NOT NULL,
  `lampiran` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_kategori_transaksi` int NOT NULL,
  `id_metode_bayar` int NOT NULL DEFAULT '1',
  `keterangan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5477 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `pengeluaran` WRITE;
/*!40000 ALTER TABLE `pengeluaran` DISABLE KEYS */;
/*!40000 ALTER TABLE `pengeluaran` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `persyaratan_legal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `persyaratan_legal` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_customer` int NOT NULL,
  `IPH` int DEFAULT '0',
  `SHGB` int DEFAULT '0',
  `SSP` int DEFAULT '0',
  `BPHTB` int DEFAULT '0',
  `SIKUMBANG` int DEFAULT '0',
  `DAFTAR_SIKASEP` int DEFAULT '0',
  `FOTO_SIKASEP` int DEFAULT '0',
  `TRILOGI` int DEFAULT '0',
  `status_jenis_berkas` json DEFAULT NULL,
  `catatan_kekurangan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `percakapan_wa` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_jenis_berkas` json DEFAULT NULL,
  `tanggal_penyerahan` date DEFAULT NULL,
  `petugas_penerima` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_bank_kpr` bigint unsigned DEFAULT NULL,
  `catatan_bank` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `bukti_tanda_terima` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `persyaratan_legal` WRITE;
/*!40000 ALTER TABLE `persyaratan_legal` DISABLE KEYS */;
/*!40000 ALTER TABLE `persyaratan_legal` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `perusahaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `perusahaan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama_perusahaan` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat_perusahaan` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `telp_perusahaan` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bg_kwitansi` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kop_surat` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kota_penandatangan` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_penandatangan` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan_penandatangan` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_mengetahui` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `perusahaan` WRITE;
/*!40000 ALTER TABLE `perusahaan` DISABLE KEYS */;
INSERT INTO `perusahaan` VALUES (2,'PT. GLOBAL KONSTRUKSI ABADI','JL. JELARAI RAYA NO.123, TANJUNG SELOR HILIR, TANJUNG SELOR, BULUNGAN, KALIMANTAN UTARA 77212','081211435527','','H0ODqsFttmyCpz0s4fS9SXTIc.pdf','TANJUNG SELOR','SITI BAKHIATUS SOLIKHA','SPV MARKETING','HENNY');
/*!40000 ALTER TABLE `perusahaan` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `pindah_unit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pindah_unit` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tgl_pindah` date NOT NULL,
  `id_customer` int NOT NULL,
  `id_kavling_lama` int NOT NULL,
  `id_kavling_baru` int NOT NULL,
  `nominal_utj` int NOT NULL,
  `biaya_admin` int NOT NULL,
  `keterangan_pindah` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_bank` int NOT NULL,
  `id_metode_bayar` int NOT NULL,
  `lampiran_bukti` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `pindah_unit` WRITE;
/*!40000 ALTER TABLE `pindah_unit` DISABLE KEYS */;
/*!40000 ALTER TABLE `pindah_unit` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `piutang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `piutang` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_bank` int NOT NULL DEFAULT '0',
  `id_customer` int NOT NULL DEFAULT '0',
  `tanggal_piutang` date NOT NULL,
  `deskripsi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nominal` int NOT NULL,
  `lampiran` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL,
  `terbayar` int NOT NULL,
  `sisa_bayar` int NOT NULL,
  `tgl_pelunasan` date DEFAULT NULL,
  `id_kategori_transaksi` int NOT NULL DEFAULT '0',
  `id_komponen_biaya` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `piutang_id_komponen_biaya_foreign` (`id_komponen_biaya`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `piutang` WRITE;
/*!40000 ALTER TABLE `piutang` DISABLE KEYS */;
/*!40000 ALTER TABLE `piutang` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ppjb`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ppjb` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_customer` int NOT NULL,
  `tanggal_ppjb` date NOT NULL,
  `no_ppjb` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `termin` int NOT NULL DEFAULT '0',
  `sisa_bayar` bigint NOT NULL DEFAULT '0',
  `acc_plafon` bigint NOT NULL DEFAULT '0',
  `bayar_per_bulan` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ppjb` WRITE;
/*!40000 ALTER TABLE `ppjb` DISABLE KEYS */;
/*!40000 ALTER TABLE `ppjb` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `progres_list_penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `progres_list_penjualan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `status_progres` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `urutan` int NOT NULL,
  `keterangan` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `warna` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_name` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stt_tampil` int NOT NULL DEFAULT '0',
  `stage_key` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `progres_list_penjualan_stage_key_unique` (`stage_key`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `progres_list_penjualan` WRITE;
/*!40000 ALTER TABLE `progres_list_penjualan` DISABLE KEYS */;
INSERT INTO `progres_list_penjualan` VALUES (1,'Ready',1,'','#ffffff','READY',1,'ready'),(2,'Booking Fee',2,'Booking Fee','#ffff00','BF',0,NULL),(3,'Akad Kredit',7,'','#ff0000','AKAD',1,'akad'),(4,'SP3K',6,'','#008000','SP3K',1,'sp3k'),(7,'Proses Bank',5,'','#ff8000','BANK',1,'bank'),(8,'Pembelian Cash',8,'Cash keras','#00ffd5','PC',0,NULL),(17,'Booking',2,'','#42f202','BOOKING',1,'booking'),(18,'SPR',3,'','#ffff00','SPR',1,'spr'),(19,'Pemberkasan',4,'','#38bdf8','BRKS',1,'pemberkasan'),(20,'Serah Terima Unit (BAST)',8,'','#8b5cf6','BAST',1,'bast');
/*!40000 ALTER TABLE `progres_list_penjualan` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `rekap_akad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rekap_akad` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tgl_akad` date NOT NULL,
  `id_customer` int NOT NULL,
  `id_bank` int NOT NULL,
  `keterangan` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `rekap_akad` WRITE;
/*!40000 ALTER TABLE `rekap_akad` DISABLE KEYS */;
/*!40000 ALTER TABLE `rekap_akad` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `retensi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `retensi` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_retensi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `singkatan` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `retensi_nama_retensi_unique` (`nama_retensi`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `retensi` WRITE;
/*!40000 ALTER TABLE `retensi` DISABLE KEYS */;
INSERT INTO `retensi` VALUES (1,'LISTRIK','LST',NULL),(2,'SUMUR','SMR',NULL),(5,'RETENSI 5% BRI','5%','Sumur\r\nJalan\r\nListrik'),(6,'PPJB','PPJB',NULL),(7,'SERTIFIKAT','STR',NULL),(8,'BESTEK','BSTK',NULL),(9,'SBUM','SBUM',NULL);
/*!40000 ALTER TABLE `retensi` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'Admin'),(2,'Marketing'),(3,'Proyek'),(4,'Gudang'),(5,'Keuangan'),(6,'Legal'),(7,'KPR'),(8,'Penjualan');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `role_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_role` int NOT NULL,
  `id_menu` int NOT NULL,
  `lihat` int NOT NULL,
  `beranda` int NOT NULL DEFAULT '0',
  `tambah` int NOT NULL,
  `edit` int NOT NULL,
  `hapus` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=632 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `role_user` WRITE;
/*!40000 ALTER TABLE `role_user` DISABLE KEYS */;
INSERT INTO `role_user` VALUES (1,7,1,1,0,0,0,0),(2,6,1,1,0,0,0,0),(3,5,1,1,0,0,0,0),(4,4,1,1,0,0,0,0),(5,3,1,1,0,0,0,0),(6,2,1,1,0,0,0,0),(7,1,1,1,0,0,0,0),(15,7,3,1,0,0,0,0),(16,6,3,1,0,0,0,0),(17,5,3,1,0,0,0,0),(18,4,3,0,0,0,0,0),(19,3,3,1,0,0,0,0),(20,2,3,1,0,0,0,0),(21,1,3,1,0,0,0,0),(22,7,4,0,0,0,1,0),(23,6,4,0,0,0,1,0),(24,5,4,1,0,0,1,0),(25,4,4,0,0,0,1,0),(26,3,4,1,0,0,1,0),(27,2,4,0,0,0,1,0),(28,1,4,1,0,0,1,0),(29,7,5,0,0,0,1,1),(30,6,5,0,0,0,1,1),(31,5,5,1,0,0,1,1),(32,4,5,0,0,0,0,0),(33,3,5,0,0,0,0,0),(34,2,5,0,0,0,0,0),(35,1,5,1,0,0,1,1),(36,7,6,0,0,1,1,1),(37,6,6,0,0,1,1,1),(38,5,6,1,0,1,1,1),(39,4,6,0,0,0,0,0),(40,3,6,0,0,0,0,0),(41,2,6,0,0,1,1,1),(42,1,6,1,0,1,1,1),(43,7,7,1,0,0,0,0),(44,6,7,0,0,0,0,0),(45,5,7,1,0,0,0,0),(46,4,7,0,0,0,0,0),(47,3,7,0,0,0,0,0),(48,2,7,0,0,0,0,0),(49,1,7,1,0,0,0,0),(50,7,8,1,0,1,1,1),(51,6,8,1,0,1,1,1),(52,5,8,1,0,1,1,1),(53,4,8,0,0,0,0,0),(54,3,8,0,0,0,0,0),(55,2,8,1,0,0,0,0),(56,1,8,1,0,1,1,1),(64,7,10,0,0,0,0,0),(65,6,10,0,0,0,0,0),(66,5,10,1,0,0,0,0),(67,4,10,0,0,0,0,0),(68,3,10,1,0,0,0,0),(69,2,10,0,0,0,0,0),(70,1,10,1,0,0,0,0),(71,7,11,0,0,0,0,0),(72,6,11,0,0,0,0,0),(73,5,11,1,0,0,0,0),(74,4,11,0,0,0,0,0),(75,3,11,1,0,0,0,0),(76,2,11,0,0,0,0,0),(77,1,11,1,0,0,0,0),(78,7,12,0,0,0,0,0),(79,6,12,0,0,0,0,0),(80,5,12,1,0,0,0,0),(81,4,12,0,0,0,0,0),(82,3,12,1,0,0,0,0),(83,2,12,0,0,0,0,0),(84,1,12,1,0,0,0,0),(85,7,13,0,0,0,0,0),(86,6,13,1,0,0,0,0),(87,5,13,1,0,0,0,0),(88,4,13,0,0,0,0,0),(89,3,13,0,0,0,0,0),(90,2,13,0,0,0,0,0),(91,1,13,1,0,0,0,0),(92,7,14,0,0,0,0,0),(93,6,14,0,0,0,0,0),(94,5,14,1,0,0,0,0),(95,4,14,0,0,0,0,0),(96,3,14,0,0,0,0,0),(97,2,14,0,0,0,0,0),(98,1,14,1,0,0,0,0),(106,7,16,0,0,1,1,1),(107,6,16,0,0,1,1,1),(108,5,16,1,0,1,1,1),(109,4,16,1,0,1,1,1),(110,3,16,0,0,0,0,0),(111,2,16,0,0,1,1,1),(112,1,16,1,0,1,1,1),(113,7,17,0,0,0,0,0),(114,6,17,0,0,0,0,0),(115,5,17,1,0,0,0,0),(116,4,17,1,0,0,0,0),(117,3,17,0,0,0,0,0),(118,2,17,0,0,0,0,0),(119,1,17,1,0,0,0,0),(127,7,19,0,0,0,0,0),(128,6,19,0,0,0,0,0),(129,5,19,1,0,0,0,0),(130,4,19,0,0,0,0,0),(131,3,19,0,0,0,0,0),(132,2,19,0,0,0,0,0),(133,1,19,1,0,0,0,0),(134,7,20,1,1,0,0,0),(135,6,20,1,0,0,0,0),(136,5,20,1,0,0,0,0),(137,4,20,1,0,0,0,0),(138,3,20,0,0,0,0,0),(139,2,20,1,1,0,0,0),(140,1,20,1,0,0,0,0),(141,7,21,1,1,0,0,0),(142,6,21,1,0,0,0,0),(143,5,21,1,0,0,0,0),(144,4,21,1,0,0,0,0),(145,3,21,1,0,0,0,0),(146,2,21,1,1,0,0,0),(147,1,21,1,0,0,0,0),(148,7,22,1,1,0,0,0),(149,6,22,1,0,0,0,0),(150,5,22,1,0,0,0,0),(151,4,22,1,0,0,0,0),(152,3,22,1,0,0,0,0),(153,2,22,1,1,0,0,0),(154,1,22,1,0,0,0,0),(155,7,23,1,1,1,1,1),(156,6,23,0,0,1,1,1),(157,5,23,1,0,1,1,1),(158,4,23,1,0,1,1,1),(159,3,23,1,0,1,1,1),(160,2,23,0,0,1,1,1),(161,1,23,1,0,1,1,1),(162,7,24,1,1,1,1,1),(163,6,24,0,0,1,1,1),(164,5,24,1,0,1,1,1),(165,4,24,1,0,1,1,1),(166,3,24,1,0,1,1,1),(167,2,24,0,0,1,1,1),(168,1,24,1,0,1,1,1),(169,7,25,1,1,1,1,1),(170,6,25,0,0,1,1,1),(171,5,25,1,0,1,1,1),(172,4,25,1,0,1,1,1),(173,3,25,1,0,1,1,1),(174,2,25,0,0,1,1,1),(175,1,25,1,0,1,1,1),(176,7,26,0,0,0,0,0),(177,6,26,0,0,1,1,1),(178,5,26,1,0,1,1,1),(179,4,26,1,0,1,1,1),(180,3,26,1,0,1,1,1),(181,2,26,0,0,1,1,1),(182,1,26,1,0,1,1,1),(183,7,27,0,0,1,1,1),(184,6,27,0,0,1,1,1),(185,5,27,1,0,1,1,1),(186,4,27,1,0,1,1,1),(187,3,27,1,0,1,1,1),(188,2,27,0,0,1,1,1),(189,1,27,1,0,1,1,1),(190,7,28,0,0,1,1,1),(191,6,28,0,0,1,1,1),(192,5,28,1,0,1,1,1),(193,4,28,1,0,1,1,1),(194,3,28,1,0,1,1,1),(195,2,28,0,0,1,1,1),(196,1,28,1,0,1,1,1),(197,7,29,1,0,0,0,0),(198,6,29,1,1,0,0,0),(199,5,29,1,0,1,1,1),(200,4,29,1,0,1,1,1),(201,3,29,1,0,1,1,1),(202,2,29,1,0,0,0,0),(203,1,29,1,0,1,1,1),(211,7,31,1,0,1,1,1),(212,6,31,0,0,1,1,1),(213,5,31,1,0,1,1,1),(214,4,31,1,0,1,1,1),(215,3,31,1,0,1,1,1),(216,2,31,0,0,1,1,1),(217,1,31,1,0,1,1,1),(218,7,32,0,0,0,0,1),(219,6,32,0,0,0,0,1),(220,5,32,1,0,0,0,1),(221,4,32,1,0,0,0,1),(222,3,32,1,0,0,0,1),(223,2,32,0,0,0,0,1),(224,1,32,1,0,0,0,1),(239,7,35,0,0,1,1,1),(240,6,35,0,0,1,1,1),(241,5,35,1,0,1,1,1),(242,4,35,1,0,1,1,1),(243,3,35,1,0,1,1,1),(244,2,35,0,0,1,1,1),(245,1,35,1,0,1,1,1),(253,7,37,0,0,1,1,1),(254,6,37,0,0,1,1,1),(255,5,37,1,0,1,1,1),(256,4,37,1,0,1,1,1),(257,3,37,1,0,1,1,1),(258,2,37,0,0,1,1,1),(259,1,37,1,0,1,1,1),(260,7,38,0,0,1,1,1),(261,6,38,0,0,1,1,1),(262,5,38,1,0,1,1,1),(263,4,38,1,0,1,1,1),(264,3,38,1,0,1,1,1),(265,2,38,0,0,1,1,1),(266,1,38,1,0,1,1,1),(267,7,39,0,0,1,1,1),(268,6,39,0,0,1,1,1),(269,5,39,1,0,1,1,1),(270,4,39,1,0,1,1,1),(271,3,39,1,0,1,1,1),(272,2,39,0,0,1,1,1),(273,1,39,1,0,1,1,1),(274,7,40,0,0,1,1,1),(275,6,40,0,0,1,1,1),(276,5,40,1,0,1,1,1),(277,4,40,1,0,1,1,1),(278,3,40,1,0,1,1,1),(279,2,40,0,0,1,1,1),(280,1,40,1,0,1,1,1),(281,7,41,0,0,1,1,1),(282,6,41,0,0,1,1,1),(283,5,41,1,0,1,1,1),(284,4,41,1,0,1,1,1),(285,3,41,1,0,1,1,1),(286,2,41,0,0,1,1,1),(287,1,41,1,0,1,1,1),(288,7,42,0,0,1,1,1),(289,6,42,0,0,1,1,1),(290,5,42,1,0,1,1,1),(291,4,42,1,0,1,1,1),(292,3,42,1,0,1,1,1),(293,2,42,0,0,1,1,1),(294,1,42,1,0,1,1,1),(295,7,43,0,0,1,1,1),(296,6,43,0,0,1,1,1),(297,5,43,1,0,1,1,1),(298,4,43,1,0,1,1,1),(299,3,43,1,0,1,1,1),(300,2,43,0,0,1,1,1),(301,1,43,1,0,1,1,1),(302,7,44,0,0,1,1,1),(303,6,44,0,0,1,1,1),(304,5,44,1,0,1,1,1),(305,4,44,1,0,1,1,1),(306,3,44,1,0,1,1,1),(307,2,44,0,0,1,1,1),(308,1,44,1,0,1,1,1),(309,7,45,0,0,1,1,1),(310,6,45,1,1,1,1,1),(311,5,45,1,0,1,1,1),(312,4,45,1,0,1,1,1),(313,3,45,1,0,1,1,1),(314,2,45,0,0,1,1,1),(315,1,45,1,0,1,1,1),(316,7,46,0,0,1,1,1),(317,6,46,1,1,1,1,1),(318,5,46,1,0,1,1,1),(319,4,46,1,0,1,1,1),(320,3,46,1,0,1,1,1),(321,2,46,0,0,1,1,1),(322,1,46,1,0,1,1,1),(323,7,47,0,0,1,1,1),(324,6,47,0,0,1,1,1),(325,5,47,1,0,1,1,1),(326,4,47,1,0,1,1,1),(327,3,47,1,0,1,1,1),(328,2,47,0,0,1,1,1),(329,1,47,1,0,1,1,1),(330,7,48,0,0,1,1,1),(331,6,48,0,0,1,1,1),(332,5,48,1,0,1,1,1),(333,4,48,1,0,1,1,1),(334,3,48,1,0,1,1,1),(335,2,48,0,0,1,1,1),(336,1,48,1,0,1,1,1),(337,7,49,0,0,1,1,1),(338,6,49,0,0,1,1,1),(339,5,49,1,0,1,1,1),(340,4,49,1,0,1,1,1),(341,3,49,1,0,1,1,1),(342,2,49,0,0,1,1,1),(343,1,49,1,0,1,1,1),(344,7,50,0,0,1,1,1),(345,6,50,0,0,1,1,1),(346,5,50,1,0,1,1,1),(347,4,50,1,0,1,1,1),(348,3,50,1,0,1,1,1),(349,2,50,0,0,1,1,1),(350,1,50,1,0,1,1,1),(351,7,51,0,0,1,1,1),(352,6,51,0,0,1,1,1),(353,5,51,1,0,1,1,1),(354,4,51,1,0,1,1,1),(355,3,51,1,0,1,1,1),(356,2,51,0,0,1,1,1),(357,1,51,1,0,1,1,1),(358,7,52,0,0,1,1,1),(359,6,52,0,0,1,1,1),(360,5,52,1,0,1,1,1),(361,4,52,1,0,1,1,1),(362,3,52,1,0,1,1,1),(363,2,52,0,0,1,1,1),(364,1,52,1,0,1,1,1),(365,7,53,0,0,0,0,0),(366,6,53,0,0,0,0,0),(367,5,53,1,0,0,0,0),(368,4,53,1,0,0,0,0),(369,3,53,1,0,0,0,0),(370,2,53,0,0,0,0,0),(371,1,53,1,0,0,0,0),(372,7,54,0,0,1,1,1),(373,6,54,0,0,1,1,1),(374,5,54,1,0,1,1,1),(375,4,54,1,0,1,1,1),(376,3,54,1,0,1,1,1),(377,2,54,0,0,1,1,1),(378,1,54,1,0,1,1,1),(379,7,55,0,0,1,1,1),(380,6,55,0,0,1,1,1),(381,5,55,1,0,1,1,1),(382,4,55,1,0,1,1,1),(383,3,55,1,0,1,1,1),(384,2,55,0,0,1,1,1),(385,1,55,1,0,1,1,1),(386,7,56,0,0,1,1,1),(387,6,56,0,0,1,1,1),(388,5,56,1,0,1,1,1),(389,4,56,0,0,0,0,0),(390,3,56,1,0,1,1,1),(391,2,56,0,0,1,1,1),(392,1,56,1,0,1,1,1),(393,7,57,0,0,1,1,1),(394,6,57,0,0,1,1,1),(395,5,57,1,0,1,1,1),(396,4,57,0,0,0,0,0),(397,3,57,1,0,1,1,1),(398,2,57,0,0,1,1,1),(399,1,57,1,0,1,1,1),(400,7,58,0,0,1,1,1),(401,6,58,0,0,1,1,1),(402,5,58,1,0,1,1,1),(403,4,58,1,0,1,1,1),(404,3,58,1,0,1,1,1),(405,2,58,0,0,1,1,1),(406,1,58,1,0,1,1,1),(407,7,59,0,0,1,1,1),(408,6,59,0,0,1,1,1),(409,5,59,1,0,1,1,1),(410,4,59,1,0,1,1,1),(411,3,59,1,0,1,1,1),(412,2,59,0,0,1,1,1),(413,1,59,1,0,1,1,1),(414,7,60,0,0,1,1,1),(415,6,60,0,0,1,1,1),(416,5,60,1,0,1,1,1),(417,4,60,1,0,1,1,1),(418,3,60,1,0,1,1,1),(419,2,60,0,0,1,1,1),(420,1,60,1,0,1,1,1),(421,7,61,0,0,1,1,1),(422,6,61,0,0,1,1,1),(423,5,61,1,0,1,1,1),(424,4,61,0,0,0,0,0),(425,3,61,1,0,1,1,1),(426,2,61,0,0,1,1,1),(427,1,61,1,0,1,1,1),(442,7,64,0,0,0,1,0),(443,6,64,0,0,0,1,0),(444,5,64,1,0,0,1,0),(445,4,64,1,0,0,1,0),(446,3,64,1,0,0,1,0),(447,2,64,0,0,0,1,0),(448,1,64,1,0,0,1,0),(449,7,65,0,0,1,1,1),(450,6,65,0,0,1,1,1),(451,5,65,0,0,1,1,1),(452,4,65,0,0,1,1,1),(453,3,65,0,0,1,1,1),(454,2,65,0,0,1,1,1),(455,1,65,0,0,1,1,1),(456,7,66,0,0,1,1,1),(457,6,66,0,0,1,1,1),(458,5,66,1,0,1,1,1),(459,4,66,1,0,1,1,1),(460,3,66,1,0,1,1,1),(461,2,66,0,0,1,1,1),(462,1,66,1,0,1,1,1),(463,7,67,0,0,0,1,0),(464,6,67,0,0,0,1,0),(465,5,67,1,0,0,1,0),(466,4,67,1,0,0,1,0),(467,3,67,1,0,0,1,0),(468,2,67,0,0,0,1,0),(469,1,67,1,0,0,1,0),(477,7,69,0,0,1,1,1),(478,6,69,0,0,1,1,1),(479,5,69,1,0,1,1,1),(480,4,69,1,0,1,1,1),(481,3,69,1,0,1,1,1),(482,2,69,0,0,1,1,1),(483,1,69,1,0,1,1,1),(491,7,71,0,0,0,0,0),(492,6,71,0,0,0,0,0),(493,5,71,1,0,1,1,1),(494,4,71,0,0,0,0,0),(495,3,71,0,0,0,0,0),(496,2,71,0,0,0,0,0),(497,1,71,1,0,1,1,1),(498,7,72,0,0,0,0,0),(499,6,72,0,0,0,0,0),(500,5,72,1,0,1,1,1),(501,4,72,0,0,0,0,0),(502,3,72,0,0,0,0,0),(503,2,72,0,0,0,0,0),(504,1,72,1,0,1,1,1),(512,1,73,1,0,1,1,1),(513,2,73,1,0,1,1,1),(514,3,73,1,0,1,1,1),(515,4,73,1,0,1,1,1),(516,5,73,1,0,1,1,1),(517,6,73,1,0,1,1,1),(518,7,73,1,0,1,1,1),(519,1,74,1,0,1,1,1),(520,2,74,0,0,0,0,0),(521,3,74,0,0,0,0,0),(522,4,74,0,0,0,0,0),(523,5,74,0,0,0,0,0),(524,6,74,0,0,0,0,0),(525,7,74,0,0,0,0,0),(526,1,75,1,0,1,1,1),(527,2,75,1,0,1,1,1),(528,3,75,1,0,1,1,1),(529,4,75,1,0,1,1,1),(530,5,75,1,0,1,1,1),(531,6,75,1,0,1,1,1),(532,7,75,1,0,1,1,1),(540,1,78,1,0,0,0,0),(541,2,78,1,0,0,0,0),(542,3,78,1,0,0,0,0),(543,4,78,1,0,0,0,0),(544,5,78,1,0,0,0,0),(545,6,78,1,0,0,0,0),(546,7,78,1,0,0,0,0),(547,8,78,1,0,0,0,0),(548,1,79,1,0,0,0,0),(549,2,79,1,0,0,0,0),(550,3,79,1,0,0,0,0),(551,4,79,1,0,0,0,0),(552,5,79,1,0,0,0,0),(553,6,79,1,0,0,0,0),(554,7,79,1,0,0,0,0),(555,8,79,1,0,0,0,0),(556,1,80,1,0,1,1,1),(557,2,80,1,0,1,1,1),(558,3,80,1,0,1,1,1),(559,4,80,1,0,1,1,1),(560,5,80,1,0,1,1,1),(561,6,80,1,0,1,1,1),(562,7,80,1,0,1,1,1),(563,8,80,1,0,1,1,1),(564,1,82,1,0,1,1,1),(565,2,82,1,0,1,1,1),(566,3,82,1,0,1,1,1),(567,4,82,1,0,1,1,1),(568,5,82,1,0,1,1,1),(569,6,82,1,0,1,1,1),(570,7,82,1,0,1,1,1),(571,8,82,1,0,1,1,1),(580,1,85,1,0,0,0,0),(581,2,85,1,0,0,0,0),(582,3,85,1,0,0,0,0),(583,4,85,1,0,0,0,0),(584,5,85,1,0,0,0,0),(585,6,85,1,0,0,0,0),(586,7,85,1,0,0,0,0),(587,8,85,1,0,0,0,0),(588,1,86,1,0,1,1,1),(589,2,86,1,0,1,1,1),(590,3,86,1,0,1,1,1),(591,4,86,1,0,1,1,1),(592,5,86,1,0,1,1,1),(593,6,86,1,0,1,1,1),(594,7,86,1,0,1,1,1),(595,8,86,1,0,1,1,1),(596,1,91,1,0,0,0,0),(597,2,91,1,0,0,0,0),(598,3,91,1,0,0,0,0),(599,4,91,1,0,0,0,0),(600,5,91,1,0,0,0,0),(601,6,91,1,0,0,0,0),(602,7,91,1,0,0,0,0),(603,8,91,1,0,0,0,0),(604,1,92,1,0,1,1,1),(605,2,92,1,0,1,1,1),(606,3,92,1,0,1,1,1),(607,4,92,1,0,1,1,1),(608,5,92,1,0,1,1,1),(609,6,92,1,0,1,1,1),(610,7,92,1,0,1,1,1),(611,8,92,1,0,1,1,1),(612,1,97,1,0,1,1,1),(613,1,96,1,0,0,0,0),(614,2,97,0,0,0,0,0),(615,2,96,1,0,0,0,0),(616,3,97,0,0,0,0,0),(617,3,96,1,0,0,0,0),(618,4,97,0,0,0,0,0),(619,4,96,1,0,0,0,0),(620,5,97,0,0,0,0,0),(621,5,96,1,0,0,0,0),(622,6,97,0,0,0,0,0),(623,6,96,1,0,0,0,0),(624,7,97,0,0,0,0,0),(625,7,96,1,0,0,0,0),(626,8,97,0,0,0,0,0),(627,8,96,1,0,0,0,0),(628,5,99,1,0,0,0,0),(629,1,99,1,0,0,0,0),(630,4,99,1,0,0,0,0),(631,3,99,1,0,0,0,0);
/*!40000 ALTER TABLE `role_user` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('2BtM6TolJB6JSJsxL4oTpe5IXoP040syCrca6ksL',NULL,'127.0.0.1','Symfony','YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3BxVWVRSEZ2dFRQODVIeWlMYWtIeHYxWDJLaDR6WUVpdGJCM2xndCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjU6Imh0dHA6Ly9sb2NhbGhvc3Qvc2l0ZXBsYW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1798503373),('kl6PTLwgAH30feSIu8jgX4tder91PSluvTzcgXwk',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:162.0) Gecko/20100101 Firefox/162.0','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',1798503651),('KNyqo7x76a2ne3Chunyn2YRcZdCWIvXZouqImkSF',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248','YTo0OntzOjY6Il90b2tlbiI7czo0MDoielRyZHJ4V0o2R1BlZ3NiZkNDTlU5enRiTkl1aFVFZDhGWWtwcms1VyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2JlcmFuZGEiO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czozNToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2JlcmFuZGEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1798503670),('mk1rOUEPu2bddus9uo6UYDkrWHHi3KmlEIiUs42Z',NULL,'127.0.0.1','Symfony','YTozOntzOjY6Il90b2tlbiI7czo0MDoiek5lb1NpeGc1cEhpdVZXalcwd0l6Y09IcGVPSE5mTkZ1dVVyTFNhVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjU6Imh0dHA6Ly9sb2NhbGhvc3Qvc2l0ZXBsYW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1798503473);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `siteplan_color_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `siteplan_color_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `mode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'rinci',
  `ready_color` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#ffffff',
  `process_color` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#ffff00',
  `sold_color` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#ff0000',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `siteplan_color_settings` WRITE;
/*!40000 ALTER TABLE `siteplan_color_settings` DISABLE KEYS */;
INSERT INTO `siteplan_color_settings` VALUES (1,'simple','#ffffff','#ffff00','#ff0000');
/*!40000 ALTER TABLE `siteplan_color_settings` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `spr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `spr` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_customer` int DEFAULT NULL,
  `no_spr` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `nik` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_telp` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `luas_bangunan` bigint NOT NULL,
  `luas_tanah` bigint NOT NULL,
  `blok` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga_jual` bigint NOT NULL,
  `asumsi_plafon_kpr` bigint NOT NULL,
  `komponen_pembayaran` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `biaya_surat_surat` bigint NOT NULL,
  `peningkatan_mutu` bigint NOT NULL,
  `biaya_kelebihan_tanah` bigint DEFAULT NULL,
  `biaya_sudut` bigint DEFAULT NULL,
  `biaya_lain_lain` bigint DEFAULT NULL,
  `total_yang_harus_dibayar` bigint NOT NULL,
  `jumlah_booking_fee` bigint NOT NULL,
  `cicilan_per_bulan` bigint NOT NULL,
  `id_marketing` int DEFAULT NULL,
  `penandatangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `agama` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pekerjaan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `promo` text COLLATE utf8mb4_unicode_ci,
  `perubahan_posisi` text COLLATE utf8mb4_unicode_ci,
  `keterangan_booking` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nominal_dp` bigint DEFAULT NULL,
  `keterangan_dp` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nominal_biaya_posisi_unit` bigint DEFAULT NULL,
  `keterangan_posisi_unit` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nominal_biaya_kpr` bigint DEFAULT NULL,
  `keterangan_kpr` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nominal_blokir_angsuran` bigint DEFAULT NULL,
  `keterangan_blokir_angsuran` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nominal_biaya_materai` bigint DEFAULT NULL,
  `keterangan_materai` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nominal_biaya_buka_tabungan` bigint DEFAULT NULL,
  `keterangan_tabungan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan_shm` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_booking` bigint unsigned DEFAULT NULL,
  `type_luas_tanah` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_lokasi` bigint unsigned DEFAULT NULL,
  `tahun_pembangunan` smallint unsigned DEFAULT NULL,
  `id_rumah` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uang_muka_user` bigint DEFAULT NULL,
  `sb_um` bigint DEFAULT NULL,
  `nama_pasangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nik_pasangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_hp_pasangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pekerjaan_pasangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lama_bekerja` int DEFAULT NULL,
  `instansi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat_tempat_kerja` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `penghasilan_pokok` bigint unsigned DEFAULT NULL,
  `penghasilan_lain` bigint unsigned DEFAULT NULL,
  `cicilan_berjalan` bigint unsigned DEFAULT NULL,
  `sisa_cicilan` int DEFAULT NULL,
  `riwayat_menunggak` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lama_bekerja_pasangan` int DEFAULT NULL,
  `instansi_pasangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat_tempat_kerja_pasangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `penghasilan_pokok_pasangan` bigint unsigned DEFAULT NULL,
  `penghasilan_lain_pasangan` bigint unsigned DEFAULT NULL,
  `cicilan_berjalan_pasangan` bigint unsigned DEFAULT NULL,
  `sisa_cicilan_pasangan` int DEFAULT NULL,
  `riwayat_menunggak_pasangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sumber_info` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sppr_id_booking_index` (`id_booking`),
  KEY `sppr_id_lokasi_index` (`id_lokasi`),
  CONSTRAINT `spr_chk_1` CHECK (json_valid(`komponen_pembayaran`))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `spr` WRITE;
/*!40000 ALTER TABLE `spr` DISABLE KEYS */;
INSERT INTO `spr` VALUES (3,1,'001/SPR-GAR3/XII/2026','Eka wiwin','Jl. seruni No 1235','1234567812345678','02341243234',0,0,'A1','05',163000000,150000000,NULL,0,0,0,0,0,4000000,0,0,1,NULL,NULL,'2026-12-18 04:46:28','2026-12-28 05:43:29',NULL,'Pedagang',NULL,NULL,NULL,0,NULL,0,NULL,0,NULL,0,NULL,0,NULL,0,NULL,NULL,NULL,'60 /  M²',1,2026,'012311',4500000,4000000,'Sari Dewi','3201010202800002','081298765432','Guru',5,'PT Contoh Abadi','Jl. Merdeka No. 10, Kendari',5000000,1000000,500000,12,'Tidak',3,'SDN 1 Kendari','Jl. Pendidikan No. 5, Kendari',3000000,500000,0,0,'Tidak','Brosur'),(6,NULL,'001/SPR-GAR3/XII/2026','Budi & Siti','Jalan <Mawar>','3201010101800001','08123456789',36,91,'J1','14',182000000,176000000,NULL,0,0,NULL,NULL,NULL,0,500000,1413020,NULL,NULL,NULL,'2026-12-28 05:46:36','2026-12-28 05:46:36',NULL,'Wiraswasta',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'36 / 91 M2',1,NULL,NULL,2000000,4000000,'Sari Dewi','3201010202800002','08129876543','Guru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Tidak',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Tidak','Brosur');
/*!40000 ALTER TABLE `spr` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `template_pesan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template_pesan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama_template` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `isi_template` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_pesan` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `template_pesan` WRITE;
/*!40000 ALTER TABLE `template_pesan` DISABLE KEYS */;
/*!40000 ALTER TABLE `template_pesan` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `throttle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `throttle` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `throttle` WRITE;
/*!40000 ALTER TABLE `throttle` DISABLE KEYS */;
/*!40000 ALTER TABLE `throttle` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `upload_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upload_file` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tanggal` date NOT NULL,
  `id_customer` int NOT NULL,
  `nama_file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lampiran` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `upload_file` WRITE;
/*!40000 ALTER TABLE `upload_file` DISABLE KEYS */;
/*!40000 ALTER TABLE `upload_file` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `surname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('AKTIF','BLOKIR') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'AKTIF',
  `id_role` int NOT NULL DEFAULT '0',
  `id_marketing` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'SUPERADMIN','master','$2y$12$ghmj5MrDbme09n9ZO4Q2fOQMqFQRIoeCHiGsjKBZqAiGemM7JeCUq','demo@example.com','AKTIF',1,0),(48,'lia','lia','$2y$12$GWM6K0nrIhUVaxOP6SWyG.ZDRikSiztfoVJSVzA3MuJX9XAYuej1m','lia@gmail.com','AKTIF',1,0),(49,'Pengelola Proyek','proyek','$2y$12$/aViNTupcidfwaku/7uSSuEOaI8PJqNYHkIo1SE1I5VOyCKn40USa','proyek@pap.local','AKTIF',3,0),(50,'Keuangan','keuangan','$2y$12$QXbe/.mfoiGmEbFmRxXBa.ys6MYZ1fexB8O.hESDyx8Tm3hXFh1ES',NULL,'AKTIF',5,0);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `variable_akad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `variable_akad` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_jenis` int NOT NULL,
  `jenis` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_var` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `urutan` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `variable_akad` WRITE;
/*!40000 ALTER TABLE `variable_akad` DISABLE KEYS */;
/*!40000 ALTER TABLE `variable_akad` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wawancara`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wawancara` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tgl_wawancara` date DEFAULT NULL,
  `id_customer` int NOT NULL,
  `catatan_wawancara` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_bank_kpr` int DEFAULT NULL,
  `status` int NOT NULL COMMENT '1. Wawancara, 2.SP3K',
  `nama_petugas` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_masuk_bank` date DEFAULT NULL,
  `petugas_bank` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanda_terima_bank` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tindak_lanjut_bank` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `tanggal_tindak_lanjut_bank` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wawancara` WRITE;
/*!40000 ALTER TABLE `wawancara` DISABLE KEYS */;
/*!40000 ALTER TABLE `wawancara` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wawancara_sp3k`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wawancara_sp3k` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_wawancara` int NOT NULL,
  `id_bank_kpr` int NOT NULL,
  `acc_plafon` int NOT NULL,
  `tenor` int NOT NULL,
  `id_notaris` int NOT NULL,
  `tgl_terbit_sp3k` date NOT NULL,
  `no_sp3k` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_expired` date DEFAULT NULL,
  `catatan_acc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int NOT NULL COMMENT '1. Ready, 2. Expired',
  `lampiran` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `angsuran_per_bulan` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wawancara_sp3k` WRITE;
/*!40000 ALTER TABLE `wawancara_sp3k` DISABLE KEYS */;
/*!40000 ALTER TABLE `wawancara_sp3k` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

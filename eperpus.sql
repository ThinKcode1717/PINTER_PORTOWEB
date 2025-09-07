-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 02 Jul 2024 pada 14.10
-- Versi server: 8.0.30
-- Versi PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `eperpus`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `buku`
--

CREATE TABLE `buku` (
  `id` bigint UNSIGNED NOT NULL,
  `kode_buku` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengarang` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `penerbit` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tahun_terbit` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rusak` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `penempatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `gambar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'In Stock',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `buku`
--

INSERT INTO `buku` (`id`, `kode_buku`, `judul`, `pengarang`, `penerbit`, `tahun_terbit`, `stock`, `rusak`, `penempatan`, `deskripsi`, `gambar`, `status`, `created_at`, `updated_at`) VALUES
(1, 'HM.02.2/02/001/2016', 'Perlindungan Saksi dan Korban', NULL, 'Badan Pembinaan Hukum TNI', '2016', '48', NULL, 'Lemari 1 Rak 5', NULL, '1692952530.jpg', 'In Stock', '2023-08-25 01:35:30', '2023-08-29 19:56:17'),
(2, 'HM.02.2/02/348-C1-20/2013', 'Partai Politik', NULL, 'Badan Pembinaan Hukum TNI', '2013', '19', NULL, 'Lemari 1 Rak 5', NULL, '1692952665.jpg', 'In Stock', '2023-08-25 01:37:45', '2023-09-18 02:17:23'),
(3, 'HM.02.2/02/348-C1-11/2014', 'Penanganan Konflik Sosial', NULL, 'Badan Pembinaan Hukum TNI', '2014', '11', NULL, 'Lemari 1 Rak 1', NULL, '1693193978.jpg', 'In Stock', '2023-08-26 06:32:43', '2023-08-29 19:59:22'),
(4, 'HM.02.2/01/348-C1-C33/2009', 'Petunjuk Administrasi Oditur Dalam Penyelesaian Perkara Pidana', NULL, 'Badan Pembinaan Hukum TNI', '2009', '33', NULL, 'Lemari 1 Rak 5', NULL, '1693201839.jpg', 'In Stock', '2023-08-27 20:30:28', '2023-08-29 20:00:21'),
(5, 'HM.02.2/02/348-C1-C5/2013', 'Peraturan Perundang-undang Tentang Pemilihan Umum', NULL, 'Badan Pembinaan Hukum TNI', '2013', '5', NULL, 'Lemari 1 Rak 1', NULL, '1693193527.jpg', 'In Stock', '2023-08-27 20:32:07', '2023-08-29 20:01:12'),
(6, 'HM.02.2/02/348-C1-13/2009', 'Administrasi Prajurit TNI', NULL, 'Badan Pembinaan Hukum TNI', '2010', '14', NULL, 'Lemari 1 Rak 1', 'Hilang no 12', '1693193665.jpg', 'In Stock', '2023-08-27 20:34:25', '2023-09-07 22:54:36'),
(7, 'HM.02.2/02/007/2019', 'Tata Cara Pembentukan Nota Kesepahaman dan Perjanjian Kerja sama di lingkungan TNI', NULL, 'Badan Pembinaan Hukum TNI', '2019', '20', NULL, 'Lemari 1 Rak 5', NULL, '1693193825.jpg', 'In Stock', '2023-08-27 20:37:05', '2023-08-29 20:02:35'),
(8, 'HM.02.2/02/008/2016', 'Disiplin Prajurit TNI', NULL, 'Badan Pembinaan Hukum TNI', '2016', '26', NULL, 'Lemari 1 Rak 5', 'Buku Besar', '1693193929.jpg', 'In Stock', '2023-08-27 20:38:49', '2023-09-18 02:18:26'),
(9, 'HM.02.2/01/348-C1-C36/2012', 'Asas Asas Hukum Pidana di Indonesia dan Penerapannya', 'S.R. Sianturi, S.H', 'Badan Pembinaan Hukum TNI', '2012', '36', NULL, 'Lemari 1 Rak 4', 'buku ke 18 dan 13 tidak ada', '1693194106.jpg', 'In Stock', '2023-08-27 20:41:46', '2023-09-18 02:14:56'),
(10, 'HM.02.2/02/348-C1-C24/2013', 'Pengelolah Barang Milik Negara / Daerah', NULL, 'Badan Pembinaan Hukum TNI', '2013', '24', NULL, 'Lemari 1 Rak 4', NULL, '1693194195.jpg', 'In Stock', '2023-08-27 20:43:15', '2023-08-29 20:04:35'),
(11, 'HM.02.2/02/348-C1-C19/2019', 'Senjata Api', NULL, 'Badan Pembinaan Hukum TNI', '2013', '19', NULL, 'Lemari 1 Rak 4', NULL, '1693194267.jpg', 'In Stock', '2023-08-27 20:44:27', '2023-10-15 09:56:04'),
(12, 'HM.02.2/01/348-001/1996', 'Hukum Panitensia di Indonesia', 'S.R. Sianturi, S.H dan Mompang l.Panggabean, S.H', 'Alumni Ahaem Petehaem', '1996', '1', NULL, 'Lemari 1 Rak 1', NULL, '1693194329.jpg', 'In Stock', '2023-08-27 20:45:29', '2023-08-29 20:05:57'),
(13, 'HIM.02.2/02/014/2016', 'Himpunan Kebijakan Mahkamah Agung', NULL, 'Badan Pembinaan Hukum TNI', '2016', '22', NULL, 'Lemari 1 Rak 2', NULL, '1693194499.jpg', 'In Stock', '2023-08-27 20:48:19', '2023-08-29 20:06:46'),
(14, 'HM.02.2/02/015/2019', 'Peraturan Tentang Pengadaan Barang dan Jasa', NULL, 'Badan Pembinaan Hukum TNI', '2019', '15', NULL, 'Lemari 1 Rak 3', NULL, '1693194765.jpg', 'In Stock', '2023-08-27 20:52:45', '2023-08-29 20:07:22'),
(15, 'HM.02.2/02/016/2018', 'Peraturan Tentang Pemilu dan Pilkada', NULL, 'Badan Pembinaan Hukum TNI', '2018', '20', NULL, 'Lemari 1 Rak 3', NULL, '1693194859.jpg', 'In Stock', '2023-08-27 20:54:19', '2023-08-29 20:07:56'),
(16, 'HM.02.2/02/018/2017', 'Peraturan Tentang Perkawinan, Perlindungan Perempuan dan Anak', NULL, 'Badan Pembinaan Hukum TNI', '2017', '20', NULL, 'Lemari 1 Rak 3', NULL, '1693194937.jpg', 'In Stock', '2023-08-27 20:55:37', '2023-10-15 09:55:52'),
(17, 'HM.02.2/01/348-C1-C7/2015', 'Undang-Undang Tentang Pembentukan Peraturan Perundang Undangan', NULL, 'Badan Pembinaan Hukum TNI', '2015', '7', NULL, 'Lemari 1 Rak 5', NULL, '1693281677.jpg', 'In Stock', '2023-08-27 23:05:07', '2023-08-29 20:09:21'),
(20, 'HIM.02.2/01/XIV-C1-1C4/2015', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid XIV', NULL, 'Badan Pembinaan Hukum TNI', '2015', '4', NULL, 'Lemari 1 Rak 3', NULL, '1693206479.jpg', 'In Stock', '2023-08-28 00:07:59', '2023-08-29 20:12:43'),
(21, 'HIM.02.2/01/XIII-C1-C5/2014', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid XIII', NULL, 'Badan Pembinaan Hukum TNI', '2014', '5', NULL, 'Lemari 1 Rak 3', NULL, '1693206615.jpg', 'In Stock', '2023-08-28 00:10:15', '2023-08-29 20:11:59'),
(22, 'HIM.02.2/01/XII-348-C1-11/2014', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid XII', NULL, 'Badan Pembinaan Hukum TNI', '2013', '4', NULL, 'Lemari 1 Rak 3', NULL, '1693973285.jpg', 'In Stock', '2023-08-28 00:16:50', '2023-09-05 21:08:05'),
(23, 'HIM.02.2/01/XI348-C1-11/2012', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid XI', NULL, 'Badan Pembinaan Hukum TNI', '2012', '22', NULL, 'Lemari 1 Rak 3', 'Hilang no 9 dan 13', '1693973347.jpg', 'In Stock', '2023-08-28 00:18:33', '2023-09-05 21:09:07'),
(24, 'HIM.02.2/01/X-348-C1-C21/2011', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid X', NULL, 'Badan Pembinaan Hukum TNI', '2011', '21', NULL, 'Lemari 1 Rak 2', NULL, '1693973645.jpg', 'In Stock', '2023-08-28 00:31:48', '2023-09-05 21:14:05'),
(25, 'HIM.02.2/01/IX-348-C1-C14/2014', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid IX', NULL, 'Badan Pembinaan Hukum TNI', '2010', '14', NULL, 'Lemari 1 Rak 2', NULL, '1693973670.jpg', 'In Stock', '2023-08-28 00:34:17', '2023-09-05 21:14:30'),
(26, 'HIM.02.2/01/VIII-348-C1-C8/2012', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid VIII', NULL, 'Badan Pembinaan Hukum TNI', '2009', '8', NULL, 'Lemari 1 Rak 1', NULL, '1693973703.jpg', 'In Stock', '2023-08-28 00:37:25', '2023-09-05 21:15:03'),
(27, 'HIM.02.2/01/VII-348-C1-C4/2008', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid VII', NULL, 'Badan Pembinaan Hukum TNI', '2008', '4', NULL, 'Lemari 1 Rak 1', NULL, '1693973724.jpg', 'In Stock', '2023-08-28 00:46:03', '2023-09-05 21:15:24'),
(28, 'HIM.02.2/01/VI-348-C1-C5/2007', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid VI', NULL, 'Badan Pembinaan Hukum TNI', '2007', '5', NULL, 'Lemari 1 Rak 1', NULL, '1693973748.jpg', 'In Stock', '2023-08-28 00:50:45', '2023-09-05 21:15:48'),
(29, 'HIM.02.2/01/V-348-C1-C5/2006', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid V', NULL, 'Badan Pembinaan Hukum TNI', '2006', '5', NULL, 'Lemari 1 Rak 1', NULL, '1693973771.jpg', 'In Stock', '2023-08-28 00:52:18', '2023-09-05 21:16:11'),
(30, 'HIM.02.2/01/IV-348-C1-C5/2006', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid IV', NULL, 'Badan Pembinaan Hukum TNI', '2005', '5', NULL, 'Lemari 1 Rak 1', NULL, '1693973795.jpg', 'In Stock', '2023-08-28 00:53:40', '2023-09-05 21:16:35'),
(32, 'HIM.02.2/01/III-348-C1-C2/2004', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid III', NULL, 'Badan Pembinaan Hukum TNI', '2004', '2', NULL, 'Lemari 1 Rak 1', NULL, '1693973814.jpg', 'In Stock', '2023-08-28 01:17:42', '2023-09-05 21:16:54'),
(33, 'HIM.02.2/01/II-348-C1/2000', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid II', NULL, 'Badan Pembinaan Hukum TNI', '2000', '1', NULL, 'Lemari 1 Rak 1', NULL, '1693973836.jpg', 'In Stock', '2023-08-28 01:19:32', '2023-09-05 21:17:16'),
(34, 'HIM.02.2/01/I-348-C1/2000', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI jilid I', NULL, 'Badan Pembinaan Hukum TNI', '2000', '1', NULL, 'Lemari 1 Rak 1', NULL, '1693973884.jpg', 'In Stock', '2023-08-28 01:20:14', '2023-09-05 21:18:04'),
(35, 'HIM.02.2/01/348-C1/2004', 'Himpunan Peraturan Perundang Undangan bagi Prajurit TNI', NULL, 'Badan Pembinaan Hukum TNI', '2004', '1', NULL, 'Lemari 1 Rak 1', NULL, '1693973918.jpg', 'In Stock', '2023-08-28 01:23:38', '2023-09-05 21:18:38'),
(36, 'HIM.02.2/02/348-C1-C16/2009', 'Himpunan Peraturan tentang Penunjukan Perwira Penyerah Perkara', NULL, 'Badan Pembinaan Hukum TNI', '2009', '16', NULL, 'Lemari 1 Rak 1', 'Hilang no 13', '1693973984.jpg', 'In Stock', '2023-08-28 01:32:52', '2023-09-05 21:19:44'),
(37, 'HM.02.2/02/348-C1-C8/2020', 'Perjanjian Internasional Bidang Pertahanan', NULL, 'Badan Pembinaan Hukum TNI', '2020', '8', NULL, 'Lemari 1 Rak 1', NULL, '1693974022.jpg', 'In Stock', '2023-08-28 01:44:38', '2023-09-05 21:20:22'),
(38, 'HM.02.2/01/348-C1-C2/2014', 'Hukum Penitensia di Indonesia', 'S.R. Sianturi, S.H', 'Badan Pembinaan Hukum TNI', '2014', '2', NULL, 'Lemari 1 Rak 1', NULL, '1693974226.jpg', 'In Stock', '2023-08-28 01:49:35', '2023-09-05 21:23:46'),
(39, 'HIM.02.2/02/B11/1989-1990', 'Himpunan Surat Edaran Mahkamah Agung (SEMA) dan Peraturan/instruksi/keputusan ketua MA RI', NULL, 'Mahkamah Agung RI', '1991', '3', NULL, 'Lemari 2 Rak 1', NULL, '1693976112.jpg', 'In Stock', '2023-08-28 21:23:26', '2023-09-05 21:55:12'),
(40, 'HM.02.2/02/348-C1/2012', 'Konvensi Perserikatan Bangsa-Bangsa Tentang Hukum Laut', NULL, 'BABINKUM TNI', '2012', '9', NULL, 'Lemari 2 Rak 1', NULL, NULL, 'In Stock', '2023-08-28 21:26:32', '2023-08-29 20:36:02'),
(41, 'HM.02.2/02/348-C1/2014', 'CHICAGO Convention 1944 danTerjemahan', NULL, 'BABINKUM TNI', '2014', '2', NULL, 'Lemari 2 Rak 1', NULL, NULL, 'In Stock', '2023-08-28 21:33:28', '2023-08-29 20:36:51'),
(42, 'HIM.02.2/01/34802/2007/JILID 4', 'Himpunan Peraturan Perundang Undangan Pertanahan dan PPAT, Kehutanan Lingkungan dan AMDAL th 2006', NULL, 'CV.CITRA MANDIRI', '2007', '1', NULL, 'lemari 2 rak 1', NULL, NULL, 'In Stock', '2023-08-28 21:45:31', '2023-08-29 20:38:27'),
(43, 'HIM.02.2/01/348-C2/2007/JILID 5', 'Himpunan Peraturan Perundang Undangan Pertanahan dan PPAT, Kehutanan Lingkungan dan AMDAL th 2007', NULL, 'CV.CITRA MANDIRI', '2007', '1', NULL, 'Lemari 2 Rak 1', NULL, NULL, 'In Stock', '2023-08-28 21:47:04', '2023-08-29 20:39:09'),
(44, 'HIM.02.2/01/348-02/2007/JILID 6', 'Himpunan Peraturan Perundang Undangan Pertanahan dan PPAT, Kehutanan Lingkungan dan AMDAL th 2007-2008', NULL, 'CV.CITRA MANDIRI', '2007', '1', NULL, 'lemari 2 rak 1', NULL, NULL, 'In Stock', '2023-08-28 21:49:43', '2023-08-29 20:40:06'),
(45, 'HIM/348-02/C2/JILID 7', 'Himpunan Peraturan Perundang Undangan Pertanahan dan PPAT, Kehutanan Lingkungan dan AMDAL th 2008-2009', NULL, 'CV.CITRA MANDIRI', '2009', '1', NULL, 'Lemari 2 Rak 1', NULL, NULL, 'In Stock', '2023-08-28 21:50:35', '2023-08-28 21:50:35'),
(46, 'HM.02.2/04/340-14.1/2021', 'Opinio Juris Sive Necessitatis Vo. 14 No.1 April Hal 1-137', NULL, 'Komisi Yudisial RI', '2021', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693978591.jpg', 'In Stock', '2023-08-28 22:34:29', '2023-09-05 22:36:31'),
(47, 'HM.02.2/04/340-14.2/2021', 'Summum Ius Summa Iniuria Vol.14 No.2 Agustus 2021 Hal.139-290', NULL, 'Komisi Yudisial RI', '2021', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693978661.jpg', 'In Stock', '2023-08-28 22:35:37', '2023-09-05 22:37:41'),
(48, 'HM.02.2/04/340-14-3/2021', 'Locus Standi Vol.14 No.3 Desember 2021-431', NULL, 'Komisi Yudisial RI', '2021', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693978701.jpg', 'In Stock', '2023-08-28 22:36:31', '2023-09-05 22:38:21'),
(49, 'HM.02.2/04/340-06.1/2013', 'Menakar Res Judicata Vol.6 No.1 April 2013', NULL, 'Komisi Yudisial RI', '2013', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693978730.jpg', 'In Stock', '2023-08-28 22:38:20', '2023-09-05 22:38:50'),
(50, 'HM.02.2/04/340-06-2/2013', 'Hak Dalam Kemelut Hukum Vol.6 No.2 Agustus 2013', NULL, 'Komisi Yudisial RI', '2013', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693978822.jpg', 'In Stock', '2023-08-28 22:41:34', '2023-09-05 22:40:22'),
(51, 'HM.02.2/04/340-06-3/2013', 'Pertarungan Antara Kuasa dan Tafsir Vol.6 No.3 Desember 2013', NULL, 'Komisi Yudisial RI', '2013', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693979043.jpg', 'In Stock', '2023-08-28 22:42:29', '2023-09-05 22:44:03'),
(52, 'HM.02.2/04/340-12.2/2019', 'Acta Non Verba Vol.12 No.2 Agustus 2019 Hal 141-268', NULL, 'Komisi Yudisial RI', '2019', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693979085.jpg', 'In Stock', '2023-08-28 22:44:22', '2023-09-05 22:44:45'),
(53, 'HM.02.2/04/340-12.1/2019', 'Politik dan Hukum Vol.12 No.1 Agustus 2019 Hal 141-268', NULL, 'Komisi Yudisial RI', '2019', '2', NULL, 'Lemari 2 Rak 1', NULL, '1693979149.jpg', 'In Stock', '2023-08-28 22:49:42', '2023-09-05 22:45:49'),
(54, 'HM.02.2/04/340-11.1/2018', 'Ius Bonumque Vol.11 No.1 Desember 2018 Hal.267-406', NULL, 'Komisi Yudisial RI', '2018', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693979176.jpg', 'In Stock', '2023-08-28 22:52:49', '2023-09-05 22:46:16'),
(55, 'HM.02.2/04/340-11.2/2018', 'In Causa Positum Vol.11 No.2 Desember 2018 Hal.267-406', NULL, 'Komisi Yudisial RI', '2018', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693979202.jpg', 'In Stock', '2023-08-28 22:53:46', '2023-09-05 22:46:42'),
(56, 'HM.02.2/04/340-11.3/2018', 'Pari Passu Vol.11 No.3 Desember 2018 Hal.267-406', NULL, 'Komisi Yudisial RI', '2018', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693979256.jpg', 'In Stock', '2023-08-28 22:55:03', '2023-09-05 22:47:36'),
(57, 'HM.02.2/04/340-7.11/2014', 'Conflictus Legem Vol.7 No.1 April 2014', NULL, 'Komisi Yudisial RI', '2014', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693979292.jpg', 'In Stock', '2023-08-28 22:57:59', '2023-09-05 22:48:12'),
(58, 'HM.02.2/04/340-07.3/2014', 'Libertas, Justitia,Veritas Vo.7 No.3 Desember 2014 Hal 213-328', NULL, 'Komisi Yudisial RI', '2014', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693979315.jpg', 'In Stock', '2023-08-28 22:59:10', '2023-09-05 22:48:35'),
(59, 'HM.02.2/04/340-08.3/2015', 'Idealitas dan Realitas Keadilan Vo.8 No.3 Desember 2015 Hal 251-359', NULL, 'Komisi Yudisial RI', '2015', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693979352.jpg', 'In Stock', '2023-08-28 23:01:40', '2023-09-05 22:49:12'),
(60, 'HM.02.2/04/340-09.1/2016', 'Divergensi Tafsir Vol.9 No.1 April 2016 Hal. 1-112', NULL, 'Komisi Yudisial RI', '2016', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693979380.jpg', 'In Stock', '2023-08-28 23:03:08', '2023-09-05 22:49:40'),
(61, 'HM.02.2/04/340-10.2/2017', 'Ex Fida Bona Vol.10 No.2 Agustus 2017 Hal.115-234', NULL, 'Komisi Yudisial RI', '2017', '2', NULL, 'Lemari 2 Rak 1', NULL, '1693979406.jpg', 'In Stock', '2023-08-28 23:05:08', '2023-09-05 22:50:06'),
(62, 'HM.02.2/04/340-10/2017', 'Abrogatio Legis Vo.10 No.1 April 2017 Hal. 1-114', NULL, 'Komisi Yudisial RI', '2017', '1', NULL, 'Lemari 2 Rak 1', NULL, '1693979425.jpg', 'In Stock', '2023-08-28 23:07:30', '2023-09-05 22:50:25'),
(63, 'HM.02.2/04/340-10.3/2017', 'Alieni Juris', NULL, 'Komisi Yudisial RI', '2017', '2', NULL, 'Lemari 2 Rak 1', NULL, '1693979445.jpg', 'In Stock', '2023-08-28 23:08:44', '2023-09-10 16:35:15'),
(64, 'HM.02.2/05/340-1/2017', 'Hukum Humaniter Tentang Sengketa Bersenjata', NULL, 'badan pembinaan hukum tni', '2017', '19', NULL, 'Lemari 2 Rak 2', NULL, '1693979482.jpg', 'In Stock', '2023-08-28 23:21:52', '2023-09-05 22:51:22'),
(65, 'HM.02.2/04/340-07.1/2017', 'Hukum dan Peradilan Vo.07 No.1 Maret 2018', NULL, 'Mahkamah Agung RI', '2018', '2', NULL, 'Lemari 2 Rak 2', NULL, '1694134244.jpg', 'In Stock', '2023-08-28 23:25:17', '2023-09-07 17:50:44'),
(66, 'HM.02.2/04/340-06.3/2017', 'Hukum dan Peradilan Vo.06 No.3 Maret 2017', NULL, 'Mahkamah Agung RI', '2017', '1', NULL, 'Lemari 2 Rak 2', NULL, '1694134284.jpg', 'In Stock', '2023-08-28 23:28:26', '2023-09-07 17:51:24'),
(67, 'HM.02.2/04/340-06.2/2017', 'Hukum dan Peradilan Vo.06 No.2 Maret 2017', NULL, 'Mahkamah Agung RI', '2017', '1', NULL, 'Lemari 2 Rak 2', NULL, '1694134309.jpg', 'In Stock', '2023-08-28 23:29:34', '2023-09-07 17:51:49'),
(68, 'HM.02.2/01/340.05.1/2016', 'Hukum dan Peradilan Vo.02 No.1 Maret 2016', NULL, 'Mahkamah Agung RI', '2017', '1', NULL, 'Lemari 2 Rak 1', NULL, '1694134350.jpg', 'In Stock', '2023-08-28 23:30:55', '2023-09-07 17:52:30'),
(69, 'HM.02.2/01/340-05.2/2016', 'Hukum dan Peradilan Vo.05 No.2 Maret 2016', NULL, 'Mahkamah Agung RI', '2016', '1', NULL, 'Lemari 2 Rak 2', NULL, '1694134381.jpg', 'In Stock', '2023-08-28 23:32:17', '2023-09-07 17:53:01'),
(70, 'HM.02.2/01/340-05.3/2016', 'Hukum dan Peradilan Vo.05 No.3 Maret 2016', NULL, 'Mahkamah Agung RI', '2016', '1', NULL, 'Lemari 2 Rak 2', NULL, NULL, 'In Stock', '2023-08-28 23:33:34', '2023-08-29 22:38:05'),
(71, 'HM.02.2/01/340.04.1/2015', 'Hukum dan Peradilan Vo.04 No.1 Maret 2015', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 2 Rak 1', NULL, '1694134489.jpg', 'In Stock', '2023-08-28 23:35:02', '2023-09-07 17:54:49'),
(72, 'HM.02.2/01/340.04.2/2015', 'Hukum dan Peradilan Vo.04 No.2 Maret 2015', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 2 Rak 1', NULL, '1694134519.jpg', 'In Stock', '2023-08-28 23:37:05', '2023-09-07 17:55:19'),
(73, 'HM.02.2/01/340.04.3/2015', 'Hukum dan Peradilan Vo.04 No.3 Maret 2015', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 2 Rak 1', NULL, '1694134573.jpg', 'In Stock', '2023-08-28 23:38:12', '2023-09-07 17:56:13'),
(74, 'HM.02.2/01/34003.1/2014', 'Hukum dan Peradilan Vo.03 No.1 Maret 2014', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 2 Rak 1', NULL, '1694134607.jpg', 'In Stock', '2023-08-28 23:40:27', '2023-09-07 17:56:47'),
(75, 'HM.02.2/01/340.03.2/2014', 'Hukum dan Peradilan Vo.03 No.2 Maret 2014', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 2 Rak 1', NULL, '1694134637.jpg', 'In Stock', '2023-08-28 23:41:50', '2023-09-07 17:57:17'),
(76, 'HM.02.2/04/340.03.3/2014', 'Hukum dan Peradilan Vo.03 No.3 Maret 2014', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 2 Rak 1', NULL, '1694134661.jpg', 'In Stock', '2023-08-28 23:42:40', '2023-09-07 17:59:13'),
(78, 'HM.02.2/04/340.02.3/2013', 'Hukum dan Peradilan Vo.02 No.3 November 2013', NULL, 'Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 2 Rak 1', NULL, '1694134779.jpg', 'In Stock', '2023-08-28 23:44:23', '2023-09-07 17:59:39'),
(79, 'HM.02.2/04/340.02.2/2013', 'Hukum dan Peradilan Vo.02 No.3 Juli 2017', NULL, 'Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 2 Rak 1', NULL, NULL, 'In Stock', '2023-08-28 23:46:02', '2023-08-29 22:48:49'),
(80, 'HM.02.2/04/340.02.1/2013', 'Hukum dan Peradilan Vo.02 No.1 Maret 2013', NULL, 'Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 2 Rak 1', NULL, '1694134901.jpg', 'In Stock', '2023-08-28 23:48:03', '2023-09-07 18:01:41'),
(81, 'HM.02.2/04/340.01.2/2012', 'Hukum dan Peradilan Vo.01 No.2 Juli 2012', NULL, 'Mahkamah Agung RI', '2012', '1', NULL, 'Lemari 2 Rak 1', NULL, '1694134923.jpg', 'In Stock', '2023-08-28 23:49:37', '2023-09-07 18:02:03'),
(82, 'HM.02.2/04/340.01.2/JULI-2012', 'Hukum dan Peradilan Vo.01 No.2 Juli 2012', NULL, 'Mahkamah Agung RI', '2012', '1', NULL, 'Lemari 2 Rak 1', NULL, NULL, 'In Stock', '2023-08-28 23:50:05', '2023-08-29 22:51:55'),
(83, 'HM.02.2/04/340.01.1/2012', 'Hukum dan Peradilan Vo.01 No.1 Maret 2012', NULL, 'Mahkamah Agung RI', '2012', '1', NULL, 'Lemari 2 Rak 1', NULL, '1694134992.jpg', 'In Stock', '2023-08-28 23:51:18', '2023-09-07 18:03:12'),
(84, 'HM.02.2/06/348-001/1951', 'Surat Keputusan MA RI', NULL, 'Mahkamah Agung RI', '1951', '3', NULL, 'Lemari 2 Rak 2', NULL, NULL, 'In Stock', '2023-08-28 23:57:05', '2023-08-29 22:56:26'),
(85, 'HIM.02.2/02/01/1996', 'Himpunan Bahan dan Perumusan Rakernas', NULL, 'Mahkamah Agung RI', '1996', '5', NULL, 'Lemari 2 Rak 2', NULL, '1694135183.jpg', 'In Stock', '2023-08-29 00:08:29', '2023-09-07 18:06:23'),
(86, 'HM.02.2/01/01/2006', 'Atasan Yang Berhak Menghukum Dalam Lingkungan TNI', NULL, 'Badan Pembinaan Hukum TNI', '2006', '181', NULL, 'Lemari 2 Rak 2', 'Besar', '1693980897.jpg', 'In Stock', '2023-08-29 00:12:51', '2023-09-05 23:14:57'),
(87, 'HIM.02.2/08/2006', 'Himpunan Peraturan', NULL, 'badan pembinaan hukum tni', '2006', '54', NULL, 'Lemari 2 Rak 2', 'Atasan Yang Berhak Mebghukum Dalam Lingkungan TNI', NULL, 'In Stock', '2023-08-29 00:25:26', '2023-08-29 23:04:50'),
(88, 'HM.02.2/02/348.006/1997', 'Abstrak Surat Edaran MA RI', NULL, 'Mahkamah Agung RI', '1997', '3', NULL, 'Lemari 2 Rak 3', NULL, '1693981677.jpg', 'In Stock', '2023-08-29 00:27:25', '2023-09-05 23:27:57'),
(89, 'HM.02.2/02/348.01/1997', 'Abstrak Surat Petunjuk MA RI', NULL, 'Mahkamah Agung RI', '1997', '6', NULL, 'Lemari 2 Rak 3', NULL, '1693981561.jpg', 'In Stock', '2023-08-29 00:28:44', '2023-09-05 23:26:01'),
(90, 'HM.02.2/02/348.007/1998', 'Abstrak Surat Edaran MA RI 1982-1993', NULL, 'Mahkamah Agung RI', '1998', '5', NULL, 'Lemari 2 Rak 3', NULL, '1693981792.jpg', 'In Stock', '2023-08-29 00:30:47', '2023-09-05 23:29:52'),
(91, 'HIM.02.2/02/348-01/1999', 'Himpunan Surat Petunjuk MA RI dan Intruksi Mahkamah Agung RI Tahun 1951 sd 1994', NULL, 'Mahkamah Agung RI', '1999', '2', NULL, 'Lemari 2 Rak 4', NULL, '1693981885.jpg', 'In Stock', '2023-08-29 00:40:32', '2023-09-05 23:31:25'),
(92, 'HIM.02.2/02/348-01/1991', 'Himpunan  Surat Edaran MA RI dan Peraturan/Intruksi/Keputusan/Ketua MA RI', NULL, 'Mahkamah Agung RI', '1991', '3', NULL, 'Lemari 2 Rak 4', NULL, NULL, 'In Stock', '2023-08-29 00:43:42', '2023-08-29 23:09:34'),
(93, 'HIM.02.2/02/348-01/1996', 'Pelengkapan Himpunan Peraturan Perundang-Undang', NULL, 'Mahkamah Agung RI', '1996', '3', NULL, 'Lemari 2 Rak 4', NULL, '1694135346.jpg', 'In Stock', '2023-08-29 00:51:00', '2023-09-07 18:09:06'),
(94, 'HIM.02.2/02/SEMA/348-01/1993', 'Himpunan Surat Edaran MA (SEMA) dan Peraturan/instruksi Ketua MA RI', NULL, 'Mahkamah Agung RI', '1993', '3', NULL, 'Lemari 2 Rak 4', NULL, '1693982421.jpg', 'In Stock', '2023-08-29 00:52:54', '2023-09-05 23:40:21'),
(95, 'HIM/348.110/1986-1988', 'Himpunan  Surat Edaran MA RI dan Peraturan/Intruksi/Keputusan/Ketua MA RI', NULL, 'Mahkamah Agung RI', '1986', '3', NULL, 'Lemari 2 Rak 4', NULL, '1693982565.jpg', 'In Stock', '2023-08-29 00:54:31', '2023-09-05 23:42:45'),
(96, 'HIM.02.2/02/348-01/1993', 'Himpunan Peraturan Perundang-Undangan tentang Perumahan', NULL, 'Mahkamah Agung RI', '1993', '1', NULL, 'Lemari 2 Rak 4', NULL, '1693982625.jpg', 'In Stock', '2023-08-29 00:56:33', '2023-09-05 23:43:45'),
(97, 'HIM.02.2/02/348-01/1991-1993', 'Himpunan  Surat Edaran MA (SEMA) dan Peraturan/Intruksi/Keputusan/Ketua MA RI th 1991-1993', NULL, 'Mahkamah Agung RI', '1993', '1', NULL, 'Lemari 2 Rak 4', NULL, '1693982668.jpg', 'In Stock', '2023-08-29 01:29:57', '2023-09-05 23:44:28'),
(98, 'HIM.02.2/02/SEMA-01/1991', 'Himpunan SEMA dan Peraturan/Keputusan/Instruksi/Petunjuk Ketua MA RI th 1979 - 1985', NULL, 'Mahkamah Agung RI', '1991', '2', NULL, 'Lemari 2 Rak 4', NULL, '1693983046.jpg', 'In Stock', '2023-08-29 01:37:36', '2023-09-05 23:50:46'),
(99, 'HIM.02.2/02/SEMA-01/1993', 'Himpunan SEMA dan Peraturan/Instruksi/Keputusan/Surat Keputusan Bersama Ketua MA RI th 1986-1988', NULL, 'Mahkamah Agung RI', '1993', '1', NULL, 'Lemari 2 Rak 4', NULL, '1693983126.jpg', 'In Stock', '2023-08-29 01:41:40', '2023-09-05 23:52:06'),
(100, 'HIM.02.2/02/SEMA/348-01/1995', 'Himpunan SEMA dan Peraturan/Instruksi/Keputusan Ketua MA RI th 1993 - 1994', NULL, 'Mahkamah Agung RI', '1995', '1', NULL, 'Lemari 2 Rak 4', NULL, '1693983218.jpg', 'In Stock', '2023-08-29 01:47:18', '2023-09-05 23:53:38'),
(101, 'HIM.02.2/02/SKP-01/1986', 'Himpunan Surat Keputusan Ketua Mahkamah Agung RI', NULL, 'Mahkamah Agung RI', '1986', '1', NULL, 'Lemari 2 Rak 4', NULL, NULL, 'In Stock', '2023-08-29 01:48:48', '2023-08-30 01:42:59'),
(102, 'HIM.02.2/02/SEMA-01/1979', 'Himpunan SEMA th 1951 - 1978', NULL, 'Mahkamah Agung RI', '1979', '1', NULL, 'Lemari 1 Rak 4', NULL, '1693983446.jpg', 'In Stock', '2023-08-29 01:50:03', '2023-09-05 23:57:26'),
(103, 'HM.02.2/07/472.2/1995', 'Peraturan Perundang-Undang (SJDI Hukum) no 2', NULL, 'Mahkamah Agung RI', '1995', '2', NULL, 'Lemari 2 Rak 3', NULL, '1693983869.jpg', 'In Stock', '2023-08-29 21:03:47', '2023-09-06 00:07:54'),
(104, 'HM.02.2/07/03/1996', 'Peraturan Perundang-Undang (SJDI Hukum) no 3', NULL, 'Mahkamah Agung RI', '1996', '1', NULL, 'Lemari 2 Rak 3', NULL, '1693984050.jpg', 'In Stock', '2023-08-29 21:05:10', '2023-09-06 00:07:30'),
(105, 'HM.02.2/07/04/1996', 'Peraturan Perundang-Undang (SJDI Hukum) no 4', NULL, 'Mahkamah Agung RI', '1996', '1', NULL, 'Lemari 2 Rak 3', NULL, '1693983997.jpg', 'In Stock', '2023-08-29 21:06:05', '2023-09-06 00:06:37'),
(106, 'HM.02.2/07/473.5/1996', 'Peraturan Perundang-Undang (SJDI Hukum) no 5', NULL, 'Mahkamah Agung RI', '1996', '2', NULL, 'Lemari 2 Rak 3', NULL, '1693983934.jpg', 'In Stock', '2023-08-29 21:06:59', '2023-09-06 00:05:34'),
(107, 'HM.02.2/07/474.6/1996', 'Peraturan Perundang-Undang (SJDI Hukum) no 6', NULL, 'Mahkamah Agung RI', '1996', '2', NULL, 'Lemari 2 Rak 3', NULL, '1693984113.jpg', 'In Stock', '2023-08-29 21:08:02', '2023-09-06 00:08:33'),
(108, 'HM.02.2/07/475.7/1997', 'Peraturan Perundang-Undang (SJDI Hukum) no 7', NULL, 'Mahkamah Agung RI', '1997', '1', NULL, 'Lemari 2 Rak 3', NULL, '1693984235.jpg', 'In Stock', '2023-08-29 21:08:51', '2023-09-06 00:10:35'),
(109, 'HM.02.2/07/476.8/1997', 'Peraturan Perundang-Undang (SJDI Hukum) no 8', NULL, 'Mahkamah Agung RI', '1997', '2', NULL, 'Lemari 2 Rak 3', NULL, '1693984274.jpg', 'In Stock', '2023-08-29 21:10:35', '2023-09-06 00:11:14'),
(110, 'HM.02.2/07/477.9/1998', 'Peraturan Perundang-Undang (SJDI Hukum) no 9', NULL, 'Mahkamah Agung RI', '1998', '1', NULL, 'Lemari 2 Rak 3', NULL, '1693984337.jpg', 'In Stock', '2023-08-29 21:11:33', '2023-09-06 00:12:17'),
(111, 'HM.02.2/07/478.10/1998', 'Peraturan Perundang-Undang (SJDI Hukum) no 10', NULL, 'Mahkamah Agung RI', '1998', '1', NULL, 'Lemari 2 Rak 3', NULL, '1693984369.jpg', 'In Stock', '2023-08-29 21:12:13', '2023-09-06 00:12:49'),
(112, 'HM.02.2/07/479.11/1998', 'Peraturan Perundang-Undang (SJDI Hukum) no 11', NULL, 'Mahkamah Agung RI', '1998', '1', NULL, 'Lemari 2 Rak 3', NULL, '1693984453.jpg', 'In Stock', '2023-08-29 21:13:16', '2023-09-06 00:14:13'),
(113, 'HM.02.2/07/480.12/1999', 'Peraturan Perundang-Undang (SJDI Hukum) no 12', NULL, 'Mahkamah Agung RI', '1999', '2', NULL, 'Lemari 2 Rak 3', NULL, '1693984563.jpg', 'In Stock', '2023-08-29 21:14:23', '2023-09-06 00:16:03'),
(114, 'HM.02.2/07/13/1999', 'Peraturan Perundang-Undang (SJDI Hukum) no 13', NULL, 'Mahkamah Agung RI', '1999', '2', NULL, 'Lemari 2 Rak 3', NULL, '1693984623.jpg', 'In Stock', '2023-08-29 21:15:20', '2023-09-06 00:17:03'),
(115, 'HM.02.2/07/482.15/2000', 'Peraturan Perundang-Undang (SJDI Hukum) no 15', NULL, 'Mahkamah Agung RI', '2000', '5', NULL, 'Lemari 2 Rak 3', NULL, '1693984727.jpg', 'In Stock', '2023-08-29 21:16:10', '2023-09-06 00:18:47'),
(116, 'HM.02.2/07/483.16/2000', 'Peraturan Perundang-Undang (SJDI Hukum) no 16', NULL, 'Mahkamah Agung RI', '2000', '2', NULL, 'Lemari 2 Rak 3', NULL, '1693984802.jpg', 'In Stock', '2023-08-29 21:17:01', '2023-09-06 00:20:02'),
(117, 'HM.02.2/07/17/2000', 'Peraturan Perundang-Undang (SJDI Hukum) no 17', NULL, 'Mahkamah Agung RI', '2000', '3', NULL, 'Lemari 2 Rak 3', NULL, '1693984854.jpg', 'In Stock', '2023-08-29 21:18:15', '2023-09-06 00:20:54'),
(118, 'HM.02.2/07/18/2000', 'Peraturan Perundang-Undang (SJDI Hukum) no 18', NULL, 'Mahkamah Agung RI', '2000', '2', NULL, 'Lemari 2 Rak 3', NULL, '1693985310.jpg', 'In Stock', '2023-08-29 21:19:09', '2023-09-06 00:28:30'),
(119, 'HM.02.2/07/19/2001', 'Peraturan Perundang-Undang (SJDI Hukum) no 19', NULL, 'Mahkamah Agung RI', '2001', '1', NULL, 'Lemari 2 Rak 3', NULL, '1693985377.jpg', 'In Stock', '2023-08-29 21:19:49', '2023-09-06 00:29:37'),
(120, 'HM.02.2/07/20/2001', 'Peraturan Perundang-Undang (SJDI Hukum) no 20', NULL, 'Mahkamah Agung RI', '2001', '2', NULL, 'Lemari 2 Rak 3', NULL, '1693985426.jpg', 'In Stock', '2023-08-29 21:20:48', '2023-09-06 00:30:26'),
(121, 'HM.02.2/07/21/2001', 'Peraturan Perundang-Undang (SJDI Hukum) no 21', NULL, 'Mahkamah Agung RI', '2001', '4', NULL, 'Lemari 2 Rak 3', NULL, '1693985473.jpg', 'In Stock', '2023-08-29 21:21:28', '2023-09-06 00:31:13'),
(122, 'HM.02.2/07/22/2002', 'Peraturan Perundang-Undang (SJDI Hukum) no 22', NULL, 'Mahkamah Agung RI', '2002', '2', NULL, 'Lemari 2 Rak 3', NULL, '1693985533.jpg', 'In Stock', '2023-08-29 21:22:08', '2023-09-06 00:32:13'),
(123, 'HM.02.2/07/23/2002', 'Peraturan Perundang-Undang (SJDI Hukum) no 23', NULL, 'Mahkamah Agung RI', '2002', '2', NULL, 'Lemari 2 Rak 3', NULL, '1693985585.jpg', 'In Stock', '2023-08-29 21:22:43', '2023-09-06 00:33:05'),
(124, 'HM.02.2/07/24/2002', 'Peraturan Perundang-Undang (SJDI Hukum) no 24', NULL, 'Mahkamah Agung RI', '2002', '4', NULL, 'Lemari 2 Rak 3', NULL, '1693985671.jpg', 'In Stock', '2023-08-29 21:23:25', '2023-09-06 00:34:31'),
(125, 'HM.02.2/07/25/2003', 'Peraturan Perundang-Undang (SJDI Hukum) no 25', NULL, 'Mahkamah Agung RI', '2003', '2', NULL, 'Lemari 2 Rak 3', NULL, '1693985841.jpg', 'In Stock', '2023-08-29 21:24:12', '2023-09-06 00:37:21'),
(126, 'HM.02.2/07/26/2003', 'Peraturan Perundang-Undang (SJDI Hukum) no 26', NULL, 'Mahkamah Agung RI', '2003', '33', NULL, 'Lemari 2 Rak 3', NULL, '1694051099.jpg', 'In Stock', '2023-08-29 21:25:02', '2023-09-06 18:44:59'),
(127, 'HM.02.2/07/27/2003', 'Peraturan Perundang-Undang (SJDI Hukum) no 27', NULL, 'Mahkamah Agung RI', '2003', '4', NULL, 'Lemari 2 Rak 3', NULL, '1694051137.jpg', 'In Stock', '2023-08-29 21:26:00', '2023-09-06 18:45:37'),
(128, 'HM.02.2/07/33/2006', 'Peraturan Perundang-Undang (SJDI Hukum) no 33', NULL, 'Mahkamah Agung RI', '2006', '1', NULL, 'Lemari 2 Rak 3', NULL, '1694051171.jpg', 'In Stock', '2023-08-29 21:27:05', '2023-09-06 18:46:11'),
(129, 'HM.02.2/07/34/2006', 'Peraturan Perundang-Undang (SJDI Hukum) no 34', NULL, 'Mahkamah Agung RI', '2006', '1', NULL, 'Lemari 2 Rak 3', NULL, '1694051199.jpg', 'In Stock', '2023-08-29 21:27:50', '2023-09-06 18:46:39'),
(130, 'HM.02.2/07/36/2008', 'Peraturan Perundang-Undang (SJDI Hukum) no 36', NULL, 'Mahkamah Agung RI', '2008', '1', NULL, 'Lemari 2 Rak 3', NULL, '1694051266.jpg', 'In Stock', '2023-08-29 21:28:25', '2023-09-06 18:47:46'),
(131, 'HM.02.2/07/38/2010', 'Peraturan Perundang-Undang (SJDI Hukum) no 38', NULL, 'Mahkamah Agung RI', '2010', '1', NULL, 'Lemari 2 Rak 3', NULL, '1694051329.jpg', 'In Stock', '2023-08-29 21:29:03', '2023-09-06 18:48:49'),
(132, 'HM.02.2/07/PRO/2001', 'Informasi UU RI nomor 25 tahun 2000 tentang Program Pembangunan Nasional Tahun 2000-2004', NULL, 'Mahkamah Agung RI', '2001', '2', NULL, 'Lemari 2 Rak 3', NULL, '1694051581.jpg', 'In Stock', '2023-08-29 23:44:06', '2023-09-06 18:53:01'),
(133, 'HM.02.2/07/PTK/1999', 'Informasi Perpu Bidang POLITIK', NULL, 'Mahkamah Agung RI', '1999', '2', NULL, 'Lemari 2 Rak 3', NULL, '1694051665.jpg', 'In Stock', '2023-08-29 23:46:16', '2023-09-06 18:54:25'),
(134, 'HM.02.2/07/KKP/2007', 'Informasi Perpu tentang Keimigrasian, Kewarganegaraan, Perlindungan Saksi dan Korban', NULL, 'Mahkamah Agung RI', '2007', '1', NULL, 'Lemari 2 Rak 3', NULL, '1694051696.jpg', 'In Stock', '2023-08-29 23:50:42', '2023-09-06 18:54:56'),
(135, 'HM.02.2/07/HAM/2003', 'Informasi Perpu Tentang Hak Asasi Manusia', NULL, 'Mahkamah Agung RI', '2003', '1', NULL, 'Lemari 2 Rak 3', NULL, '1694051754.jpg', 'In Stock', '2023-08-29 23:52:41', '2023-09-06 18:55:54'),
(136, 'HM.02.2/07/KHU/PDO/2014', 'Informasi Perpu tentang Pedoman Penyusun Kebijakan Mahkamah Agung RI', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 2 Rak 3', NULL, '1694051842.jpg', 'In Stock', '2023-08-29 23:55:10', '2023-09-06 18:57:22'),
(137, 'HM.02.2/07/KHU/2013', 'Informasi Perpu tentang Penyusaian Batasan Tindak Pidana Ringan dan Jumlah Denda Dalam KUHP', NULL, 'Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 2 Rak 3', NULL, '1694051889.jpg', 'In Stock', '2023-08-29 23:58:26', '2023-10-02 05:49:41'),
(138, 'HM.02.2/07/JDI/KHU/2002', 'Informasi Perpu tentang Putusan Sidang Tahunan MPR RI tahun 2001', NULL, 'Mahkamah Agung RI', '2002', '1', NULL, 'Lemari 2 Rak 3', NULL, '1694051926.jpg', 'In Stock', '2023-08-30 00:26:24', '2023-09-06 18:58:46'),
(139, 'HM.02.2/07/41/2014', 'Informasi Perpu tentang Bantuan Hukum', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 2 Rak 3', NULL, '1694051955.jpg', 'In Stock', '2023-08-30 00:30:46', '2023-09-06 18:59:15'),
(140, 'HM.02.2/07/KHU/PID/2003', 'Informasi Perpu tentang Tindak Pidana Pencucian Uang Pemberatasan Tindak Pidana Terorisme GRASI', NULL, 'Mahkamah Agung RI', '2003', '2', NULL, 'Lemari 2 Rak 3', NULL, '1694051986.jpg', 'In Stock', '2023-08-30 00:36:08', '2023-09-06 18:59:46'),
(141, 'HM.02.2/07/PUT/MPR/2000', 'Informasi Perpu tentang Putusan MPR RI ( dalam sidang tahunan, 7-18 Agustus 2000', NULL, 'Mahkamah Agung RI', '2000', '3', NULL, 'Lemari 2 Rak 3', NULL, '1694052053.jpg', 'In Stock', '2023-08-30 00:51:56', '2023-09-06 19:00:53'),
(142, 'HM.02.2/07/BUL/KHU/1995', 'Buletin Informasi Perpu ( SJDI-Hukum ) Mahkamah Agung RI', NULL, 'Mahkamah Agung RI', '1995', '3', NULL, 'Lemari 2 Rak 3', NULL, '1694052084.jpg', 'In Stock', '2023-08-30 00:54:58', '2023-09-06 19:01:24'),
(143, 'HM.02.2/08/01', 'Disiplin Prajurit TNI', NULL, 'Badan Pembinaan Hukum TNI', '2016', '42', NULL, 'Lemari 2 Rak 3', NULL, '1694052134.jpg', 'In Stock', '2023-08-30 01:08:22', '2023-09-06 19:02:14'),
(144, 'HM.02.2/08.01', 'Buku Saku Keankuman dan Kepaperaan', NULL, 'Badan Pembinaan Hukum TNI', '2017', '182', NULL, 'Lemari 2 Rak 3', NULL, NULL, 'In Stock', '2023-08-30 01:11:17', '2023-08-30 01:25:45'),
(145, 'HM.02.2/08/01/', 'Pedoman Tata Cara Melaksanakan Pertempuran Sesuai Dengan Hukum Humaniter Internasional', NULL, 'Badan Pembinaan Hukum TNI', '2019', '45', NULL, 'Lemari 2 Rak 3', NULL, NULL, 'In Stock', '2023-08-30 01:14:14', '2023-08-30 01:14:14'),
(146, 'HIM.02.2/08/01', 'Buku Saku Prajurit TNI Tentang Hak Asasi Manusia', NULL, 'Badan Pembinaan Hukum TNI', '2012', '31', NULL, 'Lemari 2 Rak 1', NULL, NULL, 'In Stock', '2023-08-30 01:35:47', '2023-08-30 01:35:47'),
(147, 'HM.02.2/09/001/2014', 'Himpunan Dan Anotasi Putusan-Putusan MA RI Tentang Sengketa Harta Waqaf', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694135598.jpg', 'In Stock', '2023-09-03 20:48:58', '2023-09-07 18:13:18'),
(148, 'HM.02.2/09/346.RUM.008/2014', 'Rumusan Akad-Akad Syariah Pada Perbankan Syariah Implementasi dan Akibat Hukumnya', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694135671.jpg', 'In Stock', '2023-09-03 20:50:36', '2023-09-07 18:14:31'),
(149, 'HM.02.2/09/347.PEM.001/2015', 'Putusan Uji Materi UU oleh Mahkamah Konstitusi dan Pengaruhnya Terhadap MA dan Badan Peradilan di Bawahnya', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694135723.jpg', 'In Stock', '2023-09-03 20:52:29', '2023-09-07 18:15:23'),
(150, 'HM.02.2/09/347.01/2015', 'Pengkajian Tentang Putusan Pemidanaan Lebih Tinggi Dari Tuntutan Jaksa Penuntut Umum', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694135809.jpg', 'In Stock', '2023-09-03 20:54:52', '2023-09-07 18:16:49'),
(151, 'HM.02.2/Vol-IV/no-02/Agustus/2011', 'Jurnal Yudisial Antinomi Penegakan Hukum', 'Widodo Dwi Putro, S.H., M.H.,  Mirza Alfath S,S.H.,  M.H., Dr Shidarta, S.H., MHum.,  Yudistiro, S.H., M.H.,  Dr. Widiada Gunakarya, SA., S.H., M.H.,', 'Komisi Yudisial RI', '2011', '1', NULL, 'Lemari 2 Rak 2', NULL, '1694052812.jpg', 'In Stock', '2023-09-03 20:55:35', '2023-09-06 19:13:32'),
(152, 'HM.02.2/09/347.PEN.001/2015', 'Pengkajian Tentang Pelaksanaan Diklat Sertifikasi Hakim Mediasi', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694135845.jpg', 'In Stock', '2023-09-03 21:00:30', '2023-09-07 18:17:25'),
(153, 'HM.02.2/PED/2004', 'Pedoman Standar Pelayanan Peradilan Yang Cepat dan Transparan di Lingkungan Badan Peradilan', NULL, 'Mahkamah Agung RI', '2004', '2', NULL, 'Lemari 4 Rak 3', NULL, '1694052704.jpg', 'In Stock', '2023-09-03 21:03:19', '2023-09-06 19:11:44'),
(154, 'HM.02.2/09/347.URG.001/2015', 'Urgensi dan Prospek Pengaturan (Ius Constituendum)', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694135885.jpg', 'In Stock', '2023-09-03 21:07:26', '2023-09-07 18:18:05'),
(155, 'HM.02.2/02/347.PEN.001/2015', 'Pengkajian Tentang Pelaksanaa Diklat Sertifikasi Hakim Lingkungan', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694135920.jpg', 'In Stock', '2023-09-03 21:10:20', '2023-09-07 18:18:40'),
(156, 'HM.02.2/09/347.PROS.001/2015', 'Prospek Penyelesaian Sengketa Pemilihan Kepala Daerah', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694135947.jpg', 'In Stock', '2023-09-03 21:14:28', '2023-09-07 18:19:07'),
(157, 'HM.02.2/09/347.001/2016', 'Sistem Pemidanaan Terhadap Pelaku Tindak Pidana Terorisme', NULL, 'Mahkamah Agung RI', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136004.jpg', 'In Stock', '2023-09-03 21:16:30', '2023-09-07 18:20:04'),
(158, 'HM.02.2/09/347.002/2016', 'Makna Menggali Dan Mengikuti Nilai-Nilai Hukum dan Rasa Keadilan Yang Hidup Dalam Masyarakat Terkait Dengan Kewenangan Hakim Memeriksa dan Memutus Perkara Perdata', NULL, 'Mahkamah Agung RI', '2026', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136036.jpg', 'In Stock', '2023-09-03 21:19:03', '2023-09-07 18:20:36'),
(159, 'HM.02.2/45/Mei/2019', 'Buku Pedoman Penerapan Hak Asasi Manusia', NULL, 'Badan Pembinaan Hukum TNI', '2019', '45', NULL, 'Lemari 2 Rak 1', NULL, NULL, 'In Stock', '2023-09-03 21:19:10', '2023-09-03 21:19:10'),
(160, 'HM.02.2/09/347.003/2016', 'Dinamika Hukum Kewarisan Islam Terkait Pembagian Harta Warisan Bagi Ahli Waris Beda Agama', NULL, 'Mahkamah Agung RI', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136147.jpg', 'In Stock', '2023-09-03 21:20:32', '2023-09-07 18:22:27'),
(161, 'HM.02.2/09/347.004/2016', 'Pelaksanaan Diversi di Pengadilan Negri Dalam Sistem Peradilan Pidana Anak', NULL, 'Mahkamah Agung RI', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136179.jpg', 'In Stock', '2023-09-03 21:21:50', '2023-09-07 18:22:59'),
(162, 'HM.02.2/09/347.005/2016', 'Kedudukan Panitera Pengganti Dalam Sistem Kepegawaian Di MA RI', NULL, 'Mahkamah Agung RI', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136214.jpg', 'In Stock', '2023-09-03 21:23:02', '2023-09-07 18:23:34'),
(163, 'HM.02.2/09/347.006/2016', 'Kewenangan Peradilan Tata Usaha Negara Dalam Penyelesaian Sengketa Batas Wilayah Antar Pemerintah Daerah', NULL, 'Mahkamah Agung RI', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136248.jpg', 'In Stock', '2023-09-03 21:25:34', '2023-09-07 18:24:08'),
(164, 'HM.02.2/YAH/C2/2007', 'Pembahasan Permasalahan dan Penerapan KUHAP Pemeriksaan Sidang Pengadilan, Banding, Kasasi, dan Peninjauan Kembali', 'M. Yahya Harahap, S.H', 'Sinar Grafika', '2007', '1', NULL, 'Lemari 5 Rak 3', NULL, '1694053068.jpg', 'In Stock', '2023-09-03 21:26:24', '2023-09-06 19:17:48'),
(165, 'HM.02.2/09/347.007/2016', 'Pengkajian Tentang Putusan PRA Peradilan', NULL, 'Mahkamah Agung RI', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136289.jpg', 'In Stock', '2023-09-03 21:31:08', '2023-09-07 18:24:49'),
(166, 'HM.02.2/CBP/2010', 'Cetak Biru Pembaruan Peradilan 2010 - 2035', NULL, 'Mahkamah Agung RI', '2010', '1', NULL, 'Lemari 5 Rak 3', NULL, '1694053140.jpg', 'In Stock', '2023-09-03 21:33:01', '2023-09-06 19:19:00'),
(167, 'HM.02.2/09/347.008/2016', 'Eksistensi Kawin Kontrak Dalam Perspektif Norma Dan Tuntutan Ekonomi', NULL, 'Mahkamah Agung RI', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136322.jpg', 'In Stock', '2023-09-03 21:33:04', '2023-09-07 18:25:22'),
(168, 'HM.02.2/UUD/UU No 24/2006', 'UUD Negara Republik Indonesia Tahun 1945 dan UU Republik Indonesia No 24 Tahun 2003 Tentang Mahkamah Konstiusi', NULL, 'Mahkamah Konstitusi RI', '2006', '1', NULL, 'Lemari 5 Rak 3', NULL, '1694053186.jpg', 'In Stock', '2023-09-03 22:21:23', '2023-09-06 19:19:46'),
(169, 'HM.02.2/HIM/AGA/2009', 'Himpunan Putusan Yang Telah Berkekuatan Hukum Tetap Dalam Bidang Perdata Agama Mahkamah Agung Republik Indonesia', NULL, 'Mahkamah Agung RI', '2009', '1', NULL, 'Lemari 5 Rak 3', NULL, '1694053223.jpg', 'In Stock', '2023-09-03 22:24:36', '2023-09-06 19:20:23'),
(170, 'HM.02.2/HIM/KEB/2016', 'Himpunan Kebijakan Mahkamah Agung', NULL, 'Mahkamah Agung RI', '2016', '1', NULL, 'Lemari 5 Rak 3', NULL, '1694053271.jpg', 'In Stock', '2023-09-03 22:30:10', '2023-09-06 19:21:11'),
(171, 'HM.02.2/09/347.PEM.002/2015', 'Pemanfaatan Teknologi Iinformasi dan Komunikasi Dalam Rangka Mendorong Percepatan Penyelesaian Perkara di MA', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136350.jpg', 'In Stock', '2023-09-03 22:30:55', '2023-09-07 18:25:50'),
(172, 'HM.02.2/09/347\".PEN.003/2015', 'Pengkajian Tentang Pembaharuan Manajemen Perkara Berbasis \"TIK', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136377.jpg', 'In Stock', '2023-09-03 22:32:23', '2023-09-07 18:26:17'),
(173, 'HM.02.2/HIM/PUT/1993', 'Himpunan Kaidah Hukum Putusan Mahkamah Agung Republik Indonesia tahun 1969 - 1991', NULL, 'Mahkamah Agung RI', '1993', '2', NULL, 'Lemari 5 Rak 3', NULL, NULL, 'In Stock', '2023-09-03 22:33:31', '2023-09-03 22:33:31'),
(174, 'HM.02.2/09/347.OPT.001/2015', 'Optimalisasi Peran Kehumasan Untuk Meningkatkan Wibawa MA', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136436.jpg', 'In Stock', '2023-09-03 22:33:39', '2023-09-07 18:27:16'),
(175, 'HM.02.2/09/347.EFEK.001/2015', 'Eektifitas Pengajuan Perkara Di Pengadilan Agama Secara PAPERLESS dan Menggunakan Teknologi Informasi', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136464.jpg', 'In Stock', '2023-09-03 22:35:07', '2023-09-07 18:27:44'),
(176, 'HM.02.2/09/347.PEN.008/2015', 'Pengkajian Tentang Pengalihan Pengolahan Finansial Pengadilan Militer Dibawah MA Sebagai Upaya Peningkatan Kinerja Hakim dan Panitera', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136506.jpg', 'In Stock', '2023-09-03 22:38:25', '2023-09-07 18:28:26'),
(177, 'HM.02.2/09/347.URG.002.2015', 'Urgensi dan Prospek Pengaturan (IUS CONSTITUENDUM) Penyelesaian Hak Uji Material Peraturan Desa', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136571.jpg', 'In Stock', '2023-09-03 22:40:36', '2023-09-07 18:29:31'),
(178, 'HM.02.2/09/347.PEN.009/2015', 'Pengkajian Tentang Penyelesaian Sengketa TUN Melalui Perdamaian : Dalam Perspektif IUS Constitutum dan IUS Constituendum', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136608.jpg', 'In Stock', '2023-09-03 22:43:24', '2023-09-07 18:30:08'),
(179, 'HM.02.2/09/347.URG.003/2015', 'Urgensi dan Prospek Pengaturan (Ius Constituendum) Eksekutabilitas Putusan TUN yang Telah Berkekuatan Hukum Tetap Untuk Menjamin Kepatuhan Pejabat TUN', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694136653.jpg', 'In Stock', '2023-09-03 22:44:50', '2023-09-07 18:30:53'),
(180, 'HM.02.2/09/347.OPT.002/2015', 'Pengkajian Tentang Pelaksanaan Diklat Sertifikasi Hakim Tindak Pidana Korupsi', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694137086.jpg', 'In Stock', '2023-09-03 22:46:27', '2023-09-07 18:38:06'),
(181, 'HM.02.2/09/347.PEN.010/2015', 'Pengkajian Tentang Pelaksanaan Diklat Sertifikasi Hakim Pengadilan Hubungan Industrial', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694137119.jpg', 'In Stock', '2023-09-03 22:48:51', '2023-09-07 18:38:39'),
(182, 'HM.02.2/09/347.URG.004/2015', 'Urgensi Pembentukan Pengadilan Pertanahan di Indonesia', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694137423.jpg', 'In Stock', '2023-09-03 22:52:22', '2023-09-07 18:43:43'),
(183, 'HM.02.2/09/347.PUT.001/2015', 'Pembatasan Penggunaan Upaya Hukum Peninjauan Kemballi Dalam Perkara Pidana', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694137468.jpg', 'In Stock', '2023-09-03 22:53:41', '2023-09-07 18:44:28'),
(184, 'HM.02.2/09/347.PEN.011/2015', 'Penafsiran Pasal 67 Huruf F UU MA tentang Kekhilafan Hakim dan Kekeliruan Nyata Sebagai Alasan Peninjauan Kembali', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694137498.jpg', 'In Stock', '2023-09-03 22:56:07', '2023-09-07 18:44:58'),
(185, 'HM.02.2/09/347.PEN.012/2014', 'Pengaruh Tekanan Opini Publik Media Massa Terhadap Kemandirian Hakim', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694137690.jpg', 'In Stock', '2023-09-03 22:58:17', '2023-09-07 18:48:10'),
(186, 'HM.02.2/09/347.MEN.001/2014', 'Mengkaji Model Dan Rumusan Acara (LUS CONSTITUENDUM) Pengujian Peraturan Perundang-Undangan Di bawah UU oleh MA', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694137736.jpg', 'In Stock', '2023-09-03 23:00:26', '2023-09-07 18:48:56'),
(187, 'HM.02.2/09/347.PEN.013/2014', 'Pengkajian Pelaksanaan Diklat Sertifikasi Hakim Niaga', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694137794.jpg', 'In Stock', '2023-09-03 23:01:30', '2023-09-07 18:49:54'),
(188, 'HM.02.2/09/347.KRI.001/2014', 'Kriminalisasi Kebijakan Pejabat Publik', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694137817.jpg', 'In Stock', '2023-09-03 23:02:39', '2023-09-07 18:50:17'),
(189, 'HM.02.2/09/347.KEW.001/2014', 'Kewenangan Pengadilan Tata Usaha Negara Terhadap Sengketa Keterbukaan Informasi Publik', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694137901.jpg', 'In Stock', '2023-09-03 23:04:04', '2023-09-07 18:51:41'),
(190, 'HM.02.2/09/347.KEW.002/2014', 'Kewenangan Hakim Dalam Memutus Perkara Di Luar Dakwaan Jaksa Penuntut Umum', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694137992.jpg', 'In Stock', '2023-09-03 23:05:41', '2023-09-07 18:53:12'),
(191, 'HM.02.2/09/347.MOD.001/2014', 'Model Ideal Sistem Promosi dan Mutasi Kepaniteraan', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694138023.jpg', 'In Stock', '2023-09-03 23:06:56', '2023-09-07 18:53:43'),
(192, 'HM.02.2/09/347.RUU.001/2014', 'RUU Mahkamah Agung Pengkajian Filosofi,Sejarah,Asas,Norma Dalam Dinamika Perkembangan Ketatanegaraan Indonesia', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694138062.jpg', 'In Stock', '2023-09-03 23:09:29', '2023-09-07 18:54:22'),
(193, 'HM.02.2/09/347.EKS.001/2014', 'Eksistensi Dan Peran Komisi Yudisial Pengkajian Konteks Filosofi,Sejarah, dan Tujuan Pembentukannya Dalam Dinamika Ketatanegaraan Indonesia', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694138364.jpg', 'In Stock', '2023-09-03 23:11:28', '2023-09-07 18:59:24'),
(194, 'HM.02.2/09/347.MAK.001/2014', 'Makna dan Kriteria Diskresi Keputusan Pejabat Publik', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694138397.jpg', 'In Stock', '2023-09-03 23:29:56', '2023-09-07 18:59:57'),
(195, 'HM.02.2/09/347.TIT.001/2014', 'Titik Singgung Kewenangan Antara Peradilan Tata Usaha Negara Dengan Peradilan Umum Dalam Sengketa Pertanahan', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694138459.jpg', 'In Stock', '2023-09-03 23:32:00', '2023-09-07 19:00:59'),
(196, 'HIM.02.2/09/346.001/2014', 'Himpunan dan Anotasi Putusan-Putusan MA RI Tentang Sengketa Pajak', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694138511.jpg', 'In Stock', '2023-09-03 23:38:31', '2023-09-07 19:01:51'),
(197, 'HIM.02.2/09/346.02/2014', 'Penerapan Asas Solvabilitas Dalam Penyelesaian Perkara Kepailitan', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694138547.jpg', 'In Stock', '2023-09-03 23:59:50', '2023-09-07 19:02:27'),
(198, 'HM.02.2/09/347.PEN.015/2014', 'Penegakan Hukum Tindakan Pidana PERS di Indonesia', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694138765.jpg', 'In Stock', '2023-09-04 00:01:03', '2023-09-07 19:06:05'),
(199, 'HM.02.2/09/347.MAS.01/2014', 'Masalah Anotasi Putusan MA RI tentang Sengketa Ekonomi Syariah', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694138803.jpg', 'In Stock', '2023-09-04 00:02:41', '2023-09-07 19:06:43'),
(200, 'HM.02.2/09/347.PEN.016/2014', 'Penafsiran Hakim Dalam Penerapan Pidana Mati Di Indonesia', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694145016.jpg', 'In Stock', '2023-09-04 00:03:53', '2023-09-07 20:50:16'),
(201, 'HM.02.2/09/347.MAS.002/2014', 'Masalah Legal Standing Dalam Putusan Hak Uji Materil MA th 2012 sd 2014', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694145046.jpg', 'In Stock', '2023-09-04 00:05:27', '2023-09-07 20:50:46'),
(202, 'HM.02.2/09/347.PEN.017/2014', 'Penerapan Asas Kelangsungan Usaha Dalam Penyelesaian Perkara Kepailitan dan Penundaan Kewajiban Pembayaran Utang (PKPU)', NULL, 'Mahkamah Agung RI', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694145076.jpg', 'In Stock', '2023-09-04 00:09:15', '2023-09-07 20:51:16'),
(203, 'HM.02.2/09/348.KEP.01/2012', 'Kepastian Hukum ÏTSBAT NIKAH\" Terhadap Status Perkawinan,Status Anak dan Status Harta Perkawinan', NULL, 'Mahkamah Agung RI', '2012', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694145106.jpg', 'In Stock', '2023-09-04 00:13:54', '2023-09-07 20:51:46'),
(204, 'HM.02.2/09/345.PEN.01/2012', 'Penegakan Hukum Pidana \"ILLEGAL FISHING\'\'', NULL, 'Mahkamah Agung RI', '2012', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694145148.jpg', 'In Stock', '2023-09-04 00:17:05', '2023-09-07 20:52:28'),
(205, 'HM.02.2/09/345.PEN.012/2012', 'Penegakan Hukum Pidana \'\'ILLEGAL MINING\'\'', NULL, 'Mahkamah Agung RI', '2012', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694138709.jpg', 'In Stock', '2023-09-04 00:18:25', '2023-09-07 19:05:09'),
(206, 'HM.02.2/09/343.KED.01/2011', 'Kedudukan Pengadilan Pajak Dalam Sistem Peradilan Di Indonesia', NULL, 'Mahkamah Agung RI', '2011', '1', NULL, 'Lemari 4 Rak 3', NULL, '1694138689.jpg', 'In Stock', '2023-09-04 00:19:40', '2023-09-07 19:04:49'),
(207, 'HM.02.2/09/INT/2013', 'Interpretasi tentang makna dan kedudukan OPEN BARE ORDE dalam perkara perdata tentang pembatalan kontrak', NULL, 'Puslitabang Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695099647.jpg', 'In Stock', '2023-09-19 05:00:47', '2023-09-19 05:00:47');
INSERT INTO `buku` (`id`, `kode_buku`, `judul`, `pengarang`, `penerbit`, `tahun_terbit`, `stock`, `rusak`, `penempatan`, `deskripsi`, `gambar`, `status`, `created_at`, `updated_at`) VALUES
(208, 'HM.02.2/09/INT/PUT/2013', 'Interpretasi tentang makna dan kedudukan OPEN BARE ORDE terkait dengan permohonan pengakuan dan pelaksanaan putusan arbitrase asing di Indonesia', NULL, 'Puslitbang Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695099949.jpg', 'In Stock', '2023-09-19 05:05:49', '2023-09-19 05:05:49'),
(209, 'HM.02.2/09/INT/PRK/2013', 'Interpretasi tentang makna kedudukan HARTA BERSAMA dalam perkawinan poligami', NULL, 'Puslitabang Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-09-19 05:13:47', '2023-09-19 05:13:47'),
(210, 'HM.02.2/09/PID/KOR/2013', 'Penafsiran hakim terhadap pidana minimum khusus undang undang no 31 th 1999 jo UU no 20 th 2001 Tentang Tindak Pidana Korupsi', NULL, 'Puslitabang Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695101142.jpg', 'In Stock', '2023-09-19 05:25:42', '2023-09-19 05:25:42'),
(211, 'HM.02.2/09/PERPU/2013', 'Kewenangan uji materil peraturan perundang undangan dibawah undang undang', NULL, 'Puslitabang Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695101316.jpg', 'In Stock', '2023-09-19 05:28:36', '2023-09-19 05:28:36'),
(212, 'HM.02.2/SEN/TUN/2013', 'Makna Pejabat Tata Usaha Negara dalam Sengketa Tata Usaha Negara', NULL, 'Puslitabang Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695101532.jpg', 'In Stock', '2023-09-19 05:32:12', '2023-09-19 05:32:12'),
(213, 'HM.02.2/09/MA/JJ/JF/2013', 'Mahkamah Agung sebagai JUDEX JURIS ataukah JUDEX FACTIE ( Kajian Terhadap Azas, Teori dan Praktek )', NULL, 'Puslitabang Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695101806.jpg', 'In Stock', '2023-09-19 05:36:46', '2023-09-19 05:36:46'),
(214, 'HM.02.2/09/PID/KOR/BUMN/2013', 'Interpretasi tentang makna uang negara dan kerugian negara dalam perkara Pidana Korupsi terkait BUMN Persero', NULL, 'Puslitabang Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695102169.jpg', 'In Stock', '2023-09-19 05:42:49', '2023-09-19 05:42:49'),
(215, 'HM.02.2/09/RES/JUS/2013', 'Perlindungan Hukum terhadap korban melalui putusan pengadilan dalam sistem peradilan pidana ditinjau dari perspektif restoratif justice', NULL, 'Puslitabang Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695102485.jpg', 'In Stock', '2023-09-19 05:48:05', '2023-09-19 05:48:05'),
(216, 'HM.02.2/09/APR/2013', 'Model IDEAL Sistem Promosi dan Mutasi Aparatur Peradilan ( Lanjutan )', NULL, 'Puslitabang Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695103037.jpg', 'In Stock', '2023-09-19 05:57:17', '2023-09-19 05:57:17'),
(217, 'HM.02.2/09/HAK/IND/2013', 'Pelaksanaan fungsi pengawasan terhadap hakim yang dihubungkan dengan independensi kekuasaan kehakiman', NULL, 'Puslitabang Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695103368.jpg', 'In Stock', '2023-09-19 06:02:48', '2023-09-19 06:02:48'),
(218, 'HM.02.2/09/PKR/UJT/2013', 'Interpretasi tentang makna UTANG JATUH TEMPO dalam perkara kepailitan', NULL, 'Puslitabang Mahkamah Agung RI', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695103599.jpg', 'In Stock', '2023-09-19 06:06:39', '2023-09-19 06:06:39'),
(219, 'HM.02.2/UKN/PID/KOR/2010', 'Makna UANG NEGARA dan KERUGIAN NEGARA dalam putusan pidana korupsi kaitannya dengan BUMN / Persero', NULL, 'Puslitabang Mahkamah Agung RI', '2010', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695103839.jpg', 'In Stock', '2023-09-19 06:10:39', '2023-09-19 06:10:39'),
(220, 'HM.02.2/09/YUR/PUT/2010', 'Kedudukan dan Relevansi Yurisprudensi untuk mengurangi disparitas putusan pengadilan', NULL, 'Puslitabang Mahkamah Agung RI', '2010', '1', NULL, 'Lemari 5 Rak 3', NULL, '1695103979.jpg', 'In Stock', '2023-09-19 06:12:59', '2023-09-19 06:12:59'),
(221, 'HM.02.2/REG/SHP/2010', 'Sinkronisasi dan Harmonisasi Produk Regulasi Mahkamah Agung RI ( Pengkajian Asas, Teori, Norma, dan Praktik )', NULL, 'Puslitabang Mahkamah Agung RI', '2010', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695104139.jpg', 'In Stock', '2023-09-19 06:15:39', '2023-09-19 06:15:39'),
(222, 'HM.02.2/09/MA/JJ/JF/2010', 'MA sebagai Judex Juris ataukah Judex Facti ( Pengkajian Asas, Teori, Norma dan Praktek )', NULL, 'Puslitabang Mahkamah Agung RI', '2010', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695104467.jpg', 'In Stock', '2023-09-19 06:20:12', '2023-09-19 06:21:07'),
(223, 'HM.02.2/AKS/HUK/2011', 'Aksesibilitas Pencari Keadilan Miskin untuk mendapatkan bantuan hukum di muka pengadilan', NULL, 'Puslitabang Mahkamah Agung RI', '2011', '11', NULL, 'Lemari 4 Rak 3', NULL, '1695104609.jpg', 'In Stock', '2023-09-19 06:23:29', '2023-09-19 06:23:29'),
(224, 'HM.02.2/MED/PID/2011', 'Mediasi Penal Dalam Sistem Peradilan Pidana Indonesia', NULL, 'Puslitabang Mahkamah Agung RI', '2011', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695104758.jpg', 'In Stock', '2023-09-19 06:25:58', '2023-09-19 06:25:58'),
(225, 'HM.02.2/09/KAS/PDT/2011', 'Pembatasan Upaya Hukum Kasasi Perdata untuk mewujudkan Asas Peradilan sederhana Cepat dan Ringan', NULL, 'Puslitabang Mahkamah Agung RI', '2011', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695104924.jpg', 'In Stock', '2023-09-19 06:28:44', '2023-09-19 06:28:44'),
(227, 'HM.02.2/09/PDM/APR/2011', 'Merumuskan Model IDEAL Sistem promosi dan mutasi aparatur peradilan di Indonesia', NULL, 'Puslitabang Mahkamah Agung RI', '2011', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695105271.jpg', 'In Stock', '2023-09-19 06:33:27', '2023-09-19 06:34:31'),
(228, 'HM.02.2/02/2015', 'CETAK BIRU PEMBARUAN PERADILAN 2010-2035', NULL, 'Mahkamah Agung RI', '2010', '2', NULL, 'Lemari 4 Rak 3', 'RAKERDA 2010', '1695279591.jpg', 'In Stock', '2023-09-20 03:08:21', '2023-10-11 03:04:10'),
(229, 'HM.02.2/02/2010', 'Ringkasan Laporan Pelaksanaan Reformasi Birokrasi MA RI', NULL, 'Kepaniteraan Mahkamah Agung RI', '2010', '2', NULL, 'Lemari 4 Rak 3', NULL, '1695279646.jpg', 'In Stock', '2023-09-20 03:16:23', '2023-09-21 07:00:46'),
(230, 'HM.02.2/02/K/2010', 'Cetak Biru Pembaruan Peradilan 2010-2035', NULL, 'Mahkamah Agung RI', '2010', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695279690.jpg', 'In Stock', '2023-09-20 03:17:35', '2023-09-21 07:01:30'),
(231, 'HM.02.2/02/B/2010', 'CETAK BIRU PEMBARUAN PERADILAN 2010-2035', NULL, 'Mahkamah Agung RI', '2010', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695279830.jpg', 'In Stock', '2023-09-20 03:18:18', '2023-09-21 07:03:50'),
(232, 'HM.02.2/07/2015', 'Panduan Penyelenggaraan Turnamen Tenis Piala Ketua MA RI XVI Denpasar-Bali', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695279914.jpg', 'In Stock', '2023-09-20 03:23:03', '2023-09-21 07:05:14'),
(233, 'HM.02.2/02/2002', 'Rencana Strategis (SAP) 2001-2005', NULL, 'Mahkamah Agung RI', '2002', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695279953.jpg', 'In Stock', '2023-09-20 03:25:21', '2023-09-21 07:05:53'),
(234, 'HM.02.2/07', 'Buku Kerja Untuk Peserta', NULL, 'MEGAMENDUNG', '2002', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695280016.jpg', 'In Stock', '2023-09-20 03:28:55', '2023-09-21 07:06:56'),
(235, 'HM.02.2/01/1993', 'INTERNATIONAL HUMANITARIAN LAW', NULL, 'HAUPT', '1993', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695280054.jpg', 'In Stock', '2023-09-20 03:30:23', '2023-09-21 07:07:34'),
(236, 'HM.02.2/04/JUR/UU/2011', 'Jurnal Konstitusi Implementasi Putusan Pemilukada dan Pengujian UU Pemilu', NULL, 'Sekretariat Jendral dan Kepaniteraan Mahkamah Konstitusi', '2011', '1', NULL, 'Lemari 2 Rak 2', NULL, '1695279561.jpg', 'In Stock', '2023-09-20 05:22:54', '2023-09-21 06:59:21'),
(237, 'HM.02.2/07/2010', 'Rapat Kerja Nasional MA RI Dengan Jajaran Pengadilan Tingkat Banding Dari Empat Lingkungan Peradilan Seluruh Indonesia th 2010', NULL, 'Mahkamah Agung RI', '2010', '1', NULL, 'Lemari 4 Rak 3', 'Tanya Jawab Permasalahan Dari Daerah Llingkungan Peradilan Umum Bidang Perdata Khusus', '1695279527.jpg', 'In Stock', '2023-09-20 05:30:35', '2023-09-21 06:58:47'),
(238, 'HM.02.2/11/HIM/Perpu/2005', 'Himpunan Peraturan Perundang Undangan ( Komisi Yudisial, Penghapusan KDRT, Praktik Kedokteran, Perikanan, Pembentukan Panitia Seleksi Pemilihan Calon Anggota KomDis )', NULL, 'Mahkamah Agung RI', '2005', '1', NULL, 'Lemari 2 Rak 4', NULL, '1695279349.jpg', 'In Stock', '2023-09-20 05:33:38', '2023-09-21 06:55:49'),
(239, 'HM.02.2/02/2011', 'Sistem Akuntabilitas Kinerja Instansi Pemerintah', NULL, 'Pusat Pendidikan Dan Pelatihan Pengawasan Badan Pengawas Keuangan Dan Pembangunan', '2011', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695279258.jpg', 'In Stock', '2023-09-20 05:36:12', '2023-09-21 06:54:18'),
(240, 'HM.02.2/11/HIM/PID/MIL/2010', 'Himpunan Putusan yang telah Berkekuatan Hukum tetap dalam Bidang Pidana Militer Mahkamah Agung RI', NULL, 'Mahkamah Agung RI', '2010', '1', NULL, 'Lemari 2 Rak 4', NULL, '1695279228.jpg', 'In Stock', '2023-09-20 05:36:23', '2023-09-21 06:53:48'),
(241, 'HM.02.2/02/1977', 'Protocols Additional To The Geneva Conventions Of 12 August 1949', NULL, 'Internasional Committee Of The Red Cross', '1977', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695279175.jpg', 'In Stock', '2023-09-20 05:39:29', '2023-09-21 06:52:55'),
(242, 'HM.02.2/06/KER/2006', 'Hasil Rapat Kerja Nasional MA RI dengan Jajaran Pengadilan 4 lingkungan peradilan seluruh Indonesia th 2006', NULL, 'Mahkamah Agung RI', '2006', '1', NULL, 'Lemari 4 Rak 2', NULL, '1695279091.jpg', 'In Stock', '2023-09-20 05:42:07', '2023-09-21 06:51:31'),
(243, 'HM.02.2/02', 'International Law The Conduct Of Hostilities', NULL, 'Internasional Committee Of The Red Cross', '1949', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695279020.jpg', 'In Stock', '2023-09-20 05:43:33', '2023-09-21 06:50:20'),
(244, 'HM.02.2/01/PRO/2006', 'Profil Hakim Konstitusi', NULL, 'Sekretariat Jendral dan Kepaniteraan Mahkamah Konstitusi', '2006', '1', NULL, 'Lemari 4 Rak 2', NULL, '1695278968.jpg', 'In Stock', '2023-09-20 05:46:37', '2023-09-21 06:49:28'),
(245, 'HM.02.2/01/2005', 'Putusan Nomor 010/PUU-III/2005', NULL, 'Sekretariat Jendral dan Kepaniteraan Mahkamah Agung RI', '2005', '1', NULL, 'Lemari 4 Rak 3', 'Pengajuan UU no.32 Tahum 2004 Tentang Pemerintah Daerah Terhadap UUD 1945', '1695278710.jpg', 'In Stock', '2023-09-20 05:46:39', '2023-09-21 06:45:10'),
(246, 'HM.02.2/07/1987', 'Constraints On The Waging Of War', NULL, 'Internasional Committee Of The Red Cross', '1987', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695278617.jpg', 'In Stock', '2023-09-20 05:48:53', '2023-09-21 06:43:37'),
(247, 'HM.02.2/01/Pap/2010', 'Paparan Tuada Militer', NULL, 'Mahkamah Agung RI', '2010', '1', NULL, 'Lemari 4 Rak 2', NULL, '1695278591.jpg', 'In Stock', '2023-09-20 05:49:40', '2023-09-21 06:43:11'),
(248, 'HM.02.2/01/PUS/1996', 'Pustaka Peradilan Jilid XIII', NULL, 'Mahkamah Agung RI', '1996', '1', NULL, 'Lemari 4 Rak 2', NULL, '1695278422.jpg', 'In Stock', '2023-09-20 05:51:38', '2023-09-21 06:40:22'),
(249, 'HM.02.2/02/2012', 'Laporan AKuntabilitas Kinerja Instansi Pemerintah (LAKIP) Tahun Anggaran 2012', NULL, 'Mahkamah Agung RI', '2012', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695278380.jpg', 'In Stock', '2023-09-20 05:53:36', '2023-09-21 06:39:40'),
(250, 'HM.02.2/05/PID/NAR/2016', 'Kajian Yuridis Tentang Rehabilitasi Medis dan Sosial bagi pelaku tindak Pidana Narkotika yang dilakukan oleh Prajurit TNI', NULL, 'Direktorat Hukum Angkatan Darat', '2016', '1', NULL, 'Lemari 4 Rak 2', NULL, '1695278336.jpg', 'In Stock', '2023-09-20 05:55:46', '2023-09-21 06:38:56'),
(251, 'HM.02.2/01/VOL1/2012', 'Hukum Militer Dibina dan Dikembangkan Untuk Kepentingan Penyelenggaraan Pertahanan Negara Vol.1 No.5', NULL, 'Pusat Studi Hukum Militer STHM', '2012', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695278290.jpg', 'In Stock', '2023-09-20 05:57:52', '2023-09-21 06:38:10'),
(252, 'HM.02.2/01/LAP/REF/BIR/2011', 'Laporan Pelaksanaan Reformasi Birokarsi Mahkamah Agung RI', NULL, 'Mahkamah Agung RI', '2011', '1', NULL, 'Lemari 4 Rak 2', NULL, '1695278193.jpg', 'In Stock', '2023-09-20 05:58:58', '2023-09-21 06:36:33'),
(253, 'HM.02.2/01/LAP/2009', 'Laporan Akuntanbilitas Kinerja Instansi Pemerintah ( LAKIP ) MA RI', NULL, 'Mahkamah Agung RI', '2009', '1', NULL, 'Lemari 4 Rak 2', NULL, '1695278156.jpg', 'In Stock', '2023-09-20 06:06:50', '2023-09-21 06:35:56'),
(254, 'HM.02.2/07/2022', 'Statistik Perkara Peradilan Militer', NULL, 'DITJEN BADILMILTUN MA RI', '2022', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695278058.jpg', 'In Stock', '2023-09-20 06:07:06', '2023-09-21 06:34:18'),
(255, 'HM.02.2/01/BIB/2015', 'Bibliografi Perpustakaan Mahkamah Agung RI Vol 6 th 2015', NULL, 'Mahkamah Agung RI', '2015', '1', NULL, 'Lemari 4 Rak 2', NULL, '1695277982.jpg', 'In Stock', '2023-09-20 06:08:27', '2023-09-21 06:33:02'),
(256, 'HM.02.2/10/2012', 'Pedoman Teknis Administrasi Pembuatan Pendapat Hukum (ADVICE BLAAD) Dalam Lingkungan Peradilan Militer', NULL, 'Pengadilan Militer Utama', '2012', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695277951.jpg', 'In Stock', '2023-09-20 06:09:29', '2023-09-21 06:32:31'),
(257, 'HM.02.2/01/PEN/2011', 'Penunjukan Atasan yang berhak menghukum di lingkungan TNI Angkatan Laut', NULL, 'Mabes Angkatan Laut', '2011', '1', NULL, 'Lemari 4 Rak 2', NULL, '1695277899.jpg', 'In Stock', '2023-09-20 06:11:40', '2023-09-21 06:31:39'),
(258, 'HM.02.2/01/2011', 'Penunjukan Perwira Penyerahan Perkara Di Lingkungan TNI Angkatan Laut', NULL, 'Peraturan Kepala Staff AL', '2011', '1', NULL, 'Lemari 4 Rak 3', 'Nomor PERKASAL/82/XII/2011', '1695264204.jpg', 'In Stock', '2023-09-20 06:12:28', '2023-09-21 02:43:24'),
(259, 'HM.02.2/01/HAM/2001', 'Kapita Selekta HAM', NULL, 'Puslitabang Mahkamah Agung RI', '2001', '1', NULL, 'Lemari 4 Rak 2', NULL, '1695264096.jpg', 'In Stock', '2023-09-20 06:13:01', '2023-09-21 02:41:36'),
(260, 'HM.02.2/01/GTH/1996', 'GATT, TRIPS dan HAKI', NULL, 'Mahkamah Agung RI', '1996', '1', NULL, 'Lemari 4 Rak 2', NULL, '1695264070.jpg', 'In Stock', '2023-09-20 06:14:04', '2023-09-21 02:41:10'),
(261, 'HM.02.2/01/2014', 'Undang Undang Sipil Negara (A.S.N)', NULL, 'Undang-Undang', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695263924.jpg', 'In Stock', '2023-09-20 06:15:38', '2023-09-21 02:38:44'),
(262, 'HM.02.2/PET/2007', 'Petunjuk Pelaksanaan Pengadilan Perikanan', NULL, 'Mahkamah Agung RI', '2007', '1', NULL, 'Lemari 4 Rak 2', NULL, '1695263873.jpg', 'In Stock', '2023-09-20 06:15:55', '2023-09-21 02:37:53'),
(263, 'HM.02.2/02/2007', 'Administrasi Perencanaan Buku I Edisi 2007', NULL, 'Mahkamah Agung RI', '2007', '1', NULL, 'Lemari 4 Rak 3', NULL, '1695263805.jpg', 'In Stock', '2023-09-20 06:17:00', '2023-09-21 02:36:45'),
(264, 'HM.02.2/13/Edisi-36/2014', 'ADVOKASI | Peran TNI dalam Penegakan Hukum Di Wilayah Perbatasan Darat, Laut & Udara', NULL, 'ISSN 1907-0942', '2014', '2', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-09-22 06:41:02', '2023-09-22 06:44:14'),
(265, 'HM.02.2/13/Edisi Khusus/2003', 'Komisi Hukum Nasional Republik Indonesia | Privatisasi BUMN', NULL, 'Komisi Hukum', '2003', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-09-22 06:43:14', '2023-09-22 06:43:14'),
(266, 'HM.02.2/13/Edisi-32/2013', 'ADVOKASI Hukum & Operasi | Latihan Gabungan TNI', NULL, 'ISSN 1907-0942', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-09-22 06:46:06', '2023-09-22 06:46:06'),
(267, 'HM.02.2/13/Edisi-40/2015', 'ADVOKASI Hukum & Operasi | TNI Senantiasa Siap Mendukung Kebijakan Luar Negeri Bebas Aktif', NULL, 'ISSN 1907-0942', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-09-22 06:48:08', '2023-09-22 06:48:08'),
(268, 'HM.02.2/13/Edisi-37/2014', 'ADVOKASI Hukum & Operasi | TNI Senantiasa Siap Membangun Kepercayaan Masyarakat Guna Mewujudkan Pertahanan Rakyat Semesta', NULL, 'ISSN 1907-0942', '2014', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-09-22 06:50:27', '2023-09-22 06:50:27'),
(269, 'HM.02.2/13/Edisi-1-31No.597/2013', 'FAKTA Majalah Hukum Dan Keadilan | Bupati Karangasem Jadi Tersangka Korupsi Embugan Sejak 2011', NULL, 'ISSN 1907-0942', '2013', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-09-22 07:28:38', '2023-09-22 07:28:38'),
(270, 'HM.02.2/13/Edisi-51/2018', 'ADVOKASI Hukum & Operasi | Netraslisasi TNI Menjdai Pertaruhan', NULL, 'ISSN 1907-0942', '2018', '2', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-09-22 07:30:22', '2023-09-22 07:30:22'),
(271, 'HM.02.2/13/Edisi-55/2019', 'ADVOKASI Hukum & Operasi | DWI Fungsi ABRI', NULL, 'ISSN 1907-0942', '2019', '2', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-09-22 07:31:17', '2023-09-22 07:31:17'),
(272, 'HM.02.2/13/Edisi-50/2017', 'ADVOKASI Hukum & Operasi | Komitmen TNI Sebagai Alat Pertahanan Negara', NULL, 'ISSN 1907-0942', '2017', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-09-22 07:32:41', '2023-09-22 07:32:41'),
(273, 'HM.02.2/13/Edisi-53/2018', 'ADVOKASI Hukum & Operasi | Panggilan Jiwa TNI Untuk Menanggulangi AKibat Bencana Alam', NULL, 'ISSN 1907-0942', '2018', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-09-22 07:34:04', '2023-09-22 07:34:04'),
(274, 'HM.02.2/13/Edisi-52/2018', 'ADVOKASI Hukum & Operasi | Pembentukan Satuan Baru', NULL, 'ISSN 1907-0942', '2018', '2', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-09-22 07:35:33', '2023-09-22 07:35:33'),
(275, 'HM.02.2/09.01/2016', 'Pengkajian Titik Singgung Kewenangan Antara PTUN Dengan Pengadilan Tipikor Dalam Menilai Terjadinya Penyalahgunaan Wewenang', NULL, 'PUSLITBANG HUKUM', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-10-04 02:21:00', '2023-10-04 02:30:48'),
(276, 'HM.02.2/09.02/2016', 'Dasar Kewenangan Dan Alasan-Alasan Penangguhan Eksekusi Putusan Perdata Khusus Pengadilan Hubungan Industrial Yang Berkekuatan Hukum Tetap', NULL, 'PUSLITBANG HUKUM', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-10-04 02:29:56', '2023-10-04 02:29:56'),
(277, 'HM.02.2/09.03/2016', 'Pengkajian Tentang Pelaksanaan Diklat Sertifikasi Pengadaan Barang/Jasa Pemerintah Di Pusdiklat Manajemen Dan Kepemimpinan Balitbang Diklat Kumdil MA RI', NULL, 'PUSLITBANG HUKUM', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-10-04 02:34:17', '2023-10-04 02:34:17'),
(278, 'HM.02.2/09.04/2016', 'Pelaksanaan Dan Hambatan Eksekusi Putusan Arbitrase Oleh Pengadilan Negeri', NULL, 'PUSLITBANG HUKUM', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-10-04 02:37:35', '2023-10-04 02:37:35'),
(279, 'HM.02.2/09.05/2016', 'Pelaksanaan Penahanan Dalam Penyelesaian PErkara Jinayat Di Nanggore Aceh Darussalam', NULL, 'PUSLITBANG HUKUM', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-10-04 02:39:22', '2023-10-04 02:39:22'),
(280, 'HM.02.2/09.06/2016', 'Pengkajian Putusan-Putusan tentang Perdata Lingkungan', NULL, 'PUSLITBANG HUKUM', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-10-04 02:41:04', '2023-10-04 02:41:04'),
(281, 'HM.02.2/09.07/2016', 'Kedudukan Dan Tanggung Jawab Pidana Korporasi Dalam Tindak Pidana Korupsi', NULL, 'PUSLITBANG HUKUM', '2016', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-10-04 02:44:05', '2023-10-04 02:44:05'),
(282, 'HM.02.2/09/2015', 'Pengkajian Tentang Kedudukan Hakim Sebagai Pejabat Negara', NULL, 'PUSLITBANG HUKUM', '2015', '1', NULL, 'Lemari 4 Rak 3', NULL, NULL, 'In Stock', '2023-10-04 02:47:30', '2023-10-04 02:47:30'),
(283, 'HM.02.2/01/XXVI-305/2015', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXVI NO.305 APRIL 2011', NULL, 'Mahkamah Agung RI', '2011', '2', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 03:23:33', '2023-10-04 03:23:33'),
(284, 'HM.02.2/01/XXV-294/2010', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXV NO.294 APRIL 2010', NULL, 'Mahkamah Agung RI', '2010', '1', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 03:25:12', '2023-10-04 03:25:12'),
(285, 'HM.02.2/01/XXV-295/2010', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXV NO.295 APRIL 2010', NULL, 'Mahkamah Agung RI', '2010', '3', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 03:32:13', '2023-10-04 03:32:13'),
(286, 'HM.02.2/01/XXIX-341/2014', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXIX NO.341 APRIL 2014', NULL, 'Mahkamah Agung RI', '2014', '3', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 04:34:42', '2023-10-04 04:34:42'),
(287, 'HM.02.2/01/XXIX-342/2014', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXIX NO.342 APRIL 2014', NULL, 'Mahkamah Agung RI', '2014', '3', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 04:36:48', '2023-10-04 04:36:48'),
(288, 'HM.02.2/01/XXIX-343/2014', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXIX NO.343 APRIL 2014', NULL, 'Mahkamah Agung RI', '2014', '3', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 04:37:49', '2023-10-04 04:37:49'),
(289, 'HM.02.2/01/XXIX-344/2014', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXIX NO.344 APRIL 2014', NULL, 'Mahkamah Agung RI', '2014', '2', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 04:38:44', '2023-10-04 04:38:44'),
(290, 'HM.02.2/01/XXIX-345/2014', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXIX NO.345 APRIL 2014', NULL, 'Mahkamah Agung RI', '2014', '2', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 04:39:32', '2023-10-04 04:39:32'),
(291, 'HM.02.2/01/XXIX-346/2014', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXIX NO.346 APRIL 2014', NULL, 'Mahkamah Agung RI', '2014', '2', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 04:44:25', '2023-10-04 04:44:25'),
(292, 'HM.02.2/01/XXX-347/2014', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXX NO.347 APRIL 2014', NULL, 'Mahkamah Agung RI', '2014', '2', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 04:45:54', '2023-10-04 04:57:18'),
(293, 'HM.02.2/01/XXX-348/2014', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXX NO.348 APRIL 2014', NULL, 'Mahkamah Agung RI', '2014', '3', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 04:47:43', '2023-10-04 04:57:35'),
(294, 'HM.02.2/01/XXX-349/2014', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXX NO.349 APRIL 2014', NULL, 'Mahkamah Agung RI', '2014', '2', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 04:49:12', '2023-10-04 04:59:17'),
(295, 'HM.02.2/01/XXX-350/2014', 'IKAHI VARIA Peradilan Majalah Hukum Tahun XXX NO.350 APRIL 2015', NULL, 'Mahkamah Agung RI', '2015', '2', NULL, 'Lemari 4 Rak 4', NULL, NULL, 'In Stock', '2023-10-04 04:50:53', '2023-10-04 04:50:53');

-- --------------------------------------------------------

--
-- Struktur dari tabel `ebook`
--

CREATE TABLE `ebook` (
  `id` bigint UNSIGNED NOT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tahun_terbit` int NOT NULL,
  `penerbit` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengarang` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gambar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `ebook`
--

INSERT INTO `ebook` (`id`, `judul`, `tahun_terbit`, `penerbit`, `pengarang`, `gambar`, `file_path`, `created_at`, `updated_at`) VALUES
(2, 'Pedoman Unsur-Unsur Tindak Pidana Pelanggaran HAM yang besar dan Pertanggung jawaban Komando', 2006, 'Mahkamah Agung RI', NULL, '1694406349.jpg', '1694406349.pdf', '2023-09-11 04:25:49', '2023-09-11 04:25:49'),
(3, 'Teori Hans Kelsen Tentang Hukum', 2006, 'Mahkamah Konstitusi RI', 'Prof. Dr. Jimly Asshiddiqie, S.H. dan M. Ali Safa`at, S.H., M.H.', '1695786587.jpg', '1695786587.pdf', '2023-09-27 03:49:47', '2023-09-27 03:49:47'),
(4, 'Sejarah Berdirinya Mahkamah Agung Republik Indonesia', 1986, 'Mahkamah Agung RI', NULL, '1695786693.jpg', '1695786693.pdf', '2023-09-27 03:51:33', '2023-09-27 03:51:33'),
(5, 'Pedoman Peningkatan Koordinasi Antar Instansi Terkait Dalam Sistem Pelayanan Terpadu', 2004, 'Mahkamah Agung RI', NULL, '1695786856.jpg', '1695786856.pdf', '2023-09-27 03:54:16', '2023-09-27 03:54:16'),
(6, 'Analisa Yurisprudensi Peradilan Agama full', 2000, 'Mahkamah Agung RI', NULL, '1695787636.jpg', '1695787636.pdf', '2023-09-27 04:07:16', '2023-09-27 04:07:16'),
(7, 'Himpunan Peraturan Perundang-Undangan Pidana di Luar KUHP Jilid 1-Merge', 2005, 'Mahkamah Agung RI', NULL, '1695792667.jpg', '1695792667.pdf', '2023-09-27 05:31:07', '2023-09-27 05:31:07'),
(8, 'Himpunan Peraturan Perundang-Undangan Pidana di Luar KUHP jilid 3-Merged', 2005, 'Mahkamah Agung RI', NULL, '1695792857.jpg', '1695792857.pdf', '2023-09-27 05:34:17', '2023-09-27 05:34:17'),
(9, 'Himpunan Peraturan Perundang-Undangan Pidana di Luar KUHP-Jilid 2', 2005, 'Mahkamah Agung RI', NULL, '1695793002.jpg', '1695793002.pdf', '2023-09-27 05:36:42', '2023-09-27 05:36:42'),
(10, 'KOMPILASI HUKUM ISLAM', 2011, 'Mahkamah Agung RI', NULL, '1695793505.jpg', '1695793505.pdf', '2023-09-27 05:45:05', '2023-09-27 05:45:05'),
(11, 'Pedoman Pelaksana Tugas dan Administrasi Peradilan Agama, Buku II ( Edisi Revisi 2010 )', 2011, 'Mahkamah Agung RI Direktorat Jenderal Badan Peradilan Agama', NULL, '1695793713.jpg', '1695793713.pdf', '2023-09-27 05:48:33', '2023-09-27 05:48:33'),
(12, 'Pedoman Pelaksanaan dan Administrasi Pada Mahkamah Agung RI', 1994, 'Mahkamah Agung RI', NULL, '1695794102.jpg', '1695794102.pdf', '2023-09-27 05:55:02', '2023-09-27 05:55:02'),
(13, 'Pedoman Pelaksanaan Pengawasan di Lingkungan Lembaga Peradilan', 2006, 'Mahkamah Agung RI', NULL, '1695794493.jpg', '1695794493.pdf', '2023-09-27 06:01:33', '2023-09-27 06:01:33'),
(14, 'Pedoman Teknis Administrasi dan Teknis Peradilan Agama final', 2009, 'Mahkamah Agung RI', NULL, '1695794670.jpg', '1695794670.pdf', '2023-09-27 06:04:30', '2023-09-27 06:04:30'),
(15, 'PERMA NOMOR 2 TAHUN 2008 TENTANG KOMPILASI HUKUM EKONOMI SYARIAH', 2011, 'Mahkamah Agung RI Direktorat Jenderal Badan Peradilan Agama', NULL, '1695794832.jpg', '1695794832.pdf', '2023-09-27 06:07:12', '2023-09-27 06:07:12'),
(16, 'Petunjuk Pelaksanaan Undang-Undang No.2 Tahun 2014 Tentang Penyelesaian Perselisahan Hubungan 1', 2006, 'Mahkamah Agung RI', NULL, '1695794988.jpg', '1695794988.pdf', '2023-09-27 06:09:48', '2023-09-27 06:09:48'),
(17, 'Administrasi Perencananan, Pola Kelembagaan, Administrasi Kepegawaian', 2007, 'Mahkamah Agung RI', NULL, '1695795665.jpg', '1695795665.pdf', '2023-09-27 06:21:05', '2023-09-27 06:21:05');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori`
--

CREATE TABLE `kategori` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kategori`
--

INSERT INTO `kategori` (`id`, `nama`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Hukum', NULL, '2023-08-25 01:33:47', '2023-08-25 01:33:47'),
(2, 'UU', NULL, '2023-08-25 01:33:53', '2023-09-21 06:46:55'),
(3, 'Sejarah', NULL, '2023-08-25 01:33:57', '2023-08-25 01:33:57'),
(4, 'Jurnal', 'Yudisial', '2023-08-28 22:24:39', '2023-08-28 22:25:11'),
(5, 'Kamus', NULL, '2023-08-28 23:10:23', '2023-08-28 23:10:23'),
(6, 'Rangkuman', NULL, '2023-08-28 23:52:17', '2023-08-28 23:52:17'),
(7, 'Informasi', NULL, '2023-08-29 21:01:01', '2023-08-29 21:01:01'),
(8, 'Saku TNI', NULL, '2023-08-29 23:03:54', '2023-08-29 23:03:54'),
(9, 'Penelitian', NULL, '2023-09-03 20:43:42', '2023-09-03 20:43:42'),
(10, 'Pedoman', NULL, '2023-09-03 20:59:00', '2023-09-03 20:59:00'),
(11, 'Himpunan', NULL, '2023-09-03 21:12:57', '2023-09-03 21:12:57'),
(12, 'Umum', NULL, '2023-09-20 05:43:34', '2023-09-20 05:43:34'),
(13, 'Majalah', NULL, '2023-09-22 06:36:18', '2023-09-22 06:39:54');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori_buku`
--

CREATE TABLE `kategori_buku` (
  `id` bigint UNSIGNED NOT NULL,
  `buku_id` bigint UNSIGNED DEFAULT NULL,
  `ebook_id` bigint UNSIGNED DEFAULT NULL,
  `kategori_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kategori_buku`
--

INSERT INTO `kategori_buku` (`id`, `buku_id`, `ebook_id`, `kategori_id`, `created_at`, `updated_at`) VALUES
(10, 5, NULL, 2, NULL, NULL),
(12, 6, NULL, 2, NULL, NULL),
(22, 12, NULL, 1, NULL, NULL),
(24, 13, NULL, 2, NULL, NULL),
(26, 14, NULL, 2, NULL, NULL),
(28, 15, NULL, 2, NULL, NULL),
(30, 16, NULL, 2, NULL, NULL),
(38, 2, NULL, 2, NULL, NULL),
(40, 3, NULL, 2, NULL, NULL),
(41, 4, NULL, 1, NULL, NULL),
(44, 7, NULL, 2, NULL, NULL),
(46, 9, NULL, 1, NULL, NULL),
(49, 10, NULL, 2, NULL, NULL),
(51, 11, NULL, 2, NULL, NULL),
(58, 20, NULL, 1, NULL, NULL),
(60, 21, NULL, 1, NULL, NULL),
(62, 22, NULL, 1, NULL, NULL),
(64, 23, NULL, 1, NULL, NULL),
(66, 24, NULL, 1, NULL, NULL),
(68, 25, NULL, 1, NULL, NULL),
(70, 26, NULL, 1, NULL, NULL),
(72, 27, NULL, 1, NULL, NULL),
(74, 28, NULL, 1, NULL, NULL),
(76, 29, NULL, 1, NULL, NULL),
(78, 30, NULL, 1, NULL, NULL),
(82, 32, NULL, 1, NULL, NULL),
(84, 33, NULL, 1, NULL, NULL),
(86, 34, NULL, 1, NULL, NULL),
(88, 35, NULL, 1, NULL, NULL),
(93, 38, NULL, 1, NULL, NULL),
(100, 45, NULL, 2, NULL, NULL),
(101, 46, NULL, 4, NULL, NULL),
(112, 57, NULL, 4, NULL, NULL),
(113, 58, NULL, 4, NULL, NULL),
(114, 59, NULL, 4, NULL, NULL),
(115, 60, NULL, 4, NULL, NULL),
(117, 62, NULL, 4, NULL, NULL),
(118, 63, NULL, 4, NULL, NULL),
(122, 66, NULL, 4, NULL, NULL),
(123, 67, NULL, 4, NULL, NULL),
(134, 78, NULL, 4, NULL, NULL),
(135, 79, NULL, 4, NULL, NULL),
(136, 80, NULL, 4, NULL, NULL),
(137, 81, NULL, 4, NULL, NULL),
(138, 82, NULL, 4, NULL, NULL),
(139, 83, NULL, 4, NULL, NULL),
(140, 84, NULL, 6, NULL, NULL),
(148, 92, NULL, 2, NULL, NULL),
(149, 93, NULL, 2, NULL, NULL),
(161, 101, NULL, 2, NULL, NULL),
(164, 8, NULL, 2, NULL, NULL),
(165, 17, NULL, 1, NULL, NULL),
(167, 36, NULL, 2, NULL, NULL),
(169, 40, NULL, 2, NULL, NULL),
(170, 41, NULL, 2, NULL, NULL),
(171, 42, NULL, 1, NULL, NULL),
(172, 43, NULL, 1, NULL, NULL),
(173, 44, NULL, 1, NULL, NULL),
(174, 47, NULL, 4, NULL, NULL),
(175, 48, NULL, 4, NULL, NULL),
(176, 49, NULL, 4, NULL, NULL),
(177, 50, NULL, 4, NULL, NULL),
(178, 51, NULL, 4, NULL, NULL),
(179, 52, NULL, 4, NULL, NULL),
(180, 53, NULL, 4, NULL, NULL),
(181, 54, NULL, 4, NULL, NULL),
(182, 55, NULL, 4, NULL, NULL),
(183, 56, NULL, 4, NULL, NULL),
(184, 61, NULL, 4, NULL, NULL),
(214, 65, NULL, 4, NULL, NULL),
(215, 68, NULL, 1, NULL, NULL),
(216, 69, NULL, 1, NULL, NULL),
(217, 70, NULL, 1, NULL, NULL),
(218, 71, NULL, 1, NULL, NULL),
(219, 72, NULL, 1, NULL, NULL),
(220, 73, NULL, 1, NULL, NULL),
(221, 74, NULL, 1, NULL, NULL),
(222, 75, NULL, 1, NULL, NULL),
(223, 76, NULL, 1, NULL, NULL),
(224, 85, NULL, 2, NULL, NULL),
(225, 86, NULL, 1, NULL, NULL),
(226, 87, NULL, 8, NULL, NULL),
(227, 132, NULL, 7, NULL, NULL),
(228, 133, NULL, 7, NULL, NULL),
(229, 134, NULL, 7, NULL, NULL),
(230, 135, NULL, 7, NULL, NULL),
(231, 136, NULL, 7, NULL, NULL),
(232, 137, NULL, 7, NULL, NULL),
(233, 138, NULL, 7, NULL, NULL),
(234, 139, NULL, 7, NULL, NULL),
(235, 140, NULL, 7, NULL, NULL),
(236, 141, NULL, 7, NULL, NULL),
(237, 142, NULL, 7, NULL, NULL),
(238, 143, NULL, 8, NULL, NULL),
(239, 144, NULL, 8, NULL, NULL),
(241, 146, NULL, 8, NULL, NULL),
(242, 147, NULL, 9, NULL, NULL),
(243, 148, NULL, 9, NULL, NULL),
(244, 149, NULL, 9, NULL, NULL),
(245, 150, NULL, 9, NULL, NULL),
(246, 151, NULL, 4, NULL, NULL),
(247, 152, NULL, 9, NULL, NULL),
(248, 153, NULL, 10, NULL, NULL),
(249, 145, NULL, 10, NULL, NULL),
(250, 154, NULL, 9, NULL, NULL),
(251, 155, NULL, 9, NULL, NULL),
(252, 86, NULL, 8, NULL, NULL),
(254, 156, NULL, 9, NULL, NULL),
(255, 157, NULL, 9, NULL, NULL),
(256, 158, NULL, 9, NULL, NULL),
(257, 159, NULL, 8, NULL, NULL),
(258, 159, NULL, 10, NULL, NULL),
(259, 160, NULL, 9, NULL, NULL),
(260, 161, NULL, 9, NULL, NULL),
(261, 162, NULL, 9, NULL, NULL),
(262, 163, NULL, 9, NULL, NULL),
(263, 164, NULL, 1, NULL, NULL),
(264, 165, NULL, 9, NULL, NULL),
(265, 166, NULL, 1, NULL, NULL),
(266, 167, NULL, 9, NULL, NULL),
(267, 168, NULL, 1, NULL, NULL),
(269, 169, NULL, 11, NULL, NULL),
(270, 170, NULL, 1, NULL, NULL),
(271, 170, NULL, 11, NULL, NULL),
(272, 171, NULL, 9, NULL, NULL),
(273, 172, NULL, 9, NULL, NULL),
(274, 173, NULL, 1, NULL, NULL),
(275, 173, NULL, 11, NULL, NULL),
(276, 174, NULL, 9, NULL, NULL),
(277, 175, NULL, 9, NULL, NULL),
(278, 176, NULL, 9, NULL, NULL),
(279, 177, NULL, 9, NULL, NULL),
(280, 178, NULL, 9, NULL, NULL),
(281, 179, NULL, 9, NULL, NULL),
(282, 180, NULL, 9, NULL, NULL),
(283, 181, NULL, 9, NULL, NULL),
(284, 182, NULL, 9, NULL, NULL),
(285, 183, NULL, 9, NULL, NULL),
(286, 184, NULL, 9, NULL, NULL),
(287, 185, NULL, 9, NULL, NULL),
(288, 186, NULL, 9, NULL, NULL),
(289, 187, NULL, 9, NULL, NULL),
(290, 188, NULL, 9, NULL, NULL),
(291, 189, NULL, 9, NULL, NULL),
(292, 190, NULL, 9, NULL, NULL),
(293, 191, NULL, 9, NULL, NULL),
(294, 192, NULL, 9, NULL, NULL),
(295, 193, NULL, 9, NULL, NULL),
(296, 194, NULL, 9, NULL, NULL),
(297, 195, NULL, 9, NULL, NULL),
(298, 196, NULL, 9, NULL, NULL),
(299, 197, NULL, 9, NULL, NULL),
(300, 198, NULL, 9, NULL, NULL),
(301, 199, NULL, 9, NULL, NULL),
(302, 200, NULL, 9, NULL, NULL),
(303, 201, NULL, 9, NULL, NULL),
(304, 202, NULL, 9, NULL, NULL),
(305, 203, NULL, 9, NULL, NULL),
(306, 204, NULL, 9, NULL, NULL),
(307, 205, NULL, 9, NULL, NULL),
(308, 206, NULL, 9, NULL, NULL),
(309, 22, NULL, 2, NULL, NULL),
(310, 22, NULL, 11, NULL, NULL),
(311, 23, NULL, 2, NULL, NULL),
(312, 23, NULL, 11, NULL, NULL),
(313, 24, NULL, 2, NULL, NULL),
(314, 24, NULL, 11, NULL, NULL),
(315, 25, NULL, 2, NULL, NULL),
(316, 25, NULL, 11, NULL, NULL),
(317, 26, NULL, 2, NULL, NULL),
(318, 26, NULL, 11, NULL, NULL),
(319, 27, NULL, 2, NULL, NULL),
(320, 27, NULL, 11, NULL, NULL),
(321, 28, NULL, 2, NULL, NULL),
(322, 28, NULL, 11, NULL, NULL),
(323, 29, NULL, 2, NULL, NULL),
(324, 29, NULL, 11, NULL, NULL),
(325, 30, NULL, 2, NULL, NULL),
(326, 30, NULL, 11, NULL, NULL),
(327, 32, NULL, 2, NULL, NULL),
(328, 32, NULL, 11, NULL, NULL),
(329, 33, NULL, 2, NULL, NULL),
(330, 33, NULL, 11, NULL, NULL),
(331, 34, NULL, 2, NULL, NULL),
(332, 34, NULL, 11, NULL, NULL),
(333, 35, NULL, 2, NULL, NULL),
(334, 35, NULL, 11, NULL, NULL),
(335, 36, NULL, 1, NULL, NULL),
(336, 36, NULL, 11, NULL, NULL),
(337, 37, NULL, 1, NULL, NULL),
(338, 38, NULL, 3, NULL, NULL),
(339, 39, NULL, 1, NULL, NULL),
(340, 39, NULL, 11, NULL, NULL),
(341, 46, NULL, 1, NULL, NULL),
(342, 47, NULL, 1, NULL, NULL),
(343, 48, NULL, 1, NULL, NULL),
(344, 49, NULL, 1, NULL, NULL),
(345, 50, NULL, 1, NULL, NULL),
(346, 51, NULL, 1, NULL, NULL),
(347, 52, NULL, 1, NULL, NULL),
(348, 53, NULL, 1, NULL, NULL),
(349, 54, NULL, 1, NULL, NULL),
(350, 55, NULL, 1, NULL, NULL),
(351, 56, NULL, 1, NULL, NULL),
(352, 57, NULL, 1, NULL, NULL),
(353, 58, NULL, 1, NULL, NULL),
(354, 59, NULL, 1, NULL, NULL),
(355, 60, NULL, 1, NULL, NULL),
(356, 61, NULL, 1, NULL, NULL),
(357, 62, NULL, 1, NULL, NULL),
(358, 63, NULL, 1, NULL, NULL),
(359, 64, NULL, 1, NULL, NULL),
(360, 64, NULL, 2, NULL, NULL),
(361, 88, NULL, 1, NULL, NULL),
(362, 89, NULL, 1, NULL, NULL),
(363, 90, NULL, 1, NULL, NULL),
(364, 91, NULL, 1, NULL, NULL),
(365, 94, NULL, 1, NULL, NULL),
(366, 94, NULL, 11, NULL, NULL),
(367, 95, NULL, 1, NULL, NULL),
(368, 95, NULL, 11, NULL, NULL),
(369, 96, NULL, 1, NULL, NULL),
(370, 96, NULL, 11, NULL, NULL),
(371, 97, NULL, 1, NULL, NULL),
(372, 97, NULL, 11, NULL, NULL),
(373, 98, NULL, 1, NULL, NULL),
(374, 98, NULL, 11, NULL, NULL),
(375, 99, NULL, 1, NULL, NULL),
(376, 99, NULL, 11, NULL, NULL),
(377, 100, NULL, 1, NULL, NULL),
(378, 100, NULL, 11, NULL, NULL),
(379, 102, NULL, 1, NULL, NULL),
(380, 102, NULL, 11, NULL, NULL),
(381, 104, NULL, 2, NULL, NULL),
(382, 105, NULL, 2, NULL, NULL),
(383, 103, NULL, 2, NULL, NULL),
(384, 106, NULL, 2, NULL, NULL),
(385, 107, NULL, 2, NULL, NULL),
(386, 108, NULL, 2, NULL, NULL),
(387, 110, NULL, 2, NULL, NULL),
(388, 111, NULL, 2, NULL, NULL),
(389, 112, NULL, 2, NULL, NULL),
(390, 113, NULL, 2, NULL, NULL),
(391, 115, NULL, 2, NULL, NULL),
(392, 116, NULL, 2, NULL, NULL),
(393, 117, NULL, 2, NULL, NULL),
(394, 118, NULL, 2, NULL, NULL),
(395, 119, NULL, 2, NULL, NULL),
(396, 120, NULL, 2, NULL, NULL),
(397, 121, NULL, 2, NULL, NULL),
(398, 122, NULL, 2, NULL, NULL),
(399, 123, NULL, 2, NULL, NULL),
(400, 124, NULL, 2, NULL, NULL),
(401, 125, NULL, 2, NULL, NULL),
(402, 126, NULL, 2, NULL, NULL),
(403, 127, NULL, 2, NULL, NULL),
(404, 128, NULL, 2, NULL, NULL),
(405, 129, NULL, 2, NULL, NULL),
(406, 130, NULL, 2, NULL, NULL),
(407, 131, NULL, 2, NULL, NULL),
(408, 143, NULL, 10, NULL, NULL),
(409, 151, NULL, 1, NULL, NULL),
(410, 164, NULL, 6, NULL, NULL),
(411, 166, NULL, 3, NULL, NULL),
(412, 65, NULL, 1, NULL, NULL),
(413, 66, NULL, 1, NULL, NULL),
(414, 67, NULL, 1, NULL, NULL),
(415, 68, NULL, 4, NULL, NULL),
(416, 69, NULL, 4, NULL, NULL),
(417, 71, NULL, 4, NULL, NULL),
(418, 72, NULL, 4, NULL, NULL),
(419, 73, NULL, 4, NULL, NULL),
(420, 74, NULL, 4, NULL, NULL),
(421, 75, NULL, 4, NULL, NULL),
(422, 76, NULL, 4, NULL, NULL),
(423, 78, NULL, 1, NULL, NULL),
(424, 80, NULL, 1, NULL, NULL),
(425, 81, NULL, 1, NULL, NULL),
(426, 83, NULL, 1, NULL, NULL),
(427, 85, NULL, 1, NULL, NULL),
(428, 85, NULL, 11, NULL, NULL),
(429, 93, NULL, 1, NULL, NULL),
(430, 93, NULL, 11, NULL, NULL),
(431, 147, NULL, 11, NULL, NULL),
(432, 148, NULL, 1, NULL, NULL),
(433, 149, NULL, 1, NULL, NULL),
(434, 150, NULL, 1, NULL, NULL),
(435, 152, NULL, 1, NULL, NULL),
(436, 154, NULL, 1, NULL, NULL),
(437, 155, NULL, 1, NULL, NULL),
(438, 156, NULL, 1, NULL, NULL),
(439, 157, NULL, 1, NULL, NULL),
(440, 158, NULL, 1, NULL, NULL),
(441, 160, NULL, 1, NULL, NULL),
(442, 161, NULL, 1, NULL, NULL),
(443, 162, NULL, 1, NULL, NULL),
(444, 163, NULL, 1, NULL, NULL),
(445, 165, NULL, 1, NULL, NULL),
(446, 167, NULL, 1, NULL, NULL),
(447, 171, NULL, 1, NULL, NULL),
(448, 172, NULL, 1, NULL, NULL),
(449, 174, NULL, 1, NULL, NULL),
(450, 175, NULL, 1, NULL, NULL),
(451, 176, NULL, 1, NULL, NULL),
(452, 177, NULL, 1, NULL, NULL),
(453, 178, NULL, 1, NULL, NULL),
(454, 179, NULL, 1, NULL, NULL),
(455, 180, NULL, 1, NULL, NULL),
(456, 181, NULL, 1, NULL, NULL),
(457, 182, NULL, 1, NULL, NULL),
(458, 183, NULL, 1, NULL, NULL),
(459, 184, NULL, 1, NULL, NULL),
(460, 185, NULL, 1, NULL, NULL),
(461, 186, NULL, 1, NULL, NULL),
(462, 187, NULL, 1, NULL, NULL),
(463, 188, NULL, 1, NULL, NULL),
(464, 189, NULL, 1, NULL, NULL),
(465, 190, NULL, 1, NULL, NULL),
(466, 191, NULL, 1, NULL, NULL),
(467, 192, NULL, 1, NULL, NULL),
(468, 193, NULL, 1, NULL, NULL),
(469, 194, NULL, 1, NULL, NULL),
(470, 195, NULL, 1, NULL, NULL),
(471, 196, NULL, 1, NULL, NULL),
(472, 197, NULL, 1, NULL, NULL),
(473, 206, NULL, 1, NULL, NULL),
(474, 205, NULL, 1, NULL, NULL),
(475, 198, NULL, 1, NULL, NULL),
(476, 199, NULL, 1, NULL, NULL),
(477, 200, NULL, 1, NULL, NULL),
(478, 201, NULL, 1, NULL, NULL),
(479, 202, NULL, 1, NULL, NULL),
(480, 203, NULL, 1, NULL, NULL),
(481, 204, NULL, 1, NULL, NULL),
(482, NULL, 2, 1, NULL, NULL),
(483, NULL, 2, 10, NULL, NULL),
(484, 207, NULL, 9, NULL, NULL),
(485, 208, NULL, 9, NULL, NULL),
(486, 209, NULL, 9, NULL, NULL),
(487, 210, NULL, 9, NULL, NULL),
(488, 211, NULL, 9, NULL, NULL),
(489, 212, NULL, 9, NULL, NULL),
(490, 213, NULL, 9, NULL, NULL),
(491, 214, NULL, 9, NULL, NULL),
(492, 215, NULL, 9, NULL, NULL),
(493, 216, NULL, 9, NULL, NULL),
(494, 217, NULL, 9, NULL, NULL),
(495, 218, NULL, 9, NULL, NULL),
(496, 219, NULL, 9, NULL, NULL),
(497, 220, NULL, 9, NULL, NULL),
(498, 221, NULL, 9, NULL, NULL),
(499, 222, NULL, 9, NULL, NULL),
(500, 223, NULL, 9, NULL, NULL),
(501, 224, NULL, 9, NULL, NULL),
(502, 225, NULL, 9, NULL, NULL),
(504, 227, NULL, 9, NULL, NULL),
(505, 228, NULL, 2, NULL, NULL),
(506, 229, NULL, 2, NULL, NULL),
(507, 230, NULL, 2, NULL, NULL),
(508, 231, NULL, 2, NULL, NULL),
(509, 232, NULL, 7, NULL, NULL),
(511, 234, NULL, 7, NULL, NULL),
(512, 235, NULL, 1, NULL, NULL),
(515, 237, NULL, 7, NULL, NULL),
(516, 238, NULL, 2, NULL, NULL),
(517, 238, NULL, 11, NULL, NULL),
(518, 239, NULL, 2, NULL, NULL),
(519, 240, NULL, 11, NULL, NULL),
(520, 241, NULL, 2, NULL, NULL),
(521, 242, NULL, 6, NULL, NULL),
(522, 243, NULL, 2, NULL, NULL),
(523, 244, NULL, 1, NULL, NULL),
(526, 246, NULL, 7, NULL, NULL),
(527, 247, NULL, 1, NULL, NULL),
(528, 247, NULL, 12, NULL, NULL),
(529, 248, NULL, 1, NULL, NULL),
(530, 248, NULL, 12, NULL, NULL),
(531, 249, NULL, 7, NULL, NULL),
(532, 250, NULL, 1, NULL, NULL),
(533, 250, NULL, 5, NULL, NULL),
(534, 251, NULL, 1, NULL, NULL),
(535, 252, NULL, 1, NULL, NULL),
(536, 253, NULL, 1, NULL, NULL),
(538, 255, NULL, 1, NULL, NULL),
(539, 256, NULL, 10, NULL, NULL),
(540, 257, NULL, 1, NULL, NULL),
(541, 258, NULL, 1, NULL, NULL),
(545, 262, NULL, 1, NULL, NULL),
(546, 263, NULL, 2, NULL, NULL),
(547, 236, NULL, 1, NULL, NULL),
(548, 236, NULL, 2, NULL, NULL),
(549, 236, NULL, 4, NULL, NULL),
(550, 259, NULL, 1, NULL, NULL),
(551, 261, NULL, 1, NULL, NULL),
(552, 261, NULL, 2, NULL, NULL),
(553, 260, NULL, 1, NULL, NULL),
(554, 254, NULL, 1, NULL, NULL),
(555, 251, NULL, 4, NULL, NULL),
(556, 245, NULL, 1, NULL, NULL),
(557, 245, NULL, 2, NULL, NULL),
(558, 232, NULL, 10, NULL, NULL),
(559, 233, NULL, 1, NULL, NULL),
(560, 264, NULL, 13, NULL, NULL),
(561, 265, NULL, 13, NULL, NULL),
(562, 266, NULL, 13, NULL, NULL),
(563, 267, NULL, 13, NULL, NULL),
(564, 268, NULL, 13, NULL, NULL),
(565, 269, NULL, 13, NULL, NULL),
(566, 270, NULL, 13, NULL, NULL),
(567, 271, NULL, 13, NULL, NULL),
(568, 272, NULL, 13, NULL, NULL),
(569, 273, NULL, 13, NULL, NULL),
(570, 274, NULL, 13, NULL, NULL),
(571, NULL, 3, 1, NULL, NULL),
(572, NULL, 4, 1, NULL, NULL),
(573, NULL, 4, 3, NULL, NULL),
(574, NULL, 5, 10, NULL, NULL),
(575, NULL, 6, 1, NULL, NULL),
(576, NULL, 7, 2, NULL, NULL),
(577, NULL, 7, 11, NULL, NULL),
(578, NULL, 8, 2, NULL, NULL),
(579, NULL, 8, 11, NULL, NULL),
(580, NULL, 9, 2, NULL, NULL),
(581, NULL, 9, 11, NULL, NULL),
(582, NULL, 10, 1, NULL, NULL),
(583, NULL, 11, 10, NULL, NULL),
(584, NULL, 12, 10, NULL, NULL),
(585, NULL, 13, 10, NULL, NULL),
(586, NULL, 14, 10, NULL, NULL),
(587, NULL, 15, 1, NULL, NULL),
(588, NULL, 15, 2, NULL, NULL),
(589, NULL, 16, 2, NULL, NULL),
(590, NULL, 16, 10, NULL, NULL),
(591, NULL, 17, 1, NULL, NULL),
(592, NULL, 17, 12, NULL, NULL),
(593, 275, NULL, 9, NULL, NULL),
(594, 276, NULL, 9, NULL, NULL),
(595, 277, NULL, 9, NULL, NULL),
(596, 278, NULL, 9, NULL, NULL),
(597, 279, NULL, 9, NULL, NULL),
(598, 280, NULL, 9, NULL, NULL),
(599, 281, NULL, 9, NULL, NULL),
(600, 282, NULL, 9, NULL, NULL),
(601, 283, NULL, 1, NULL, NULL),
(602, 284, NULL, 1, NULL, NULL),
(603, 285, NULL, 1, NULL, NULL),
(604, 286, NULL, 1, NULL, NULL),
(605, 287, NULL, 1, NULL, NULL),
(606, 288, NULL, 1, NULL, NULL),
(607, 289, NULL, 1, NULL, NULL),
(608, 290, NULL, 1, NULL, NULL),
(609, 291, NULL, 1, NULL, NULL),
(610, 292, NULL, 1, NULL, NULL),
(611, 293, NULL, 1, NULL, NULL),
(612, 294, NULL, 1, NULL, NULL),
(613, 295, NULL, 1, NULL, NULL),
(614, 1, NULL, 2, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2014_10_12_100000_create_password_resets_table', 1),
(4, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2022_10_01_082706_create_kategori_table', 1),
(7, '2022_10_01_163210_create_buku_table', 1),
(8, '2023_08_24_055649_create_ebook_table', 1),
(9, '2023_08_24_084244_create_kategori_buku_table', 1),
(10, '2023_08_24_084620_create_riwayat_pinjam_table', 1),
(11, '2023_08_24_084731_create_profile_table', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `profile`
--

CREATE TABLE `profile` (
  `id` bigint UNSIGNED NOT NULL,
  `alamat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `noIdentitas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `noTelp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photoProfile` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `users_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `profile`
--

INSERT INTO `profile` (`id`, `alamat`, `noIdentitas`, `noTelp`, `photoProfile`, `users_id`, `created_at`, `updated_at`) VALUES
(1, 'Perumahan Bukit Bambe Block Cg 6, Gresik', '1462100138', '089601486350', NULL, 1, '2023-10-15 06:54:23', '2023-10-15 06:54:23'),
(2, 'Kodam Brawijaya', '1462100136', '081456452487', NULL, 2, '2023-10-15 06:57:30', '2023-10-15 06:57:30'),
(3, 'xxxxxx', '1444444444', '0899898999888', NULL, 3, '2023-10-15 09:53:43', '2023-10-15 09:53:43');

-- --------------------------------------------------------

--
-- Struktur dari tabel `riwayat_pinjam`
--

CREATE TABLE `riwayat_pinjam` (
  `id` bigint UNSIGNED NOT NULL,
  `users_id` bigint UNSIGNED NOT NULL,
  `buku_id` bigint UNSIGNED NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `tanggal_wajib_kembali` date NOT NULL,
  `tanggal_pengembalian` date DEFAULT NULL,
  `denda` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `riwayat_pinjam`
--

INSERT INTO `riwayat_pinjam` (`id`, `users_id`, `buku_id`, `tanggal_pinjam`, `tanggal_wajib_kembali`, `tanggal_pengembalian`, `denda`, `created_at`, `updated_at`) VALUES
(16, 2, 16, '2023-10-15', '2023-10-22', '2023-10-15', 0, '2023-10-15 06:58:02', '2023-10-15 09:55:52'),
(17, 3, 11, '2023-10-15', '2023-10-22', NULL, 0, '2023-10-15 09:56:04', '2023-10-15 09:56:04');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isAdmin` tinyint(1) NOT NULL DEFAULT '0',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `isAdmin`, `email_verified_at`, `created_at`, `updated_at`) VALUES
(1, 'Yoga Adi Pratama', 'yogaap23061999@gmail.com', '$2y$10$MLjumk9yovIQRIo3TlvUAeztbcbP9DVNKMhufWgBbNWtzqVz22qr2', 1, '2023-10-15 06:56:18', '2023-10-15 06:54:23', '2023-10-15 06:54:23'),
(2, 'Okky Dwita Lorenza', 'OkkyDwitaLoren111@gmail.com', '$2y$10$3RYnat3NjsEAlyvcMkteWO4R.R/6HB.VvWOmu.qOwOoaMJfOtE3JW', 0, NULL, '2023-10-15 06:57:30', '2023-10-15 06:57:30'),
(3, 'Tumbal', 'akuntumbal100717@gmail.com', '$2y$10$CZqGbYoyMD7RSglBOgExZuXq2.lPeMbJ48vtBsfDy64SaLbogdYW2', 0, '2023-10-15 09:55:12', '2023-10-15 09:53:43', '2023-10-15 09:55:12');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `buku_kode_buku_unique` (`kode_buku`);

--
-- Indeks untuk tabel `ebook`
--
ALTER TABLE `ebook`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kategori_buku`
--
ALTER TABLE `kategori_buku`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kategori_buku_buku_id_foreign` (`buku_id`),
  ADD KEY `kategori_buku_ebook_id_foreign` (`ebook_id`),
  ADD KEY `kategori_buku_kategori_id_foreign` (`kategori_id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indeks untuk tabel `profile`
--
ALTER TABLE `profile`
  ADD PRIMARY KEY (`id`),
  ADD KEY `profile_users_id_foreign` (`users_id`);

--
-- Indeks untuk tabel `riwayat_pinjam`
--
ALTER TABLE `riwayat_pinjam`
  ADD PRIMARY KEY (`id`),
  ADD KEY `riwayat_pinjam_users_id_foreign` (`users_id`),
  ADD KEY `riwayat_pinjam_buku_id_foreign` (`buku_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `buku`
--
ALTER TABLE `buku`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=296;

--
-- AUTO_INCREMENT untuk tabel `ebook`
--
ALTER TABLE `ebook`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `kategori_buku`
--
ALTER TABLE `kategori_buku`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=615;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `profile`
--
ALTER TABLE `profile`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `riwayat_pinjam`
--
ALTER TABLE `riwayat_pinjam`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `kategori_buku`
--
ALTER TABLE `kategori_buku`
  ADD CONSTRAINT `kategori_buku_buku_id_foreign` FOREIGN KEY (`buku_id`) REFERENCES `buku` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `kategori_buku_ebook_id_foreign` FOREIGN KEY (`ebook_id`) REFERENCES `ebook` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `kategori_buku_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `profile`
--
ALTER TABLE `profile`
  ADD CONSTRAINT `profile_users_id_foreign` FOREIGN KEY (`users_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `riwayat_pinjam`
--
ALTER TABLE `riwayat_pinjam`
  ADD CONSTRAINT `riwayat_pinjam_buku_id_foreign` FOREIGN KEY (`buku_id`) REFERENCES `buku` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `riwayat_pinjam_users_id_foreign` FOREIGN KEY (`users_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

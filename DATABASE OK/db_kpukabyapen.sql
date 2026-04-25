-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 05, 2020 at 03:23 PM
-- Server version: 10.4.6-MariaDB
-- PHP Version: 7.3.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_kpukabyapen`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_agenda`
--

CREATE TABLE `tbl_agenda` (
  `agenda_id` int(11) NOT NULL,
  `agenda_nama` varchar(200) DEFAULT NULL,
  `agenda_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `agenda_deskripsi` text DEFAULT NULL,
  `agenda_mulai` date DEFAULT NULL,
  `agenda_selesai` date DEFAULT NULL,
  `agenda_tempat` varchar(90) DEFAULT NULL,
  `agenda_waktu` varchar(30) DEFAULT NULL,
  `agenda_keterangan` varchar(200) DEFAULT NULL,
  `agenda_author` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_agenda`
--

INSERT INTO `tbl_agenda` (`agenda_id`, `agenda_nama`, `agenda_tanggal`, `agenda_deskripsi`, `agenda_mulai`, `agenda_selesai`, `agenda_tempat`, `agenda_waktu`, `agenda_keterangan`, `agenda_author`) VALUES
(4, 'Pleno Data Pemilih Berkelanjutan', '2020-04-30 12:19:25', 'Ini testing Ini testing Ini testing Ini testing Ini testing Ini testing Ini testing Ini testing Ini testing Ini testing Ini testing Ini testing', '2020-04-30', '2020-04-30', 'KPU Yapen', '08.00-12.00 WIT', 'Testing testing', 'Raden Adhiyaksa');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_album`
--

CREATE TABLE `tbl_album` (
  `album_id` int(11) NOT NULL,
  `album_nama` varchar(50) DEFAULT NULL,
  `album_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `album_pengguna_id` int(11) DEFAULT NULL,
  `album_author` varchar(60) DEFAULT NULL,
  `album_count` int(11) DEFAULT 0,
  `album_cover` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_album`
--

INSERT INTO `tbl_album` (`album_id`, `album_nama`, `album_tanggal`, `album_pengguna_id`, `album_author`, `album_count`, `album_cover`) VALUES
(5, 'Pilkada 2020', '2020-04-30 14:02:25', 1, 'Raden Adhiyaksa', 1, '62103bb88cee337a31f13da13621cfb7.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_files`
--

CREATE TABLE `tbl_files` (
  `file_id` int(11) NOT NULL,
  `file_judul` varchar(120) DEFAULT NULL,
  `file_deskripsi` text DEFAULT NULL,
  `file_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `file_oleh` varchar(60) DEFAULT NULL,
  `file_download` int(11) DEFAULT 0,
  `file_data` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_files`
--

INSERT INTO `tbl_files` (`file_id`, `file_judul`, `file_deskripsi`, `file_tanggal`, `file_oleh`, `file_download`, `file_data`) VALUES
(14, 'Dokumen LAKIP 2019 KPU Kabupaten Kepulauan Yapen', 'Berikut adalah LAKIP 2019 KPU Kab. Kepulauan Yapen', '2020-04-30 17:50:12', 'Raden', 0, 'b275413dce7e4be1e8c40f2ddedbd7f5.pdf'),
(15, 'Bukti Laporan LHKASN 2020', 'Berikut adalah Bukti Laporan LHKASN 2020', '2020-05-01 10:06:00', 'Raden', 0, '9ea53d669dfb9ced0beeb233623284d0.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_galeri`
--

CREATE TABLE `tbl_galeri` (
  `galeri_id` int(11) NOT NULL,
  `galeri_judul` varchar(60) DEFAULT NULL,
  `galeri_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `galeri_gambar` varchar(40) DEFAULT NULL,
  `galeri_album_id` int(11) DEFAULT NULL,
  `galeri_pengguna_id` int(11) DEFAULT NULL,
  `galeri_author` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_galeri`
--

INSERT INTO `tbl_galeri` (`galeri_id`, `galeri_judul`, `galeri_tanggal`, `galeri_gambar`, `galeri_album_id`, `galeri_pengguna_id`, `galeri_author`) VALUES
(19, 'Penundaan Pilkada 2020', '2020-05-01 08:55:04', 'f004ea9baeb240599c657aa677da68c6.jpg', 5, 1, 'Raden Adhiyaksa');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_inbox`
--

CREATE TABLE `tbl_inbox` (
  `inbox_id` int(11) NOT NULL,
  `inbox_nama` varchar(40) DEFAULT NULL,
  `inbox_email` varchar(60) DEFAULT NULL,
  `inbox_kontak` varchar(20) DEFAULT NULL,
  `inbox_pesan` text DEFAULT NULL,
  `inbox_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `inbox_status` int(11) DEFAULT 1 COMMENT '1=Belum dilihat, 0=Telah dilihat'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_inbox`
--

INSERT INTO `tbl_inbox` (`inbox_id`, `inbox_nama`, `inbox_email`, `inbox_kontak`, `inbox_pesan`, `inbox_tanggal`, `inbox_status`) VALUES
(9, 'Raden Adhiyaksa', 'radenadhiyaksa89@gmail.com', '081219118197', 'Hello... How are you??', '2020-05-01 08:33:46', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kategori`
--

CREATE TABLE `tbl_kategori` (
  `kategori_id` int(11) NOT NULL,
  `kategori_nama` varchar(30) DEFAULT NULL,
  `kategori_tanggal` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_kategori`
--

INSERT INTO `tbl_kategori` (`kategori_id`, `kategori_nama`, `kategori_tanggal`) VALUES
(1, 'Pendidikan', '2016-09-06 05:49:04'),
(2, 'Kepemiluan', '2016-09-06 05:50:01'),
(3, 'Sains dan Teknologi', '2016-09-06 05:59:39'),
(5, 'Penelitian', '2016-09-06 06:19:26'),
(6, 'Prestasi', '2016-09-07 02:51:09'),
(13, 'Olah Raga', '2017-01-13 13:20:31'),
(14, 'Nasional', '2020-04-30 12:01:38');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_komentar`
--

CREATE TABLE `tbl_komentar` (
  `komentar_id` int(11) NOT NULL,
  `komentar_nama` varchar(30) DEFAULT NULL,
  `komentar_email` varchar(50) DEFAULT NULL,
  `komentar_isi` varchar(120) DEFAULT NULL,
  `komentar_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `komentar_status` varchar(2) DEFAULT NULL,
  `komentar_tulisan_id` int(11) DEFAULT NULL,
  `komentar_parent` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_komentar`
--

INSERT INTO `tbl_komentar` (`komentar_id`, `komentar_nama`, `komentar_email`, `komentar_isi`, `komentar_tanggal`, `komentar_status`, `komentar_tulisan_id`, `komentar_parent`) VALUES
(6, 'Raden Adhiyaksa', 'radenadhiyaksa89@gmail.com', ' Nice Post !!!', '2020-05-01 08:32:06', '1', 26, 0),
(7, 'Raden Adhiyaksa', '', 'You&#039;re welcome', '2020-05-01 08:32:57', '1', 26, 6);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kpu`
--

CREATE TABLE `tbl_kpu` (
  `kpu_id` int(11) NOT NULL,
  `kpu_jabatan` varchar(30) DEFAULT NULL,
  `kpu_nama` varchar(70) DEFAULT NULL,
  `kpu_jenkel` varchar(2) DEFAULT NULL,
  `kpu_tmp_lahir` varchar(80) DEFAULT NULL,
  `kpu_tgl_lahir` varchar(80) DEFAULT NULL,
  `kpu_photo` varchar(40) DEFAULT NULL,
  `kpu_tgl_input` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_kpu`
--

INSERT INTO `tbl_kpu` (`kpu_id`, `kpu_jabatan`, `kpu_nama`, `kpu_jenkel`, `kpu_tmp_lahir`, `kpu_tgl_lahir`, `kpu_photo`, `kpu_tgl_input`) VALUES
(1, 'Komisioner', 'John F Waimuri', 'L', 'Jakarta', '20 Mei 1990', NULL, '2020-04-30 02:06:24'),
(2, 'Plt. Ketua', 'Evrida Worembai, SH', 'P', 'Cimahi', '14 Mei 1989', 'b4627dd50f9c4ddda69e7615237e9a26.jpg', '2020-04-30 02:33:04'),
(3, 'Komisioner', 'Yusuf Ruamba', 'L', 'Bandung', '19 Oktober 1992', NULL, '2020-04-30 02:34:48');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_log_aktivitas`
--

CREATE TABLE `tbl_log_aktivitas` (
  `log_id` int(11) NOT NULL,
  `log_nama` text DEFAULT NULL,
  `log_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `log_ip` varchar(20) DEFAULT NULL,
  `log_pengguna_id` int(11) DEFAULT NULL,
  `log_icon` blob DEFAULT NULL,
  `log_jenis_icon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pangkat`
--

CREATE TABLE `tbl_pangkat` (
  `pangkat_id` int(11) NOT NULL,
  `pangkat_nama` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_pangkat`
--

INSERT INTO `tbl_pangkat` (`pangkat_id`, `pangkat_nama`) VALUES
(1, 'Pembina Utama / (IV/e)'),
(2, 'Pembina Utama Madya / (IV/d)'),
(3, 'Pembina Utama Muda / (IV/c)'),
(4, 'Pembina Tingkat I / (IV/b)'),
(5, 'Pembina / (IV/a)'),
(6, 'Penata Tingkat I / (III/d)'),
(7, 'Penata / (III/c)'),
(8, 'Penata Muda Tk. I / (III/b)'),
(9, 'Penata Muda / (III/a)'),
(10, 'Pengatur Tingkat I / (II/d)'),
(11, 'Pengatur / (II/c)'),
(12, 'Pengatur Muda Tk. I / (II/b)'),
(13, 'Pengatur Muda / (II/a)');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pengguna`
--

CREATE TABLE `tbl_pengguna` (
  `pengguna_id` int(11) NOT NULL,
  `pengguna_nama` varchar(50) DEFAULT NULL,
  `pengguna_moto` varchar(100) DEFAULT NULL,
  `pengguna_jenkel` varchar(2) DEFAULT NULL,
  `pengguna_username` varchar(30) DEFAULT NULL,
  `pengguna_password` varchar(35) DEFAULT NULL,
  `pengguna_tentang` text DEFAULT NULL,
  `pengguna_email` varchar(50) DEFAULT NULL,
  `pengguna_nohp` varchar(20) DEFAULT NULL,
  `pengguna_facebook` varchar(35) DEFAULT NULL,
  `pengguna_twitter` varchar(35) DEFAULT NULL,
  `pengguna_linkdin` varchar(35) DEFAULT NULL,
  `pengguna_google_plus` varchar(35) DEFAULT NULL,
  `pengguna_status` int(2) DEFAULT 1,
  `pengguna_level` varchar(3) DEFAULT NULL,
  `pengguna_register` timestamp NULL DEFAULT current_timestamp(),
  `pengguna_photo` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_pengguna`
--

INSERT INTO `tbl_pengguna` (`pengguna_id`, `pengguna_nama`, `pengguna_moto`, `pengguna_jenkel`, `pengguna_username`, `pengguna_password`, `pengguna_tentang`, `pengguna_email`, `pengguna_nohp`, `pengguna_facebook`, `pengguna_twitter`, `pengguna_linkdin`, `pengguna_google_plus`, `pengguna_status`, `pengguna_level`, `pengguna_register`, `pengguna_photo`) VALUES
(5, 'Raden Adhiyaksa Indiharto', NULL, 'L', 'radenadhiyaksa', '1e50e7be0a1c0f382083de2021b4203c', NULL, 'radenadhiyaksa89@gmail.com', '08121234567', NULL, NULL, NULL, NULL, 1, '1', '2020-05-05 03:00:19', 'dfde26ec253d3de6cfbaa5f9a762950e.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pengumuman`
--

CREATE TABLE `tbl_pengumuman` (
  `pengumuman_id` int(11) NOT NULL,
  `pengumuman_judul` varchar(150) DEFAULT NULL,
  `pengumuman_deskripsi` text DEFAULT NULL,
  `pengumuman_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `pengumuman_author` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_pengumuman`
--

INSERT INTO `tbl_pengumuman` (`pengumuman_id`, `pengumuman_judul`, `pengumuman_deskripsi`, `pengumuman_tanggal`, `pengumuman_author`) VALUES
(6, 'Pengumuman Work From Home', 'Diberitahukan kepada seluruh Pegawai KPU di lingkungan KPU Provinsi Papua untuk melakukan WFH atau Bekerja di Rumah masing-masing ', '2020-05-01 08:40:42', 'Raden Adhiyaksa Indiharto');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pengunjung`
--

CREATE TABLE `tbl_pengunjung` (
  `pengunjung_id` int(11) NOT NULL,
  `pengunjung_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `pengunjung_ip` varchar(40) DEFAULT NULL,
  `pengunjung_perangkat` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_pengunjung`
--

INSERT INTO `tbl_pengunjung` (`pengunjung_id`, `pengunjung_tanggal`, `pengunjung_ip`, `pengunjung_perangkat`) VALUES
(930, '2018-08-09 08:04:59', '::1', 'Chrome'),
(931, '2020-04-30 10:59:22', '::1', 'Chrome'),
(932, '2020-04-30 16:50:25', '::1', 'Chrome'),
(933, '2020-05-02 02:08:20', '::1', 'Chrome'),
(934, '2020-05-02 20:21:05', '::1', 'Chrome'),
(935, '2020-05-03 20:30:43', '::1', 'Chrome'),
(936, '2020-05-05 02:54:31', '::1', 'Chrome');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_sekretariat`
--

CREATE TABLE `tbl_sekretariat` (
  `sekretariat_id` int(11) NOT NULL,
  `sekretariat_nip` varchar(20) DEFAULT NULL,
  `sekretariat_nama` varchar(70) DEFAULT NULL,
  `sekretariat_jenkel` varchar(2) DEFAULT NULL,
  `sekretariat_jabatan` varchar(50) DEFAULT NULL,
  `sekretariat_pangkat_id` int(11) DEFAULT NULL,
  `sekretariat_photo` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_sekretariat`
--

INSERT INTO `tbl_sekretariat` (`sekretariat_id`, `sekretariat_nip`, `sekretariat_nama`, `sekretariat_jenkel`, `sekretariat_jabatan`, `sekretariat_pangkat_id`, `sekretariat_photo`) VALUES
(1, '196908301997121001', 'Freddy The, SH', 'L', 'Sekretaris', 4, 'fa589dc7a3832b158eae0ba7170cf458.jpg'),
(2, '197306281997121001', 'Yakob Semboari, SE. MA', 'L', 'Kepala Sub Bagian Program & Data', 6, '4f1ce89a89ce0a9b900271c1a70682b8.jpg'),
(3, '197506052000122007', 'Endah R Abidondifu, S.Sos', 'L', 'Kepala Sub Bagian  Keuangan, Umum, dan Logistik', 6, '7a1069f9db695a4351b3227d604a5890.jpg'),
(4, '198308302010121004', 'Jhon L Marpaung, SH', 'L', 'Kepala Sub Bagian Hukum', 7, 'a8e4b1ea02084e59c8b472f92c0f96be.jpg'),
(5, '198206242009121002', 'Johnias E Yarona, SH', 'L', 'Kepala Sub Bagian Teknis dan Hupmas ', 7, '12df8792216a0d31b6f8fcf5f56ca196.jpg'),
(6, '198905142019031006', 'Raden Adhiyaksa Indiharto, ST', 'L', 'Staf Sub Bagian Program dan Data', 9, '38e84c0770f3a74777bfc0fbc1b21b3a.jpg'),
(7, '199405152019032008', 'Vanni Suhasti, A.Md', 'P', 'Staf Sub Bagian Program dan Data', 11, '2261a34366409a10ebd01dc645e167c8.jpg'),
(8, '198211252007011001', 'Dominggus Wayoi', 'L', 'Staf Sub Bagian Keuangan, Umum, dan Logistik', 12, '6216e1bf0823c1ae937ea032bb354b50.jpg'),
(9, '198701122019032011', 'Avia Bernike Ayer, SE', 'P', 'Staf Sub Bagian Keuangan, Umum, dan Logistik', 9, 'b3d74a1db3798dc0d5d7347dafa27372.jpg'),
(10, '199506162019032010', 'Ria Ayu Valeria, A.Md', 'P', 'Staf Sub Bagian Keuangan, Umum, dan Logistik', 11, '26bc300a3ec97c5d823a0a86de903919.jpg'),
(11, '198601252019031009', 'H a r u n, SH', 'L', 'Staf Sub Bagian Hukum', 9, '6f40fcef0841a3a6f1450d8f7714eb43.jpg'),
(12, '198809172019031004', 'Nehemia Wonar, S.IP', 'L', 'Staf Sub Bagian Teknis dan Hupmas', 9, '4ddfe184d0f28bfc9c71a56c26a8f8a8.jpg'),
(13, '199607142019031005', 'Arief Rizki Pratama, A.Md', 'L', 'Staf Sub Bagian Teknis dan Hupmas', 11, 'e5e71871fba0bb6068eebd94f525505c.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_testimoni`
--

CREATE TABLE `tbl_testimoni` (
  `testimoni_id` int(11) NOT NULL,
  `testimoni_nama` varchar(30) DEFAULT NULL,
  `testimoni_isi` varchar(120) DEFAULT NULL,
  `testimoni_email` varchar(35) DEFAULT NULL,
  `testimoni_tanggal` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_tulisan`
--

CREATE TABLE `tbl_tulisan` (
  `tulisan_id` int(11) NOT NULL,
  `tulisan_judul` varchar(100) DEFAULT NULL,
  `tulisan_isi` text DEFAULT NULL,
  `tulisan_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `tulisan_kategori_id` int(11) DEFAULT NULL,
  `tulisan_kategori_nama` varchar(30) DEFAULT NULL,
  `tulisan_views` int(11) DEFAULT 0,
  `tulisan_gambar` varchar(40) DEFAULT NULL,
  `tulisan_pengguna_id` int(11) DEFAULT NULL,
  `tulisan_author` varchar(40) DEFAULT NULL,
  `tulisan_img_slider` int(2) NOT NULL DEFAULT 0,
  `tulisan_slug` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_tulisan`
--

INSERT INTO `tbl_tulisan` (`tulisan_id`, `tulisan_judul`, `tulisan_isi`, `tulisan_tanggal`, `tulisan_kategori_id`, `tulisan_kategori_nama`, `tulisan_views`, `tulisan_gambar`, `tulisan_pengguna_id`, `tulisan_author`, `tulisan_img_slider`, `tulisan_slug`) VALUES
(26, 'PILKADA 2020 Ditunda', '<p>Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing&nbsp;Ini testing</p>\r\n', '2020-04-30 11:57:35', 2, 'Kepemiluan', 31, 'f383ef4ae403022d5bd4f5249fc6b149.jpg', 1, 'Raden Adhiyaksa', 0, 'pilkada-2020-ditunda');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_agenda`
--
ALTER TABLE `tbl_agenda`
  ADD PRIMARY KEY (`agenda_id`);

--
-- Indexes for table `tbl_album`
--
ALTER TABLE `tbl_album`
  ADD PRIMARY KEY (`album_id`),
  ADD KEY `album_pengguna_id` (`album_pengguna_id`);

--
-- Indexes for table `tbl_files`
--
ALTER TABLE `tbl_files`
  ADD PRIMARY KEY (`file_id`);

--
-- Indexes for table `tbl_galeri`
--
ALTER TABLE `tbl_galeri`
  ADD PRIMARY KEY (`galeri_id`),
  ADD KEY `galeri_album_id` (`galeri_album_id`),
  ADD KEY `galeri_pengguna_id` (`galeri_pengguna_id`);

--
-- Indexes for table `tbl_inbox`
--
ALTER TABLE `tbl_inbox`
  ADD PRIMARY KEY (`inbox_id`);

--
-- Indexes for table `tbl_kategori`
--
ALTER TABLE `tbl_kategori`
  ADD PRIMARY KEY (`kategori_id`);

--
-- Indexes for table `tbl_komentar`
--
ALTER TABLE `tbl_komentar`
  ADD PRIMARY KEY (`komentar_id`),
  ADD KEY `komentar_tulisan_id` (`komentar_tulisan_id`);

--
-- Indexes for table `tbl_kpu`
--
ALTER TABLE `tbl_kpu`
  ADD PRIMARY KEY (`kpu_id`);

--
-- Indexes for table `tbl_log_aktivitas`
--
ALTER TABLE `tbl_log_aktivitas`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `log_pengguna_id` (`log_pengguna_id`);

--
-- Indexes for table `tbl_pangkat`
--
ALTER TABLE `tbl_pangkat`
  ADD PRIMARY KEY (`pangkat_id`);

--
-- Indexes for table `tbl_pengguna`
--
ALTER TABLE `tbl_pengguna`
  ADD PRIMARY KEY (`pengguna_id`);

--
-- Indexes for table `tbl_pengumuman`
--
ALTER TABLE `tbl_pengumuman`
  ADD PRIMARY KEY (`pengumuman_id`);

--
-- Indexes for table `tbl_pengunjung`
--
ALTER TABLE `tbl_pengunjung`
  ADD PRIMARY KEY (`pengunjung_id`);

--
-- Indexes for table `tbl_sekretariat`
--
ALTER TABLE `tbl_sekretariat`
  ADD PRIMARY KEY (`sekretariat_id`);

--
-- Indexes for table `tbl_testimoni`
--
ALTER TABLE `tbl_testimoni`
  ADD PRIMARY KEY (`testimoni_id`);

--
-- Indexes for table `tbl_tulisan`
--
ALTER TABLE `tbl_tulisan`
  ADD PRIMARY KEY (`tulisan_id`),
  ADD KEY `tulisan_kategori_id` (`tulisan_kategori_id`),
  ADD KEY `tulisan_pengguna_id` (`tulisan_pengguna_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_agenda`
--
ALTER TABLE `tbl_agenda`
  MODIFY `agenda_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_album`
--
ALTER TABLE `tbl_album`
  MODIFY `album_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_files`
--
ALTER TABLE `tbl_files`
  MODIFY `file_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tbl_galeri`
--
ALTER TABLE `tbl_galeri`
  MODIFY `galeri_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `tbl_inbox`
--
ALTER TABLE `tbl_inbox`
  MODIFY `inbox_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tbl_kategori`
--
ALTER TABLE `tbl_kategori`
  MODIFY `kategori_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tbl_komentar`
--
ALTER TABLE `tbl_komentar`
  MODIFY `komentar_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_kpu`
--
ALTER TABLE `tbl_kpu`
  MODIFY `kpu_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_log_aktivitas`
--
ALTER TABLE `tbl_log_aktivitas`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_pangkat`
--
ALTER TABLE `tbl_pangkat`
  MODIFY `pangkat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_pengguna`
--
ALTER TABLE `tbl_pengguna`
  MODIFY `pengguna_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_pengumuman`
--
ALTER TABLE `tbl_pengumuman`
  MODIFY `pengumuman_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tbl_pengunjung`
--
ALTER TABLE `tbl_pengunjung`
  MODIFY `pengunjung_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=937;

--
-- AUTO_INCREMENT for table `tbl_sekretariat`
--
ALTER TABLE `tbl_sekretariat`
  MODIFY `sekretariat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_testimoni`
--
ALTER TABLE `tbl_testimoni`
  MODIFY `testimoni_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_tulisan`
--
ALTER TABLE `tbl_tulisan`
  MODIFY `tulisan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

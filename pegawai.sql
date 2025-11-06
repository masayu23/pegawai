-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 06, 2025 at 05:39 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pegawai`
--

-- --------------------------------------------------------

--
-- Table structure for table `jabatan`
--

CREATE TABLE `jabatan` (
  `jabatan_id` int(11) NOT NULL,
  `nama_jabatan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jabatan`
--

INSERT INTO `jabatan` (`jabatan_id`, `nama_jabatan`) VALUES
(1, 'Direktur Utama'),
(2, 'Supervisor'),
(4, 'Ob'),
(7, 'HRD'),
(8, 'Manajer');

-- --------------------------------------------------------

--
-- Table structure for table `pegawai`
--

CREATE TABLE `pegawai` (
  `pegawai_id` int(11) NOT NULL,
  `nama_pegawai` varchar(50) NOT NULL,
  `jenis_kelamin` char(1) NOT NULL CHECK (`jenis_kelamin` in ('L','P')),
  `tgl_lahir` date NOT NULL,
  `jabatan_id` int(11) NOT NULL,
  `foto` varchar(100) DEFAULT NULL,
  `keterangan` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pegawai`
--

INSERT INTO `pegawai` (`pegawai_id`, `nama_pegawai`, `jenis_kelamin`, `tgl_lahir`, `jabatan_id`, `foto`, `keterangan`) VALUES
(18, 'dora', 'P', '1201-11-11', 4, '«maxa0109» — фотографии, изображения, ресурсы.jpeg', 'kontrak 8 tahun'),
(19, 'oren', 'P', '2001-12-30', 7, '04ac4b96663b690f4394b125eab31159.jpg', 'kontrak 3 tahun'),
(20, 'yusup', 'L', '2001-06-04', 2, '1056283c33b4dbfafa4e7fffb5c8e950.jpg', 'kontrak 5 tahun'),
(21, 'doraemon', 'P', '2003-11-11', 2, 'd4e7802bbea665a933e4c8bde436bf6b.jpg', 'kontrak 4 tahun'),
(25, 'jj', 'P', '2008-12-28', 8, 'undraw_posting_photo.jpg', 'kontrak 1 tahun'),
(26, 'Wonyoung', 'P', '2025-10-28', 2, '23f562595ba4be0fd545ca9bf32181a2.jpg', 'kontrak 2 tahun'),
(27, 'oo', 'L', '2025-10-26', 4, '__-removebg-preview.png', 'kontrak 1 tahun'),
(28, 'zhang linghe', 'L', '2024-12-29', 2, '291dbc833d49149b78a4fe2ea19ea458.jpg', 'kontrak 1 tahun'),
(29, 'zhou yiran', 'L', '2025-10-27', 2, 'd8f22974fedd9551890da0e71ff63800.jpg', 'kontrak 2 tahun'),
(30, 'yuan', 'L', '2003-01-28', 2, 'd0f0b4203c1c85828cdd8999a5c41974.jpg', 'kontrak 5 bulan'),
(31, 'Zhao Lusi', 'P', '2015-12-28', 1, '_ 赵露思 - Zhaolusi - Rosy - Triệu Lộ Tư _.jpeg', 'kontrak 6 bulan');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `nama`) VALUES
(2, 'admin', 'f865b53623b121fd34ee5426c792e5c33af8c227', 'Administrator');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jabatan`
--
ALTER TABLE `jabatan`
  ADD PRIMARY KEY (`jabatan_id`);

--
-- Indexes for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`pegawai_id`),
  ADD KEY `id_jabatan` (`jabatan_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jabatan`
--
ALTER TABLE `jabatan`
  MODIFY `jabatan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `pegawai_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD CONSTRAINT `pegawai_ibfk_1` FOREIGN KEY (`jabatan_id`) REFERENCES `jabatan` (`jabatan_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

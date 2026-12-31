-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 13, 2026 at 06:02 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `webdailyjournal`
--

-- --------------------------------------------------------

--
-- Table structure for table `article`
--

CREATE TABLE `article` (
  `id` int NOT NULL,
  `judul` text CHARACTER SET latin1 COLLATE latin1_swedish_ci,
  `isi` text CHARACTER SET latin1 COLLATE latin1_swedish_ci,
  `gambar` text CHARACTER SET latin1 COLLATE latin1_swedish_ci,
  `tanggal` datetime DEFAULT NULL,
  `username` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `article`
--

INSERT INTO `article` (`id`, `judul`, `isi`, `gambar`, `tanggal`, `username`) VALUES
(1, 'Web Development', 'Eksplorasi full-stack web menggunakan Laravel 13 dan Tailwind CSS. Fokus pada arsitektur MVC yang rapi dan optimasi query MySQL.', 'coding.jpg', '2026-12-13 23:00:00', 'admin'),
(2, 'Eksplorasi Quantitative Trading', 'Memadukan analisis pasar saham dan crypto dengan coding. Bereksperimen merancang algoritma dan simulasi backtesting menggunakan skrip Python.', 'market.jpg', '2026-12-13 23:05:00', 'admin'),
(3, 'Server Setup & Virtualization', 'Mengelola infrastruktur IT Menggunakan Oracle VM VirtualBox untuk eksplorasi environment Linux (Ubuntu & CentOS 10) persiapan deployment.', 'datacenter.jpg', '2026-12-13 23:10:00', 'admin'),
(4, 'My Hobby Running', 'Menyeimbangkan rutinitas coding yang statis dengan olahraga lari. Menjaga kebugaran fisik adalah metrik penting agar tubuh tidak cepat lelah dan tetap fokus saat mengerjakan proyek jangka panjang.', 'hobbylari.jpg', '2026-12-13 23:15:00', 'admin'),
(5, 'Rutinitas Ngopi', 'Mengambil jeda dari layar monitor. Seringkali, ide segar dan solusi untuk memecahkan bug pada kode justru tidak ditemukan saat menatap laptop, melainkan saat bersantai dengan secangkir kopi.', 'starbucks.jpg', '2026-12-13 23:20:00', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` text NOT NULL,
  `foto` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `foto`) VALUES
(1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `article`
--
ALTER TABLE `article`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 13, 2026 at 06:59 AM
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
-- Database: `perpustakaan`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id_admin` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `nama_admin` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id_admin`, `username`, `password`, `nama_admin`) VALUES
(1, 'Admin', 'admin12', 'Adminstrator Perpustakaan');

-- --------------------------------------------------------

--
-- Table structure for table `anggota`
--

CREATE TABLE `anggota` (
  `id_anggota` int(11) NOT NULL,
  `nis` varchar(20) NOT NULL,
  `nama_anggota` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `kelas` varchar(35) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `anggota`
--

INSERT INTO `anggota` (`id_anggota`, `nis`, `nama_anggota`, `username`, `password`, `kelas`) VALUES
(1, '1234', 'lani cali', 'lani15', 'lani12', 'XII IPA 1'),
(7, '1233', 'Eko', 'eko', 'eko12', 'XII IPA 4'),
(8, '1222', 'lia', 'lia', 'lia12', 'XII IPA 4'),
(9, '1333', 'Nana', 'nana', 'nana12', 'XII IPA 1'),
(10, '1444', 'lina', 'lina', 'lina12', 'Xll pplg 1'),
(12, '1555', 'rani', 'rani', 'rani12', 'Xll pplg 2'),
(13, '1446', 'Alin', 'alin', 'alin12', 'XII IPA 1'),
(15, '1455', 'alan', 'alan', 'alan12', 'Xll pplg 3');

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id_buku` int(11) NOT NULL,
  `judul_buku` varchar(100) NOT NULL,
  `pengarang` varchar(100) NOT NULL,
  `penerbit` varchar(100) NOT NULL,
  `tahun_terbit` year(4) NOT NULL,
  `status` enum('tersedia','tidak') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id_buku`, `judul_buku`, `pengarang`, `penerbit`, `tahun_terbit`, `status`) VALUES
(2, 'cahaya', 'lala', 'CV.Jaya', '2025', 'tidak'),
(4, 'Melati', 'Dean', 'CV.Jaya', '2025', 'tidak'),
(9, 'masa depan', 'nisa', 'CV.Laura', '2025', 'tidak'),
(10, 'Matahari', 'meganna', 'CV.Jaya', '2021', 'tidak'),
(13, 'Angsa emas', 'edo', 'CV.Jaya', '2026', 'tersedia'),
(14, 'Angsa kecil', 'Dede', 'CV.Jaya', '2026', 'tidak');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int(11) NOT NULL,
  `id_anggota` int(11) NOT NULL,
  `id_buku` int(11) NOT NULL,
  `tgl_pinjam` datetime NOT NULL,
  `tgl_kembali` datetime NOT NULL,
  `status_transaksi` enum('Peminjaman','Pengembalian') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `id_anggota`, `id_buku`, `tgl_pinjam`, `tgl_kembali`, `status_transaksi`) VALUES
(1, 1, 2, '2026-04-10 17:22:00', '0000-00-00 00:00:00', ''),
(2, 1, 4, '2026-04-10 14:25:00', '0000-00-00 00:00:00', ''),
(3, 1, 5, '2026-04-10 14:29:00', '0000-00-00 00:00:00', ''),
(5, 4, 6, '2026-04-13 07:34:00', '0000-00-00 00:00:00', ''),
(6, 1, 7, '2026-04-13 07:34:00', '0000-00-00 00:00:00', ''),
(7, 5, 8, '2026-04-13 07:33:00', '0000-00-00 00:00:00', 'Peminjaman'),
(9, 7, 11, '2026-04-13 07:57:28', '2026-04-13 08:06:04', 'Pengembalian'),
(10, 7, 11, '2026-04-13 08:06:15', '2026-04-13 08:06:22', 'Pengembalian'),
(11, 9, 11, '2026-04-13 10:23:00', '0000-00-00 00:00:00', 'Peminjaman'),
(13, 11, 12, '2026-04-13 09:36:00', '2026-04-13 08:39:07', 'Pengembalian'),
(14, 11, 10, '2026-04-13 08:38:12', '0000-00-00 00:00:00', 'Peminjaman'),
(15, 1, 9, '2026-04-13 10:21:00', '0000-00-00 00:00:00', 'Peminjaman'),
(17, 7, 14, '2026-04-13 10:24:49', '2026-04-13 10:24:53', 'Pengembalian'),
(18, 7, 14, '2026-04-13 11:26:21', '0000-00-00 00:00:00', 'Peminjaman');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indexes for table `anggota`
--
ALTER TABLE `anggota`
  ADD PRIMARY KEY (`id_anggota`);

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id_buku`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `anggota`
--
ALTER TABLE `anggota`
  MODIFY `id_anggota` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id_buku` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

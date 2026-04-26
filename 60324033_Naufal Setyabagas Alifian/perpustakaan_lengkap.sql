-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Apr 26, 2026 at 04:35 AM
-- Server version: 8.4.3
-- PHP Version: 8.4.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `perpustakaan_lengkap`
--

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id_buku` int NOT NULL,
  `kode_buku` varchar(20) DEFAULT NULL,
  `judul` varchar(200) DEFAULT NULL,
  `id_kategori` int DEFAULT NULL,
  `id_penerbit` int DEFAULT NULL,
  `pengarang` varchar(100) DEFAULT NULL,
  `tahun_terbit` int DEFAULT NULL,
  `harga` decimal(10,2) DEFAULT NULL,
  `stok` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) DEFAULT '0',
  `id_rak` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id_buku`, `kode_buku`, `judul`, `id_kategori`, `id_penerbit`, `pengarang`, `tahun_terbit`, `harga`, `stok`, `created_at`, `is_deleted`, `id_rak`) VALUES
(1, 'BK-001', 'PHP Dasar', 1, 1, 'Budi Raharjo', 2023, 75000.00, 10, '2026-04-26 04:25:16', 1, 1),
(2, 'BK-002', 'MySQL Advanced', 2, 4, 'Andi Nugroho', 2022, 95000.00, 5, '2026-04-26 04:25:16', 0, 1),
(3, 'BK-003', 'Laravel Expert', 1, 1, 'Siti Aminah', 2024, 125000.00, 8, '2026-04-26 04:25:16', 0, 1),
(4, 'BK-004', 'Web UI Design', 3, 3, 'Dedi Santoso', 2023, 85000.00, 15, '2026-04-26 04:25:16', 0, 1),
(5, 'BK-005', 'Network Security', 4, 2, 'Rina Wijaya', 2023, 110000.00, 3, '2026-04-26 04:25:16', 0, 1),
(6, 'BK-006', 'REST API PHP', 1, 1, 'Budi Raharjo', 2024, 90000.00, 12, '2026-04-26 04:25:16', 0, 2),
(7, 'BK-007', 'PostgreSQL Guide', 2, 4, 'Ahmad Yani', 2024, 115000.00, 7, '2026-04-26 04:25:16', 0, 2),
(8, 'BK-008', 'JavaScript Modern', 1, 1, 'Siti Aminah', 2023, 80000.00, 5, '2026-04-26 04:25:16', 0, 2),
(9, 'BK-009', 'React Native', 5, 5, 'Ahmad Yani', 2024, 135000.00, 10, '2026-04-26 04:25:16', 0, 2),
(10, 'BK-010', 'Flutter Dev', 5, 5, 'Rina Wijaya', 2023, 120000.00, 6, '2026-04-26 04:25:16', 0, 2),
(11, 'BK-011', 'HTML CSS', 3, 3, 'Dedi Santoso', 2022, 70000.00, 9, '2026-04-26 04:25:16', 0, 3),
(12, 'BK-012', 'Cisco Networking', 4, 2, 'Ahmad Yani', 2023, 140000.00, 4, '2026-04-26 04:25:16', 0, 3),
(13, 'BK-013', 'Data Science Python', 1, 1, 'Siti Aminah', 2024, 150000.00, 5, '2026-04-26 04:25:16', 0, 3),
(14, 'BK-014', 'MongoDB Basics', 2, 4, 'Andi Nugroho', 2023, 95000.00, 8, '2026-04-26 04:25:16', 0, 3),
(15, 'BK-015', 'UI UX Advanced', 3, 3, 'Dedi Santoso', 2024, 130000.00, 6, '2026-04-26 04:25:16', 0, 3);

-- --------------------------------------------------------

--
-- Table structure for table `kategori_buku`
--

CREATE TABLE `kategori_buku` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(50) NOT NULL,
  `deskripsi` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori_buku`
--

INSERT INTO `kategori_buku` (`id_kategori`, `nama_kategori`, `deskripsi`, `created_at`) VALUES
(1, 'Programming', NULL, '2026-04-26 04:24:54'),
(2, 'Database', NULL, '2026-04-26 04:24:54'),
(3, 'Web Design', NULL, '2026-04-26 04:24:54'),
(4, 'Networking', NULL, '2026-04-26 04:24:54'),
(5, 'Mobile Development', NULL, '2026-04-26 04:24:54');

-- --------------------------------------------------------

--
-- Table structure for table `penerbit`
--

CREATE TABLE `penerbit` (
  `id_penerbit` int NOT NULL,
  `nama_penerbit` varchar(100) NOT NULL,
  `alamat` text,
  `telepon` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `penerbit`
--

INSERT INTO `penerbit` (`id_penerbit`, `nama_penerbit`, `alamat`, `telepon`, `email`, `created_at`) VALUES
(1, 'Informatika', 'Bandung', NULL, NULL, '2026-04-26 04:25:04'),
(2, 'Erlangga', 'Jakarta', NULL, NULL, '2026-04-26 04:25:04'),
(3, 'Andi', 'Yogyakarta', NULL, NULL, '2026-04-26 04:25:04'),
(4, 'Graha Ilmu', 'Yogyakarta', NULL, NULL, '2026-04-26 04:25:04'),
(5, 'Gramedia', 'Jakarta', NULL, NULL, '2026-04-26 04:25:04');

-- --------------------------------------------------------

--
-- Table structure for table `rak`
--

CREATE TABLE `rak` (
  `id_rak` int NOT NULL,
  `nama_rak` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `rak`
--

INSERT INTO `rak` (`id_rak`, `nama_rak`) VALUES
(1, 'Rak A'),
(2, 'Rak B'),
(3, 'Rak C');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id_buku`),
  ADD UNIQUE KEY `kode_buku` (`kode_buku`),
  ADD KEY `id_kategori` (`id_kategori`),
  ADD KEY `id_penerbit` (`id_penerbit`),
  ADD KEY `id_rak` (`id_rak`);

--
-- Indexes for table `kategori_buku`
--
ALTER TABLE `kategori_buku`
  ADD PRIMARY KEY (`id_kategori`),
  ADD UNIQUE KEY `nama_kategori` (`nama_kategori`);

--
-- Indexes for table `penerbit`
--
ALTER TABLE `penerbit`
  ADD PRIMARY KEY (`id_penerbit`);

--
-- Indexes for table `rak`
--
ALTER TABLE `rak`
  ADD PRIMARY KEY (`id_rak`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id_buku` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `kategori_buku`
--
ALTER TABLE `kategori_buku`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `penerbit`
--
ALTER TABLE `penerbit`
  MODIFY `id_penerbit` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `rak`
--
ALTER TABLE `rak`
  MODIFY `id_rak` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `buku`
--
ALTER TABLE `buku`
  ADD CONSTRAINT `buku_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_buku` (`id_kategori`),
  ADD CONSTRAINT `buku_ibfk_2` FOREIGN KEY (`id_penerbit`) REFERENCES `penerbit` (`id_penerbit`),
  ADD CONSTRAINT `buku_ibfk_3` FOREIGN KEY (`id_rak`) REFERENCES `rak` (`id_rak`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

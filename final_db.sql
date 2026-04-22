-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Apr 08, 2026 at 03:46 AM
-- Server version: 8.4.7
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `final_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(225) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`) VALUES
(1, 'Shirt', '2026-03-14 08:23:53'),
(2, 'Electronic', '2026-03-14 08:24:02'),
(3, 'Pen\r\n', '2026-03-14 08:24:22');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(225) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` int DEFAULT NULL,
  `image` varchar(225) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `category_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_products_category` (`category_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `title`, `price`, `image`, `created_at`, `category_id`) VALUES
(6, 'Jeans', 25000, '', '2026-03-01 08:24:12', NULL),
(7, 'Hair Dryer', 35000, '', '2026-03-14 08:53:57', 2);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(225) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'KOHTET', '$2y$10$jBhexHw5lM7ByMIPxmYrMOftfFU2nkCLkGsm7jHdlbUfL45ILrQva', '2026-03-08 08:13:35'),
(2, 'HtetAungLwin_CIY', '$2y$10$YyUWt.p62PJzYWoW1vt9PODK4kUbuq0UIf2zBRy/5blYa6RAI..mm', '2026-03-08 08:14:54'),
(3, 'aung aung', '$2y$10$eFhyyLdmTrMV5NrvCjf/GOibB44r4wCksJf9D2dE5YXF2zfuC4Goa', '2026-03-08 08:15:39'),
(4, 'can you log in??', '$2y$10$38AQmamDVZ.Dpi3KhVPb.OAejzXQmC1ftWdKaO58YTPx1dxGJdab.', '2026-03-08 08:43:04'),
(5, 'hi', '$2y$10$tYCN/MP0335wAUv.I/1KAO8P8zVU62OpMxmHlY05gdry1QGbAGu22', '2026-03-10 03:42:27'),
(6, 'admin', '$2y$10$GJJ45RQLYo0PcviAy.4vcOaDyL6E8V1d3wbpB.HlyKas7bTB.83IS', '2026-03-10 04:23:19'),
(7, 'i', '$2y$10$w2FPfgjSoO.YEpsHkPrKPu59JbFyOFtaEgWjUyHpqttbSo9faeDsG', '2026-03-10 04:23:48'),
(8, 'jojo', '$2y$10$HuFd/kV/9hEtZ8uiABKwveS2j1PjKKc6J78fLePhtl9XIMeb6mpOW', '2026-04-08 03:15:13');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

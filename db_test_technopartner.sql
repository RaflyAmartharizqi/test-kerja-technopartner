-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 18 Sep 2025 pada 15.01
-- Versi server: 10.4.27-MariaDB
-- Versi PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_test_technopartner`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(6, '2014_10_12_000000_create_users_table', 1),
(7, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(8, '2019_08_19_000000_create_failed_jobs_table', 1),
(9, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(10, '2025_09_18_091715_create_table_transaction', 1),
(12, '2025_09_18_102327_edit_table_transaction', 2),
(15, '2025_09_18_102521_edit_table_transaction', 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `description` enum('Pembelian','Penjualan') NOT NULL,
  `date` date NOT NULL,
  `qty` int(11) NOT NULL,
  `cost` decimal(15,4) DEFAULT NULL,
  `price` decimal(15,4) DEFAULT NULL,
  `total_cost` decimal(18,4) DEFAULT NULL,
  `qty_balance` decimal(18,4) DEFAULT NULL,
  `value_balance` decimal(18,4) DEFAULT NULL,
  `hpp` decimal(15,6) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `transactions`
--

INSERT INTO `transactions` (`id`, `description`, `date`, `qty`, `cost`, `price`, `total_cost`, `qty_balance`, `value_balance`, `hpp`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Pembelian', '2021-01-01', 40, 100.0000, 100.0000, 4000.0000, 40.0000, 4000.0000, 100.000000, NULL, '2020-12-31 17:00:00', '2025-09-18 06:00:28'),
(2, 'Pembelian', '2021-01-06', 45, 125.0000, 125.0000, 5625.0000, 102.0000, 12216.6667, 119.771242, '2025-09-18 06:00:28', '2021-01-01 17:00:00', '2025-09-18 06:00:28'),
(3, 'Penjualan', '2021-01-02', -10, 100.0000, 200.0000, -1000.0000, 30.0000, 3000.0000, 100.000000, NULL, '2021-01-01 17:00:00', '2025-09-18 06:00:28'),
(4, 'Pembelian', '2021-01-03', 20, 120.0000, 120.0000, 2400.0000, 50.0000, 5400.0000, 108.000000, NULL, '2021-01-02 17:00:00', '2025-09-18 06:00:28'),
(5, 'Pembelian', '2021-01-03', 10, 110.0000, 110.0000, 1100.0000, 60.0000, 6500.0000, 108.333333, NULL, '2021-01-03 17:00:00', '2025-09-18 06:00:28'),
(6, 'Penjualan', '2021-01-04', -5, 108.3333, 200.0000, -541.6667, 55.0000, 5958.3333, 108.333333, NULL, '2021-01-03 17:00:00', '2025-09-18 06:00:28'),
(7, 'Penjualan', '2021-01-05', -8, 108.3333, 200.0000, -866.6667, 47.0000, 5091.6667, 108.333333, NULL, '2021-01-04 17:00:00', '2025-09-18 06:00:28'),
(8, 'Pembelian', '2021-01-06', 15, 115.0000, 115.0000, 1725.0000, 72.0000, 8316.6667, 115.509259, NULL, '2021-01-05 17:00:00', '2025-09-18 06:00:28'),
(9, 'Penjualan', '2021-01-07', -20, 115.5093, 200.0000, -2310.1852, 62.0000, 7161.5741, 115.509259, NULL, '2021-01-06 17:00:00', '2025-09-18 06:00:28'),
(10, 'Penjualan', '2021-01-07', -15, 115.5093, 200.0000, -1732.6389, 47.0000, 5428.9352, 115.509259, NULL, '2021-01-06 17:00:00', '2025-09-18 06:00:28'),
(11, 'Pembelian', '2021-01-08', 10, 110.0000, 110.0000, 1100.0000, 57.0000, 6528.9352, 114.542723, NULL, '2021-01-07 17:00:00', '2025-09-18 06:00:28'),
(12, 'Penjualan', '2021-01-09', -5, 114.5427, 210.0000, -572.7136, 52.0000, 5956.2216, 114.542723, NULL, '2021-01-08 17:00:00', '2025-09-18 06:00:28'),
(13, 'Penjualan', '2021-01-10', -6, 114.5427, 210.0000, -687.2563, 46.0000, 5268.9652, 114.542723, NULL, '2021-01-09 17:00:00', '2025-09-18 06:00:28'),
(14, 'Pembelian', '2021-01-11', 4, 125.0000, 125.0000, 500.0000, 50.0000, 5768.9652, 115.379305, NULL, '2021-01-10 17:00:00', '2025-09-18 06:00:28'),
(15, 'Penjualan', '2021-01-12', -5, 115.3793, 210.0000, -576.8965, 45.0000, 5192.0687, 115.379305, NULL, '2021-01-11 17:00:00', '2025-09-18 06:00:28'),
(16, 'Pembelian', '2021-01-12', 10, 150.0000, 150.0000, 1500.0000, 55.0000, 6692.0687, 121.673977, NULL, '2025-09-18 03:37:26', '2025-09-18 06:00:28'),
(17, 'Pembelian', '2021-01-05', 10, 150.0000, 150.0000, 1500.0000, 57.0000, 6591.6667, 115.643275, NULL, '2025-09-18 03:37:45', '2025-09-18 06:00:28'),
(18, 'Penjualan', '2021-01-06', 10, 115.5093, 150.0000, 1155.0926, 82.0000, 9471.7593, 115.509259, NULL, '2025-09-18 03:38:46', '2025-09-18 06:00:28');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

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
-- Indeks untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

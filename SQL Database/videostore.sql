-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 17, 2024 at 05:03 PM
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
-- Database: `videostore`
--

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `banner` varchar(255) NOT NULL,
  `tahun_terbit` year(4) NOT NULL,
  `durasi_film` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `name`, `price`, `quantity`, `description`, `image`, `banner`, `tahun_terbit`, `durasi_film`) VALUES
(1, 'Classic Movie 1', 19.99, 10, 'A thrilling classic movie.', 'https://example.com/image1.jpg', 'https://example.com/banner1.jpg', '1990', 120),
(2, 'Classic Movie 2', 14.99, 5, 'An emotional drama.', 'https://example.com/image2.jpg', 'https://example.com/banner2.jpg', '1995', 110),
(3, 'Classic Movie 3', 9.99, 7, 'A comedy masterpiece.', 'https://example.com/image3.jpg', 'https://example.com/banner3.jpg', '2000', 95),
(4, 'Classic Movie 4', 24.99, 3, 'An action-packed adventure.', 'https://example.com/image4.jpg', 'https://example.com/banner4.jpg', '1985', 130),
(5, 'Classic Movie 5', 11.99, 15, 'A romantic tale.', 'https://example.com/image5.jpg', 'https://example.com/banner5.jpg', '1998', 105),
(6, 'Classic Movie 6', 29.99, 2, 'A historical epic.', 'https://example.com/image6.jpg', 'https://example.com/banner6.jpg', '1975', 150),
(7, 'Classic Movie 7', 7.99, 20, 'A light-hearted musical.', 'https://example.com/image7.jpg', 'https://example.com/banner7.jpg', '2010', 90);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`) VALUES
(1, 'user1', 'password1'),
(2, 'user2', 'password2'),
(3, 'user3', 'password3'),
(4, 'user4', 'password4'),
(5, 'user5', 'password5'),
(6, 'user6', 'password6'),
(7, 'user7', 'password7');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `token` varchar(512) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `created_at`, `token`) VALUES
(1, 'johndoe', 'johndoe@example.com', 'securepassword123', 'admin', '2024-12-15 04:46:52', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MSwidXNlcm5hbWUiOiJqb2huZG9lIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzM0MzcwMjYzfQ.nbgWXmZIx3zMFdOM9ob5XpS_ITEHgo_7nY_SpoA-B3g'),
(2, 'johoe', 'johne@example.com', 'securepassw123', 'user', '2024-12-15 05:12:36', NULL),
(15, 'bayu', 'bayu@gmail.com', 'Bayu12', 'user', '2024-12-15 15:21:19', NULL),
(16, 'fori', 'fori@gmail.com', 'Fori12', 'user', '2024-12-15 15:26:38', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTYsInVzZXJuYW1lIjoiZm9yaSIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzM0NDE4MTgwfQ.EQLhAs1QLCyWEARtnGxoC022ngPiBsAk9pA21n_lI10'),
(17, 'asu', 'Asu12@gmail.com', 'Asu12', 'admin', '2024-12-15 15:39:30', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTcsInVzZXJuYW1lIjoiYXN1Iiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzM0NDE4MTM0fQ.zkFQT_jmXxTMycQ212WsumsctFtpzB7jaKzSUw59FT4'),
(18, 'Brandon', 'Brandon@gmail.com', 'Brandon12', 'admin', '2024-12-16 08:08:45', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTgsInVzZXJuYW1lIjoiQnJhbmRvbiIsInJvbGUiOiJhZG1pbiIsImlhdCI6MTczNDMzNjcyM30.17kGl8ZxhuB8uJWjbyZD9QzYKqfr_vnJBjfzhn7FLWw'),
(19, 'p', 'p@gmail.com', 'pedook12', 'user', '2024-12-16 16:37:37', NULL),
(20, 'asek', 'asek@gmail.com', 'Asek13', 'user', '2024-12-16 17:02:47', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjAsInVzZXJuYW1lIjoiYXNlayIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzM0MzY5OTgzfQ.XWA-XzXa5zBxo0BXWujAhzDMUH0uF7KXAFSu6j4byN4');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

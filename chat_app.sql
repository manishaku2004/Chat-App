-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 02, 2026 at 05:30 AM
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
-- Database: `chat_app`
--

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `message` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `sender_id`, `receiver_id`, `message`) VALUES
(1, 6, 2, ''),
(2, 6, 2, ''),
(3, 6, 2, ''),
(4, 6, 2, ''),
(5, 6, 2, ''),
(6, 6, 2, ''),
(7, 6, 2, ''),
(8, 6, 2, 'dfgfhjh'),
(9, 6, 2, 'dfgfhjh'),
(10, 6, 2, 'gfhj'),
(11, 6, 2, 'sdfghh'),
(12, 6, 2, 'sdggfh,j'),
(13, 6, 2, 'dasfghj'),
(14, 6, 2, 'hi'),
(15, 6, 2, 'hello'),
(16, 6, 2, 'ra1'),
(17, 6, 2, 'g1'),
(18, 7, 2, 'hi'),
(19, 7, 2, 'G1'),
(20, 9, 2, 'fghjk'),
(21, 17, 2, 'gchvj'),
(22, 17, 2, 'zcxvcvbnb'),
(23, 6, 2, 'qewretrt'),
(24, 17, 2, 'hi '),
(25, 17, 2, 'me pppp'),
(26, 6, 2, 'ok '),
(27, 6, 2, 'me mani'),
(28, 6, 2, 'dfgfhjh'),
(29, 6, 17, 'hi pppp'),
(30, 6, 17, 'me mani'),
(31, 6, 17, 'hello'),
(32, 6, 17, 'rrrr'),
(33, 17, 14, 'hi'),
(34, 17, 14, 'me pppp'),
(35, 6, 16, 'fghjk'),
(36, 6, 16, 'cvbn'),
(37, 6, 16, 'nm'),
(38, 6, 16, 'cgvhj'),
(39, 6, 7, 'dfgfhjjk'),
(40, 18, 7, 'dfcgvhbjn'),
(41, 19, 6, 'hi'),
(42, 19, 6, 'me manisha'),
(43, 6, 19, 'hello'),
(44, 6, 19, 'me mani');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(100) NOT NULL,
  `username` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`) VALUES
(1, '0', '0'),
(2, '0', '0'),
(3, '0', '0'),
(4, '0', '0'),
(5, '0', '0'),
(6, 'mani', '$2y$10$UfD0QIZdLUQn2TC8Hf0dU.iCcwOKXcM1HIqXu5Ty5H4EvLEULKJ1S'),
(7, 'shanti', '$2y$10$EKv3PqX0hPBk5mfPm0cdu.KLXwXqtQMdxh/ef54qrXfNy40AV9Ky.'),
(8, 'mani', '$2y$10$uUyfZXm79eaecqpxz.Y4Qek7KEAS3DQ5S4iySqYfx2KmgWUqv6FAy'),
(9, 'mky', '$2y$10$ZDje/xfWNIE6IY2md/VEwePCwJA9kean3T0ZW./D04ZxpBmIHFGsC'),
(10, 'mky', '$2y$10$La9lTatGlc4oqH.RlWuzSujjApPC/WLNnfcpRlb/y3n7W4n/SsRMi'),
(11, 'punam', '$2y$10$xeviQ.jLc9AXm/4wUgh0feVQgcbnsDJccjX00yOOGh064BXz8C2rO'),
(12, 'lkjh', '$2y$10$.bC4AMCTQ4A0IM9Vt2Sp8.7LuTEQn9Y9ZEKNu/adSBhXtZn4nnPAO'),
(13, 'yy', '$2y$10$z9M1GO3BVv0ZqFmDHHREuuCXAhMf93WN7bbhmbN67NZUDYW70aOOG'),
(14, 'ooo', '$2y$10$oq.9L8gxaSCF73936hPbRedlykZXGEvX5PyQfBBa0Aa20KsD6Fj66'),
(15, 'uuuu', '$2y$10$1NTB64OA8bGi079aZVgPhOX1WI0eI5i48htBfJN.aySjB5nJyko9e'),
(16, 'ooo', '$2y$10$ad5Ag1M8S5zT05bgyvxBbuLvDhczbJ9fuSMe7gOci3slzHugJ4rs2'),
(17, 'pppp', '$2y$10$GYRVQqACDXRT70dfaqPDYO4IhFXfvvfXGZe2A8NZlzfRd32OnT5uy'),
(18, 'mky', '$2y$10$dZuSmEoRWH.SLFX0a2HeqOLRCuA5f5kLgb/uHasdOI9ddSeEocp1W'),
(19, 'manisha', '$2y$10$Uki0R/scP8OmjKCUpSFxguxQaJCTnsUsy14ObqpDd0FY8iclGbVNy');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 30, 2024 at 03:20 PM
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
-- Database: `atm_web`
--

-- --------------------------------------------------------

--
-- Table structure for table `transaction`
--

CREATE TABLE `transaction` (
  `transaction_id` int(11) NOT NULL,
  `type` varchar(11) NOT NULL,
  `value` int(11) NOT NULL,
  `receiver_id` int(11) DEFAULT NULL,
  `sender_id` int(11) NOT NULL,
  `message` varchar(100) DEFAULT NULL,
  `create_date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaction`
--

INSERT INTO `transaction` (`transaction_id`, `type`, `value`, `receiver_id`, `sender_id`, `message`, `create_date`) VALUES
(1, 'transfer', 500000, 2, 1, 'Thanh toán dịch vụ', '2024-03-30 09:53:34'),
(2, 'transfer', 50000, 1, 2, 'Hoàn tiền', '2024-03-30 10:33:49'),
(3, 'transfer', 200000, 3, 1, 'Chuyển tiền sinh nhật', '2024-03-31 14:20:15'),
(4, 'withdraw', 1000000, NULL, 1, NULL, '2024-04-01 08:15:30'),
(5, 'transfer', 150000, 4, 2, 'Thanh toán hóa đơn', '2024-04-01 11:45:22'),
(6, 'withdraw', 500000, NULL, 2, NULL, '2024-04-02 09:30:45'),
(7, 'transfer', 300000, 1, 3, 'Trả nợ', '2024-04-02 15:22:18'),
(8, 'transfer', 75000, 5, 1, 'Tiền ăn trưa', '2024-04-03 12:10:55'),
(9, 'withdraw', 200000, NULL, 3, NULL, '2024-04-03 16:40:33'),
(10, 'transfer', 500000, 2, 4, 'Mua hàng online', '2024-04-04 10:25:12'),
(11, 'transfer', 120000, 3, 2, 'Gửi quà', '2024-04-04 13:55:40'),
(12, 'withdraw', 800000, NULL, 1, NULL, '2024-04-05 07:18:27'),
(13, 'transfer', 250000, 5, 3, 'Học phí', '2024-04-05 14:30:00'),
(14, 'transfer', 100000, 1, 4, 'Thanh toán taxi', '2024-04-06 09:45:15'),
(15, 'withdraw', 300000, NULL, 2, NULL, '2024-04-06 11:20:30'),
(16, 'transfer', 450000, 6, 1, 'Sửa xe', '2024-04-07 08:10:22'),
(17, 'transfer', 90000, 2, 5, 'Tiền điện', '2024-04-07 15:35:48'),
(18, 'withdraw', 1500000, NULL, 3, NULL, '2024-04-08 10:00:00'),
(19, 'transfer', 180000, 4, 2, 'Mua sắm', '2024-04-08 16:22:15'),
(20, 'transfer', 320000, 1, 6, 'Tiền nhà', '2024-04-09 09:15:33'),
(21, 'withdraw', 600000, NULL, 4, NULL, '2024-04-09 12:40:20'),
(22, 'transfer', 95000, 3, 5, 'Quà cưới', '2024-04-10 14:25:10'),
(23, 'transfer', 550000, 2, 1, 'Đi du lịch', '2024-04-10 17:50:45'),
(24, 'withdraw', 400000, NULL, 1, NULL, '2024-04-11 08:30:12'),
(25, 'transfer', 210000, 6, 3, 'Sinh nhật bạn', '2024-04-11 11:45:30');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `balance` int(20) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `username`, `password`, `name`, `balance`, `created_at`) VALUES
(1, 'hungngu', '321', 'Hung Shadow', 7500000, '2024-03-28 08:25:21'),
(2, 'admin', '123', 'Admin', 19000000, '2024-03-28 08:25:30'),
(3, 'user001', '123456', 'Nguyen Van A', 5200000, '2024-03-29 10:15:00'),
(4, 'user002', '123456', 'Tran Thi B', 6800000, '2024-03-29 11:20:30'),
(5, 'user003', '123456', 'Le Van C', 3500000, '2024-03-30 09:00:15'),
(6, 'user004', '123456', 'Pham Thi D', 9200000, '2024-03-30 14:30:45'),
(7, 'user005', '123456', 'Hoang Van E', 4100000, '2024-04-01 08:45:20'),
(8, 'user006', '123456', 'Vu Thi F', 7800000, '2024-04-01 15:20:10'),
(9, 'user007', '123456', 'Dang Van G', 5600000, '2024-04-02 10:30:00'),
(10, 'user008', '123456', 'Bui Thi H', 8300000, '2024-04-02 16:15:30');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `transaction`
--
ALTER TABLE `transaction`
  ADD PRIMARY KEY (`transaction_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `transaction`
--
ALTER TABLE `transaction`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

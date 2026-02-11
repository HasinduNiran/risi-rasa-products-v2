-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3309
-- Generation Time: Feb 11, 2026 at 08:06 AM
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
-- Database: `nexaraso_risi_rasa`
--

-- --------------------------------------------------------

--
-- Table structure for table `advance_payments`
--

CREATE TABLE `advance_payments` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `payment_type` enum('cash','card','bank') NOT NULL,
  `reason` text DEFAULT NULL,
  `net_amount` decimal(10,2) NOT NULL,
  `print_bill` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `advance_bill_number` varchar(20) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `advance_payments`
--

INSERT INTO `advance_payments` (`id`, `customer_name`, `payment_type`, `reason`, `net_amount`, `print_bill`, `created_at`, `advance_bill_number`, `customer_id`, `branch`) VALUES
(13, 'shan putha', 'card', '5\n4\n0\n0\n0\nUsed Rs. 50.00 for invoice INV202504040004 on 2025-04-04 07:38:56\nUsed Rs. 50.00 for invoice INV202504040005 on 2025-04-04 07:43:02', 3299.98, 0, '2025-04-03 04:20:44', 'ADV202504030001', 6, '0'),
(22, 'sahab', 'cash', '\nUsed Rs. 10.00 for invoice INV202504040008 on 2025-04-04 10:11:56\nUsed Rs. 200.00 for invoice INV202504040009 on 2025-04-04 10:15:34\nkemata\nUsed Rs. 888.00 for invoice INV202504040013 on 2025-04-04 12:24:43\nUsed Rs. 888.00 for invoice INV202504040015 on 2025-04-04 14:35:40', 2513.99, 1, '2025-04-04 08:09:06', 'ADV202504040001', 7, '0'),
(23, 'Hasindu Niran', 'card', '\n\n\n655\nhi4\n\nhj5\n65\n6\n65\njo 4647\nm\nk\n8456', 13814.94, 1, '2025-04-07 11:54:10', 'ADV202504070001', 9, '0'),
(24, 'sahab', 'cash', '5', 650.00, 1, '2025-04-08 11:41:52', 'AV-000001', 7, 'main store'),
(25, 'sahab', 'cash', '54 nkn', 50.00, 1, '2025-04-08 11:44:36', 'AV-000002', 7, 'main store'),
(26, 'pasan', 'cash', 'hhi', 2500.00, 1, '2025-04-09 06:42:42', 'ADV202504090001', 2, 'main store'),
(29, 'Hasindu Nira', 'cash', '84\n', 265.25, 1, '2025-04-09 06:44:38', 'ADV202504090002', 1, 'main store'),
(35, 'Yenura Karunanayaka', 'cash', 'yen', 65.00, 1, '2025-04-09 06:52:16', 'ADV202504090003', 8, 'main store'),
(36, 'Yenura Karunanayaka', 'bank', 'kjop', 658.00, 1, '2025-04-09 06:52:46', 'ADV202504090004', 8, 'main store'),
(37, 'shan putha', 'cash', 'ui', 650.00, 1, '2025-04-09 06:57:58', 'ADV202504090005', 6, 'main store'),
(38, 'shan putha', 'cash', 'lopk\nUsed Rs. 10.00 for invoice INV202504090001 on 2025-04-09 09:02:58', 40.00, 1, '2025-04-09 06:59:31', 'ADV202504090006', 6, 'main store'),
(39, 'Hasindu Niran', 'cash', 'Used for invoice #INV202505130004', 13804.94, 0, '2025-05-13 17:22:15', 'INV202505130004', 9, 'main store'),
(40, 'shan putha', 'cash', 'kol', 10.00, 1, '2025-05-15 06:59:26', 'ADV202505150001', 6, 'main store'),
(41, 'Rathna super ', 'cash', 'jhkm,', 600.00, 1, '2025-06-13 08:54:11', 'ADV202506130001', 10, 'main store');

-- --------------------------------------------------------

--
-- Table structure for table `advance_payments_supplier`
--

CREATE TABLE `advance_payments_supplier` (
  `id` int(11) NOT NULL,
  `supplier_name` varchar(255) NOT NULL,
  `payment_type` enum('cash','card','bank') NOT NULL,
  `reason` text DEFAULT NULL,
  `net_amount` decimal(10,2) NOT NULL,
  `print_bill` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `advance_bill_number` varchar(20) NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `attendance_id` int(11) NOT NULL,
  `emp_id` varchar(10) NOT NULL,
  `date` date NOT NULL,
  `in_time` datetime NOT NULL,
  `out_time` datetime DEFAULT NULL,
  `total_hours` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`attendance_id`, `emp_id`, `date`, `in_time`, `out_time`, `total_hours`) VALUES
(2, 'emp001', '2025-05-15', '2025-05-15 11:41:07', NULL, NULL),
(3, 'emp001', '2025-06-18', '2025-06-18 21:07:35', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `banks`
--

CREATE TABLE `banks` (
  `id` int(11) NOT NULL,
  `bank_code` varchar(50) NOT NULL,
  `bank_name` varchar(100) NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banks`
--

INSERT INTO `banks` (`id`, `bank_code`, `bank_name`, `branch`) VALUES
(7, 'cddc', 'dsds', 'main store');

-- --------------------------------------------------------

--
-- Table structure for table `bill_records`
--

CREATE TABLE `bill_records` (
  `id` int(11) NOT NULL,
  `bill_id` varchar(255) NOT NULL,
  `customer_id` varchar(255) NOT NULL,
  `customer_name` varchar(50) NOT NULL,
  `gross_amount` decimal(10,2) NOT NULL,
  `net_amount` decimal(10,2) NOT NULL,
  `discount_amount` decimal(10,2) NOT NULL,
  `num_of_products` int(11) NOT NULL,
  `payment_type` varchar(50) NOT NULL,
  `balance` decimal(10,2) NOT NULL,
  `bill_date` varchar(50) NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store',
  `issuer` varchar(50) NOT NULL,
  `weight` decimal(10,2) NOT NULL,
  `transport_fee` decimal(10,2) NOT NULL,
  `remark` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bill_records`
--

INSERT INTO `bill_records` (`id`, `bill_id`, `customer_id`, `customer_name`, `gross_amount`, `net_amount`, `discount_amount`, `num_of_products`, `payment_type`, `balance`, `bill_date`, `branch`, `issuer`, `weight`, `transport_fee`, `remark`) VALUES
(532, 'Bill/0000125', '0', 'Default', 52000.00, 49920.00, 0.00, 1, 'cash_payment', 80.00, '2025-02-26 19:36:21', 'main store', 'James121', 40.00, 600.00, 'thank you'),
(533, 'Bill/0000126', '0', 'Default', 1800.00, 1800.00, 0.00, 1, 'cash_payment', -1800.00, '2025-02-26 19:47:53', 'main store', 'James121', 0.00, 0.00, ''),
(534, 'Bill/0000127', '0', 'Default', 300.00, 300.00, 0.00, 1, 'cash_payment', -300.00, '2025-02-26 19:48:20', 'main store', 'James121', 0.00, 0.00, ''),
(535, 'Bill/0000128', '0', 'Default', 450.00, 450.00, 0.00, 1, 'cash_payment', -450.00, '2025-02-26 19:48:50', 'main store', 'James121', 0.00, 0.00, ''),
(536, 'Bill/0000129', '1', 'Hasindu', 300.00, 300.00, 0.00, 1, 'cash_payment', 0.00, '2025-02-26 22:37:57', 'main store', 'James121', 0.00, 0.00, ''),
(537, 'Bill/0000130', '1', 'Hasindu', 300.00, 300.00, 0.00, 1, 'cash_payment', 0.00, '2025-02-26 22:39:18', 'main store', 'James121', 0.00, 0.00, ''),
(538, 'Bill/0000131', '0', 'Default', 300.00, 300.00, 0.00, 1, 'cash_payment', -300.00, '2025-02-27 01:01:41', 'main store', 'James121', 0.00, 0.00, ''),
(539, 'Bill/0000132', '0', 'Default', 300.00, 300.00, 0.00, 1, 'cash_payment', -300.00, '2025-02-27 01:04:47', 'main store', 'James121', 0.00, 0.00, ''),
(540, 'Bill/0000133', '0', 'Default', 300.00, 300.00, 0.00, 1, 'cash_payment', -300.00, '2025-02-27 01:34:05', 'main store', 'James121', 0.00, 0.00, ''),
(541, 'Bill/0000134', '0', 'Default', 450.00, 450.00, 0.00, 1, 'cash_payment', -450.00, '2025-02-27 01:46AM', 'main store', 'James121', 0.00, 0.00, ''),
(542, 'Bill/0000135', '0', 'Default', 300.00, 300.00, 0.00, 1, 'cash_payment', -300.00, '2025-02-27 01:54AM', 'main store', 'James121', 0.00, 0.00, ''),
(543, 'Bill/0000136', '0', 'Default', 620.00, 620.00, 0.00, 1, 'cash_payment', -620.00, '2025-03-31 11:59PM', 'main store', 'James121', 0.00, 0.00, ''),
(544, 'Bill/0000137', '0', 'Default', 1180.00, 1180.00, 0.00, 3, 'cash_payment', -1180.00, '2025-04-01 10:34AM', 'main store', 'James121', 0.00, 0.00, ''),
(545, 'Bill/0000138', '0', 'Default', 300.00, 300.00, 0.00, 1, 'cash_payment', -300.00, '2025-04-08 02:54PM', 'main store', 'James121', 0.00, 0.00, ''),
(546, 'Bill/0000139', '0', 'Default', 430.00, 430.00, 0.00, 1, 'cash_payment', 70.00, '2025-04-08 02:54PM', 'main store', 'James121', 0.00, 0.00, ''),
(547, 'Bill/0000140', '0', 'Default', 310.00, 310.00, 0.00, 1, 'cash_payment', 190.00, '2025-04-08 02:59PM', 'main store', 'James121', 0.00, 0.00, ''),
(548, 'Bill/0000141', '0', 'Default', 888.00, 888.00, 0.00, 1, 'cash_payment', 0.00, '2025-04-08 03:00PM', 'main store', 'James121', 0.00, 0.00, ''),
(549, 'Bill/0000142', '0', 'Default', 888.00, 888.00, 0.00, 1, 'cash_payment', 112.00, '2025-04-08 03:36PM', 'main store', 'James121', 0.00, 0.00, ''),
(550, 'Bill/0000143', '0', 'Default', 888.00, 888.00, 0.00, 1, 'cash_payment', 112.00, '2025-04-08 03:37PM', 'main store', 'James121', 0.00, 0.00, ''),
(551, 'Bill/0000144', '0', 'Default', 888.00, 888.00, 0.00, 1, 'cash_payment', 112.00, '2025-04-08 03:40PM', 'main store', 'James121', 0.00, 0.00, ''),
(552, 'Bill/0000145', '0', 'Default', 520.00, 520.00, 0.00, 1, 'cash_payment', 80.00, '2025-04-08 03:49PM', 'main store', 'James121', 0.00, 0.00, ''),
(553, 'Bill/0000146', '0', 'Default', 520.00, 520.00, 0.00, 1, 'cash_payment', 180.00, '2025-04-08 03:56PM', 'main store', 'James121', 0.00, 0.00, ''),
(554, 'Bill/0000147', '0', 'Default', 888.00, 888.00, 0.00, 1, 'cash_payment', 112.00, '2025-04-08 03:58PM', 'main store', 'James121', 0.00, 0.00, ''),
(555, 'Bill/0000148', '0', 'Default', 888.00, 888.00, 0.00, 1, 'cash_payment', 212.00, '2025-04-08 04:00PM', 'main store', 'James121', 0.00, 0.00, ''),
(556, 'Bill/0000149', '0', 'Default', 520.00, 520.00, 0.00, 1, 'cash_payment', 130.00, '2025-04-08 04:03PM', 'main store', 'James121', 0.00, 0.00, ''),
(557, 'Bill/0000150', '0', 'Default', 520.00, 494.00, 0.00, 1, 'cash_payment', 6.00, '2025-04-08 04:05PM', 'main store', 'James121', 0.00, 0.00, ''),
(558, 'Bill/0000151', '0', 'Default', 888.00, 888.00, 0.00, 1, 'cash_payment', 612.00, '2025-04-08 04:12PM', 'main store', 'James121', 0.00, 0.00, ''),
(559, 'Bill/0000152', '0', 'Default', 310.00, 310.00, 0.00, 1, 'cash_payment', 190.00, '2025-04-08 04:57PM', 'main store', 'James121', 0.00, 0.00, ''),
(560, 'Bill/0000153', '0', 'Default', 888.00, 888.00, 0.00, 1, 'cash_payment', 112.00, '2025-04-08 05:07PM', 'main store', 'James121', 0.00, 0.00, ''),
(561, 'Bill/0000154', '0', 'Default', 520.00, 520.00, 0.00, 1, 'cash_payment', 80.00, '2025-04-08 05:10PM', 'main store', 'James121', 0.00, 0.00, ''),
(562, 'Bill/0000155', '0', 'Default', 50.00, 50.00, 0.00, 1, 'cash_payment', 50.00, '2025-05-08 11:49AM', 'main store', 'James121', 0.00, 0.00, ''),
(563, 'Bill/0000156', '0', 'Default', 50.00, 50.00, 0.00, 1, 'cash_payment', 0.00, '2025-05-08 11:49AM', 'main store', 'James121', 0.00, 0.00, ''),
(564, 'Bill/0000157', '0', 'Default', 100.00, 100.00, 0.00, 1, 'cash_payment', 0.00, '2025-05-15 12:40PM', 'main store', 'James121', 0.00, 0.00, ''),
(565, 'Bill/0000158', '0', 'Default', 100.00, 100.00, 0.00, 1, 'cash_payment', 0.00, '2025-05-15 01:30PM', 'main store', 'James121', 0.00, 0.00, ''),
(566, 'Bill/0000159', '0', 'Default', 50.00, 50.00, 0.00, 1, 'cash_payment', 50.00, '2025-05-16 02:28PM', 'main store', 'James121', 0.00, 0.00, ''),
(567, 'Bill/0000161', '0', 'Default', 502.00, 502.00, 0.00, 1, 'cash_payment', 498.00, '2025-08-26 09:25AM', 'main store', 'James121', 0.00, 0.00, '');

-- --------------------------------------------------------

--
-- Table structure for table `branch`
--

CREATE TABLE `branch` (
  `branch_id` int(11) NOT NULL,
  `branch_name` varchar(255) NOT NULL,
  `address` varchar(100) NOT NULL,
  `phone` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `branch`
--

INSERT INTO `branch` (`branch_id`, `branch_name`, `address`, `phone`) VALUES
(0, 'test', 'test', '0776785654'),
(2, 'main store', '#419, Embilipitiya', '076 894 7152'),
(3, 'branch store', '#220, Kondavil, Jaffna', '076 894 7155');

-- --------------------------------------------------------

--
-- Table structure for table `cash_book`
--

CREATE TABLE `cash_book` (
  `id` int(11) NOT NULL,
  `user_name` varchar(255) NOT NULL,
  `reason` text NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `created_timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cash_book`
--

INSERT INTO `cash_book` (`id`, `user_name`, `reason`, `amount`, `created_timestamp`, `branch`) VALUES
(8, 'James121', 'jl', 14.00, '2025-05-16 08:57:58', 'Main Store');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `key_code` varchar(50) NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `category_name`, `key_code`, `branch`) VALUES
(27, 'chillies', 'ch', 'main store'),
(28, 'pepper', 'pp', 'main store'),
(29, 'turmeric', 'tm', 'main store'),
(30, 'curry powder', 'cp', 'main store');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `name` varchar(500) NOT NULL,
  `telephone` int(11) NOT NULL,
  `nic` varchar(100) NOT NULL,
  `address` varchar(1000) NOT NULL,
  `whatsapp` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `birthday` varchar(100) NOT NULL,
  `credit_limit` varchar(100) NOT NULL,
  `credit_balance` decimal(10,2) DEFAULT 0.00,
  `discount` varchar(100) NOT NULL,
  `price_type` varchar(50) NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store',
  `last_purchase_date` datetime DEFAULT NULL,
  `route_id` int(11) DEFAULT NULL,
  `advance_amount` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `telephone`, `nic`, `address`, `whatsapp`, `email`, `birthday`, `credit_limit`, `credit_balance`, `discount`, `price_type`, `branch`, `last_purchase_date`, `route_id`, `advance_amount`) VALUES
(1, 'Hasindu Nira', 712356456, '200109201401', '5', 712356456, 'hasindu612@gmail.com', '2025-01-07', '25', 1600.00, '', '', 'main store', '2025-05-09 07:47:46', 2, 265.25),
(2, 'pasan', 712356456, '200109201402', 'l', 0, '', '', '', 0.00, '', '', 'main store', '2025-04-04 16:04:08', NULL, 2500.00),
(3, 'Hasindu Niran f', 712356456, '200109201403', 'l', 0, '', '', '', 0.00, '', '', 'main store', NULL, NULL, 0.00),
(4, 'Hasindu Niran ', 712356456, '200109201404', 'foj', 0, '', '', '', 46.00, '', '', 'main store', '2025-04-04 11:25:19', NULL, 0.00),
(6, 'shan putha', 716520685, '20001456543', '', 0, '', '', '', 0.00, '', '', 'main store', '2025-04-09 12:32:58', NULL, 1100.00),
(7, 'sahab', 76756432, '200000', 'kaduweal', 0, '', '', '3625', 2765.00, '', '', 'main store', '2025-04-08 17:30:51', NULL, 2513.99),
(8, 'Yenura Karunanayaka', 712356456, '200109201403', '4\n', 712356456, '', '', '25', 0.00, '', '', 'main', NULL, NULL, 3223.00),
(10, 'Rathna super ', 763676875, '200109201401', 'Senani,3 1/2 Kanuwa, Panamura Road,', 712356456, '', '', '5000', 0.00, '', '', 'main', NULL, NULL, 600.00),
(11, 'sankalpa 23 Niran', 712356456, '200109201405', 'lnj', 0, '', '', '', 0.00, '', '', 'main store', NULL, 1, 0.00),
(12, 'sankalpa 23 Niran kjj', 712356456, '200109201407', 'b', 0, '', '', '', 0.00, '', '', 'main store', NULL, 1, 0.00),
(13, 'mithun mh', 252257481, '', 'Matara', 0, '', '', '', 0.00, '', '', 'main store', NULL, 1, 0.00),
(14, 'Sahan', 789852068, '200109201405', 'b', 712356456, '', '', '5000', 0.00, '', '', 'main', NULL, 1, 0.00),
(15, 'Nipun Karunanayaka lo', 775120692, '', 'k', 0, '', '', '0', 0.00, '', '', 'main', NULL, 2, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `customer_payments`
--

CREATE TABLE `customer_payments` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `invoice_number` varchar(50) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(20) NOT NULL,
  `cheque_number` varchar(50) DEFAULT NULL,
  `reference` varchar(100) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_payments`
--

INSERT INTO `customer_payments` (`id`, `customer_id`, `invoice_number`, `amount`, `payment_method`, `cheque_number`, `reference`, `notes`, `payment_date`) VALUES
(1, 1, '', 1000.00, 'cash', NULL, '', '', '2025-05-08 11:55:43'),
(2, 1, '', 1000.00, 'cash', NULL, '', '', '2025-05-08 11:56:03'),
(3, 1, '', 100.00, 'cash', NULL, '', '', '2025-05-08 12:00:43'),
(4, 1, 'PAY20250508B6ED', 100.00, 'cash', '', 'n', 'nm', '2025-05-08 13:39:40'),
(5, 1, 'PAY2025050847CB', 256.00, 'cash', '', 'fh', '', '2025-05-08 13:44:29'),
(6, 1, 'PAY20250508263F', 456.00, 'cash', '', '', '', '2025-05-08 16:27:20'),
(7, 1, 'PAY20250508912B', 88.00, 'cash', '', '', '', '2025-05-08 16:32:57'),
(8, 1, 'PAY20250508FD64', 165.00, 'cash', '', '', '', '2025-05-08 16:36:46'),
(9, 7, 'PAY20250508CB1C', 516.00, 'bank_transfer', '', 'kewa', '', '2025-05-08 16:37:48'),
(10, 7, 'PAY20250508EA63', 1235.00, 'online', '', 'biwwa', '', '2025-05-08 16:39:19'),
(11, 1, 'PAY202505099775', 35.00, 'cash', '', '', '', '2025-05-09 01:36:02'),
(12, 1, 'PAY20250509D386', 150.00, 'cash', '', 'supunt', '', '2025-05-09 01:41:10'),
(13, 1, 'PAY202505153DFD', 60.00, 'cash', '', '', '', '2025-05-15 06:39:41');

-- --------------------------------------------------------

--
-- Table structure for table `damages`
--

CREATE TABLE `damages` (
  `id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `damage_description` text NOT NULL,
  `damage_quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `barcode` varchar(255) DEFAULT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store',
  `date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `damages`
--

INSERT INTO `damages` (`id`, `product_name`, `damage_description`, `damage_quantity`, `price`, `barcode`, `branch`, `date`) VALUES
(3, 'tommi', '4', 1, 95.00, '118042048', 'main store', '2025-05-15 15:27:09'),
(4, 'you', 'kunu', 1, 10.00, 'yu6543', 'main store', '2025-08-01 11:40:18');

-- --------------------------------------------------------

--
-- Table structure for table `day_end_balance`
--

CREATE TABLE `day_end_balance` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `date` date NOT NULL,
  `total_balance` decimal(10,2) NOT NULL,
  `denomination_5000` int(11) DEFAULT 0,
  `denomination_1000` int(11) DEFAULT 0,
  `denomination_500` int(11) DEFAULT 0,
  `denomination_100` int(11) DEFAULT 0,
  `denomination_50` int(11) DEFAULT 0,
  `denomination_20` int(11) DEFAULT 0,
  `denomination_10` int(11) DEFAULT 0,
  `denomination_5` int(11) DEFAULT 0,
  `denomination_2` int(11) DEFAULT 0,
  `denomination_1` int(11) DEFAULT 0,
  `branch` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `day_end_balance`
--

INSERT INTO `day_end_balance` (`id`, `username`, `date`, `total_balance`, `denomination_5000`, `denomination_1000`, `denomination_500`, `denomination_100`, `denomination_50`, `denomination_20`, `denomination_10`, `denomination_5`, `denomination_2`, `denomination_1`, `branch`) VALUES
(1, 'staff', '2025-02-07', 5000.00, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kurunegala Store'),
(2, 'James121', '2025-02-10', 70000.00, 10, 20, 0, 0, 0, 0, 0, 0, 0, 0, 'Main Store'),
(3, 'James121', '2025-02-20', 20000.00, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Main Store'),
(4, 'James121', '2025-02-25', 20000.00, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Main Store'),
(5, 'James121', '2025-02-26', 1000.00, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Main Store'),
(6, 'James121', '2025-03-05', 8500.00, 0, 6, 5, 0, 0, 0, 0, 0, 0, 0, 'Main Store'),
(8, 'James121', '2025-05-15', 10000.00, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Main Store'),
(9, 'James121', '2025-05-16', 10000.00, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Main Store'),
(10, 'James121', '2025-08-26', 20000.00, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Main Store');

-- --------------------------------------------------------

--
-- Table structure for table `day_end_reports`
--

CREATE TABLE `day_end_reports` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `opening_balance` varchar(50) NOT NULL,
  `total_gross` varchar(50) NOT NULL,
  `total_net` varchar(50) NOT NULL,
  `total_discount` varchar(50) NOT NULL,
  `total_bills` varchar(50) NOT NULL,
  `total_cash` varchar(50) NOT NULL,
  `total_credit` varchar(50) NOT NULL,
  `bill_payment` varchar(50) NOT NULL,
  `cash_drawer` varchar(50) NOT NULL,
  `voucher_payment` varchar(50) NOT NULL,
  `free_payment` varchar(50) NOT NULL,
  `total_balance` varchar(50) NOT NULL,
  `petty_cash` varchar(200) NOT NULL,
  `day_end_hand_balance` varchar(50) NOT NULL,
  `cash_balance` varchar(50) NOT NULL,
  `today_balance` varchar(50) NOT NULL,
  `difference_hand` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `day_end_reports`
--

INSERT INTO `day_end_reports` (`id`, `username`, `opening_balance`, `total_gross`, `total_net`, `total_discount`, `total_bills`, `total_cash`, `total_credit`, `bill_payment`, `cash_drawer`, `voucher_payment`, `free_payment`, `total_balance`, `petty_cash`, `day_end_hand_balance`, `cash_balance`, `today_balance`, `difference_hand`, `created_at`) VALUES
(1, 'James121', '50000', '2645', '2645', '0', '2', '2645', '0', '0', '0', '0', '0', '2645', '', '70000', '52645', '52645', '17355', '2025-02-10 13:45:11'),
(3, 'James121', '25000', '0', '0', '0', '0', '0', '0', '0', '450', '0', '0', '0', '6351', '20000', '25000', '18199', '1801', '2025-02-20 08:38:39'),
(4, 'James121', '25000', '1060', '1040', '0', '6', '650', '130', '0', '450', '0', '0', '1060', '6351', '20000', '26040', '19239', '761', '2025-02-20 11:40:37'),
(5, 'James121', '0', '0', '0', '0', '0', '0', '0', '0', '4000', '0', '0', '0', '', '1000', '0', '-4000', '5000', '2025-02-26 10:37:58'),
(6, 'James121', '50000', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '', '8500', '50000', '50000', '-41500', '2025-03-05 07:58:33');

-- --------------------------------------------------------

--
-- Table structure for table `deleted_bills`
--

CREATE TABLE `deleted_bills` (
  `id` int(11) NOT NULL,
  `bill_id` varchar(255) NOT NULL,
  `cancelled_date` date NOT NULL,
  `reason` varchar(255) NOT NULL,
  `cancelled_by` varchar(255) NOT NULL,
  `bill_amount` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deleted_bill_items`
--

CREATE TABLE `deleted_bill_items` (
  `id` int(11) NOT NULL,
  `bill_id` varchar(50) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `barcode` varchar(100) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `discount` decimal(10,2) DEFAULT 0.00,
  `bill_type` varchar(50) NOT NULL,
  `deleted_date` date NOT NULL DEFAULT current_timestamp(),
  `deleted_by` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `deleted_bill_items`
--

INSERT INTO `deleted_bill_items` (`id`, `bill_id`, `item_name`, `barcode`, `unit_price`, `quantity`, `total_price`, `discount`, `bill_type`, `deleted_date`, `deleted_by`) VALUES
(37, 'Bill/0000006', 'Roasted Curry powder 100g ', 'cp12345', 300.00, 1, 300.00, 0.00, 'retail', '2025-02-20', 'James121'),
(38, 'Bill/0000008', 'Coconut oil ', '572667489', 240.00, 1, 240.00, 0.00, 'retail', '2025-02-20', 'James121'),
(39, 'Bill/0000146', 'undefined ', 'undefined', 520.00, 1, 520.00, 0.00, 'retail', '2025-04-08', 'James121'),
(40, 'Bill/0000150', 'Black Pepper Powder 100g ', 'pp12345', 520.00, 1, 0.00, 100.00, 'retail', '2025-04-08', 'James121');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `emp_id` varchar(10) NOT NULL,
  `name` varchar(255) NOT NULL,
  `nic` varchar(12) NOT NULL,
  `telephone` varchar(15) NOT NULL,
  `address` text NOT NULL,
  `barcode` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`emp_id`, `name`, `nic`, `telephone`, `address`, `barcode`) VALUES
('emp001', 'shan', '200109201401', '0716520685', 'kaduwel', 'iVBORw0KGgoAAAANSUhEUgAAAMoAAAAeAQMAAABXBBPSAAAABlBMVEX///8AAABVwtN+AAAAAXRSTlMAQObYZgAAAAlwSFlzAAAOxAAADsQBlSsOGwAAAC1JREFUKJFj+MzDbGPA//mzMf+Hw58P85/nsec3tj/wwd74AMOo1KjUqBRMCgBY6Fwc6S2W2QAAAABJRU5ErkJggg=='),
('emp002', 'kan', '200109201401', '0712356456', 'malabeqq', 'iVBORw0KGgoAAAANSUhEUgAAAMoAAAAeAQMAAABXBBPSAAAABlBMVEX///8AAABVwtN+AAAAAXRSTlMAQObYZgAAAAlwSFlzAAAOxAAADsQBlSsOGwAAAC1JREFUKJFj+MzDbGPA//mzMf+Hw58P85/n5z9sf4bng73xAYZRqVGpUSmYFAAyKGjE/HFxdQAAAABJRU5ErkJggg=='),
('emp003', 'dileepa', '20001456543', '0723456543', 'yakkala', '');

-- --------------------------------------------------------

--
-- Table structure for table `hold_bill_records`
--

CREATE TABLE `hold_bill_records` (
  `id` int(11) NOT NULL,
  `bill_id` varchar(255) NOT NULL,
  `bill_date` date NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store',
  `held_by` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hold_bill_records`
--

INSERT INTO `hold_bill_records` (`id`, `bill_id`, `bill_date`, `branch`, `held_by`) VALUES
(182, 'Bill/0000002', '2025-02-26', 'test', 'test'),
(186, 'Bill/0000160', '2025-06-18', 'Main Store', 'James121'),
(187, 'Bill/0000008', '2025-08-26', 'Main Store', 'James121'),
(188, 'Bill/0000162', '2025-08-26', 'Main Store', 'James121');

-- --------------------------------------------------------

--
-- Table structure for table `hold_purchase_items`
--

CREATE TABLE `hold_purchase_items` (
  `id` int(11) NOT NULL,
  `bill_id` varchar(255) NOT NULL,
  `product_barcode` varchar(255) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_mrp` decimal(7,2) NOT NULL,
  `our_price` decimal(7,2) NOT NULL,
  `purchase_qty` int(11) NOT NULL,
  `discount_percentage` decimal(5,2) DEFAULT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `stock_id` int(11) NOT NULL,
  `free` int(11) DEFAULT 0,
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hold_purchase_items`
--

INSERT INTO `hold_purchase_items` (`id`, `bill_id`, `product_barcode`, `product_name`, `product_mrp`, `our_price`, `purchase_qty`, `discount_percentage`, `subtotal`, `stock_id`, `free`, `branch`) VALUES
(133, 'Bill/0000020', 'An5', 'Arliya nadu', 350.00, 340.00, 10, 0.00, 3400.00, 10040, 0, 'main store'),
(136, 'Bill/0000002', 'ch12345', 'Chilli Powder 100g', 300.00, 275.00, 10, 0.00, 2750.00, 10017, 0, 'test'),
(138, 'Bill/0000002', 'ch12345', 'Chilli Powder 250g', 450.00, 430.00, 1, 0.00, 430.00, 10026, 0, 'test'),
(139, 'Bill/0000008', 'ch12345', 'Chilli Powder 100g', 20.00, 300.00, 1, 0.00, 300.00, 10001, 0, 'Main Store'),
(144, 'Bill/0000162', 'MH', 'miyhi', 322.00, 502.00, 2, 0.00, 1004.00, 10039, 0, 'Main Store');

-- --------------------------------------------------------

--
-- Table structure for table `lorry_stock`
--

CREATE TABLE `lorry_stock` (
  `id` int(11) NOT NULL,
  `stock_entry_id` int(11) NOT NULL,
  `rep_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `itemcode` varchar(50) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `barcode` varchar(255) DEFAULT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `date_added` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('active','sold','returned','damaged') NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lorry_stock`
--

INSERT INTO `lorry_stock` (`id`, `stock_entry_id`, `rep_id`, `product_name`, `itemcode`, `quantity`, `barcode`, `unit_price`, `total_amount`, `date_added`, `status`) VALUES
(1, 130, 11, 'op90', 'op90', 1, 'op90', 888.00, 888.00, '2025-04-02 12:30:42', 'sold'),
(2, 136, 11, 'Chilli Powder 250g', 'ch12345', 1, 'ch12345', 40.00, 2000.00, '2025-04-02 12:31:17', 'sold'),
(3, 109, 11, 'Black Pepper Powder 100g', 'pp12345', 0, 'pp12345', 50.00, 2500.00, '2025-04-02 12:37:40', 'sold'),
(4, 109, 11, 'Black Pepper Powder 100g', 'pp12345', 42, 'pp12345', 50.00, 496.50, '2025-04-04 06:10:52', 'active'),
(5, 119, 11, 'Chilli Powder 100g', 'ch12345', 5, 'lk9089', 125.00, 61725.00, '2025-04-04 06:24:05', 'active'),
(6, 122, 11, 'you', 'yu6543', 16, 'yu6543', 10.00, 0.00, '2025-04-04 06:25:42', 'active'),
(7, 107, 11, 'Chilli Powder 100g', 'ch12345', 4, 'ch12345', 70.00, 0.00, '2025-04-04 18:27:07', 'active'),
(8, 0, 11, 'op90', NULL, 0, NULL, 888.00, 888.00, '2025-05-08 03:45:58', 'active'),
(9, 138, 11, 'Polyethene', '364037302', 3, '364037302', 50.00, 400.00, '2025-05-08 05:01:10', 'sold'),
(10, 0, 11, 'Polyethene', NULL, 3, NULL, 50.00, 150.00, '2025-05-08 05:04:10', 'active'),
(11, 140, 11, 'tommi', '118042048', 9, '118042048', 100.00, 900.00, '2025-05-15 06:36:46', 'active'),
(12, 146, 11, 'lamb', '552670529', 0, '552670529', 3.00, 12.00, '2025-05-23 03:36:06', 'active'),
(13, 147, 11, 'lamb', '552670529', 3, '552670529', 6.00, 30.00, '2025-05-23 04:23:25', 'active'),
(14, 142, 11, 'tommi', '118042048', 30, '118042048', 50.00, 600.00, '2025-05-30 07:44:50', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `lorry_transactions`
--

CREATE TABLE `lorry_transactions` (
  `id` int(11) NOT NULL,
  `stock_entry_id` int(11) NOT NULL,
  `rep_id` int(11) NOT NULL,
  `transaction_type` enum('add','retrieve','transfer','return') NOT NULL,
  `quantity` int(11) NOT NULL,
  `reason` varchar(50) DEFAULT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `barcode` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `transaction_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lorry_transactions`
--

INSERT INTO `lorry_transactions` (`id`, `stock_entry_id`, `rep_id`, `transaction_type`, `quantity`, `reason`, `customer_name`, `barcode`, `price`, `total_amount`, `transaction_date`) VALUES
(1, 0, 11, '', 0, 'Used advance payment for invoice INV202504040003', 'pasan', NULL, NULL, 50.00, '2025-04-04 04:21:53'),
(2, 0, 11, '', 0, 'Used advance payment for invoice INV202504040004', 'shan putha', NULL, NULL, 50.00, '2025-04-04 05:38:56'),
(3, 0, 11, '', 0, 'Used advance payment for invoice INV202504040005', 'shan putha', NULL, NULL, 50.00, '2025-04-04 05:43:02'),
(4, 130, 11, 'add', 10, 'lorry_stock', NULL, 'op90', 888.00, 8880.00, '2025-04-04 06:20:07'),
(5, 130, 11, 'add', 11, 'lorry_stock', NULL, 'op90', 888.00, 9768.00, '2025-04-04 06:20:29'),
(6, 119, 11, 'add', 5, 'lorry_stock', NULL, 'lk9089', 12345.00, 61725.00, '2025-04-04 06:24:05'),
(7, 122, 11, 'add', 50, 'lorry_stock', NULL, 'yu6543', 10.00, 500.00, '2025-04-04 06:25:42'),
(8, 122, 11, 'add', 4, 'lorry_stock', NULL, 'yu6543', 10.00, 40.00, '2025-04-04 06:26:17'),
(9, 122, 11, 'retrieve', 4, 'return', 'no', 'yu6543', 10.00, 40.00, '2025-04-04 08:01:42'),
(10, 0, 11, '', 0, 'Used advance payment for invoice INV202504040008', 'sahab', NULL, NULL, 10.00, '2025-04-04 08:11:56'),
(11, 0, 11, '', 0, 'Used advance payment for invoice INV202504040009', 'sahab', NULL, NULL, 200.00, '2025-04-04 08:15:34'),
(12, 130, 11, 'add', 5, 'lorry_stock', NULL, 'op90', 888.00, 4440.00, '2025-04-04 08:21:27'),
(13, 130, 11, 'add', 4, 'lorry_stock', NULL, 'op90', 888.00, 3552.00, '2025-04-04 08:21:46'),
(14, 130, 11, 'retrieve', 6, 'return', 'supun', 'op90', 888.00, 5328.00, '2025-04-04 08:22:28'),
(15, 0, 11, '', 0, 'Used advance payment for invoice INV202504040013', 'sahab', NULL, NULL, 888.00, '2025-04-04 10:24:43'),
(16, 0, 11, '', 0, 'Used advance payment for invoice INV202504040014', 'pasan', NULL, NULL, 100.00, '2025-04-04 10:34:08'),
(17, 0, 11, '', 0, 'Used advance payment for invoice INV202504040015', 'sahab', NULL, NULL, 888.00, '2025-04-04 12:35:40'),
(18, 130, 11, 'add', 5, 'lorry_stock', NULL, 'op90', 888.00, 4440.00, '2025-04-04 13:46:10'),
(19, 107, 11, 'add', 5, 'lorry_stock', NULL, 'ch12345', 0.00, 0.00, '2025-04-04 18:27:07'),
(20, 109, 11, 'add', 2, 'lorry_stock', NULL, 'pp12345', 0.00, 0.00, '2025-04-04 18:34:30'),
(21, 122, 11, 'add', 5, 'lorry_stock', NULL, 'yu6543', 10.00, 50.00, '2025-04-04 18:35:41'),
(22, 109, 11, 'retrieve', 1, 'return', 'iwrry', 'pp12345', 0.00, 0.00, '2025-04-04 18:36:25'),
(23, 109, 11, 'retrieve', 1, 'return', 'kl', 'pp12345', 0.00, 0.00, '2025-04-04 18:39:56'),
(24, 109, 11, 'retrieve', 9, 'return', 'kj', 'pp12345', 0.00, 0.00, '2025-04-04 18:42:46'),
(25, 109, 11, 'retrieve', 1, 'return', 'returns', 'pp12345', 0.00, 0.00, '2025-04-04 18:48:12'),
(26, 0, 11, '', 0, 'Used advance payment for invoice INV202504090001', 'shan putha', NULL, NULL, 10.00, '2025-04-09 07:02:58'),
(27, 138, 11, 'add', 8, 'lorry_stock', NULL, '364037302', 50.00, 400.00, '2025-05-08 05:01:10'),
(28, 0, 11, '', 0, 'Credit sale for invoice INV202505090003', 'Hasindu Nira', NULL, NULL, 10.00, '2025-05-09 02:17:46'),
(29, 140, 11, 'add', 5, 'lorry_stock', NULL, '118042048', 100.00, 500.00, '2025-05-15 06:36:46'),
(30, 140, 11, 'retrieve', 1, 'return', '', '118042048', 100.00, 100.00, '2025-05-15 06:37:46'),
(31, 146, 11, 'add', 4, 'lorry_stock', NULL, '552670529', 3.00, 12.00, '2025-05-23 03:36:06'),
(32, 146, 11, 'add', 1, 'lorry_stock', NULL, '552670529', 3.00, 3.00, '2025-05-23 03:38:14'),
(33, 147, 11, 'add', 5, 'lorry_stock', NULL, '552670529', 6.00, 30.00, '2025-05-23 04:23:25'),
(34, 140, 11, 'add', 4, 'lorry_stock', NULL, '118042048', 100.00, 400.00, '2025-05-29 05:50:03'),
(35, 140, 11, 'add', 2, 'lorry_stock', NULL, '118042048', 105.00, 210.00, '2025-05-30 07:42:34'),
(36, 140, 11, 'add', 1, 'lorry_stock', NULL, '118042048', 105.00, 105.00, '2025-05-30 07:44:28'),
(37, 142, 11, 'add', 12, 'lorry_stock', NULL, '118042048', 50.00, 600.00, '2025-05-30 07:44:50'),
(38, 140, 11, 'add', 1, 'lorry_stock', NULL, '118042048', 105.00, 105.00, '2025-06-13 08:40:54'),
(39, 142, 11, 'add', 18, 'lorry_stock', NULL, '118042048', 50.00, 900.00, '2025-06-13 08:50:24'),
(40, 122, 11, 'retrieve', 2, 'damage', 'hj', 'yu6543', 10.00, 20.00, '2025-08-01 05:53:35'),
(41, 122, 11, 'retrieve', 1, 'return', '', 'yu6543', 10.00, 10.00, '2025-08-01 05:54:09'),
(42, 122, 11, 'retrieve', 1, 'damage', 'kunu', 'yu6543', 10.00, 10.00, '2025-08-01 06:10:18'),
(43, 122, 11, 'retrieve', 1, 'damage', '', 'yu6543', 10.00, 10.00, '2025-08-01 06:12:22');

-- --------------------------------------------------------

--
-- Table structure for table `measurement_conversions`
--

CREATE TABLE `measurement_conversions` (
  `id` int(11) NOT NULL,
  `item_code` varchar(255) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `selling_kilo` decimal(12,2) NOT NULL DEFAULT 1000.00,
  `selling_litre` decimal(12,2) NOT NULL,
  `selling_bottle` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `opening_balance`
--

CREATE TABLE `opening_balance` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `total_balance` decimal(15,2) NOT NULL,
  `denomination_5000` int(11) NOT NULL DEFAULT 0,
  `denomination_1000` int(11) NOT NULL DEFAULT 0,
  `denomination_500` int(11) NOT NULL DEFAULT 0,
  `denomination_100` int(11) NOT NULL DEFAULT 0,
  `denomination_50` int(11) NOT NULL DEFAULT 0,
  `denomination_20` int(11) NOT NULL DEFAULT 0,
  `denomination_10` int(11) NOT NULL DEFAULT 0,
  `denomination_5` int(11) NOT NULL DEFAULT 0,
  `denomination_2` int(11) NOT NULL DEFAULT 0,
  `denomination_1` int(11) NOT NULL DEFAULT 0,
  `created_at` date NOT NULL DEFAULT curdate(),
  `branch` varchar(255) NOT NULL DEFAULT 'main store',
  `date` date NOT NULL DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `opening_balance`
--

INSERT INTO `opening_balance` (`id`, `username`, `total_balance`, `denomination_5000`, `denomination_1000`, `denomination_500`, `denomination_100`, `denomination_50`, `denomination_20`, `denomination_10`, `denomination_5`, `denomination_2`, `denomination_1`, `created_at`, `branch`, `date`) VALUES
(1, 'James121', 0.00, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-02-19', 'Main Store', '2025-02-19'),
(2, 'James121', 0.00, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-02-20', 'Main Store', '2025-02-20'),
(3, 'James121', 0.00, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-02-21', 'Main Store', '2025-02-21'),
(4, 'test', 50000.00, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-02-21', 'test', '2025-02-21'),
(5, 'James121', 0.00, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-02-25', 'Main Store', '2025-02-25'),
(6, 'test', 0.00, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-02-25', 'test', '2025-02-25'),
(7, 'James121', 0.00, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-02-26', 'Main Store', '2025-02-26'),
(8, 'test', 0.00, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-02-26', 'test', '2025-02-26'),
(9, 'James121', 0.00, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-03-04', 'Main Store', '2025-03-04'),
(10, 'James121', 50000.00, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-03-05', 'Main Store', '2025-03-05'),
(11, 'James121', 75000.00, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-03-31', 'Main Store', '2025-03-31'),
(12, 'staff', 25000.00, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-03-31', 'Branch Store', '2025-03-31'),
(13, 'James121', 20000.00, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-04-01', 'Main Store', '2025-04-01'),
(14, 'staff', 25000.00, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-04-01', 'Branch Store', '2025-04-01'),
(15, 'James121', 25000.00, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-04-08', 'Main Store', '2025-04-08'),
(16, 'James121', 25000.00, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-04-09', 'Main Store', '2025-04-09'),
(17, 'staff', 25000.00, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-04-28', 'main store', '2025-04-28'),
(18, 'James121', 10000.00, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-05-08', 'Main Store', '2025-05-08'),
(19, 'James121', 10000.00, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-05-13', 'Main Store', '2025-05-13'),
(20, 'James121', 25000.00, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-05-15', 'Main Store', '2025-05-15'),
(21, 'James121', 10000.00, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-05-16', 'Main Store', '2025-05-16'),
(22, 'James121', 10000.00, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-06-13', 'Main Store', '2025-06-13'),
(23, 'James121', 10000.00, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-06-18', 'Main Store', '2025-06-18'),
(24, 'James121', 10000.00, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-08-01', 'Main Store', '2025-08-01'),
(25, 'James121', 10000.00, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-08-11', 'Main Store', '2025-08-11'),
(26, 'James121', 25000.00, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-08-26', 'Main Store', '2025-08-26');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `payment_no` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `date` date DEFAULT NULL,
  `payment_method` varchar(50) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `cheque_no` varchar(50) DEFAULT NULL,
  `ref_no` varchar(50) DEFAULT NULL,
  `bank` varchar(50) DEFAULT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store',
  `paid_by` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `payment_no`, `supplier_id`, `date`, `payment_method`, `amount`, `cheque_no`, `ref_no`, `bank`, `branch`, `paid_by`) VALUES
(88, 1, 1, '2025-02-26', 'cash', 4000.00, NULL, NULL, NULL, 'Main Store', 'James121'),
(89, 2, 1, '2025-02-21', 'cash', 400.00, NULL, NULL, NULL, 'Main Store', ''),
(90, 2, 1, '0000-00-00', 'cheque', 5800.00, '', NULL, '', 'Main Store', ''),
(91, 3, 1, '0000-00-00', 'cash', 3000.00, NULL, NULL, NULL, 'Main Store', 'James121'),
(92, 4, 1, '2025-05-15', 'cash', 875.00, NULL, NULL, NULL, 'Main Store', 'James121');

-- --------------------------------------------------------

--
-- Table structure for table `payment_status`
--

CREATE TABLE `payment_status` (
  `id` int(11) NOT NULL,
  `bill_record_id` int(11) NOT NULL,
  `bill_id` varchar(255) NOT NULL,
  `payment_status` varchar(10) NOT NULL DEFAULT 'unpaid',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment_status`
--

INSERT INTO `payment_status` (`id`, `bill_record_id`, `bill_id`, `payment_status`, `created_at`) VALUES
(8, 532, 'Bill/0000125', 'paid', '2025-02-26 19:36:21'),
(9, 533, 'Bill/0000126', 'paid', '2025-02-26 19:47:53'),
(10, 534, 'Bill/0000127', 'unpaid', '2025-02-26 19:48:20'),
(11, 535, 'Bill/0000128', 'paid', '2025-02-26 19:48:50'),
(12, 536, 'Bill/0000129', 'paid', '2025-02-26 22:37:57'),
(13, 537, 'Bill/0000130', 'unpaid', '2025-02-26 22:39:18'),
(14, 538, 'Bill/0000131', 'paid', '2025-02-27 01:01:41'),
(15, 539, 'Bill/0000132', 'paid', '2025-02-27 01:04:47'),
(16, 540, 'Bill/0000133', 'paid', '2025-02-27 01:34:05'),
(17, 541, 'Bill/0000134', 'paid', '2025-02-27 01:46:22'),
(18, 542, 'Bill/0000135', 'paid', '2025-02-27 01:54:56'),
(19, 543, 'Bill/0000136', '[]', '2025-03-31 23:59:27'),
(20, 543, 'Bill/0000136', 'paid', '2025-03-31 23:59:27'),
(21, 544, 'Bill/0000137', '[]', '2025-04-01 10:34:54'),
(22, 544, 'Bill/0000137', 'paid', '2025-04-01 10:34:54'),
(23, 545, 'Bill/0000138', '[]', '2025-04-08 14:54:06'),
(24, 545, 'Bill/0000138', 'paid', '2025-04-08 14:54:06'),
(25, 546, 'Bill/0000139', '[{\"type\":\"', '2025-04-08 14:55:12'),
(26, 546, 'Bill/0000139', 'paid', '2025-04-08 14:55:12'),
(27, 547, 'Bill/0000140', '[{\"type\":\"', '2025-04-08 14:59:52'),
(28, 547, 'Bill/0000140', 'paid', '2025-04-08 14:59:52'),
(29, 548, 'Bill/0000141', '[{\"type\":\"', '2025-04-08 15:01:37'),
(30, 548, 'Bill/0000141', 'paid', '2025-04-08 15:01:37'),
(31, 549, 'Bill/0000142', '[{\"type\":\"', '2025-04-08 15:36:39'),
(32, 549, 'Bill/0000142', 'paid', '2025-04-08 15:36:39'),
(33, 550, 'Bill/0000143', '[{\"type\":\"', '2025-04-08 15:37:20'),
(34, 550, 'Bill/0000143', 'paid', '2025-04-08 15:37:20'),
(35, 551, 'Bill/0000144', '[{\"type\":\"', '2025-04-08 15:40:28'),
(36, 551, 'Bill/0000144', 'paid', '2025-04-08 15:40:28'),
(37, 552, 'Bill/0000145', '[{\"type\":\"', '2025-04-08 15:49:14'),
(38, 552, 'Bill/0000145', 'paid', '2025-04-08 15:49:14'),
(39, 553, 'Bill/0000146', '[{\"type\":\"', '2025-04-08 15:56:53'),
(40, 553, 'Bill/0000146', 'paid', '2025-04-08 15:56:53'),
(41, 554, 'Bill/0000147', '[{\"type\":\"', '2025-04-08 15:59:24'),
(42, 554, 'Bill/0000147', 'paid', '2025-04-08 15:59:24'),
(43, 555, 'Bill/0000148', '[{\"type\":\"', '2025-04-08 16:00:56'),
(44, 555, 'Bill/0000148', 'paid', '2025-04-08 16:00:56'),
(45, 556, 'Bill/0000149', '[{\"type\":\"', '2025-04-08 16:03:57'),
(46, 556, 'Bill/0000149', 'paid', '2025-04-08 16:03:57'),
(47, 557, 'Bill/0000150', '[{\"type\":\"', '2025-04-08 16:06:10'),
(48, 557, 'Bill/0000150', 'paid', '2025-04-08 16:06:10'),
(49, 558, 'Bill/0000151', '[{\"type\":\"', '2025-04-08 16:12:54'),
(50, 558, 'Bill/0000151', 'paid', '2025-04-08 16:12:54'),
(51, 559, 'Bill/0000152', '[{\"type\":\"', '2025-04-08 16:57:44'),
(52, 559, 'Bill/0000152', 'paid', '2025-04-08 16:57:44'),
(53, 560, 'Bill/0000153', '[{\"type\":\"', '2025-04-08 17:07:28'),
(54, 560, 'Bill/0000153', 'paid', '2025-04-08 17:07:28'),
(55, 561, 'Bill/0000154', '[{\"type\":\"', '2025-04-08 17:10:33'),
(56, 561, 'Bill/0000154', 'paid', '2025-04-08 17:10:33'),
(57, 562, 'Bill/0000155', '[{\"type\":\"', '2025-05-08 11:49:18'),
(58, 562, 'Bill/0000155', 'paid', '2025-05-08 11:49:18'),
(59, 563, 'Bill/0000156', '[{\"type\":\"', '2025-05-08 11:49:45'),
(60, 563, 'Bill/0000156', 'paid', '2025-05-08 11:49:45'),
(61, 564, 'Bill/0000157', '[{\"type\":\"', '2025-05-15 12:40:55'),
(62, 564, 'Bill/0000157', 'paid', '2025-05-15 12:40:55'),
(63, 565, 'Bill/0000158', '[{\"type\":\"', '2025-05-15 13:30:44'),
(64, 565, 'Bill/0000158', 'paid', '2025-05-15 13:30:44'),
(65, 566, 'Bill/0000159', '[{\"type\":\"', '2025-05-16 14:28:56'),
(66, 566, 'Bill/0000159', 'paid', '2025-05-16 14:28:56'),
(67, 567, 'Bill/0000161', '[{\"type\":\"', '2025-08-26 09:25:25'),
(68, 567, 'Bill/0000161', 'paid', '2025-08-26 09:25:25');

-- --------------------------------------------------------

--
-- Table structure for table `pos_sales`
--

CREATE TABLE `pos_sales` (
  `id` int(11) NOT NULL,
  `invoice_number` varchar(50) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `discount_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `net_amount` decimal(10,2) NOT NULL,
  `payment_method` enum('cash','card','credit_card','credit','advance','cheque') NOT NULL,
  `cheque_number` varchar(50) DEFAULT NULL,
  `paid_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `change_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `credit_amount` decimal(10,2) DEFAULT 0.00,
  `advance_used` decimal(10,2) DEFAULT 0.00,
  `rep_id` int(11) NOT NULL,
  `sale_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(20) NOT NULL DEFAULT 'completed',
  `return_bill_number` varchar(50) DEFAULT NULL,
  `return_bill_amount` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pos_sales`
--

INSERT INTO `pos_sales` (`id`, `invoice_number`, `customer_id`, `customer_name`, `total_amount`, `discount_amount`, `net_amount`, `payment_method`, `cheque_number`, `paid_amount`, `change_amount`, `credit_amount`, `advance_used`, `rep_id`, `sale_date`, `status`, `return_bill_number`, `return_bill_amount`) VALUES
(1, 'INV202504030001', 1, 'Hasindu Nira', 1600.00, 0.00, 1600.00, 'cash', NULL, 1601.00, 1.00, 0.00, 0.00, 11, '2025-04-03 07:49:45', 'completed', NULL, 0.00),
(2, 'INV202504030002', 2, 'pasan', -3.50, 0.00, -3.50, 'cash', NULL, 500.00, 0.00, 0.00, 0.00, 11, '2025-04-03 08:40:14', 'completed', NULL, 0.00),
(3, 'INV202504030003', 1, 'Hasindu Nira', 250.00, 0.00, 250.00, 'cash', NULL, 250.00, 0.00, 0.00, 0.00, 11, '2025-04-03 08:45:23', 'completed', NULL, 0.00),
(4, 'INV202504030004', 1, 'Hasindu Nira', 200.00, 0.00, 200.00, 'cash', NULL, 200.00, 0.00, 0.00, 0.00, 11, '2025-04-03 10:01:56', 'completed', NULL, 0.00),
(5, 'INV202504030005', NULL, NULL, 500.00, 0.00, 500.00, 'cash', NULL, 500.00, 0.00, 0.00, 0.00, 11, '2025-04-03 10:07:43', 'completed', NULL, 0.00),
(6, 'INV202504030006', NULL, NULL, 250.00, 5.00, 245.00, 'cash', NULL, 245.00, 0.00, 0.00, 0.00, 11, '2025-04-03 10:13:06', 'completed', NULL, 0.00),
(7, 'INV202504040001', 8, 'Yenura Karunanayaka', 50.00, 0.00, 50.00, 'cash', NULL, 50.00, 100.00, 0.00, 50.00, 11, '2025-04-04 04:03:37', 'completed', NULL, 0.00),
(8, 'INV202504040002', 8, 'Yenura Karunanayaka', 50.00, 0.00, 50.00, 'cash', NULL, 0.00, 50.00, 0.00, 50.00, 11, '2025-04-04 04:10:29', 'completed', NULL, 0.00),
(9, 'INV202504040003', 2, 'pasan', 50.00, 0.00, 50.00, 'cash', NULL, 50.00, 100.00, 0.00, 50.00, 11, '2025-04-04 04:21:53', 'completed', NULL, 0.00),
(10, 'INV202504040004', 6, 'shan putha', 50.00, 0.00, 50.00, 'cash', NULL, 0.00, 50.00, 0.00, 50.00, 11, '2025-04-04 05:38:56', 'completed', NULL, 0.00),
(11, 'INV202504040005', 6, 'shan putha', 50.00, 0.00, 50.00, 'cash', NULL, 50.00, 100.00, 0.00, 50.00, 11, '2025-04-04 05:43:02', 'completed', NULL, 0.00),
(12, 'INV202504040006', 2, 'pasan', 50.00, 0.00, 50.00, 'cash', NULL, 50.00, 0.00, 0.00, 0.00, 11, '2025-04-04 05:53:04', 'completed', NULL, 0.00),
(13, 'INV202504040007', 4, 'Hasindu Niran ', 50.00, 0.00, 50.00, 'cash', NULL, 4.00, 0.00, 46.00, 0.00, 11, '2025-04-04 05:55:19', 'completed', NULL, 0.00),
(14, 'INV202504040008', 7, 'sahab', 10.00, 0.00, 10.00, 'cash', NULL, 0.00, 10.00, 0.00, 10.00, 11, '2025-04-04 08:11:56', 'completed', NULL, 0.00),
(15, 'INV202504040009', 7, 'sahab', 200.00, 0.00, 200.00, 'cash', NULL, 0.00, 200.00, 0.00, 200.00, 11, '2025-04-04 08:15:34', 'completed', NULL, 0.00),
(16, 'INV202504040010', 7, 'sahab', 3552.00, 200.00, 3352.00, 'cash', NULL, 1500.00, 0.00, 1852.00, 0.00, 11, '2025-04-04 08:18:51', 'completed', NULL, 0.00),
(17, 'INV202504040011', NULL, NULL, 0.00, 0.00, 0.00, 'cash', NULL, 0.00, 0.00, 0.00, 0.00, 11, '2025-04-04 08:33:53', 'completed', NULL, 0.00),
(18, 'INV202504040012', 7, 'sahab', 888.00, 44.40, 843.60, 'card', NULL, 843.60, 0.00, 0.00, 0.00, 11, '2025-04-04 10:16:30', 'completed', NULL, 0.00),
(19, 'INV202504040013', 7, 'sahab', 888.00, 0.00, 888.00, 'cash', NULL, 0.00, 0.00, 0.00, 888.00, 11, '2025-04-04 10:24:43', 'completed', NULL, 0.00),
(20, 'INV202504040014', 2, 'pasan', 888.00, 44.40, 843.60, 'cash', NULL, 1000.00, 256.40, 0.00, 100.00, 11, '2025-04-04 10:34:08', 'completed', NULL, 0.00),
(21, 'INV202504040015', 7, 'sahab', 888.00, 0.00, 888.00, 'cash', NULL, 0.00, 0.00, 0.00, 888.00, 11, '2025-04-04 12:35:40', 'completed', NULL, 0.00),
(22, 'INV202504040016', 1, 'Hasindu Nira', 888.00, 0.00, 888.00, 'cash', NULL, 1000.00, 112.00, 0.00, 0.00, 11, '2025-04-04 12:42:06', 'completed', NULL, 0.00),
(23, 'INV202504040017', 7, 'sahab', 1776.00, 0.00, 1776.00, 'credit', NULL, 0.00, 0.00, 1776.00, 0.00, 11, '2025-04-04 12:48:27', 'completed', NULL, 0.00),
(24, 'INV202504040018', 7, 'sahab', 888.00, 0.00, 888.00, '', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 12:58:04', 'completed', NULL, 0.00),
(25, 'INV202504040019', 7, 'sahab', 888.00, 0.00, 888.00, '', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 13:02:39', 'completed', NULL, 0.00),
(26, 'INV202504040020', 7, 'sahab', 888.00, 0.00, 888.00, '', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 13:06:53', 'completed', NULL, 0.00),
(27, 'INV202504040021', NULL, NULL, 888.00, 0.00, 888.00, '', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 13:12:11', 'completed', NULL, 0.00),
(28, 'INV202504040022', NULL, NULL, 888.00, 0.00, 888.00, '', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 13:33:45', 'completed', NULL, 0.00),
(29, 'INV202504040023', NULL, NULL, 888.00, 0.00, 888.00, '', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 14:24:49', 'completed', NULL, 0.00),
(30, 'INV202504040024', NULL, NULL, 888.00, 0.00, 888.00, '', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 14:26:47', 'completed', NULL, 0.00),
(31, 'INV202504040025', 7, 'sahab', 888.00, 0.00, 888.00, '', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 14:33:58', 'completed', NULL, 0.00),
(32, 'INV202504040026', 7, 'sahab', 888.00, 0.00, 888.00, 'credit_card', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 14:37:37', 'completed', NULL, 0.00),
(33, 'INV202504040027', 7, 'sahab', 888.00, 0.00, 888.00, '', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 14:39:00', 'completed', NULL, 0.00),
(34, 'INV202504040028', 7, 'sahab', 888.00, 0.00, 888.00, '', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 14:59:07', 'completed', NULL, 0.00),
(35, 'INV202504040029', 1, 'Hasindu Nira', 888.00, 0.00, 888.00, '', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 15:05:44', 'completed', NULL, 0.00),
(36, 'INV202504040030', 7, 'sahab', 888.00, 0.00, 888.00, 'cheque', NULL, 888.00, 0.00, 0.00, 0.00, 11, '2025-04-04 16:13:57', 'completed', NULL, 0.00),
(37, 'INV202504070001', 7, 'sahab', 888.00, 0.00, 888.00, 'cash', NULL, 2000.00, 1112.00, 0.00, 0.00, 11, '2025-04-07 07:15:16', 'completed', NULL, 0.00),
(38, 'INV202504070002', 1, 'Hasindu Nira', 0.00, 0.00, 0.00, 'cash', NULL, 988.00, 100.00, 0.00, 0.00, 11, '2025-04-07 07:24:52', 'completed', NULL, 0.00),
(39, 'INV202504080001', 7, 'sahab', 888.00, 0.00, 888.00, 'credit', NULL, 0.00, 0.00, 888.00, 0.00, 11, '2025-04-08 12:00:51', 'completed', NULL, 0.00),
(40, 'INV202504080002', 7, 'sahab', 0.00, 0.00, 0.00, 'credit', NULL, 0.00, 0.00, 0.00, 0.00, 11, '2025-04-08 12:01:41', 'completed', NULL, 0.00),
(41, 'INV202504080003', NULL, NULL, 10.00, 0.00, 10.00, 'cash', NULL, 100.00, 90.00, 0.00, 0.00, 11, '2025-04-08 12:06:30', 'completed', NULL, 0.00),
(42, 'INV202504080004', 7, 'sahab', 10.00, 0.00, 10.00, 'cash', NULL, 10.00, 0.00, 0.00, 0.00, 11, '2025-04-08 12:38:03', 'completed', NULL, 0.00),
(43, 'INV202504090001', 6, 'shan putha', 10.00, 0.00, 10.00, 'cash', NULL, 0.00, 0.00, 0.00, 10.00, 11, '2025-04-09 07:02:58', 'completed', NULL, 0.00),
(44, 'INV202504300001', NULL, NULL, 0.00, 0.00, 0.00, 'cash', NULL, 0.00, 0.00, 0.00, 0.00, 11, '2025-04-30 07:12:37', 'completed', NULL, 0.00),
(45, 'INV202504300002', NULL, NULL, 90.00, 0.00, 90.00, 'cash', NULL, 110.00, 0.00, 0.00, 0.00, 11, '2025-04-30 10:48:05', 'completed', NULL, 0.00),
(46, 'INV202504300003', NULL, NULL, 10.00, 0.00, 10.00, 'cash', NULL, 10.00, 10.00, 0.00, 0.00, 11, '2025-04-30 11:10:30', 'completed', NULL, 0.00),
(47, 'INV202504300004', NULL, NULL, 0.00, 0.00, 0.00, 'cash', NULL, 0.00, 90.00, 0.00, 0.00, 11, '2025-04-30 12:12:52', 'completed', 'RTN-20250430-3210', 100.00),
(48, 'INV202505080001', NULL, NULL, 100.00, 0.00, 100.00, 'cash', NULL, 250.00, 0.00, 0.00, 0.00, 11, '2025-05-08 05:02:43', 'completed', NULL, 0.00),
(49, 'INV202505080002', NULL, NULL, 10.00, 0.00, 10.00, 'cash', NULL, 10.00, 0.00, 0.00, 0.00, 11, '2025-05-08 08:34:33', 'completed', NULL, 0.00),
(50, 'INV202505090001', 1, 'Hasindu Nira', 10.00, 0.00, 10.00, 'credit', NULL, 10.00, 0.00, 0.00, 0.00, 11, '2025-05-09 01:47:53', 'completed', NULL, 0.00),
(51, 'INV202505090002', 1, 'Hasindu Nira', 10.00, 0.00, 10.00, 'credit', NULL, 10.00, 0.00, 0.00, 0.00, 11, '2025-05-09 01:49:59', 'completed', NULL, 0.00),
(52, 'INV202505090003', 1, 'Hasindu Nira', 10.00, 0.00, 10.00, 'credit', NULL, 10.00, 0.00, 0.00, 0.00, 11, '2025-05-09 02:17:46', 'completed', NULL, 0.00),
(53, 'INV202505130001', 9, 'Hasindu Niran', 10.00, 0.00, 10.00, 'cash', '', 10.00, 0.00, 0.00, 0.00, 11, '2025-05-13 09:02:31', 'completed', '', 0.00),
(54, 'INV202505130002', 9, 'Hasindu Niran', 10.00, 0.00, 10.00, 'cash', '', 10.00, 0.00, 0.00, 0.00, 11, '2025-05-13 14:17:09', 'completed', '', 0.00),
(56, 'INV202505130003', 9, 'Hasindu Niran', 10.00, 0.00, 10.00, 'cash', '0', 10.00, 0.00, 0.00, 0.00, 11, '2025-05-13 17:03:50', 'completed', '', 0.00),
(57, 'INV202505130004', 9, 'Hasindu Niran', 10.00, 0.00, 10.00, 'cash', '0', 0.00, 0.00, 0.00, 10.00, 11, '2025-05-13 17:22:15', 'completed', '', 0.00),
(58, 'INV202505140001', 9, 'Hasindu Niran', 918.00, 0.00, 918.00, 'cash', '0', 938.00, 0.00, 0.00, 0.00, 11, '2025-05-14 03:28:53', 'completed', '', 0.00),
(59, 'INV202505140002', 9, 'Hasindu Niran', 10.00, 0.00, 10.00, 'cash', '0', 20.00, 10.00, 0.00, 0.00, 11, '2025-05-14 03:30:15', 'completed', '', 0.00),
(60, 'INV202505140003', 9, 'Hasindu Niran', 0.00, 0.00, 0.00, 'cash', '0', 10.00, 0.00, 0.00, 0.00, 11, '2025-05-14 03:34:42', 'completed', '', 0.00),
(61, 'INV202505140004', 0, 'Walk-in Customer', 10.00, 0.00, 10.00, 'cash', '0', 20.00, 10.00, 0.00, 0.00, 11, '2025-05-14 04:15:20', 'completed', 'RTN-20250514-5604', 10.00),
(62, 'INV202505140005', 0, 'Walk-in Customer', 10.00, 0.00, 10.00, 'cash', '0', 10.00, 0.00, 0.00, 0.00, 11, '2025-05-14 04:17:59', 'completed', 'RTN-20250514-3697', 20.00),
(63, 'INV202505150001', 1, 'Hasindu Nira', 0.00, 5.00, -5.00, 'cash', '0', 100.00, 5.00, 0.00, 0.00, 11, '2025-05-15 06:45:38', 'completed', '', 0.00),
(64, 'INV202505150002', 0, 'Walk-in Customer', 100.00, 0.00, 100.00, 'credit_card', '0', 100.00, 0.00, 0.00, 0.00, 11, '2025-05-15 06:57:02', 'completed', 'RTN-20250515-6284', 100.00),
(65, 'INV202505160001', 4, 'Hasindu Niran', 10.00, 0.00, 10.00, 'cash', '0', 8.00, 0.00, 0.00, 0.00, 11, '2025-05-16 09:35:06', 'completed', 'RTN-20250516-7789', 2.00),
(66, 'INV202505160002', 4, 'Hasindu Niran', 10.00, 0.00, 10.00, 'cash', '0', 15.00, 5.00, 0.00, 0.00, 11, '2025-05-16 09:39:20', 'completed', 'RTN-20250516-4136', 5.00),
(67, 'INV202505230001', 3, 'Hasindu Niran f', 15.00, 0.00, 15.00, 'cash', '0', 20.00, 5.00, 0.00, 0.00, 11, '2025-05-23 04:13:48', 'completed', '', 0.00),
(70, 'INV202505230002', 0, 'Walk-in Customer', 6.00, 0.00, 6.00, 'cash', '0', 16.00, 10.00, 0.00, 0.00, 11, '2025-05-23 04:25:31', 'completed', '', 0.00),
(71, 'INV202505290001', 0, 'Walk-in Customer', 10.00, 0.00, 10.00, 'cash', '0', 10.00, 0.00, 0.00, 0.00, 11, '2025-05-29 05:08:23', 'completed', '', 0.00),
(72, 'INV202505290002', 0, 'Walk-in Customer', 20.00, 0.00, 20.00, 'cash', '0', 20.00, 0.00, 0.00, 0.00, 11, '2025-05-29 05:43:17', 'completed', '', 0.00),
(73, 'INV202505290003', 0, 'Walk-in Customer', -10.00, 0.00, -10.00, 'cash', '0', 10.00, 20.00, 0.00, 0.00, 11, '2025-05-29 06:00:01', 'completed', '', 0.00),
(74, 'INV202506130001', 4, 'Hasindu Niran', 6.00, 0.00, 6.00, 'cash', '0', 100.00, 94.00, 0.00, 0.00, 11, '2025-06-13 07:34:08', 'completed', '', 0.00),
(75, 'INV202506130002', 4, 'Hasindu Niran', 300.00, 50.00, 250.00, 'cash', '0', 1000.00, 450.00, 0.00, 0.00, 11, '2025-06-13 08:52:23', 'completed', '', 0.00),
(76, 'INV202506130003', 10, 'Rathna super', 250.00, 0.00, 250.00, 'cash', '0', 0.00, 0.00, 0.00, 0.00, 11, '2025-06-13 09:02:42', 'completed', 'RTN-20250613-2858', 300.00);

-- --------------------------------------------------------

--
-- Table structure for table `pos_sale_items`
--

CREATE TABLE `pos_sale_items` (
  `id` int(11) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `lorry_stock_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `quantity` int(11) NOT NULL,
  `free_quantity` int(11) NOT NULL DEFAULT 0,
  `unit_price` decimal(10,2) NOT NULL,
  `discount_percent` decimal(5,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pos_sale_items`
--

INSERT INTO `pos_sale_items` (`id`, `sale_id`, `lorry_stock_id`, `product_name`, `quantity`, `free_quantity`, `unit_price`, `discount_percent`, `discount_amount`, `subtotal`) VALUES
(1, 1, 2, 'Chilli Powder 250g', 4, 0, 400.00, 0.00, 0.00, 1600.00),
(2, 2, 3, 'Black Pepper Powder 100g', 0, 0, 50.00, 0.00, 0.00, 0.00),
(3, 3, 3, 'Black Pepper Powder 100g', 5, 0, 50.00, 0.00, 0.00, 250.00),
(4, 4, 3, 'Black Pepper Powder 100g', 4, 0, 50.00, 0.00, 0.00, 200.00),
(5, 5, 3, 'Black Pepper Powder 100g', 10, 4, 50.00, 0.00, 0.00, 500.00),
(6, 6, 3, 'Black Pepper Powder 100g', 5, 1, 50.00, 2.00, 5.00, 245.00),
(7, 7, 3, 'Black Pepper Powder 100g', 1, 0, 50.00, 0.00, 0.00, 50.00),
(8, 8, 3, 'Black Pepper Powder 100g', 1, 0, 50.00, 0.00, 0.00, 50.00),
(9, 9, 3, 'Black Pepper Powder 100g', 1, 0, 50.00, 0.00, 0.00, 50.00),
(10, 10, 3, 'Black Pepper Powder 100g', 1, 0, 50.00, 0.00, 0.00, 50.00),
(11, 11, 3, 'Black Pepper Powder 100g', 1, 0, 50.00, 0.00, 0.00, 50.00),
(12, 12, 3, 'Black Pepper Powder 100g', 1, 0, 50.00, 0.00, 0.00, 50.00),
(13, 13, 3, 'Black Pepper Powder 100g', 1, 0, 50.00, 0.00, 0.00, 50.00),
(14, 14, 6, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(15, 15, 3, 'Black Pepper Powder 100g', 4, 0, 50.00, 0.00, 0.00, 200.00),
(16, 16, 1, 'op90', 4, 1, 888.00, 0.00, 200.00, 3352.00),
(17, 17, 4, 'Black Pepper Powder 100g', 1, 0, 0.00, 0.00, 0.00, 0.00),
(18, 18, 1, 'op90', 1, 0, 888.00, 5.00, 44.40, 843.60),
(19, 19, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(20, 20, 1, 'op90', 1, 1, 888.00, 5.00, 44.40, 843.60),
(21, 21, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(22, 22, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(23, 23, 1, 'op90', 2, 0, 888.00, 0.00, 0.00, 1776.00),
(24, 24, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(25, 25, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(26, 26, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(27, 27, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(28, 28, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(29, 29, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(30, 30, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(31, 31, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(32, 32, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(33, 33, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(34, 34, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(35, 35, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(36, 36, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(37, 37, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(38, 38, 1, 'op90', 0, 0, 888.00, 0.00, 0.00, 0.00),
(39, 39, 1, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(40, 40, 4, 'Black Pepper Powder 100g', 0, 0, 0.00, 0.00, 0.00, 0.00),
(41, 41, 6, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(42, 42, 6, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(43, 43, 6, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(44, 44, 7, 'Chilli Powder 100g', 1, 0, 0.00, 0.00, 0.00, 0.00),
(45, 45, 6, 'you', 9, 0, 10.00, 0.00, 0.00, 90.00),
(46, 46, 6, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(47, 47, 6, 'you', 0, 0, 10.00, 0.00, 0.00, 0.00),
(48, 48, 9, 'Polyethene', 2, 0, 50.00, 0.00, 0.00, 100.00),
(49, 49, 6, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(50, 50, 6, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(51, 51, 6, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(52, 52, 6, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(53, 53, 0, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(54, 54, 0, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(55, 56, 0, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(56, 57, 0, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(57, 58, 0, 'you', 3, 0, 10.00, 0.00, 0.00, 30.00),
(58, 58, 0, 'op90', 1, 0, 888.00, 0.00, 0.00, 888.00),
(59, 59, 0, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(60, 60, 0, 'you', 0, 0, 10.00, 0.00, 0.00, 0.00),
(61, 61, 0, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(62, 62, 0, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(63, 63, 0, 'tommi', 0, 1, 100.00, 5.00, 0.00, 0.00),
(64, 64, 0, 'tommi', 1, 0, 100.00, 0.00, 0.00, 100.00),
(65, 65, 0, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(66, 66, 0, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(67, 67, 0, 'lamb', 5, 0, 3.00, 0.00, 0.00, 15.00),
(68, 70, 13, 'lamb', 1, 0, 6.00, 0.00, 0.00, 6.00),
(69, 71, 6, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(70, 72, 6, 'you', 2, 0, 10.00, 0.00, 0.00, 20.00),
(71, 73, 6, 'you', 1, 0, 10.00, 0.00, 0.00, 10.00),
(72, 74, 13, 'lamb', 1, 0, 6.00, 0.00, 0.00, 6.00),
(73, 75, 11, 'tommi', 2, 1, 100.00, 10.00, 0.00, 200.00),
(74, 75, 4, 'Black Pepper Powder 100g', 2, 0, 50.00, 0.00, 0.00, 100.00),
(75, 76, 4, 'Black Pepper Powder 100g', 5, 0, 50.00, 0.00, 0.00, 250.00);

-- --------------------------------------------------------

--
-- Table structure for table `production_orders`
--

CREATE TABLE `production_orders` (
  `id` int(11) NOT NULL,
  `production_order_id` varchar(255) NOT NULL,
  `produced_date` date NOT NULL,
  `input_amount` float NOT NULL,
  `output_amount` float NOT NULL,
  `number_item_variations` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `production_orders`
--

INSERT INTO `production_orders` (`id`, `production_order_id`, `produced_date`, `input_amount`, `output_amount`, `number_item_variations`) VALUES
(1, 'PRD/20250220193157514', '2025-02-20', 10, 10002.5, 2),
(2, 'PRD/20250220200422261', '2025-02-20', 1, 1, 1),
(3, 'PRD/20250220200552295', '2025-02-20', 1, 1, 1),
(4, 'PRD/20250220200903231', '2025-02-20', 1, 1, 1),
(5, 'PRD/20250220201626870', '2025-02-20', 1, 1, 1),
(6, 'PRD/20250220201800662', '2025-02-20', 1, 1, 1),
(7, 'PRD/20250220205632917', '2025-02-20', 1, 1, 1),
(8, 'PRD/20250220205847577', '2025-02-20', 1, 1, 1),
(9, 'PRD/20250220210131217', '2025-02-20', 1, 1, 1),
(10, 'PRD/20250221091325254', '2025-02-21', 1, 7.5, 1),
(11, 'PRD/20250221092302784', '2025-02-21', 1, 8.5, 1),
(12, 'PRD/20250221170049618', '2025-02-21', 1, 1, 1),
(13, 'PRD/20250221170220731', '2025-02-21', 1, 1, 1),
(14, 'PRD/20250221172835469', '2025-02-21', 1, 1, 1),
(15, 'PRD/20250221173000692', '2025-02-21', 1, 1, 1),
(16, 'PRD/20250222003756909', '2025-02-22', 1, 1, 1),
(17, 'PRD/20250222005722554', '2025-02-22', 1, 1, 1),
(18, 'PRD/20250222005856866', '2025-02-22', 1, 0.4, 1),
(19, 'PRD/20250222012817671', '2025-02-22', 1, 1, 1),
(20, 'PRD/20250222012956172', '2025-02-22', 1, 1, 1),
(21, 'PRD/20250331101508323', '2025-03-31', 8, 8, 1),
(22, 'PRD/20250515151351944', '2025-05-15', 1, 0.025, 1),
(23, 'PRD/20250515165925125', '2025-05-15', 5, 0.255, 1),
(24, 'PRD/20250515181344734', '2025-05-15', 1, 0.055, 1),
(25, 'PRD/20250515182740621', '2025-05-15', 1, 0.1, 1),
(26, 'PRD/20250515183505610', '2025-05-15', 1, 1, 1),
(27, 'PRD/20250516084124504', '2025-05-16', 1, 0.5, 1),
(28, 'PRD/20250516090932362', '2025-05-16', 1, 0.5, 1),
(29, 'PRD/20250516091450842', '2025-05-16', 1, 0.4, 1),
(30, 'PRD/20250516091606258', '2025-05-16', 1, 0.3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `production_order_items`
--

CREATE TABLE `production_order_items` (
  `id` int(11) NOT NULL,
  `production_order_id` varchar(255) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `barcode` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_weight` float NOT NULL,
  `price` float NOT NULL,
  `total_weight` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `production_order_items`
--

INSERT INTO `production_order_items` (`id`, `production_order_id`, `item_name`, `barcode`, `quantity`, `unit_weight`, `price`, `total_weight`) VALUES
(24, 'PRD/20250221170049618', 'Chilli Powder 100g', 'ch12345', 10, 100, 200, 1),
(25, 'PRD/20250221170220731', 'Chilli Powder 250g', 'ch12345', 10, 100, 12345, 1),
(26, 'PRD/20250221172835469', 'Chilli Powder 100g', 'ch12345', 10, 100, 300, 1),
(27, 'PRD/20250221173000692', 'Chilli Powder 100g', 'ch12345', 10, 100, 9876, 1),
(28, 'PRD/20250222003756909', 'Chilli Powder 100g', 'ch12345', 10, 100, 3333, 1),
(29, 'PRD/20250222005722554', 'test1', 'test1', 10, 100, 6666, 1),
(30, 'PRD/20250222005856866', 'op90', 'op90', 2, 200, 888, 0.4),
(31, 'PRD/20250222012817671', 'test1', 'test1', 10, 100, 121212, 1),
(32, 'PRD/20250222012956172', 'test1', 'test1', 10, 100, 333, 1),
(33, 'PRD/20250331101508323', 'Chilli pieces 100g', 'ch12345', 80, 100, 100, 8),
(34, 'PRD/20250515151351944', 'supun', '118042048', 5, 5, 45, 0.025),
(35, 'PRD/20250515165925125', 'lip', '118042048', 51, 5, 45, 0.255),
(36, 'PRD/20250515181344734', 'tommi', '118042048', 5, 11, 100, 0.055),
(37, 'PRD/20250515182740621', 'tommi', '118042048', 50, 2, 50, 0.1),
(38, 'PRD/20250515183505610', 'tashi dhoni', '400222591', 10, 100, 50, 1),
(39, 'PRD/20250516084124504', 'tashi dhoni', '400222591', 5, 100, 5, 0.5),
(40, 'PRD/20250516090932362', 'tashi dhoni', '400222591', 5, 100, 5, 0.5),
(41, 'PRD/20250516091450842', 'tashi dhoni', '400222591', 4, 100, 5, 0.4),
(42, 'PRD/20250516091606258', 'tashi dhoni', '400222591', 3, 100, 56, 0.3);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `item_code` varchar(50) NOT NULL,
  `item_code_type` varchar(50) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `sinhala_name` varchar(255) DEFAULT NULL,
  `our_price` decimal(10,2) NOT NULL,
  `maximum_retail_price` decimal(10,2) NOT NULL,
  `wholesale_price` decimal(10,2) NOT NULL,
  `image_path` varchar(250) DEFAULT NULL,
  `mother_item_des` varchar(200) NOT NULL,
  `child_item_des` varchar(200) NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category`, `item_code`, `item_code_type`, `product_name`, `sinhala_name`, `our_price`, `maximum_retail_price`, `wholesale_price`, `image_path`, `mother_item_des`, `child_item_des`, `branch`) VALUES
(255, 'chillies', 'ch12345', 'manual', 'Chilli Powder 100g', 'මිරිස් කුඩු 100g', 260.00, 0.00, 0.00, 'uploads/67b583c58d0ff.jpg', '', '', 'main store'),
(256, 'chillies', 'ch12345', 'manual', 'Chilli Powder 250g', 'මිරිස් කුඩු 250g', 550.00, 0.00, 0.00, 'uploads/67b5859587fb6.jpg', '', '', 'main store'),
(257, 'chillies', 'ch12345', 'manual', 'Chilli pieces 100g', 'මිරිස් කෑලි 100g', 550.00, 0.00, 0.00, 'uploads/67b5860c18eef.jpg', '', '', 'main store'),
(258, 'pepper', 'pp12345', 'manual', 'Black Pepper Powder 100g', 'කළු ගම්මිරිස් කුඩු 100g', 520.00, 0.00, 0.00, 'uploads/67b5877c50ff8.jpg', '', '', 'main store'),
(259, 'curry powder', 'cp12345', 'manual', 'Roasted Curry powder 100g', 'බැදපු තුනපහ කුඩු 100g', 520.00, 0.00, 0.00, 'uploads/67b587ecdc5a1.jpg', '', '', 'main store'),
(261, 'chillies', 'gi12345', 'manual', 'gihan', 'gihan', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(262, 'chillies', 'mi9876', 'manual', 'rty', 'rty', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(263, 'chillies', 'yu6543', 'manual', 'you', 'you', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(264, 'chillies', 'ch12345', 'manual', 'Chilli pieces 750', 'Chilli pieces 750', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(265, '', '727022818', 'auto', '', '', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(266, 'chillies', 'gh5432', 'manual', 'asd', 'asd', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(267, 'chillies', 'ch12345', 'manual', 'chilies', 'chilies', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(268, 'chillies', 'fg1212', 'manual', 'Dhal', 'Dhal', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(269, 'chillies', 'test1', 'manual', 'test1', 'test1', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(270, 'chillies', 'op90', 'manual', 'op90', 'op90', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(271, '', '364037302', 'auto', 'Polyethene', '', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(272, '', '118042048', 'auto', 'tommi', '', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(273, '', '400222591', 'auto', 'tashi dhoni', '', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(274, 'pepper', '552670529', 'auto', 'lamb', 'lamb', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(275, '', '576853115', 'auto', 'sahan', 'sahan', 0.00, 0.00, 0.00, NULL, '', '', 'main store'),
(276, '', 'MH', 'manual', 'miyhi', 'miyhi', 0.00, 0.00, 0.00, NULL, '', '', 'main store');

-- --------------------------------------------------------

--
-- Table structure for table `promotions`
--

CREATE TABLE `promotions` (
  `id` int(11) NOT NULL,
  `product_barcode` varchar(50) NOT NULL,
  `buy_quantity` int(11) NOT NULL,
  `free_quantity` int(11) NOT NULL,
  `promo_type` varchar(50) NOT NULL,
  `discount_percentage` decimal(5,2) DEFAULT NULL,
  `discount_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_items`
--

CREATE TABLE `purchase_items` (
  `id` int(11) NOT NULL,
  `bill_id` varchar(255) NOT NULL,
  `stock_id` varchar(255) NOT NULL,
  `product_barcode` varchar(255) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `price` decimal(7,2) NOT NULL,
  `purchase_qty` int(11) NOT NULL,
  `discount_percentage` decimal(5,2) DEFAULT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `purchased_date` date NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_items`
--

INSERT INTO `purchase_items` (`id`, `bill_id`, `stock_id`, `product_barcode`, `product_name`, `price`, `purchase_qty`, `discount_percentage`, `subtotal`, `purchased_date`, `branch`) VALUES
(526, 'Bill/0000005', '10006', 'ch12345', 'Chilli Powder 100g', 310.00, 1, 0.00, 310.00, '2025-02-20', 'main store'),
(527, 'Bill/0000007', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-20', 'main store'),
(528, 'Bill/0000008', '10006', 'ch12345', 'Chilli Powder 100g', 310.00, 1, 0.00, 310.00, '2025-02-20', 'main store'),
(529, 'Bill/0000009', '10002', 'ch12345', 'Chilli Powder 100g', 450.00, 1, 0.00, 450.00, '2025-02-20', 'main store'),
(530, 'Bill/0000010', '10007', 'pp12345', 'Black Pepper Powder 100g', 500.00, 1, 0.00, 500.00, '2025-02-20', 'main store'),
(531, 'Bill/0000012', '10003', 'pp12345', 'Black Pepper Powder 100g', 520.00, 2, 0.00, 1040.00, '2025-02-20', 'main store'),
(532, 'Bill/0000013', '10003', 'pp12345', 'Black Pepper Powder 100g', 520.00, 1, 0.00, 520.00, '2025-02-20', 'main store'),
(533, 'Bill/0000016', '10009', 'cp12345', 'Roasted Curry powder 100g', 370.00, 1, 0.00, 370.00, '2025-02-20', 'main store'),
(534, 'Bill/0000017', '10004', 'cp12345', 'Roasted Curry powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-20', 'main store'),
(535, 'Bill/0000018', '10012', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-20', 'main store'),
(536, 'Bill/0000018', '10006', 'ch12345', 'Chilli Powder 100g', 310.00, 1, 0.00, 310.00, '2025-02-20', 'main store'),
(537, 'Bill/0000018', '10002', 'ch12345', 'Chilli Powder 100g', 450.00, 1, 0.00, 450.00, '2025-02-20', 'main store'),
(538, 'Bill/0000022', '20', 'mn7665', 'test', 1000.00, 2, 0.00, 2000.00, '2025-02-21', 'main store'),
(539, 'Bill/0000019', '10008', 'ch12345', 'Chilli Powder 250g', 430.00, 1, 0.00, 430.00, '2025-02-21', 'main store'),
(540, 'Bill/0000021', '18', 'lk9089', 'Chilli Powder 100g', 700.00, 10, 0.00, 7000.00, '2025-02-21', 'test'),
(541, 'Bill/0000023', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-21', 'main store'),
(542, 'Bill/0000023', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-21', 'main store'),
(543, 'Bill/0000024', '10002', 'ch12345', 'Chilli Powder 100g', 450.00, 1, 0.00, 450.00, '2025-02-21', 'main store'),
(544, 'Bill/0000025', '10017', 'ch12345', 'Chilli Powder 100g', 275.00, 1, 0.00, 275.00, '2025-02-21', 'test'),
(545, 'Bill/0000026', '10017', 'ch12345', 'Chilli Powder 100g', 275.00, 1, 0.00, 275.00, '2025-02-21', 'test'),
(546, 'Bill/0000001', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-25', 'main store'),
(547, 'Bill/0000001', '10006', 'ch12345', 'Chilli Powder 100g', 310.00, 1, 0.00, 310.00, '2025-02-25', 'main store'),
(548, 'Bill/0000003', '10017', 'ch12345', 'Chilli Powder 100g', 275.00, 1, 0.00, 275.00, '2025-02-26', 'test'),
(549, 'Bill/0000004', '10025', 'ch12345', 'Chilli Powder 100g', 450.00, 1, 0.00, 450.00, '2025-02-26', 'test'),
(550, 'Bill/0000005', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-26', 'main store'),
(551, 'Bill/0000006', '10002', 'ch12345', 'Chilli Powder 100g', 450.00, 1, 0.00, 450.00, '2025-02-26', 'main store'),
(552, 'Bill/0000007', '10002', 'ch12345', 'Chilli Powder 100g', 450.00, 1, 0.00, 450.00, '2025-02-26', 'main store'),
(553, 'Bill/0000009', '10025', 'ch12345', 'Chilli Powder 100g', 450.00, 1, 0.00, 450.00, '2025-02-26', 'test'),
(554, 'Bill/0000126', '10004', 'AS5', 'Araliya samba', 1800.00, 1, 0.00, 1800.00, '2025-02-26', 'main store'),
(555, 'Bill/0000127', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-26', 'main store'),
(556, 'Bill/0000128', '10002', 'ch12345', 'Chilli Powder 100g', 450.00, 1, 0.00, 450.00, '2025-02-26', 'main store'),
(557, 'Bill/0000129', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-26', 'main store'),
(558, 'Bill/0000130', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-26', 'main store'),
(559, 'Bill/0000131', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-27', 'main store'),
(560, 'Bill/0000132', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-27', 'main store'),
(561, 'Bill/0000133', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-27', 'main store'),
(562, 'Bill/0000134', '10002', 'ch12345', 'Chilli Powder 100g', 450.00, 1, 0.00, 450.00, '2025-02-27', 'main store'),
(563, 'Bill/0000135', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-02-27', 'main store'),
(564, 'Bill/0000136', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-03-04', 'main store'),
(565, 'Bill/0000138', '10006', 'ch12345', 'Chilli Powder 100g', 310.00, 2, 0.00, 620.00, '2025-03-04', 'main store'),
(566, 'Bill/0000136', '10024', 'ch12345', 'Chilli Powder 100g', 310.00, 2, 0.00, 620.00, '2025-03-31', 'main store'),
(567, 'Bill/0000137', '10012', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-04-01', 'main store'),
(568, 'Bill/0000137', '10008', 'ch12345', 'Chilli Powder 250g', 430.00, 1, 0.00, 430.00, '2025-04-01', 'main store'),
(569, 'Bill/0000137', '10002', 'ch12345', 'Chilli Powder 100g', 450.00, 1, 0.00, 450.00, '2025-04-01', 'main store'),
(570, 'Bill/0000138', '10001', 'ch12345', 'Chilli Powder 100g', 300.00, 1, 0.00, 300.00, '2025-04-08', 'main store'),
(571, 'Bill/0000139', '10008', 'ch12345', 'Chilli Powder 250g', 430.00, 1, 0.00, 430.00, '2025-04-08', 'main store'),
(572, 'Bill/0000140', '10006', 'ch12345', 'Chilli Powder 100g', 310.00, 1, 0.00, 310.00, '2025-04-08', 'main store'),
(573, 'Bill/0000141', '10021', 'op90', 'op90', 888.00, 1, 0.00, 888.00, '2025-04-08', 'main store'),
(574, 'Bill/0000142', '10021', 'op90', 'op90', 888.00, 1, 0.00, 888.00, '2025-04-08', 'main store'),
(575, 'Bill/0000143', '10021', 'op90', 'op90', 888.00, 1, 0.00, 888.00, '2025-04-08', 'main store'),
(576, 'Bill/0000144', '10021', 'op90', 'op90', 888.00, 1, 0.00, 888.00, '2025-04-08', 'main store'),
(577, 'Bill/0000145', '10003', 'pp12345', 'Black Pepper Powder 100g', 520.00, 1, 0.00, 520.00, '2025-04-08', 'main store'),
(578, 'Bill/0000146', '10003', 'pp12345', 'Black Pepper Powder 100g', 520.00, 1, 0.00, 520.00, '2025-04-08', 'main store'),
(579, 'Bill/0000147', '10021', 'op90', 'op90', 888.00, 1, 0.00, 888.00, '2025-04-08', 'main store'),
(580, 'Bill/0000148', '10021', 'op90', 'op90', 888.00, 1, 0.00, 888.00, '2025-04-08', 'main store'),
(581, 'Bill/0000149', '10003', 'pp12345', 'Black Pepper Powder 100g', 520.00, 1, 0.00, 520.00, '2025-04-08', 'main store'),
(582, 'Bill/0000150', '10003', 'pp12345', 'Black Pepper Powder 100g', 520.00, 1, 5.00, 494.00, '2025-04-08', 'main store'),
(583, 'Bill/0000151', '10021', 'op90', 'op90', 888.00, 1, 0.00, 888.00, '2025-04-08', 'main store'),
(584, 'Bill/0000152', '10024', 'ch12345', 'Chilli Powder 100g', 310.00, 1, 0.00, 310.00, '2025-04-08', 'main store'),
(585, 'Bill/0000153', '10021', 'op90', 'op90', 888.00, 1, 0.00, 888.00, '2025-04-08', 'main store'),
(586, 'Bill/0000154', '10003', 'pp12345', 'Black Pepper Powder 100g', 520.00, 1, 0.00, 520.00, '2025-04-08', 'main store'),
(587, 'Bill/0000155', '10029', '364037302', 'Polyethene', 50.00, 1, 0.00, 50.00, '2025-05-08', 'main store'),
(588, 'Bill/0000156', '10029', '364037302', 'Polyethene', 50.00, 1, 0.00, 50.00, '2025-05-15', 'main store'),
(589, 'Bill/0000157', '10031', '118042048', 'tommi', 100.00, 1, 0.00, 100.00, '2025-05-15', 'main store'),
(590, 'Bill/0000158', '10031', '118042048', 'tommi', 100.00, 1, 0.00, 100.00, '2025-05-15', 'main store'),
(591, 'Bill/0000159', '10034', '400222591', 'tashi dhoni', 50.00, 1, 0.00, 50.00, '2025-05-16', 'main store'),
(592, 'Bill/0000161', '10039', 'MH', 'miyhi', 502.00, 1, 0.00, 502.00, '2025-08-26', 'main store');

-- --------------------------------------------------------

--
-- Table structure for table `raw_items`
--

CREATE TABLE `raw_items` (
  `id` int(11) NOT NULL,
  `item_code` varchar(50) NOT NULL,
  `item_code_type` varchar(50) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `available_stock` decimal(10,2) NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `raw_items`
--

INSERT INTO `raw_items` (`id`, `item_code`, `item_code_type`, `product_name`, `available_stock`, `branch`) VALUES
(262, '195162696', 'auto', 'abcd', 888.00, 'main store'),
(264, '911755699', 'auto', 'pol leli', 5.00, 'main store'),
(265, '806132916', 'auto', 'supun putha', 5.00, 'main store'),
(266, '850636420', 'auto', 'nil', 12.00, 'main store');

-- --------------------------------------------------------

--
-- Table structure for table `refunded_bill_items`
--

CREATE TABLE `refunded_bill_items` (
  `id` int(11) NOT NULL,
  `bill_id` varchar(50) NOT NULL,
  `customer_id` varchar(50) NOT NULL,
  `stock_id` varchar(50) NOT NULL,
  `product_barcode` varchar(50) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `return_quantity` int(11) NOT NULL,
  `refund_amount` decimal(10,2) NOT NULL,
  `refund_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rep_payments`
--

CREATE TABLE `rep_payments` (
  `id` int(11) NOT NULL,
  `invoice_number` varchar(50) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` enum('cash','card','credit_card','credit','advance','cheque') NOT NULL,
  `cheque_num` varchar(50) DEFAULT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `rep_id` int(11) NOT NULL,
  `branch` varchar(100) NOT NULL DEFAULT 'main',
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rep_payments`
--

INSERT INTO `rep_payments` (`id`, `invoice_number`, `customer_id`, `customer_name`, `amount`, `payment_method`, `cheque_num`, `payment_date`, `rep_id`, `branch`, `notes`) VALUES
(1, 'INV202504030002', 2, 'pasan', 500.00, 'cash', NULL, '2025-04-03 08:40:14', 11, 'main', 'Sale payment'),
(2, 'INV202504030003', 1, 'Hasindu Nira', 250.00, 'cash', NULL, '2025-04-03 08:45:23', 11, 'main', 'Sale payment'),
(3, 'INV202504030004', 1, 'Hasindu Nira', 200.00, 'cash', NULL, '2025-04-03 10:01:56', 11, 'main', 'Sale payment'),
(4, 'INV202504040001', 8, 'Yenura Karunanayaka', 50.00, 'cash', NULL, '2025-04-04 04:03:37', 11, 'main', 'Sale payment'),
(5, 'INV202504040002', 8, 'Yenura Karunanayaka', 0.00, 'cash', NULL, '2025-04-04 04:10:29', 11, 'main', 'Sale payment'),
(6, 'INV202504040003', 2, 'pasan', 50.00, 'cash', NULL, '2025-04-04 04:21:53', 11, 'main', 'Sale payment'),
(7, 'INV202504040004', 6, 'shan putha', 0.00, 'cash', NULL, '2025-04-04 05:38:56', 11, 'main', 'Sale payment'),
(8, 'INV202504040005', 6, 'shan putha', 50.00, 'cash', NULL, '2025-04-04 05:43:02', 11, 'main', 'Sale payment'),
(9, 'INV202504040006', 2, 'pasan', 50.00, 'cash', NULL, '2025-04-04 05:53:04', 11, 'main', 'Sale payment'),
(10, 'INV202504040007', 4, 'Hasindu Niran ', 4.00, 'cash', NULL, '2025-04-04 05:55:19', 11, 'main', 'Sale payment'),
(11, 'INV202504040008', 7, 'sahab', 0.00, 'cash', NULL, '2025-04-04 08:11:56', 11, 'main', 'Sale payment'),
(12, 'INV202504040009', 7, 'sahab', 0.00, 'cash', NULL, '2025-04-04 08:15:34', 11, 'main', 'Sale payment'),
(13, 'INV202504040010', 7, 'sahab', 1500.00, 'cash', NULL, '2025-04-04 08:18:51', 11, 'main', 'Sale payment'),
(14, 'INV202504040012', 7, 'sahab', 843.60, 'cash', NULL, '2025-04-04 10:16:30', 11, 'main', 'Sale payment'),
(15, 'INV202504040013', 7, 'sahab', 0.00, 'cash', NULL, '2025-04-04 10:24:43', 11, 'main', 'Sale payment'),
(16, 'INV202504040014', 2, 'pasan', 1000.00, 'cash', NULL, '2025-04-04 10:34:08', 11, 'main', 'Sale payment'),
(17, 'INV202504040015', 7, 'sahab', 0.00, 'cash', NULL, '2025-04-04 12:35:40', 11, 'main', 'Sale payment'),
(18, 'INV202504040016', 1, 'Hasindu Nira', 1000.00, 'cash', NULL, '2025-04-04 12:42:06', 11, 'main', 'Sale payment'),
(19, 'INV202504040017', 7, 'sahab', 0.00, 'credit', NULL, '2025-04-04 12:48:27', 11, 'main', 'Sale payment'),
(20, 'INV202504040018', 7, 'sahab', 888.00, '', NULL, '2025-04-04 12:58:04', 11, 'main', 'Sale payment'),
(21, 'INV202504040019', 7, 'sahab', 888.00, 'cheque', NULL, '2025-04-04 13:02:39', 11, 'main', 'Sale payment'),
(22, 'INV202504040020', 7, 'sahab', 888.00, 'cheque', '7850', '2025-04-04 13:06:53', 11, 'main', 'Sale payment'),
(23, 'INV202504040025', 7, 'sahab', 888.00, 'cheque', '8926', '2025-04-04 14:33:58', 11, 'main', 'Sale payment'),
(24, 'INV202504040026', 7, 'sahab', 888.00, 'credit_card', NULL, '2025-04-04 14:37:37', 11, 'main', 'Sale payment'),
(25, 'INV202504040027', 7, 'sahab', 888.00, 'cheque', '6589', '2025-04-04 14:39:00', 11, 'main', 'Sale payment'),
(26, 'INV202504040028', 7, 'sahab', 888.00, 'cheque', '565', '2025-04-04 14:59:07', 11, 'main', 'Sale payment'),
(27, 'INV202504040029', 1, 'Hasindu Nira', 888.00, 'cheque', '9568', '2025-04-04 15:05:44', 11, 'main', 'Sale payment'),
(28, 'INV202504040030', 7, 'sahab', 888.00, 'cheque', '6956', '2025-04-04 16:13:57', 11, 'main', 'Sale payment'),
(29, 'INV202504070001', 7, 'sahab', 2000.00, 'cash', NULL, '2025-04-07 07:15:16', 11, 'main', 'Sale payment'),
(30, 'INV202504070002', 1, 'Hasindu Nira', 988.00, 'cash', NULL, '2025-04-07 07:24:52', 11, 'main store', 'Sale payment'),
(31, 'INV202504080001', 7, 'sahab', 0.00, 'credit', NULL, '2025-04-08 12:00:51', 11, 'main store', 'Sale payment'),
(32, 'INV202504080002', 7, 'sahab', 0.00, 'credit', NULL, '2025-04-08 12:01:41', 11, 'main store', 'Sale payment'),
(33, 'INV202504080004', 7, 'sahab', 10.00, 'cash', NULL, '2025-04-08 12:38:03', 11, 'main store', 'Sale payment'),
(34, 'INV202504090001', 6, 'shan putha', 0.00, 'cash', NULL, '2025-04-09 07:02:58', 11, 'main store', 'Sale payment'),
(35, 'INV202505090001', 1, 'Hasindu Nira', 10.00, 'credit', NULL, '2025-05-09 01:47:53', 11, 'main store', 'Sale payment'),
(36, 'INV202505090002', 1, 'Hasindu Nira', 10.00, 'credit', NULL, '2025-05-09 01:49:59', 11, 'main store', 'Sale payment'),
(37, 'INV202505090003', 1, 'Hasindu Nira', 10.00, 'credit', NULL, '2025-05-09 02:17:46', 11, 'main store', 'Sale payment');

-- --------------------------------------------------------

--
-- Table structure for table `returns`
--

CREATE TABLE `returns` (
  `id` int(11) NOT NULL,
  `return_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `total_amount` decimal(10,2) NOT NULL,
  `supplier_id` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `returns`
--

INSERT INTO `returns` (`id`, `return_date`, `total_amount`, `supplier_id`) VALUES
(10, '2025-04-09 14:21:06', 888.00, '2'),
(11, '2025-04-28 09:03:56', 380.00, '2');

-- --------------------------------------------------------

--
-- Table structure for table `return_collections`
--

CREATE TABLE `return_collections` (
  `id` int(11) NOT NULL,
  `return_bill_number` varchar(20) NOT NULL,
  `original_invoice_number` varchar(20) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `reason` varchar(100) NOT NULL,
  `notes` text DEFAULT NULL,
  `rep_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `used_in_invoice` varchar(50) DEFAULT NULL,
  `used_date` datetime DEFAULT NULL,
  `approval_status` varchar(20) DEFAULT 'pending',
  `processed_by` int(11) DEFAULT NULL,
  `processed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `return_collections`
--

INSERT INTO `return_collections` (`id`, `return_bill_number`, `original_invoice_number`, `sale_id`, `customer_id`, `customer_name`, `total_amount`, `reason`, `notes`, `rep_id`, `created_at`, `used_in_invoice`, `used_date`, `approval_status`, `processed_by`, `processed_at`) VALUES
(1, 'RTN-20250430-3210', 'INV202504030002', 2, 2, 'pasan', 100.00, 'Expired Product', '', 11, '2025-04-30 08:09:40', 'INV202504300004', '2025-04-30 17:42:52', 'approved', 5, '2025-05-08 10:23:59'),
(2, 'RTN-20250430-7786', 'INV202504030002', 2, 2, 'pasan', 50.00, 'Customer Dissatisfied', '', 11, '2025-04-30 08:10:47', NULL, NULL, 'approved', 5, '2025-05-08 13:15:16'),
(3, 'RTN-20250430-2001', 'INV202504030002', 2, 2, 'pasan', 50.00, 'Customer Dissatisfied', '', 11, '2025-04-30 08:18:16', NULL, NULL, 'approved', 5, '2025-05-08 13:09:03'),
(4, 'RTN-20250508-6525', 'INV202504300004', 47, NULL, 'Walk-in Customer', 10.00, 'Damaged Product', '', 11, '2025-05-08 03:42:29', NULL, NULL, 'approved', 5, '2025-05-08 13:08:47'),
(5, 'RTN-20250508-6412', 'INV202504070002', 38, 1, 'Hasindu Nira', 888.00, 'Damaged Product', '', 11, '2025-05-08 03:45:58', NULL, NULL, 'approved', 5, '2025-05-08 12:54:42'),
(6, 'RTN-20250508-8097', 'INV202504080002', 40, 7, 'sahab', 0.00, 'Damaged Product', '', 11, '2025-05-08 03:52:39', NULL, NULL, 'rejected', 5, '2025-05-08 12:45:44'),
(7, 'RTN-20250508-1365', 'INV202504300002', 45, NULL, 'Walk-in Customer', 10.00, 'Customer Dissatisfied', '', 11, '2025-05-08 04:04:04', NULL, NULL, 'approved', 5, '2025-05-08 11:52:59'),
(8, 'RTN-20250508-3232', 'INV202505080001', 48, NULL, 'Walk-in Customer', 150.00, 'Customer Dissatisfied', '', 11, '2025-05-08 05:04:10', NULL, NULL, 'rejected', 5, '2025-05-08 12:31:02'),
(9, 'RTN-20250508-6473', 'INV202504030002', 2, 2, 'pasan', 50.00, 'Damaged Product', '', 11, '2025-05-08 12:31:27', NULL, NULL, 'pending', NULL, NULL),
(10, 'RTN-20250508-9475', 'INV202504030002', 2, 2, 'pasan', 50.00, 'Damaged Product', '', 11, '2025-05-08 12:41:05', NULL, NULL, 'pending', NULL, NULL),
(11, 'RTN-20250508-1614', 'INV202504030002', 2, 2, 'pasan', 50.00, 'Damaged Product', '', 11, '2025-05-08 12:52:02', NULL, NULL, 'pending', NULL, NULL),
(12, 'RTN-20250514-3697', 'INV202505140001', 58, 9, 'Hasindu Niran', 20.00, 'Customer Dissatisfied', '', 11, '2025-05-14 03:32:47', 'INV202505140005', '2025-05-14 09:47:59', 'pending', NULL, NULL),
(13, 'RTN-20250514-5604', 'INV202505140003', 60, 9, 'Hasindu Niran', 10.00, 'Damaged Product', '', 11, '2025-05-14 03:55:20', 'INV202505140004', '2025-05-14 09:45:20', 'pending', NULL, NULL),
(14, 'RTN-20250514-8900', 'INV202504300002', 45, NULL, 'Walk-in Customer', 10.00, 'Wrong Product', '', 11, '2025-05-14 10:06:02', NULL, NULL, 'approved', 5, '2025-05-15 10:52:30'),
(15, 'RTN-20250514-3769', 'INV202504030002', 2, 2, 'pasan', 90.00, 'Customer Dissatisfied', '', 11, '2025-05-14 10:18:37', NULL, NULL, 'pending', NULL, NULL),
(16, 'RTN-20250515-6284', 'INV202505150001', 63, 1, 'Hasindu Nira', 100.00, 'Wrong Product', '', 11, '2025-05-15 06:46:33', 'INV202505150002', '2025-05-15 12:27:02', 'pending', NULL, NULL),
(17, 'RTN-20250516-4520', 'INV202504030002', 2, 2, 'pasan', 1.00, 'Wrong Product', '', 11, '2025-05-16 06:47:54', NULL, NULL, 'pending', NULL, NULL),
(18, 'RTN-20250516-9568', 'INV202504030002', 2, 2, 'pasan', 5.00, 'Wrong Product', '', 11, '2025-05-16 06:49:40', NULL, NULL, 'pending', NULL, NULL),
(19, 'RTN-20250516-2087', 'INV202504030002', 2, 2, 'pasan', 0.00, 'Customer Dissatisfied', '', 11, '2025-05-16 07:09:11', NULL, NULL, 'pending', NULL, NULL),
(20, 'RTN-20250516-1590', 'INV202504030002', 2, 2, 'pasan', 0.00, 'Customer Dissatisfied', '', 11, '2025-05-16 07:13:00', NULL, NULL, 'pending', NULL, NULL),
(21, 'RTN-20250516-2902', 'INV202504030002', 2, 2, 'pasan', 0.50, 'Expired Product', '', 11, '2025-05-16 07:23:24', NULL, NULL, 'pending', NULL, NULL),
(22, 'RTN-20250516-7766', 'INV202504030002', 2, 2, 'pasan', 0.00, 'Damaged Product', '', 11, '2025-05-16 07:30:24', NULL, NULL, 'pending', NULL, NULL),
(23, 'RTN-20250516-3974', 'INV202504030002', 2, 2, 'pasan', 0.00, 'Wrong Product', '', 11, '2025-05-16 07:32:16', NULL, NULL, 'pending', NULL, NULL),
(24, 'RTN-20250516-4136', 'INV202504030002', 2, 2, 'pasan', 5.00, 'Wrong Product', '', 11, '2025-05-16 07:34:46', 'INV202505160002', '2025-05-16 15:09:20', 'rejected', 5, '2025-06-13 14:53:47'),
(25, 'RTN-20250516-7789', 'INV202504030002', 2, 2, 'pasan', 2.00, 'Customer Dissatisfied', '', 11, '2025-05-16 07:36:16', 'INV202505160001', '2025-05-16 15:05:06', 'approved', 5, '2025-05-16 14:36:30'),
(26, 'RTN-20250613-2858', 'INV202506130002', 75, 4, 'Hasindu Niran', 300.00, 'Expired Product', 'testb 6', 11, '2025-06-13 08:57:05', 'INV202506130003', '2025-06-13 14:32:42', 'approved', 5, '2025-06-13 14:53:21'),
(27, 'RTN-20250618-4140', 'INV202504030002', 2, 2, 'pasan', 50.00, 'Wrong Product', '', 11, '2025-06-18 15:58:36', NULL, NULL, 'approved', 5, '2025-06-18 21:29:18');

-- --------------------------------------------------------

--
-- Table structure for table `return_collection_items`
--

CREATE TABLE `return_collection_items` (
  `id` int(11) NOT NULL,
  `return_id` int(11) NOT NULL,
  `sale_item_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `return_qty` int(11) NOT NULL DEFAULT 0,
  `return_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `reason` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `stock_added` int(11) DEFAULT 0,
  `resolved` tinyint(1) DEFAULT 0,
  `resolved_by` int(11) DEFAULT NULL,
  `resolved_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `return_collection_items`
--

INSERT INTO `return_collection_items` (`id`, `return_id`, `sale_item_id`, `product_name`, `unit_price`, `return_qty`, `return_amount`, `reason`, `created_at`, `stock_added`, `resolved`, `resolved_by`, `resolved_at`) VALUES
(1, 1, 2, 'Black Pepper Powder 100g', 50.00, 2, 100.00, 'Expired Product', '2025-04-30 08:09:40', 2, 1, 5, '2025-05-08 15:09:03'),
(2, 2, 2, 'Black Pepper Powder 100g', 50.00, 1, 50.00, 'Customer Dissatisfied', '2025-04-30 08:10:47', 0, 0, NULL, NULL),
(3, 3, 2, 'Black Pepper Powder 100g', 50.00, 1, 50.00, 'Customer Dissatisfied', '2025-04-30 08:18:16', 1, 1, 5, '2025-05-08 13:15:22'),
(4, 4, 47, 'you', 10.00, 1, 10.00, 'Damaged Product', '2025-05-08 03:42:29', 0, 0, NULL, NULL),
(5, 5, 38, 'op90', 888.00, 1, 888.00, 'Damaged Product', '2025-05-08 03:45:58', 0, 0, NULL, NULL),
(6, 6, 40, 'Black Pepper Powder 100g', 0.00, 1, 0.00, 'Damaged Product', '2025-05-08 03:52:39', 0, 1, 5, '2025-05-08 12:45:44'),
(7, 7, 45, 'you', 10.00, 1, 10.00, 'Customer Dissatisfied', '2025-05-08 04:04:04', 1, 1, 5, '2025-05-08 15:08:06'),
(8, 8, 48, 'Polyethene', 50.00, 3, 150.00, 'Customer Dissatisfied', '2025-05-08 05:04:10', 0, 1, 5, '2025-05-08 12:31:02'),
(9, 9, 2, 'Black Pepper Powder 100g', 50.00, 1, 50.00, 'Damaged Product', '2025-05-08 12:31:27', 0, 0, NULL, NULL),
(10, 10, 2, 'Black Pepper Powder 100g', 50.00, 1, 50.00, 'Damaged Product', '2025-05-08 12:41:05', 0, 0, NULL, NULL),
(11, 11, 2, 'Black Pepper Powder 100g', 50.00, 1, 50.00, 'Damaged Product', '2025-05-08 12:52:02', 0, 0, NULL, NULL),
(12, 12, 57, 'you', 10.00, 2, 20.00, 'Customer Dissatisfied', '2025-05-14 03:32:47', 0, 0, NULL, NULL),
(13, 13, 60, 'you', 10.00, 1, 10.00, 'Damaged Product', '2025-05-14 03:55:20', 0, 0, NULL, NULL),
(14, 14, 45, 'you', 10.00, 1, 10.00, 'Wrong Product', '2025-05-14 10:06:02', 0, 0, NULL, NULL),
(15, 15, 2, 'Black Pepper Powder 100g', 50.00, 2, 90.00, 'Customer Dissatisfied', '2025-05-14 10:18:37', 0, 0, NULL, NULL),
(16, 16, 63, 'tommi', 100.00, 1, 100.00, 'Wrong Product', '2025-05-15 06:46:33', 0, 0, NULL, NULL),
(17, 17, 2, 'Black Pepper Powder 100g', 50.00, 0, 1.00, 'Wrong Product', '2025-05-16 06:47:54', 0, 0, NULL, NULL),
(18, 18, 2, 'Black Pepper Powder 100g', 50.00, 0, 5.00, 'Wrong Product', '2025-05-16 06:49:40', 0, 0, NULL, NULL),
(19, 21, 2, 'Black Pepper Powder 100g', 50.00, 0, 0.50, 'Expired Product', '2025-05-16 07:23:24', 0, 0, NULL, NULL),
(20, 23, 2, 'Black Pepper Powder 100g', 50.00, 0, 5.00, 'Wrong Product', '2025-05-16 07:32:16', 0, 0, NULL, NULL),
(21, 24, 2, 'Black Pepper Powder 100g', 50.00, 0, 5.00, 'Wrong Product', '2025-05-16 07:34:46', 0, 0, NULL, NULL),
(22, 25, 2, 'Black Pepper Powder 100g', 50.00, 0, 2.00, 'Customer Dissatisfied', '2025-05-16 07:36:16', 0, 0, NULL, NULL),
(23, 26, 73, 'tommi', 100.00, 3, 300.00, 'Expired Product', '2025-06-13 08:57:05', 2, 1, 5, '2025-06-13 14:53:34'),
(24, 26, 74, 'Black Pepper Powder 100g', 50.00, 0, 0.00, 'Expired Product', '2025-06-13 08:57:05', 0, 0, NULL, NULL),
(25, 27, 2, 'Black Pepper Powder 100g', 50.00, 1, 50.00, 'Wrong Product', '2025-06-18 15:58:36', 1, 1, 5, '2025-06-18 21:29:26');

-- --------------------------------------------------------

--
-- Table structure for table `return_items`
--

CREATE TABLE `return_items` (
  `id` int(11) NOT NULL,
  `return_id` int(11) NOT NULL,
  `barcode` varchar(50) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `our_price` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `max_retail_price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `return_items`
--

INSERT INTO `return_items` (`id`, `return_id`, `barcode`, `product_name`, `quantity`, `our_price`, `total`, `max_retail_price`) VALUES
(91, 10, 'op90', 'op90', 1, 888.00, 888.00, 888.00),
(92, 11, 'ch12345', 'Chilli Powder 100g', 1, 380.00, 380.00, 10.00);

-- --------------------------------------------------------

--
-- Table structure for table `routes`
--

CREATE TABLE `routes` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `routes`
--

INSERT INTO `routes` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Anuradhapura', '2025-05-13 04:37:10', '2025-05-13 04:37:10'),
(2, 'Embilipitiya', '2025-05-13 05:47:40', '2025-05-13 05:47:40');

-- --------------------------------------------------------

--
-- Table structure for table `salaries`
--

CREATE TABLE `salaries` (
  `salary_id` int(11) NOT NULL,
  `emp_id` varchar(10) NOT NULL,
  `month_year` date NOT NULL,
  `basic_salary` decimal(10,2) DEFAULT NULL,
  `relief_allowance` decimal(10,2) DEFAULT NULL,
  `performance_incentive` decimal(10,2) DEFAULT NULL,
  `over_time` decimal(10,2) DEFAULT NULL,
  `over_time_double` decimal(10,2) DEFAULT NULL,
  `night_allowance` decimal(10,2) DEFAULT NULL,
  `arrears` decimal(10,2) DEFAULT NULL,
  `target_incentive` decimal(10,2) DEFAULT NULL,
  `attendance_incentive` decimal(10,2) DEFAULT NULL,
  `bonus` decimal(10,2) DEFAULT NULL,
  `total_addition` decimal(10,2) DEFAULT NULL,
  `provident_fund` decimal(10,2) DEFAULT NULL,
  `no_pay_deductions` decimal(10,2) DEFAULT NULL,
  `welfare_fee` decimal(10,2) DEFAULT NULL,
  `total_deductions` decimal(10,2) DEFAULT NULL,
  `employer_pf` decimal(10,2) DEFAULT NULL,
  `trust_fund` decimal(10,2) DEFAULT NULL,
  `net_salary` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `salaries`
--

INSERT INTO `salaries` (`salary_id`, `emp_id`, `month_year`, `basic_salary`, `relief_allowance`, `performance_incentive`, `over_time`, `over_time_double`, `night_allowance`, `arrears`, `target_incentive`, `attendance_incentive`, `bonus`, `total_addition`, `provident_fund`, `no_pay_deductions`, `welfare_fee`, `total_deductions`, `employer_pf`, `trust_fund`, `net_salary`, `created_at`) VALUES
(1, 'emp001', '2025-02-01', 15000.00, 3500.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 18500.00, 1480.00, 0.00, 0.00, 1480.00, 2220.00, 555.00, 17020.00, '2025-02-28 14:09:31'),
(2, 'emp001', '2025-05-01', 25000.00, 3500.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 500.00, 0.00, 2280.00, 0.00, 0.00, 0.00, 3420.00, 855.00, 0.00, '2025-05-15 06:20:33');

-- --------------------------------------------------------

--
-- Table structure for table `salary_records`
--

CREATE TABLE `salary_records` (
  `id` int(11) NOT NULL,
  `emp_id` varchar(50) DEFAULT NULL,
  `basic_salary` decimal(10,2) DEFAULT NULL,
  `budget_relief` decimal(10,2) DEFAULT NULL,
  `overtime_hours` decimal(10,2) DEFAULT NULL,
  `overtime_rate` decimal(10,2) DEFAULT NULL,
  `holiday_absent` int(11) DEFAULT NULL,
  `special_day_absent` int(11) DEFAULT NULL,
  `holiday_deduction_rate` decimal(10,2) DEFAULT NULL,
  `special_day_deduction_rate` decimal(10,2) DEFAULT NULL,
  `working_days` int(11) DEFAULT NULL,
  `working_day_rate` decimal(10,2) DEFAULT NULL,
  `target_base_amount` decimal(10,2) DEFAULT NULL,
  `target_rate` decimal(10,2) DEFAULT NULL,
  `holiday_absent_with_notice` int(11) DEFAULT NULL,
  `overtime_amount` decimal(10,2) DEFAULT NULL,
  `working_day_amount` decimal(10,2) DEFAULT NULL,
  `target_amount` decimal(10,2) DEFAULT NULL,
  `holiday_deduction` decimal(10,2) DEFAULT NULL,
  `special_day_deduction` decimal(10,2) DEFAULT NULL,
  `total_earnings` decimal(10,2) DEFAULT NULL,
  `total_deductions` decimal(10,2) DEFAULT NULL,
  `net_salary` decimal(10,2) DEFAULT NULL,
  `calculation_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sales_items`
--

CREATE TABLE `sales_items` (
  `id` int(11) NOT NULL,
  `sales_id` int(11) NOT NULL,
  `lorry_stock_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `itemcode` varchar(50) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `free_quantity` int(11) DEFAULT 0,
  `unit_price` decimal(10,2) NOT NULL,
  `discount` decimal(10,2) DEFAULT 0.00,
  `discount_percentage` decimal(5,2) DEFAULT 0.00,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sales_transactions`
--

CREATE TABLE `sales_transactions` (
  `id` int(11) NOT NULL,
  `invoice_number` varchar(20) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `customer_name` varchar(100) NOT NULL,
  `rep_id` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `discount_amount` decimal(10,2) DEFAULT 0.00,
  `net_amount` decimal(10,2) NOT NULL,
  `payment_method` enum('cash','card','credit','credit_card') NOT NULL,
  `payment_amount` decimal(10,2) NOT NULL,
  `change_amount` decimal(10,2) DEFAULT 0.00,
  `credit_amount` decimal(10,2) DEFAULT 0.00,
  `advance_used` decimal(10,2) DEFAULT 0.00,
  `transaction_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch` varchar(100) DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `signup`
--

CREATE TABLE `signup` (
  `id` int(11) NOT NULL,
  `store` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(150) NOT NULL,
  `repassword` varchar(200) NOT NULL,
  `telephone` int(11) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `job_role` enum('staff','admin','rep') NOT NULL DEFAULT 'staff'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `signup`
--

INSERT INTO `signup` (`id`, `store`, `username`, `password`, `repassword`, `telephone`, `Email`, `job_role`) VALUES
(1, '', 'hasi', '$2y$10$lDfGb5bMHTlt/BfI0B2iaeOlmKwI698PonjWUxjSg48wsntUCG/AK', '', 0, 'hasindu612@gmail.com', 'staff'),
(2, 'Main Store', 'hasi21', '$2y$10$0DfGYO5vVbGr/zX/ritFJuEmn1uIxKlIfKC9UPsZaoB6L/.vXM8dC', '', 789852068, 'hasindu613@gmail.com', 'staff'),
(3, 'k', 'hasi22', '$2y$10$AybrYqSQFo/NeRfw/aAK5u0w7LaiPlu5H6rIM.0dtneOW2K6Sw65y', '', 789852068, 'hasindu613@gmail.com', 'staff'),
(4, 'main store', 'staff', '$2y$10$5BgoVf/UoYiY/byNbAtP0eucXkQVZoO4GFAV0Yx7Km4.wA3wPe4Z.', '', 789852068, 'yenura02@gmail.com', 'rep'),
(5, 'Main Store', 'James121', '$2y$10$MdPhBNQBmxzbyrA86N76jeYMY13casyjc8631XghYNai6PlxUliD6', '', 716786798, 'james@gmail.com', 'admin'),
(6, 'test', 'test', '$2y$10$7YJ/i7BLY0gFpjNmEYJLAOFeEDMhrlYh7P9gL2uHRJG6H0Dk9swvq', '', 772345654, 'test@gmail.com', 'admin'),
(7, 'branch store', 'CUS11', '$2y$10$yxKmRfWaVpNrOJn.3rQ5w.Gomslo0Bb6kWK/JfbS3KsxMOyxQksxa', '', 0, 'sliitmh24@gmail.com', 'staff'),
(11, 'main store', 'rep12', '$2y$10$zJVbNNNzY/sCi8GJRBH8pe3eFJmregAgagpZbAubWd2oM8HoNvnlS', '', 775120638, 'h@gmail.com', 'rep'),
(12, 'main store', 'hasrep', '$2y$10$Q421VD9ITBhe/O514QB62OSPI4.vaZJ9t3ggtmHwpl.em4msZVLoy', '', 712356456, 'hasindu612@gmail.com', 'rep');

-- --------------------------------------------------------

--
-- Table structure for table `stock_creations`
--

CREATE TABLE `stock_creations` (
  `id` int(11) NOT NULL,
  `supplier_id` varchar(50) DEFAULT NULL,
  `stock_id` int(11) NOT NULL,
  `itemcode` varchar(50) DEFAULT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `purchase_qty` decimal(10,2) DEFAULT NULL,
  `unit` varchar(20) DEFAULT NULL,
  `available_stock` int(11) NOT NULL,
  `cost_price` decimal(10,2) DEFAULT NULL,
  `wholesale_price` decimal(10,2) DEFAULT NULL,
  `max_retail_price` decimal(10,2) DEFAULT NULL,
  `super_customer_price` decimal(10,2) DEFAULT NULL,
  `our_price` decimal(10,2) DEFAULT NULL,
  `low_stock` int(11) DEFAULT NULL,
  `expire_date` date DEFAULT NULL,
  `discount_percent` decimal(5,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `free` tinyint(1) DEFAULT 0,
  `gift` tinyint(1) DEFAULT 0,
  `voucher` tinyint(1) DEFAULT 0,
  `barcode` varchar(255) DEFAULT NULL,
  `deal_price` decimal(10,2) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `total_cost_amount` decimal(10,2) NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_creations`
--

INSERT INTO `stock_creations` (`id`, `supplier_id`, `stock_id`, `itemcode`, `product_name`, `purchase_qty`, `unit`, `available_stock`, `cost_price`, `wholesale_price`, `max_retail_price`, `super_customer_price`, `our_price`, `low_stock`, `expire_date`, `discount_percent`, `created_at`, `free`, `gift`, `voucher`, `barcode`, `deal_price`, `start_date`, `end_date`, `total_cost_amount`, `branch`) VALUES
(19, '9', 10030, 'AS5', 'Araliya samba', 88.00, 'kg', 100, 500.00, 700.00, 800.00, 900.00, 1000.00, 0, '2025-05-13', 0.00, '2025-02-28 13:19:05', 0, 0, 0, 'AS5', NULL, NULL, NULL, 44000.00, 'Main Store'),
(20, '9', 10002, 'AS5', 'Araliya samba', 50.00, '', 50, 1111.00, 2222.00, 3333.00, 4444.00, 5555.00, 0, '0000-00-00', 0.00, '2025-02-28 13:19:38', 0, 0, 0, 'AS5', NULL, NULL, NULL, 55550.00, 'Main Store'),
(21, '9', 10003, 'CO1', 'coconut oil', 200.00, 'coc_oil(kg)', 200, 1000.00, 1500.00, 2000.00, 1700.00, 1800.00, 0, '0000-00-00', 0.00, '2025-02-28 13:20:25', 0, 0, 0, 'CO1', NULL, NULL, NULL, 200000.00, 'Main Store'),
(22, '9', 10001, 'AS5', 'Araliya samba', 20.00, '', 20, 500.00, 700.00, 800.00, 900.00, 1000.00, 0, NULL, 0.00, '2025-02-28 13:21:27', 0, 0, 0, 'AS5', NULL, NULL, NULL, 10000.00, 'Main Store'),
(23, '12', 10004, 'AS5', 'Araliya samba', 100.00, 'piece', 100, 500.00, 600.00, 1000.00, 800.00, 900.00, 0, '0000-00-00', 0.00, '2025-03-04 13:34:48', 0, 0, 0, 'AS5', NULL, NULL, NULL, 50000.00, 'branch Store'),
(24, '9', 10005, 'LO', 'lOp', 100.00, '', 100, 100.00, 200.00, 300.00, 400.00, 350.00, 0, '0000-00-00', 0.00, '2025-03-05 13:43:50', 0, 0, 0, 'LO', NULL, NULL, NULL, 10000.00, 'Main Store'),
(25, '1', 10029, '364037302', 'Polyethene', 11.00, '', 11, 49.50, 50.00, 50.00, 50.00, 50.00, 5, '2025-04-08', 1.00, '2025-04-08 08:25:51', 0, 0, 0, '364037302', NULL, NULL, NULL, 544.50, 'main store'),
(26, '1', 10029, '364037302', 'Polyethene', 1.00, '', 1, 49.50, 50.00, 50.00, 50.00, 50.00, 4, '2025-04-01', 1.00, '2025-04-08 08:27:52', 0, 0, 0, '364037302', NULL, NULL, NULL, 49.50, 'main store'),
(27, 'self_001', 10031, '118042048', 'tommi', 1.00, '', 1, 95.00, 100.00, 100.00, 100.00, 100.00, 50, '0000-00-00', 5.00, '2025-05-15 06:07:30', 0, 0, 0, '118042048', NULL, NULL, NULL, 95.00, 'Main Store'),
(28, 'self_001', 10034, '400222591', 'tashi dhoni', 1.00, '', 50, 50.00, 50.00, 50.00, 50.00, 50.00, 65, '2025-05-23', 0.00, '2025-05-15 13:01:41', 0, 0, 0, '400222591', NULL, NULL, NULL, 50.00, 'main store'),
(29, 'self_001', 10035, '400222591', 'tashi dhoni', 4.00, '0', 4, 5.00, 5.00, 5.00, 5.00, 5.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, '400222591', NULL, NULL, NULL, 0.00, 'main store'),
(30, 'self_001', 10037, '552670529', 'lamb', 10.00, '', 10, 2.00, 3.00, 4.00, 5.00, 6.00, 20, '0000-00-00', 0.00, '2025-05-23 03:27:46', 0, 0, 0, '552670529', NULL, NULL, NULL, 20.00, 'Main Store'),
(31, '1', 10038, '552670529', 'lamb', 15.00, '', 15, 5.00, 6.00, 7.00, 8.00, 8.00, 0, '0000-00-00', 0.00, '2025-05-23 03:29:45', 0, 0, 0, '552670529', NULL, NULL, NULL, 75.00, 'Main Store'),
(32, '1', 10039, 'MH', 'miyhi', 100.00, '', 100, 310.50, 402.00, 322.00, 212.00, 502.00, 10, '2025-08-30', 31.00, '2025-08-26 03:52:50', 0, 0, 0, 'MH', NULL, NULL, NULL, 31050.00, 'Main Store');

-- --------------------------------------------------------

--
-- Table structure for table `stock_entries`
--

CREATE TABLE `stock_entries` (
  `id` int(11) NOT NULL,
  `supplier_id` varchar(50) DEFAULT NULL,
  `stock_id` int(11) NOT NULL,
  `itemcode` varchar(50) DEFAULT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `purchase_qty` int(11) DEFAULT NULL,
  `unit` varchar(20) DEFAULT NULL,
  `available_stock` int(11) NOT NULL,
  `cost_price` decimal(10,2) DEFAULT NULL,
  `wholesale_price` decimal(10,2) DEFAULT NULL,
  `max_retail_price` decimal(10,2) DEFAULT NULL,
  `super_customer_price` decimal(10,2) DEFAULT NULL,
  `our_price` decimal(10,2) DEFAULT NULL,
  `low_stock` int(11) DEFAULT NULL,
  `expire_date` date DEFAULT NULL,
  `discount_percent` decimal(5,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `free` tinyint(1) DEFAULT 0,
  `gift` tinyint(1) DEFAULT 0,
  `voucher` tinyint(1) DEFAULT 0,
  `barcode` varchar(255) DEFAULT NULL,
  `deal_price` decimal(10,2) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `total_cost_amount` decimal(10,2) NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_entries`
--

INSERT INTO `stock_entries` (`id`, `supplier_id`, `stock_id`, `itemcode`, `product_name`, `purchase_qty`, `unit`, `available_stock`, `cost_price`, `wholesale_price`, `max_retail_price`, `super_customer_price`, `our_price`, `low_stock`, `expire_date`, `discount_percent`, `created_at`, `free`, `gift`, `voucher`, `barcode`, `deal_price`, `start_date`, `end_date`, `total_cost_amount`, `branch`) VALUES
(107, '1', 10001, 'ch12345', 'Chilli Powder 100g', 10, '', 83, 200.00, 0.00, 20.00, 0.00, 300.00, 0, '0000-00-00', 0.00, '2025-02-19 11:06:43', 0, 0, 0, 'ch12345', NULL, NULL, NULL, 20000.00, 'Main Store'),
(108, '1', 10002, 'ch12345', 'Chilli Powder 100g', 150, '', 42, 380.00, 0.00, 10.00, 300.00, 450.00, 0, '0000-00-00', 5.00, '2025-02-19 11:08:02', 0, 0, 0, 'ch12345', NULL, NULL, NULL, 57000.00, 'Main Store'),
(109, '1', 10003, 'pp12345', 'Black Pepper Powder 100g', 150, '', 52, 456.00, 0.00, 200.00, 0.00, 520.00, 0, '0000-00-00', 5.00, '2025-02-19 12:54:37', 0, 0, 0, 'pp12345', NULL, NULL, NULL, 68400.00, 'Main Store'),
(110, '1', 10004, 'cp12345', 'Roasted Curry powder 100g', 80, '', 69, 249.60, 100.00, 10.00, 0.00, 300.00, 0, '2025-01-31', 4.00, '2025-02-19 12:55:20', 0, 0, 0, 'cp12345', NULL, NULL, NULL, 19968.00, 'Main Store'),
(112, '1', 10006, 'ch12345', 'Chilli Powder 100g', 500, '', 492, 225.00, 280.00, 320.00, 300.00, 310.00, 0, '2025-02-14', 10.00, '2025-02-20 06:22:42', 0, 0, 0, 'ch12345', NULL, NULL, NULL, 112500.00, 'Main Store'),
(114, '1', 10008, 'ch12345', 'Chilli Powder 250g', 150, '', 138, 350.00, 400.00, 450.00, 420.00, 430.00, 0, '0000-00-00', 0.00, '2025-02-20 09:16:03', 0, 0, 0, 'ch12345', NULL, NULL, NULL, 52500.00, 'Main Store'),
(115, '4', 10009, 'cp12345', 'Roasted Curry powder 100g', 60, '', 59, 300.00, 350.00, 380.00, 360.00, 370.00, 0, '0000-00-00', 0.00, '2025-02-20 09:39:33', 0, 0, 0, 'cp12345', NULL, NULL, NULL, 18000.00, 'Main Store'),
(116, '1', 10010, 'ch12345', 'Chilli Powder 100g', 500, '', 188, 250.00, 270.00, 280.00, 285.00, 300.00, 0, '0000-00-00', 0.00, '2025-02-20 14:38:08', 0, 0, 0, 'ch12345', NULL, NULL, NULL, 125000.00, 'Main Store'),
(117, '1', 10011, 'ch12345', 'Chilli Powder 100g', 500, '', 188, 100.00, 150.00, 250.00, 270.00, 300.00, 0, '0000-00-00', 0.00, '2025-02-20 14:41:18', 0, 0, 0, 'ch12345', NULL, NULL, NULL, 50000.00, ''),
(118, '1', 10012, 'ch12345', 'Chilli Powder 100g', 1000, '', 187, 200.00, 250.00, 300.00, 300.00, 300.00, 0, '0000-00-00', 0.00, '2025-02-20 14:45:03', 0, 0, 0, 'ch12345', NULL, NULL, NULL, 200000.00, 'Main Store'),
(119, 'self_001', 18, 'ch12345', 'Chilli Powder 100g', 0, '0', 5, 750.00, 12345.00, 12345.00, 12345.00, 700.00, 10, NULL, 1.00, '0000-00-00 00:00:00', 0, 0, 0, 'lk9089', NULL, NULL, NULL, 0.00, 'main store'),
(121, 'self_001', 20, 'mn7665', 'test', 0, '0', 8, 850.00, 900.00, 1500.00, 1000.00, 1000.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, 'mn7665', NULL, NULL, NULL, 0.00, 'main store'),
(122, '1', 10013, 'yu6543', 'you', 1, '', 45, 10.00, 10.00, 10.00, 10.00, 10.00, 0, '0000-00-00', 0.00, '2025-02-21 04:04:00', 0, 0, 0, 'yu6543', NULL, NULL, NULL, 10.00, 'Main Store'),
(123, 'self_001', 10014, 'ch12345', 'Chilli Powder 100g', 0, '0', 10, 100.00, 250.00, 300.00, 400.00, 200.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, NULL, NULL, NULL, NULL, 0.00, 'main store'),
(124, 'self_001', 10015, 'ch12345', 'Chilli Powder 250g', 0, '0', 10, 12345.00, 12345.00, 12345.00, 12345.00, 12345.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, NULL, NULL, NULL, NULL, 0.00, 'main store'),
(125, 'self_001', 10016, 'ch12345', 'Chilli Powder 100g', 0, '0', 10, 9876.00, 9876.00, 9876.00, 9876.00, 9876.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, NULL, NULL, NULL, NULL, 0.00, 'main store'),
(126, '6', 10017, 'ch12345', 'Chilli Powder 100g', 1100, '', 1096, 100.00, 200.00, 300.00, 250.00, 275.00, 0, '0000-00-00', 0.00, '2025-02-21 16:59:42', 0, 0, 0, 'ch12345', NULL, NULL, NULL, 110000.00, 'test'),
(127, '1', 10018, 'test1', 'test1', 1, '', 1, 100.00, 100.00, 100.00, 100.00, 100.00, 0, '0000-00-00', 0.00, '2025-02-21 18:28:47', 0, 0, 0, 'test1', NULL, NULL, NULL, 100.00, 'Main Store'),
(128, 'self_001', 10019, 'ch12345', 'Chilli Powder 100g', 0, '0', 10, 3333.00, 3333.00, 3333.00, 3333.00, 3333.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, NULL, NULL, NULL, NULL, 0.00, 'main store'),
(129, 'self_001', 10020, 'test1', 'test1', 0, '0', 10, 6666.00, 6666.00, 6666.00, 6666.00, 6666.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, NULL, NULL, NULL, NULL, 0.00, 'main store'),
(130, 'self_001', 10021, 'op90', 'op90', 0, '0', 32, 888.00, 888.00, 888.00, 888.00, 888.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, 'op90', NULL, NULL, NULL, 0.00, 'main store'),
(131, 'self_001', 10022, 'test1', 'test1', 0, '0', 10, 121212.00, 121212.00, 121212.00, 121212.00, 121212.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, NULL, NULL, NULL, NULL, 0.00, 'main store'),
(132, 'self_001', 10023, 'test1', 'test1', 0, '0', 10, 333.00, 333.00, 333.00, 333.00, 333.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, NULL, NULL, NULL, NULL, 0.00, 'main store'),
(133, 'self_001', 10024, 'ch12345', 'Chilli Powder 100g', 1, '', 0, 225.00, 280.00, 320.00, 300.00, 310.00, NULL, '2025-02-14', 10.00, '2025-02-24 06:17:27', 0, 0, 0, 'ch12345', NULL, NULL, NULL, 112500.00, 'Main Store'),
(134, 'self_001', 10025, 'ch12345', 'Chilli Powder 100g', 100, '', 97, 380.00, 0.00, 10.00, 300.00, 450.00, NULL, '0000-00-00', 5.00, '2025-02-25 18:48:36', 0, 0, 0, 'ch12345', NULL, NULL, NULL, 57000.00, 'test'),
(135, 'self_001', 10026, 'ch12345', 'Chilli Powder 250g', 10, '', 9, 350.00, 400.00, 450.00, 420.00, 430.00, NULL, '0000-00-00', 0.00, '2025-02-25 18:49:38', 0, 0, 0, 'ch12345', NULL, NULL, NULL, 52500.00, 'test'),
(136, 'self_001', 10027, 'ch12345', 'Chilli Powder 250g', 10, '', 4, 350.00, 400.00, 450.00, 420.00, 430.00, NULL, '0000-00-00', 0.00, '2025-02-25 19:01:26', 0, 0, 0, 'ch12345', NULL, NULL, NULL, 52500.00, 'test'),
(137, 'self_001', 10028, 'ch12345', 'Chilli pieces 100g', 0, '0', 79, 75.00, 150.00, 300.00, 250.00, 100.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, 'ch12345', 10.00, '2025-05-19', '2025-05-22', 0.00, 'main store'),
(138, '1', 10029, '364037302', 'Polyethene', 12, '', 4, 49.50, 50.00, 50.00, 50.00, 50.00, 5, '2025-04-08', 1.00, '2025-04-08 08:25:51', 0, 0, 0, '364037302', NULL, NULL, NULL, 544.50, 'main store'),
(139, '9', 10030, 'AS5', 'Araliya samba', 88, 'kg', 88, 500.00, 700.00, 800.00, 900.00, 1000.00, 0, '2025-05-13', 0.00, '2025-05-15 05:32:51', 0, 0, 0, 'AS5', NULL, NULL, NULL, 0.00, 'Main Store'),
(140, 'self_001', 10031, '118042048', 'tommi', 10, '', 2, 95.00, 105.00, 104.00, 103.00, 100.00, 50, '0000-00-00', 5.00, '2025-05-15 06:07:30', 0, 0, 0, '118042048', NULL, NULL, NULL, 95.00, 'Main Store'),
(141, 'self_001', 10032, '118042048', 'supun', 0, '0', 55, 45.00, 45.00, 45.00, 45.00, 45.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, '118042048', NULL, NULL, NULL, 0.00, 'main store'),
(142, 'self_001', 10033, '118042048', 'tommi', 0, '0', 22, 50.00, 50.00, 50.00, 50.00, 50.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, '118042048', NULL, NULL, NULL, 0.00, 'main store'),
(143, 'self_001', 10034, '400222591', 'tashi dhoni', 1, '', 59, 50.00, 50.00, 50.00, 50.00, 50.00, 65, '2025-05-23', 0.00, '2025-05-15 13:01:41', 0, 0, 0, '400222591', NULL, NULL, NULL, 50.00, 'main store'),
(144, 'self_001', 10035, '400222591', 'tashi dhoni', 0, '0', 14, 5.00, 5.00, 5.00, 5.00, 5.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, '400222591', NULL, NULL, NULL, 0.00, 'main store'),
(145, 'self_001', 10036, '400222591', 'tashi dhoni', 0, '0', 3, 56.00, 56.00, 56.00, 56.00, 56.00, NULL, '0000-00-00', NULL, '0000-00-00 00:00:00', 0, 0, 0, '400222591', NULL, NULL, NULL, 0.00, 'main store'),
(146, 'self_001', 10037, '552670529', 'lamb', 10, '', 5, 2.00, 3.00, 4.00, 5.00, 6.00, 20, '0000-00-00', 0.00, '2025-05-23 03:27:46', 0, 0, 0, '552670529', NULL, NULL, NULL, 20.00, 'Main Store'),
(147, '1', 10038, '552670529', 'lamb', 15, '', 10, 5.00, 6.00, 7.00, 8.00, 8.00, 0, '0000-00-00', 0.00, '2025-05-23 03:29:45', 0, 0, 0, '552670529', NULL, NULL, NULL, 75.00, 'Main Store'),
(148, '1', 10039, 'MH', 'miyhi', 100, '', 99, 310.50, 402.00, 322.00, 212.00, 502.00, 10, '2025-08-30', 31.00, '2025-08-26 03:52:50', 0, 0, 0, 'MH', NULL, NULL, NULL, 31050.00, 'Main Store');

-- --------------------------------------------------------

--
-- Table structure for table `stock_entries_raw`
--

CREATE TABLE `stock_entries_raw` (
  `id` int(11) NOT NULL,
  `supplier_id` varchar(50) DEFAULT NULL,
  `stock_id` int(11) NOT NULL,
  `itemcode` varchar(50) DEFAULT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `purchase_qty` int(11) DEFAULT NULL,
  `unit` varchar(20) DEFAULT NULL,
  `available_stock` int(11) NOT NULL,
  `cost_price` decimal(10,2) DEFAULT NULL,
  `wholesale_price` decimal(10,2) DEFAULT NULL,
  `max_retail_price` decimal(10,2) DEFAULT NULL,
  `super_customer_price` decimal(10,2) DEFAULT NULL,
  `our_price` decimal(10,2) DEFAULT NULL,
  `low_stock` int(11) DEFAULT NULL,
  `expire_date` date DEFAULT NULL,
  `discount_percent` decimal(5,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `free` tinyint(1) DEFAULT 0,
  `gift` tinyint(1) DEFAULT 0,
  `voucher` tinyint(1) DEFAULT 0,
  `barcode` varchar(255) DEFAULT NULL,
  `deal_price` decimal(10,2) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `total_cost_amount` decimal(10,2) NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_entries_raw`
--

INSERT INTO `stock_entries_raw` (`id`, `supplier_id`, `stock_id`, `itemcode`, `product_name`, `purchase_qty`, `unit`, `available_stock`, `cost_price`, `wholesale_price`, `max_retail_price`, `super_customer_price`, `our_price`, `low_stock`, `expire_date`, `discount_percent`, `created_at`, `free`, `gift`, `voucher`, `barcode`, `deal_price`, `start_date`, `end_date`, `total_cost_amount`, `branch`) VALUES
(3, '2', 10007, '195162696', 'abcd', 120, '', 92, 768.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 4.00, '2025-02-19 19:04:03', 0, 0, 0, '195162696', NULL, NULL, NULL, 92160.00, 'Main Store'),
(4, '1', 10008, '195162696', 'abcd', 100, '', 100, 600.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 0.00, '2025-02-19 19:04:54', 0, 0, 0, '195162696', NULL, NULL, NULL, 60000.00, 'Main Store'),
(5, '1', 10009, '195162696', 'abcd', 100, '', 98, 480.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 4.00, '2025-02-20 04:55:09', 0, 0, 0, '195162696', NULL, NULL, NULL, 48000.00, 'Main Store'),
(6, '3', 10010, '195162696', 'abcd', 10, '', 10, 400.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 0.00, '2025-02-20 06:47:09', 0, 0, 0, '195162696', NULL, NULL, NULL, 4000.00, 'Main Store'),
(7, '5', 10011, '195162696', 'abcd', 100, '', 100, 80.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 0.00, '2025-02-20 06:47:22', 0, 0, 0, '195162696', NULL, NULL, NULL, 8000.00, ''),
(8, '1', 10012, '195162696', 'abcd', 40, '', 40, 600.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 0.00, '2025-02-20 06:47:49', 0, 0, 0, '195162696', NULL, NULL, NULL, 24000.00, 'Main Store'),
(9, '1', 10013, '195162696', 'abcd', 100, '', 100, 70.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 0.00, '2025-02-20 06:47:57', 0, 0, 0, '195162696', NULL, NULL, NULL, 7000.00, ''),
(10, '2', 10014, '195162696', 'abcd', 150, '', 145, 600.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 0.00, '2025-02-20 06:54:17', 0, 0, 0, '195162696', NULL, NULL, NULL, 90000.00, 'Main Store'),
(11, '2', 10015, '195162696', 'abcd', 18, '', 18, 434.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 0.00, '2025-02-20 06:54:25', 0, 0, 0, '195162696', NULL, NULL, NULL, 7812.00, ''),
(12, '2', 10016, '195162696', 'abcd', 100, '', 94, 555.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 0.00, '2025-02-20 06:54:52', 0, 0, 0, '195162696', NULL, NULL, NULL, 55500.00, 'Main Store'),
(13, '1', 10017, '195162696', 'abcd', 50, '', 48, 558.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 0.00, '2025-02-20 06:55:02', 0, 0, 0, '195162696', NULL, NULL, NULL, 27900.00, ''),
(14, '1', 10018, '911755699', 'pol leli', 2, '', 0, 49.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 2.00, '2025-05-15 06:09:06', 0, 0, 0, '911755699', NULL, NULL, NULL, 49.00, 'Main Store'),
(15, 'self_001', 10019, '806132916', 'supun putha', 10, '', 2, 4.50, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 10.00, '2025-05-15 12:54:04', 0, 0, 0, '806132916', NULL, NULL, NULL, 45.00, 'main store'),
(16, '1', 10020, '850636420', 'nil', 12, '', 12, 1.00, 0.00, 0.00, 0.00, 0.00, 0, '0000-00-00', 0.00, '2025-05-23 03:33:45', 0, 0, 0, '850636420', NULL, NULL, NULL, 12.00, 'Main Store');

-- --------------------------------------------------------

--
-- Table structure for table `stock_transfer_items`
--

CREATE TABLE `stock_transfer_items` (
  `id` int(11) NOT NULL,
  `stock_transfer_id` varchar(50) NOT NULL,
  `stock_id` varchar(50) NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `item_barcode` varchar(50) NOT NULL,
  `num_of_qty` int(11) NOT NULL,
  `state` varchar(150) DEFAULT 'not_added'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_transfer_items`
--

INSERT INTO `stock_transfer_items` (`id`, `stock_transfer_id`, `stock_id`, `item_name`, `item_barcode`, `num_of_qty`, `state`) VALUES
(15, '1740377729/main', '10006', 'Chilli Powder 100g', 'ch12345', 1, 'added'),
(16, '1740377883/main', '10012', 'Chilli Powder 100g', 'ch12345', 1, 'not_added'),
(17, '1740509280/test', '10002', 'Chilli Powder 100g', 'ch12345', 100, 'added'),
(18, '1740509355/test', '10008', 'Chilli Powder 250g', 'ch12345', 10, 'added'),
(19, '1740509403/test', '10008', 'Chilli Powder 250g', 'ch12345', 10, 'added');

-- --------------------------------------------------------

--
-- Table structure for table `stock_transfer_records`
--

CREATE TABLE `stock_transfer_records` (
  `record_id` int(11) NOT NULL,
  `stock_transfer_id` varchar(50) NOT NULL,
  `transferring_branch` varchar(100) NOT NULL,
  `transferred_branch` varchar(100) NOT NULL,
  `issue_date` date NOT NULL,
  `issuer_name` varchar(100) NOT NULL,
  `number_of_items` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_transfer_records`
--

INSERT INTO `stock_transfer_records` (`record_id`, `stock_transfer_id`, `transferring_branch`, `transferred_branch`, `issue_date`, `issuer_name`, `number_of_items`) VALUES
(12, '1740377729/main', 'Main Store', 'main store', '2025-02-24', 'James121', 1),
(13, '1740377883/main', 'Main Store', 'main store', '2025-02-24', 'James121', 1),
(14, '1740509280/test', 'Main Store', 'test', '2025-02-25', 'James121', 1),
(15, '1740509355/test', 'Main Store', 'test', '2025-02-25', 'James121', 1),
(16, '1740509403/test', 'Main Store', 'test', '2025-02-25', 'James121', 1);

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL,
  `supplier_id` varchar(50) DEFAULT NULL,
  `supplier_name` varchar(255) NOT NULL,
  `telephone_no` varchar(20) DEFAULT NULL,
  `company` varchar(255) DEFAULT NULL,
  `credit_balance` decimal(15,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `supplier_id`, `supplier_name`, `telephone_no`, `company`, `credit_balance`, `created_at`, `branch`) VALUES
(21, '1', 'wijaya', '0773882223', 'wijaya k', 1010833.00, '2025-02-19 11:06:38', 'Main Store'),
(22, '2', 'xas', 'xa', 'ax', 270472.00, '2025-02-19 16:58:19', 'Main Store'),
(23, '3', 'abc', '331211', 'abc', 4000.00, '2025-02-20 06:20:16', 'Main Store'),
(24, '4', 'aaaa', '2121', 'aaaa', 18000.00, '2025-02-20 06:20:26', 'Main Store'),
(25, '5', 'sss', '23', 'sss', 8000.00, '2025-02-20 06:20:32', 'Main Store'),
(26, '6', 'wijaya', '0777675467', 'wijaya', 110000.00, '2025-02-21 16:59:33', 'test'),
(27, 'self_001', 'Ameena Chillies', '0768947152', 'Ameena Chillies', 210.00, '2025-02-24 06:16:59', 'main store'),
(28, '1', 'hasi', '076123674', 'has', 30311.00, '2025-04-08 09:09:29', 'Main Store'),
(29, NULL, 'h', '01', 'gf', 0.00, '2025-05-15 06:30:36', 'main store');

-- --------------------------------------------------------

--
-- Table structure for table `supplier_promotions`
--

CREATE TABLE `supplier_promotions` (
  `id` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `supplier_name` varchar(255) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `discount_percentage` decimal(5,2) DEFAULT NULL,
  `discount_value` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `unit`
--

CREATE TABLE `unit` (
  `id` int(11) NOT NULL,
  `unit_name` varchar(50) NOT NULL,
  `branch` varchar(255) NOT NULL DEFAULT 'main store'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `unit`
--

INSERT INTO `unit` (`id`, `unit_name`, `branch`) VALUES
(8, 'kg', 'main store');

-- --------------------------------------------------------

--
-- Table structure for table `user_permissions`
--

CREATE TABLE `user_permissions` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `can_edit_price` tinyint(1) DEFAULT 0,
  `can_edit_discount` tinyint(1) DEFAULT 0,
  `can_edit_free_issue` tinyint(1) DEFAULT 0,
  `can_view_wholesale` tinyint(1) DEFAULT 0,
  `can_view_scg_price` tinyint(1) DEFAULT 0,
  `can_view_cost` tinyint(1) DEFAULT 0,
  `can_view_rem_stock` tinyint(1) DEFAULT 0,
  `can_view_employees` tinyint(1) DEFAULT 0,
  `can_view_reports` tinyint(1) DEFAULT 0,
  `can_view_users` tinyint(1) DEFAULT 0,
  `can_view_stock` tinyint(1) DEFAULT 0,
  `can_create_invoice` tinyint(1) DEFAULT 0,
  `can_view_sales_order` tinyint(1) DEFAULT 0,
  `can_view_quotation` tinyint(1) DEFAULT 0,
  `can_view_customer` tinyint(1) DEFAULT 0,
  `can_view_grn_purchasing` tinyint(1) DEFAULT 0,
  `can_view_bank` tinyint(1) DEFAULT 0,
  `can_view_cash_book` tinyint(1) DEFAULT 0,
  `can_view_expenses` tinyint(1) DEFAULT 0,
  `can_view_suppliers` tinyint(1) DEFAULT 0,
  `can_view_damage_lost` tinyint(1) DEFAULT 0,
  `can_view_settings` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_permissions`
--

INSERT INTO `user_permissions` (`id`, `username`, `can_edit_price`, `can_edit_discount`, `can_edit_free_issue`, `can_view_wholesale`, `can_view_scg_price`, `can_view_cost`, `can_view_rem_stock`, `can_view_employees`, `can_view_reports`, `can_view_users`, `can_view_stock`, `can_create_invoice`, `can_view_sales_order`, `can_view_quotation`, `can_view_customer`, `can_view_grn_purchasing`, `can_view_bank`, `can_view_cash_book`, `can_view_expenses`, `can_view_suppliers`, `can_view_damage_lost`, `can_view_settings`) VALUES
(1, 'James121', 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(2, 'staff', 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0),
(3, 'hasi', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `advance_payments`
--
ALTER TABLE `advance_payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `advance_bill_number` (`advance_bill_number`);

--
-- Indexes for table `advance_payments_supplier`
--
ALTER TABLE `advance_payments_supplier`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `advance_bill_number` (`advance_bill_number`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`attendance_id`),
  ADD KEY `emp_id` (`emp_id`);

--
-- Indexes for table `banks`
--
ALTER TABLE `banks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bill_records`
--
ALTER TABLE `bill_records`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `branch`
--
ALTER TABLE `branch`
  ADD PRIMARY KEY (`branch_id`);

--
-- Indexes for table `cash_book`
--
ALTER TABLE `cash_book`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_customer_route` (`route_id`);

--
-- Indexes for table `customer_payments`
--
ALTER TABLE `customer_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `invoice_number` (`invoice_number`);

--
-- Indexes for table `damages`
--
ALTER TABLE `damages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `day_end_balance`
--
ALTER TABLE `day_end_balance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`,`date`);

--
-- Indexes for table `day_end_reports`
--
ALTER TABLE `day_end_reports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `deleted_bills`
--
ALTER TABLE `deleted_bills`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `deleted_bill_items`
--
ALTER TABLE `deleted_bill_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`emp_id`);

--
-- Indexes for table `hold_bill_records`
--
ALTER TABLE `hold_bill_records`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hold_purchase_items`
--
ALTER TABLE `hold_purchase_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lorry_stock`
--
ALTER TABLE `lorry_stock`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_entry_id` (`stock_entry_id`),
  ADD KEY `rep_id` (`rep_id`),
  ADD KEY `barcode` (`barcode`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `lorry_transactions`
--
ALTER TABLE `lorry_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_entry_id` (`stock_entry_id`),
  ADD KEY `rep_id` (`rep_id`),
  ADD KEY `transaction_type` (`transaction_type`),
  ADD KEY `transaction_date` (`transaction_date`);

--
-- Indexes for table `measurement_conversions`
--
ALTER TABLE `measurement_conversions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `opening_balance`
--
ALTER TABLE `opening_balance`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment_status`
--
ALTER TABLE `payment_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pos_sales`
--
ALTER TABLE `pos_sales`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoice_number` (`invoice_number`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `rep_id` (`rep_id`);

--
-- Indexes for table `pos_sale_items`
--
ALTER TABLE `pos_sale_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `lorry_stock_id` (`lorry_stock_id`);

--
-- Indexes for table `production_orders`
--
ALTER TABLE `production_orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `production_order_items`
--
ALTER TABLE `production_order_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `promotions`
--
ALTER TABLE `promotions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchase_items`
--
ALTER TABLE `purchase_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `raw_items`
--
ALTER TABLE `raw_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `refunded_bill_items`
--
ALTER TABLE `refunded_bill_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rep_payments`
--
ALTER TABLE `rep_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_number` (`invoice_number`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `rep_id` (`rep_id`);

--
-- Indexes for table `returns`
--
ALTER TABLE `returns`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `return_collections`
--
ALTER TABLE `return_collections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `return_bill_number` (`return_bill_number`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `rep_id` (`rep_id`),
  ADD KEY `idx_return_bill_number` (`return_bill_number`),
  ADD KEY `idx_used_in_invoice` (`used_in_invoice`);

--
-- Indexes for table `return_collection_items`
--
ALTER TABLE `return_collection_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `return_id` (`return_id`),
  ADD KEY `sale_item_id` (`sale_item_id`);

--
-- Indexes for table `return_items`
--
ALTER TABLE `return_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `return_id` (`return_id`);

--
-- Indexes for table `routes`
--
ALTER TABLE `routes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `salaries`
--
ALTER TABLE `salaries`
  ADD PRIMARY KEY (`salary_id`);

--
-- Indexes for table `salary_records`
--
ALTER TABLE `salary_records`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sales_items`
--
ALTER TABLE `sales_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sales_id` (`sales_id`),
  ADD KEY `lorry_stock_id` (`lorry_stock_id`);

--
-- Indexes for table `sales_transactions`
--
ALTER TABLE `sales_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoice_number` (`invoice_number`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `rep_id` (`rep_id`),
  ADD KEY `transaction_date` (`transaction_date`);

--
-- Indexes for table `signup`
--
ALTER TABLE `signup`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stock_creations`
--
ALTER TABLE `stock_creations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stock_entries`
--
ALTER TABLE `stock_entries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `stock_id` (`stock_id`);

--
-- Indexes for table `stock_entries_raw`
--
ALTER TABLE `stock_entries_raw`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stock_transfer_items`
--
ALTER TABLE `stock_transfer_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_transfer_id` (`stock_transfer_id`);

--
-- Indexes for table `stock_transfer_records`
--
ALTER TABLE `stock_transfer_records`
  ADD PRIMARY KEY (`record_id`),
  ADD UNIQUE KEY `stock_transfer_id` (`stock_transfer_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `supplier_promotions`
--
ALTER TABLE `supplier_promotions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `unit`
--
ALTER TABLE `unit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unit_name` (`unit_name`);

--
-- Indexes for table `user_permissions`
--
ALTER TABLE `user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `advance_payments`
--
ALTER TABLE `advance_payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `advance_payments_supplier`
--
ALTER TABLE `advance_payments_supplier`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `attendance_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `banks`
--
ALTER TABLE `banks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `bill_records`
--
ALTER TABLE `bill_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=568;

--
-- AUTO_INCREMENT for table `cash_book`
--
ALTER TABLE `cash_book`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `customer_payments`
--
ALTER TABLE `customer_payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `damages`
--
ALTER TABLE `damages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `day_end_balance`
--
ALTER TABLE `day_end_balance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `day_end_reports`
--
ALTER TABLE `day_end_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `deleted_bills`
--
ALTER TABLE `deleted_bills`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `deleted_bill_items`
--
ALTER TABLE `deleted_bill_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `hold_bill_records`
--
ALTER TABLE `hold_bill_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=189;

--
-- AUTO_INCREMENT for table `hold_purchase_items`
--
ALTER TABLE `hold_purchase_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT for table `lorry_stock`
--
ALTER TABLE `lorry_stock`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `lorry_transactions`
--
ALTER TABLE `lorry_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `measurement_conversions`
--
ALTER TABLE `measurement_conversions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `opening_balance`
--
ALTER TABLE `opening_balance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT for table `payment_status`
--
ALTER TABLE `payment_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `pos_sales`
--
ALTER TABLE `pos_sales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `pos_sale_items`
--
ALTER TABLE `pos_sale_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `production_orders`
--
ALTER TABLE `production_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `production_order_items`
--
ALTER TABLE `production_order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=277;

--
-- AUTO_INCREMENT for table `promotions`
--
ALTER TABLE `promotions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `purchase_items`
--
ALTER TABLE `purchase_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=593;

--
-- AUTO_INCREMENT for table `raw_items`
--
ALTER TABLE `raw_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=267;

--
-- AUTO_INCREMENT for table `refunded_bill_items`
--
ALTER TABLE `refunded_bill_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT for table `rep_payments`
--
ALTER TABLE `rep_payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `returns`
--
ALTER TABLE `returns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `return_collections`
--
ALTER TABLE `return_collections`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `return_collection_items`
--
ALTER TABLE `return_collection_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `return_items`
--
ALTER TABLE `return_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT for table `routes`
--
ALTER TABLE `routes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `salaries`
--
ALTER TABLE `salaries`
  MODIFY `salary_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `salary_records`
--
ALTER TABLE `salary_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sales_items`
--
ALTER TABLE `sales_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sales_transactions`
--
ALTER TABLE `sales_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `signup`
--
ALTER TABLE `signup`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `stock_creations`
--
ALTER TABLE `stock_creations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `stock_entries`
--
ALTER TABLE `stock_entries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=149;

--
-- AUTO_INCREMENT for table `stock_entries_raw`
--
ALTER TABLE `stock_entries_raw`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `stock_transfer_items`
--
ALTER TABLE `stock_transfer_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `stock_transfer_records`
--
ALTER TABLE `stock_transfer_records`
  MODIFY `record_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `supplier_promotions`
--
ALTER TABLE `supplier_promotions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `unit`
--
ALTER TABLE `unit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user_permissions`
--
ALTER TABLE `user_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `fk_customer_route` FOREIGN KEY (`route_id`) REFERENCES `routes` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `customer_payments`
--
ALTER TABLE `customer_payments`
  ADD CONSTRAINT `fk_payment_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pos_sale_items`
--
ALTER TABLE `pos_sale_items`
  ADD CONSTRAINT `fk_sale_items_sale` FOREIGN KEY (`sale_id`) REFERENCES `pos_sales` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `return_items`
--
ALTER TABLE `return_items`
  ADD CONSTRAINT `return_items_ibfk_1` FOREIGN KEY (`return_id`) REFERENCES `returns` (`id`);

--
-- Constraints for table `sales_items`
--
ALTER TABLE `sales_items`
  ADD CONSTRAINT `fk_sales_items_sales` FOREIGN KEY (`sales_id`) REFERENCES `sales_transactions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stock_transfer_items`
--
ALTER TABLE `stock_transfer_items`
  ADD CONSTRAINT `stock_transfer_items_ibfk_1` FOREIGN KEY (`stock_transfer_id`) REFERENCES `stock_transfer_records` (`stock_transfer_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

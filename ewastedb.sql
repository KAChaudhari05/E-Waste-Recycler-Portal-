-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 26, 2025 at 08:45 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ewastedb`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `aemail` varchar(100) NOT NULL,
  `apassword` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`aemail`, `apassword`) VALUES
('khushi@gmail.com', 'khushi'),
('admin@gmail.com', 'admin'),
('admin@gmail.com', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` int(100) NOT NULL,
  `pid` int(10) NOT NULL,
  `itemName` varchar(10000) NOT NULL,
  `itemCondition` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `pid`, `itemName`, `itemCondition`) VALUES
(1, 4, 'lenevo', 'Completely Dead'),
(2, 5, 'Sony ', 'Broken Screen'),
(3, 6, 'dell', 'Completely Dead');

-- --------------------------------------------------------

--
-- Table structure for table `pickup_requests`
--

CREATE TABLE `pickup_requests` (
  `pid` int(255) NOT NULL,
  `uid` int(100) NOT NULL,
  `itemType` varchar(10000) NOT NULL,
  `pquantity` int(100) NOT NULL,
  `pickupDate` varchar(255) NOT NULL,
  `pstatus` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pickup_requests`
--

INSERT INTO `pickup_requests` (`pid`, `uid`, `itemType`, `pquantity`, `pickupDate`, `pstatus`) VALUES
(1, 1, 'Mobile', 1, '2025-07-15', 'Approved'),
(2, 1, 'Laptop', 1, '2025-07-15', 'Disapproved'),
(3, 1, 'Laptop', 2, '2025-07-15', 'Pending'),
(4, 2, 'Laptop', 9, '2025-07-16', 'Pending'),
(5, 1, 'Television', 5, '2025-07-16', 'Pending'),
(6, 1, 'Laptop', 8, '2025-07-26', 'Pending'),
(7, 1, 'Laptop', 2, '2025-07-15', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `recycler`
--

CREATE TABLE `recycler` (
  `rid` int(255) NOT NULL,
  `rname` varchar(100) NOT NULL,
  `rcontact` varchar(100) NOT NULL,
  `rlocation` varchar(500) NOT NULL,
  `remail` varchar(100) NOT NULL,
  `rpassword` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recycler`
--

INSERT INTO `recycler` (`rid`, `rname`, `rcontact`, `rlocation`, `remail`, `rpassword`) VALUES
(1, 'Recycler', '7620333757', 'Mumbai', 'recycler@gmail.com', 'recycler'),
(2, 'Sharma', '9876543219', 'mumbai', 'sharma@gmail.com', 'sharma'),
(3, 'priya', '9875790087', 'jalgaon', 'priya@gmail.com', 'priya'),
(4, 'Mr.John', '987465674', 'London', 'john@gmail.com', 'john'),
(5, 'Mr.Oberoi', '978568494095', 'England', 'oberoi@gmail.com', 'oberoi'),
(6, 'Mr. Roy', '8465589354', 'delhi', 'roy@gmail.com', 'roy');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `uid` int(255) NOT NULL,
  `uname` varchar(100) NOT NULL,
  `ucontact` varchar(100) NOT NULL,
  `uaddress` varchar(10) NOT NULL,
  `uemail` varchar(100) NOT NULL,
  `upassword` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`uid`, `uname`, `ucontact`, `uaddress`, `uemail`, `upassword`) VALUES
(1, 'User', '7620222737', 'Jalgaon', 'user@gmail.com', 'user'),
(2, 'yuti', '9422563615', 'jalgaon', 'yuti@gmail.com', 'yuti'),
(3, 'harshada', '9876536892', 'mumbai', 'harshada@gmail.com', 'harshada'),
(4, 'Amol Chaudhari', '9422563615', 'Jalgaon', 'amol@gmail.com', 'amol');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pickup_requests`
--
ALTER TABLE `pickup_requests`
  ADD PRIMARY KEY (`pid`);

--
-- Indexes for table `recycler`
--
ALTER TABLE `recycler`
  ADD PRIMARY KEY (`rid`),
  ADD UNIQUE KEY `remail` (`remail`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`uid`),
  ADD UNIQUE KEY `uemail` (`uemail`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pickup_requests`
--
ALTER TABLE `pickup_requests`
  MODIFY `pid` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `recycler`
--
ALTER TABLE `recycler`
  MODIFY `rid` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `uid` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

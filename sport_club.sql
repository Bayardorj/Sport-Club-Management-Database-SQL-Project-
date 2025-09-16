-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Oct 05, 2024 at 07:44 PM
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
-- Database: `sport_club`
--

-- --------------------------------------------------------

--
-- Table structure for table `Class`
--

CREATE TABLE `Class` (
  `ClassID` int(11) NOT NULL,
  `Class_name` varchar(100) NOT NULL,
  `TrainerID` int(11) NOT NULL,
  `FacilitiesID` int(11) NOT NULL,
  `Start_time` int(11) NOT NULL,
  `Fee` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Class`
--

INSERT INTO `Class` (`ClassID`, `Class_name`, `TrainerID`, `FacilitiesID`, `Start_time`, `Fee`) VALUES
(1, 'Swimming', 1, 1, 11, '200$');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `CustomerID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Surname` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Address` varchar(100) NOT NULL,
  `Phone_number` int(11) NOT NULL,
  `ClassID` int(11) NOT NULL,
  `StatusID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`CustomerID`, `Name`, `Surname`, `Email`, `Address`, `Phone_number`, `ClassID`, `StatusID`) VALUES
(1, 'Rashford', 'Marcus', 'Rash@gmail.com', 'Dvaro.st 4,Siaulia', 370674354, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `Facilities`
--

CREATE TABLE `Facilities` (
  `FacilitiesID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Capacity` int(11) NOT NULL,
  `Opening_time` varchar(100) NOT NULL,
  `Closing_time` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Facilities`
--

INSERT INTO `Facilities` (`FacilitiesID`, `Name`, `Capacity`, `Opening_time`, `Closing_time`) VALUES
(1, 'Swimming pool', 10, '9am', '8pm');

-- --------------------------------------------------------

--
-- Table structure for table `Payment`
--

CREATE TABLE `Payment` (
  `PaymentID` int(11) NOT NULL,
  `CustomerID` int(11) NOT NULL,
  `Amount` varchar(100) NOT NULL,
  `Payment_type` int(11) NOT NULL,
  `ProcessID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Payment`
--

INSERT INTO `Payment` (`PaymentID`, `CustomerID`, `Amount`, `Payment_type`, `ProcessID`) VALUES
(1, 1, '200$', 2, 1),
(2, 1, '400$', 4, 3);

-- --------------------------------------------------------

--
-- Table structure for table `Payment_process`
--

CREATE TABLE `Payment_process` (
  `id` int(11) NOT NULL,
  `process` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Payment_process`
--

INSERT INTO `Payment_process` (`id`, `process`) VALUES
(1, 'Paid'),
(2, 'Ongoing'),
(3, 'Not paid');

-- --------------------------------------------------------

--
-- Table structure for table `Payment_Type`
--

CREATE TABLE `Payment_Type` (
  `id` int(11) NOT NULL,
  `Type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Payment_Type`
--

INSERT INTO `Payment_Type` (`id`, `Type`) VALUES
(1, 'Cash'),
(2, 'Card'),
(3, 'Bank transfer'),
(4, 'Mobile payment');

-- --------------------------------------------------------

--
-- Table structure for table `Status`
--

CREATE TABLE `Status` (
  `id` int(11) NOT NULL,
  `status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Status`
--

INSERT INTO `Status` (`id`, `status`) VALUES
(1, 'Active'),
(2, 'Inactive');

-- --------------------------------------------------------

--
-- Table structure for table `Trainer`
--

CREATE TABLE `Trainer` (
  `TrainerID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Surname` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Address` varchar(100) NOT NULL,
  `Phone_number` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Trainer`
--

INSERT INTO `Trainer` (`TrainerID`, `Name`, `Surname`, `Email`, `Address`, `Phone_number`) VALUES
(1, 'Ten Hag', 'Eric', 'TenHag@gmail.com', 'Dubiyos.st 1B,Siaulia', 370564345);

-- --------------------------------------------------------

--
-- Table structure for table `Visits`
--

CREATE TABLE `Visits` (
  `id` int(11) NOT NULL,
  `CustomerID` int(11) NOT NULL,
  `ClassID` int(11) NOT NULL,
  `Check_in_time` varchar(100) NOT NULL,
  `Check_out_time` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Visits`
--

INSERT INTO `Visits` (`id`, `CustomerID`, `ClassID`, `Check_in_time`, `Check_out_time`) VALUES
(1, 1, 1, '2024.07.11 12:14', '2024.07.11 13:19');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Class`
--
ALTER TABLE `Class`
  ADD PRIMARY KEY (`ClassID`),
  ADD KEY `TrainerID` (`TrainerID`),
  ADD KEY `FacilitiesID` (`FacilitiesID`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`CustomerID`),
  ADD KEY `StatusID` (`StatusID`),
  ADD KEY `ClassID` (`ClassID`);

--
-- Indexes for table `Facilities`
--
ALTER TABLE `Facilities`
  ADD PRIMARY KEY (`FacilitiesID`);

--
-- Indexes for table `Payment`
--
ALTER TABLE `Payment`
  ADD PRIMARY KEY (`PaymentID`),
  ADD KEY `CustomerID` (`CustomerID`),
  ADD KEY `Payment_type` (`Payment_type`),
  ADD KEY `ProcessID` (`ProcessID`);

--
-- Indexes for table `Payment_process`
--
ALTER TABLE `Payment_process`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Payment_Type`
--
ALTER TABLE `Payment_Type`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Status`
--
ALTER TABLE `Status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Trainer`
--
ALTER TABLE `Trainer`
  ADD PRIMARY KEY (`TrainerID`);

--
-- Indexes for table `Visits`
--
ALTER TABLE `Visits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `CustomerID` (`CustomerID`),
  ADD KEY `ClassID` (`ClassID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Class`
--
ALTER TABLE `Class`
  MODIFY `ClassID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `CustomerID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `Facilities`
--
ALTER TABLE `Facilities`
  MODIFY `FacilitiesID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `Payment`
--
ALTER TABLE `Payment`
  MODIFY `PaymentID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `Payment_process`
--
ALTER TABLE `Payment_process`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `Payment_Type`
--
ALTER TABLE `Payment_Type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `Status`
--
ALTER TABLE `Status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `Trainer`
--
ALTER TABLE `Trainer`
  MODIFY `TrainerID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `Visits`
--
ALTER TABLE `Visits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Class`
--
ALTER TABLE `Class`
  ADD CONSTRAINT `class_ibfk_1` FOREIGN KEY (`TrainerID`) REFERENCES `Trainer` (`TrainerID`),
  ADD CONSTRAINT `class_ibfk_2` FOREIGN KEY (`FacilitiesID`) REFERENCES `Facilities` (`FacilitiesID`);

--
-- Constraints for table `customer`
--
ALTER TABLE `customer`
  ADD CONSTRAINT `customer_ibfk_1` FOREIGN KEY (`StatusID`) REFERENCES `Status` (`id`),
  ADD CONSTRAINT `customer_ibfk_2` FOREIGN KEY (`ClassID`) REFERENCES `Class` (`ClassID`);

--
-- Constraints for table `Payment`
--
ALTER TABLE `Payment`
  ADD CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `customer` (`CustomerID`),
  ADD CONSTRAINT `payment_ibfk_2` FOREIGN KEY (`Payment_type`) REFERENCES `Payment_Type` (`id`),
  ADD CONSTRAINT `payment_ibfk_3` FOREIGN KEY (`ProcessID`) REFERENCES `Payment_process` (`id`);

--
-- Constraints for table `Visits`
--
ALTER TABLE `Visits`
  ADD CONSTRAINT `visits_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `customer` (`CustomerID`),
  ADD CONSTRAINT `visits_ibfk_2` FOREIGN KEY (`ClassID`) REFERENCES `Class` (`ClassID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

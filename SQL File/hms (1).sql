-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 23, 2023 at 06:45 AM
-- Server version: 10.4.21-MariaDB
-- PHP Version: 8.0.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hms`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `updationDate` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `updationDate`) VALUES
(1, 'admin', 'admin123', '12-09-2023 12:33:59 PM');

-- --------------------------------------------------------

--
-- Table structure for table `appointment`
--

CREATE TABLE `appointment` (
  `id` int(11) NOT NULL,
  `doctorSpecialization` varchar(255) DEFAULT NULL,
  `doctorId` int(11) DEFAULT NULL,
  `userId` int(11) DEFAULT NULL,
  `consultancyFees` int(11) DEFAULT NULL,
  `appointmentDate` varchar(255) DEFAULT NULL,
  `appointmentTime` varchar(255) DEFAULT NULL,
  `postingDate` timestamp NULL DEFAULT current_timestamp(),
  `userStatus` int(11) DEFAULT NULL,
  `doctorStatus` int(11) DEFAULT NULL,
  `updationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `appointment`
--

INSERT INTO `appointment` (`id`, `doctorSpecialization`, `doctorId`, `userId`, `consultancyFees`, `appointmentDate`, `appointmentTime`, `postingDate`, `userStatus`, `doctorStatus`, `updationDate`) VALUES
(1, 'ENT', 1, 1, 500, '2022-11-10', '12:45 PM', '2022-11-06 12:21:48', 1, 0, '2022-11-06 12:23:35'),
(2, 'ENT', 1, 2, 500, '2022-11-17', '7:00 PM', '2022-11-06 13:16:18', 1, 1, NULL),
(3, 'Internal Medicine', 4, 3, 500, '2023-09-22', '1:15 PM', '2023-09-14 05:37:36', 1, 0, '2023-09-14 05:40:39'),
(4, 'Internal Medicine', 4, 3, 500, '2023-09-22', '1:30 PM', '2023-09-15 07:03:05', 1, 0, '2023-09-15 07:04:28'),
(5, 'Internal Medicine', 4, 3, 500, '2023-09-20', '9:45 AM', '2023-09-18 05:50:20', 1, 1, NULL),
(6, 'Dental Care', 13, 3, 1200, '2023-09-18', '11:45 AM', '2023-09-18 06:14:10', 1, 0, '2023-09-18 06:15:21');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `id` int(11) NOT NULL,
  `specilization` varchar(255) DEFAULT NULL,
  `doctorName` varchar(255) DEFAULT NULL,
  `address` longtext DEFAULT NULL,
  `docFees` varchar(255) DEFAULT NULL,
  `contactno` bigint(11) DEFAULT NULL,
  `docEmail` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `creationDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`id`, `specilization`, `doctorName`, `address`, `docFees`, `contactno`, `docEmail`, `password`, `creationDate`, `updationDate`) VALUES
(4, 'Internal Medicine', 'dr.mahesh', 'amreli', '2000', 9856321470, 'admin@gmail.com', '0192023a7bbd73250516f069df18b500', '2023-09-14 05:33:15', '2023-09-18 05:56:05'),
(5, 'Internal Medicine', 'dr.rajesh', 'amreli', '900', 9988563214, 'rajesh@gmail.com', 'bf44e33d9745e04551770c7a5a6cdb3b', '2023-09-18 05:55:45', NULL),
(6, 'Pediatrics', 'dr.harsh', 'rajkot', '500', 9856321470, 'harsh@gmail.com', 'b0aa651c991deca550252ed6cbba99ba', '2023-09-18 05:57:22', NULL),
(7, 'Pediatrics', 'dr.vivek', 'amreli', '300', 9563287410, 'vivek@gmail.com', '7d077f716c9a40f5660456534922464f', '2023-09-18 05:58:19', NULL),
(8, 'Radiology', 'dr.sagar', 'junadagh', '400', 9874563210, 'sagar@gmail.com', 'b4078c14fbcb7b3ef69a5f915a753d5b', '2023-09-18 05:59:50', NULL),
(9, 'General Surgery', 'dr.yash', 'surat', '700', 9856320147, 'yash@gmail.com', 'ba6562f29d5e6f42cfbf557aa08eb687', '2023-09-18 06:00:55', NULL),
(10, 'General Surgery', 'dr.parth', 'ahmdabad', '300', 9463258715, 'parth@gmail.com', '6db012f325716c8c81d88f23dc0d3302', '2023-09-18 06:02:11', NULL),
(11, 'Pathology', 'dr.rahul', 'amreli', '200', 9658743232, 'rahul@gmail.com', '2acb7811397a5c3bea8cba57b0388b79', '2023-09-18 06:03:10', NULL),
(12, 'Pathology', 'de.akshay', 'chalal, dhari, amreli', '800', 7025369841, 'akshay@gmail.com', '50977d6b4d7d7b056427ae04b90b251d', '2023-09-18 06:04:24', NULL),
(13, 'Dental Care', 'dr.nirav', 'lathi ', '1200', 9090902525, 'nirav@gmail.com', '8ad9ef47aaf6836e474e40f0b2996703', '2023-09-18 06:05:30', NULL),
(14, 'Dental Care', 'dr.aakash', 'lathi road, amreli', '500', 9856741258, 'aakash@gmail.com', 'f476d4c4c5391dd36309e25600ccb5e0', '2023-09-18 06:07:04', NULL),
(15, 'Endocrinologists', 'dr.jaydip', 'amreli', '650', 9823417569, 'jaydip@gmail.com', '93126f5cd93abbafdffdbf7a2c82036d', '2023-09-18 06:08:18', NULL),
(16, 'Neurologists', 'dr.jay', 'amreli', '250.', 9091929394, 'jay@gmail.com', 'f0e7d0d17cff891edbc9cdf92dcd9297', '2023-09-18 06:09:23', NULL),
(17, 'Neurologists', 'dr.piyush', 'amreli', '750', 9632587410, 'piyush@gmail.com', '6d31ebfd9579f5bbfbba63b659618e26', '2023-09-18 06:10:44', NULL),
(18, 'Endocrinologists', 'dr.naimish', 'amreli', '1100', 9625417830, 'naimish@gmail.com', '3cb411226d7362e239ee187a40110ad5', '2023-09-18 06:12:40', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `doctorslog`
--

CREATE TABLE `doctorslog` (
  `id` int(11) NOT NULL,
  `uid` int(11) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `userip` binary(16) DEFAULT NULL,
  `loginTime` timestamp NULL DEFAULT current_timestamp(),
  `logout` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `doctorslog`
--

INSERT INTO `doctorslog` (`id`, `uid`, `username`, `userip`, `loginTime`, `logout`, `status`) VALUES
(20, NULL, 'gfdgdf', 0x3a3a3100000000000000000000000000, '2022-11-04 01:02:16', NULL, 0),
(21, 2, 'charudua12@test.com', 0x3a3a3100000000000000000000000000, '2022-11-06 11:59:40', '06-11-2022 05:35:18 PM', 1),
(22, 2, 'charudua12@test.com', 0x3a3a3100000000000000000000000000, '2022-11-06 12:06:37', '06-11-2022 05:36:40 PM', 1),
(23, 2, 'charudua12@test.com', 0x3a3a3100000000000000000000000000, '2022-11-06 12:08:56', '06-11-2022 05:42:53 PM', 1),
(24, 1, 'anujk123@test.com', 0x3a3a3100000000000000000000000000, '2022-11-06 12:23:18', '06-11-2022 05:53:40 PM', 1),
(25, 2, 'charudua12@test.com', 0x3a3a3100000000000000000000000000, '2022-11-06 13:16:53', '06-11-2022 06:47:07 PM', 1),
(26, 1, 'anujk123@test.com', 0x3a3a3100000000000000000000000000, '2022-11-06 13:17:33', '06-11-2022 06:50:28 PM', 1),
(27, NULL, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-14 05:30:55', NULL, 0),
(28, NULL, 'admin@123', 0x3a3a3100000000000000000000000000, '2023-09-14 05:31:04', NULL, 0),
(29, NULL, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-14 05:31:35', NULL, 0),
(30, NULL, 'admin', 0x3a3a3100000000000000000000000000, '2023-09-14 05:31:49', NULL, 0),
(31, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-14 05:33:25', NULL, 1),
(32, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-14 05:38:13', NULL, 1),
(33, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-15 06:41:56', NULL, 1),
(34, NULL, 'admin', 0x3a3a3100000000000000000000000000, '2023-09-15 07:03:43', NULL, 0),
(35, NULL, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-15 07:03:49', NULL, 0),
(36, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-15 07:03:55', NULL, 1),
(37, NULL, 'admin', 0x3a3a3100000000000000000000000000, '2023-09-18 05:50:48', NULL, 0),
(38, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-18 05:50:55', NULL, 1),
(39, 13, 'nirav@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-18 06:13:24', NULL, 1),
(40, NULL, 'nirav@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-18 06:14:44', NULL, 0),
(41, 13, 'nirav@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-18 06:14:55', NULL, 1),
(42, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-20 05:51:41', NULL, 1),
(43, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-20 06:28:50', NULL, 1),
(44, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-20 07:08:03', NULL, 1),
(45, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-20 07:13:57', NULL, 1),
(46, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-20 07:15:10', NULL, 1),
(47, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-20 07:16:41', NULL, 1),
(48, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-20 07:17:14', NULL, 1),
(49, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-20 07:17:34', NULL, 1),
(50, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-20 07:20:39', NULL, 1),
(51, 4, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-21 06:48:20', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `doctorspecilization`
--

CREATE TABLE `doctorspecilization` (
  `id` int(11) NOT NULL,
  `specilization` varchar(255) DEFAULT NULL,
  `creationDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `doctorspecilization`
--

INSERT INTO `doctorspecilization` (`id`, `specilization`, `creationDate`, `updationDate`) VALUES
(2, 'Internal Medicine', '2022-10-30 18:09:57', NULL),
(5, 'Pediatrics', '2022-10-30 18:10:37', NULL),
(6, 'Radiology', '2022-10-30 18:10:46', NULL),
(7, 'General Surgery', '2022-10-30 18:10:56', NULL),
(10, 'Pathology', '2022-10-30 18:11:22', NULL),
(12, 'Dental Care', '2022-10-30 18:11:39', NULL),
(14, 'Endocrinologists', '2022-10-30 18:12:10', NULL),
(15, 'Neurologists', '2022-10-30 18:12:30', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblcontactus`
--

CREATE TABLE `tblcontactus` (
  `id` int(11) NOT NULL,
  `fullname` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contactno` bigint(12) DEFAULT NULL,
  `message` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `AdminRemark` mediumtext DEFAULT NULL,
  `LastupdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `IsRead` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblcontactus`
--

INSERT INTO `tblcontactus` (`id`, `fullname`, `email`, `contactno`, `message`, `PostingDate`, `AdminRemark`, `LastupdationDate`, `IsRead`) VALUES
(1, 'Anuj kumar', 'anujk30@test.com', 1425362514, 'This is for testing purposes.   This is for testing purposes.This is for testing purposes.This is for testing purposes.This is for testing purposes.This is for testing purposes.This is for testing purposes.This is for testing purposes.This is for testing purposes.', '2022-10-30 16:52:03', NULL, NULL, NULL),
(2, 'Anuj kumar', 'ak@gmail.com', 1111122233, 'This is for testing', '2022-11-06 13:13:41', 'Contact the patient', '2022-11-06 13:13:57', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tblpage`
--

CREATE TABLE `tblpage` (
  `ID` int(10) NOT NULL,
  `PageType` varchar(200) DEFAULT NULL,
  `PageTitle` varchar(200) DEFAULT NULL,
  `PageDescription` mediumtext DEFAULT NULL,
  `Email` varchar(120) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `UpdationDate` timestamp NULL DEFAULT current_timestamp(),
  `OpenningTime` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblpage`
--

INSERT INTO `tblpage` (`ID`, `PageType`, `PageTitle`, `PageDescription`, `Email`, `MobileNumber`, `UpdationDate`, `OpenningTime`) VALUES
(1, 'aboutus', 'About Us', '<b>The Hospital Management System (HMS) is designed for Any Hospital to replace their existing manual, paper based system. The new system is to control the following information; patient information, room availability, staff and operating room schedules, and patient invoices. These services are to be provided in an efficient, cost effective manner, with the goal of reducing the time and resources currently required for such tasks.</b>\r\n<b>A significant part of the operation of any hospital involves the acquisition, management and timely retrieval of great volumes of information. This information typically involves; patient personal information and medical history, staff information, room and ward scheduling, staff scheduling, operating theater scheduling and various facilities waiting lists. All of this information must be managed in an efficient and cost wise fashion so that an institution\'s resources may be effectively utilized HMS will automate the management of the hospital making it more efficient and error free. It aims at standardizing data, consolidating data ensuring data integrity and reducing inconsistencies.</b>', NULL, NULL, '2020-05-20 07:21:52', NULL),
(2, 'contactus', 'Contact Details', 'kamani science collage, lathi road,gujarat,India', 'admin@gmail.com', 1236547890, '2020-05-20 07:24:07', '9 am To 8 Pm');

-- --------------------------------------------------------

--
-- Table structure for table `tblpatient`
--

CREATE TABLE `tblpatient` (
  `ID` int(10) NOT NULL,
  `Docid` int(10) DEFAULT NULL,
  `PatientName` varchar(200) DEFAULT NULL,
  `PatientContno` bigint(10) DEFAULT NULL,
  `PatientEmail` varchar(200) DEFAULT NULL,
  `PatientGender` varchar(50) DEFAULT NULL,
  `PatientAdd` mediumtext DEFAULT NULL,
  `PatientAge` int(10) DEFAULT NULL,
  `PatientMedhis` mediumtext DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblpatient`
--

INSERT INTO `tblpatient` (`ID`, `Docid`, `PatientName`, `PatientContno`, `PatientEmail`, `PatientGender`, `PatientAdd`, `PatientAge`, `PatientMedhis`, `CreationDate`, `UpdationDate`) VALUES
(1, 1, 'Amit Kumar', 1231231230, 'amitk@gmail.com', 'male', 'New Delhi india', 35, 'NA', '2022-11-06 13:18:31', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `userlog`
--

CREATE TABLE `userlog` (
  `id` int(11) NOT NULL,
  `uid` int(11) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `userip` binary(16) DEFAULT NULL,
  `loginTime` timestamp NULL DEFAULT current_timestamp(),
  `logout` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `userlog`
--

INSERT INTO `userlog` (`id`, `uid`, `username`, `userip`, `loginTime`, `logout`, `status`) VALUES
(1, 1, 'johndoe12@test.com', 0x3a3a3100000000000000000000000000, '2022-11-06 12:14:11', NULL, 1),
(2, 1, 'johndoe12@test.com', 0x3a3a3100000000000000000000000000, '2022-11-06 12:21:20', '06-11-2022 05:53:00 PM', 1),
(3, NULL, 'amitk@gmail.com', 0x3a3a3100000000000000000000000000, '2022-11-06 13:15:43', NULL, 0),
(4, 2, 'amitk@gmail.com', 0x3a3a3100000000000000000000000000, '2022-11-06 13:15:58', '06-11-2022 06:50:46 PM', 1),
(5, NULL, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-14 05:28:38', NULL, 0),
(6, NULL, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-14 05:34:14', NULL, 0),
(7, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-14 05:35:54', NULL, 1),
(8, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-14 05:40:24', NULL, 1),
(9, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-15 06:41:42', NULL, 1),
(10, NULL, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-15 07:02:10', NULL, 0),
(11, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-15 07:02:17', NULL, 1),
(12, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-15 07:04:14', NULL, 1),
(13, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-18 05:44:30', NULL, 1),
(14, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-18 05:49:57', NULL, 1),
(15, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-18 05:53:54', NULL, 1),
(16, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-18 06:13:38', NULL, 1),
(17, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-18 06:15:31', NULL, 1),
(18, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-18 06:19:32', NULL, 1),
(19, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-18 06:19:45', NULL, 1),
(20, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-20 05:51:30', NULL, 1),
(21, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-20 06:28:58', NULL, 1),
(22, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-20 06:58:29', NULL, 1),
(23, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-21 07:03:19', NULL, 1),
(24, 3, 'admin@gmail.com', 0x3a3a3100000000000000000000000000, '2023-09-21 07:12:01', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullName` varchar(255) DEFAULT NULL,
  `address` longtext DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `regDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullName`, `address`, `city`, `gender`, `email`, `password`, `regDate`, `updationDate`) VALUES
(3, 'admin', 'amreli', 'amreli', 'male', 'admin@gmail.com', '0192023a7bbd73250516f069df18b500', '2023-09-14 05:35:22', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doctorslog`
--
ALTER TABLE `doctorslog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doctorspecilization`
--
ALTER TABLE `doctorspecilization`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblcontactus`
--
ALTER TABLE `tblcontactus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblpage`
--
ALTER TABLE `tblpage`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblpatient`
--
ALTER TABLE `tblpatient`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `userlog`
--
ALTER TABLE `userlog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `appointment`
--
ALTER TABLE `appointment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `doctorslog`
--
ALTER TABLE `doctorslog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `doctorspecilization`
--
ALTER TABLE `doctorspecilization`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `tblcontactus`
--
ALTER TABLE `tblcontactus`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblpage`
--
ALTER TABLE `tblpage`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblpatient`
--
ALTER TABLE `tblpatient`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `userlog`
--
ALTER TABLE `userlog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

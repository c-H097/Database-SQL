-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 22, 2026 at 06:40 PM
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
-- Database: `petdb1`
--
CREATE DATABASE IF NOT EXISTS `petdb1` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `petdb1`;

-- --------------------------------------------------------

--
-- Table structure for table `admittedto`
--

CREATE TABLE `admittedto` (
  `petNo` int(11) NOT NULL,
  `penNo` int(11) NOT NULL,
  `datePlaced` date DEFAULT NULL,
  `dateRemoved` date DEFAULT NULL,
  `comments` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admittedto`
--

INSERT INTO `admittedto` (`petNo`, `penNo`, `datePlaced`, `dateRemoved`, `comments`) VALUES
(11, 19, '2026-02-18', '2026-02-21', 'Scheduled for a follow-up; Sent home with a nebulizer and antibiotics'),
(32, 101, '2026-02-20', NULL, 'Not finished with treatment plan; Scheduled for follow-up'),
(54, 5, '2026-02-21', '2026-02-24', 'Sent home with antibiotics'),
(55, 3, '2026-02-22', '2026-02-25', 'Finished treatment; Scheduled for follow-ups'),
(66, 3, '2026-02-22', '2026-02-25', 'Finished treatment; Scheduled for follow-ups'),
(67, 6, '2026-02-22', '2026-02-25', 'Finished treatment; Scheduled for follow-ups'),
(68, 6, '2026-02-22', '2026-02-25', 'Finished treatment; Scheduled for follow-ups'),
(69, 6, '2026-02-22', '2026-02-25', 'Finished treatment; Scheduled for follow-ups'),
(78, 6, '2026-02-22', NULL, 'Requires further monitoring; Scheduled for followup');

-- --------------------------------------------------------

--
-- Table structure for table `appointment`
--

CREATE TABLE `appointment` (
  `appointmentNo` int(11) NOT NULL,
  `petNo` int(11) DEFAULT NULL,
  `appointmentDate` date DEFAULT NULL,
  `appointmentTime` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment`
--

INSERT INTO `appointment` (`appointmentNo`, `petNo`, `appointmentDate`, `appointmentTime`) VALUES
(10, 2, '2026-04-17', '09:00:00'),
(20, 11, '2026-03-01', '11:00:00'),
(30, 32, '2026-03-30', '12:00:00'),
(40, 54, '2026-03-21', '08:00:00'),
(50, 55, '2026-04-22', '14:00:00'),
(60, 66, '2026-04-22', '14:00:00'),
(70, 67, '2026-04-22', '14:00:00'),
(80, 68, '2026-04-22', '14:00:00'),
(90, 69, '2026-04-22', '14:00:00'),
(100, 78, '2026-03-12', '10:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `clinic`
--

CREATE TABLE `clinic` (
  `clinicNo` int(11) NOT NULL,
  `street` varchar(50) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `postcode` varchar(20) DEFAULT NULL,
  `telephoneNo` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clinic`
--

INSERT INTO `clinic` (`clinicNo`, `street`, `city`, `postcode`, `telephoneNo`, `email`) VALUES
(1, '221B Baker Street', 'London', 'NW1 6XE', '0191-9901238', 'LDNclinic@gmail.com'),
(2, '50 Princes Street', 'Edinburgh', 'EH2 2BY', '0111-9971258', 'EDIclinic@gmail.com'),
(3, '5 Castle Street', 'Cardiff', 'CF10 1BS', '0122-1101568', 'CDFclinic@gmail.com'),
(4, '30 Queen\'s Road', 'Chelsea', 'BS8 1FD', '0141-4401234', 'CHEclinic@gmail.com'),
(5, '1 Albert Square', 'Manchester', 'M2 5DB', '0166-6601238', 'MCRclinic@gmail.com'),
(6, '12 George Street', 'Glasgow', 'G1 1QE', '0101-9001232', 'GLAclinic@gmail.com'),
(7, '25 Grafton Street', 'Dublin', 'W1S 4JD', '0191-9901238', 'DUBclinic@gmail.com'),
(8, '15 King\'s Road', 'Chelsea', 'SW3 4RP', '0191-9911238', 'CHEclinic@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `dependants`
--

CREATE TABLE `dependants` (
  `fName` varchar(50) NOT NULL,
  `lName` varchar(50) NOT NULL,
  `DoB` date DEFAULT NULL,
  `staffNo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dependants`
--

INSERT INTO `dependants` (`fName`, `lName`, `DoB`, `staffNo`) VALUES
('Olivia', 'Smith', '2015-03-12', 112),
('James', 'Jones', '2018-07-24', 114),
('Emma', 'Singh', '2012-11-05', 115),
('Benjamin', 'Matthews', '2016-09-30', 116),
('Sophia', 'Matthews', '2020-01-18', 116),
('Isabella', 'Adams', '2014-05-22', 120),
('Liam', 'Yang', '2019-12-08', 133),
('Mia', 'Yang', '2017-08-14', 133);

-- --------------------------------------------------------

--
-- Table structure for table `employmenthistory`
--

CREATE TABLE `employmenthistory` (
  `staffNo` int(11) NOT NULL,
  `position` varchar(50) NOT NULL,
  `employmentType` varchar(50) DEFAULT NULL,
  `startDate` date NOT NULL,
  `endDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employmenthistory`
--

INSERT INTO `employmenthistory` (`staffNo`, `position`, `employmentType`, `startDate`, `endDate`) VALUES
(112, 'Veterinary Assistant', 'Full-time', '2020-01-02', '2017-02-02'),
(114, 'Veterinary Receptionist', 'Full-time', '2005-01-01', '2008-01-01'),
(115, 'Pet Groomer', 'Full-time', '2019-01-01', '2021-03-01'),
(118, 'Veterinary Hospital Manager', 'Full-time', '2000-01-01', '2002-06-03'),
(120, 'Veterinary Radiologist', 'Full-time', '2010-01-01', '2013-01-09'),
(123, 'Veterinary Pharmacist', 'Full-time', '2012-01-01', '2016-06-06'),
(144, 'Veterinarian', 'Full-time', '2000-04-01', '2001-03-03'),
(168, 'Veterinary Surgeon', 'Full-time', '2007-01-01', '2008-06-06');

-- --------------------------------------------------------

--
-- Table structure for table `examination`
--

CREATE TABLE `examination` (
  `examNo` int(11) NOT NULL,
  `examDate` date DEFAULT NULL,
  `examTime` time DEFAULT NULL,
  `petNo` int(11) DEFAULT NULL,
  `examResultDescription` varchar(255) DEFAULT NULL,
  `staffNo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `examination`
--

INSERT INTO `examination` (`examNo`, `examDate`, `examTime`, `petNo`, `examResultDescription`, `staffNo`) VALUES
(1, '2026-02-17', '09:00:00', 1, 'Satisfactory vitals for a senoir dog; Slightly Overweight', 119),
(2, '2026-02-18', '10:00:00', 5, 'Bacterial infection which caused the buoyancy issues; administered antibiotics', 119),
(3, '2026-02-18', '12:00:00', 6, 'Healthy parrot; Excellent cognitive function and growth', 144),
(4, '2026-02-18', '15:00:00', 11, 'Severe avian pneumonia; Admtted to be monitored closely; Administered antibiotics with regular usage of nebulizer', 122),
(5, '2026-02-18', '07:00:00', 12, 'Good vitals; Early signs of arthritis on knees; prescribed topical creams ', 119),
(6, '2026-02-19', '09:00:00', 21, 'Mild bacterial eye infection; Prescribed eyedrops and antibiotics', 144),
(7, '2026-02-20', '10:00:00', 32, 'Severe right wing fracture; referred to veterinary surgeon', 144),
(8, '2026-02-20', '11:00:00', 33, 'Overgrown peg teeth; Filed down under anesthesia and prescibed antibiotics', 119),
(9, '2026-02-20', '12:00:00', 43, 'Satisfactory health and healthy blood levels', 144),
(10, '2026-02-20', '14:00:00', 55, 'Healthy puppies; Good growth and temperament', 144),
(11, '2026-02-22', '14:00:00', 66, 'Healthy puppies; Good growth and temperament', 144),
(12, '2026-02-22', '14:00:00', 67, 'Healthy puppies; Good growth and temperament', 144),
(13, '2026-02-22', '14:00:00', 68, 'Healthy puppies; Good growth and temperament', 144),
(14, '2026-02-22', '14:00:00', 69, 'Healthy puppies; Good growth and temperament', 144),
(15, '2026-02-22', '08:00:00', 78, 'Inflamed airways from breathing in dust; Weak young parrot; Needs further monitoring; Administered antibiotics', 119);

-- --------------------------------------------------------

--
-- Table structure for table `invoice`
--

CREATE TABLE `invoice` (
  `invoiceNo` int(11) NOT NULL,
  `invoiceDate` date DEFAULT NULL,
  `ownerNo` int(11) DEFAULT NULL,
  `examNo` int(11) DEFAULT NULL,
  `paymentDate` date DEFAULT NULL,
  `paymentMethod` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoice`
--

INSERT INTO `invoice` (`invoiceNo`, `invoiceDate`, `ownerNo`, `examNo`, `paymentDate`, `paymentMethod`) VALUES
(100, '2026-02-17', 1, 1, '2026-02-17', 'E-Wallet'),
(111, '2026-02-17', 2, 2, '2026-02-17', 'E-Wallet'),
(112, '2026-02-18', 3, 3, '2026-02-18', 'Cash'),
(113, '2026-02-18', 5, 4, '2026-02-20', 'Bank Transfer'),
(114, '2026-02-18', 11, 5, '2026-02-18', 'Visa'),
(115, '2026-02-19', 34, 6, '2026-02-19', 'E-Wallet'),
(116, '2026-02-20', 54, 7, '2026-02-21', 'Cheque'),
(117, '2026-02-20', 65, 8, '2026-02-20', 'Visa'),
(118, '2026-02-20', 76, 9, '2026-02-20', 'Cash'),
(119, '2026-02-20', 90, 10, '2026-02-20', 'Visa'),
(120, '2026-02-21', 97, 11, '2026-02-21', 'Cash'),
(121, '2026-02-22', 97, 12, '2026-02-25', 'Cheque'),
(122, '2026-02-22', 97, 13, '2026-02-25', 'Cheque'),
(123, '2026-02-24', 97, 14, '2026-02-25', 'Cheque'),
(124, '2026-02-24', 97, 15, '2026-02-25', 'Cheque');

-- --------------------------------------------------------

--
-- Table structure for table `pen`
--

CREATE TABLE `pen` (
  `penNo` int(11) NOT NULL,
  `capacity` int(11) DEFAULT NULL,
  `availabilityStatus` varchar(20) DEFAULT NULL,
  `clinicNo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pen`
--

INSERT INTO `pen` (`penNo`, `capacity`, `availabilityStatus`, `clinicNo`) VALUES
(1, 4, 'Available', 1),
(2, 1, 'Available', 1),
(3, 2, 'Full', 1),
(4, 1, 'Available', 1),
(5, 1, 'Full', 1),
(6, 4, 'Full', 1),
(7, 1, 'Available', 1),
(8, 1, 'Available', 1),
(9, 2, 'Available', 1),
(10, 2, 'Available', 1),
(11, 4, 'Available', 1),
(12, 2, 'Available', 1),
(13, 3, 'Available', 1),
(14, 1, 'Available', 1),
(15, 1, 'Available', 1),
(16, 2, 'Available', 1),
(17, 1, 'Available', 2),
(18, 1, 'Available', 2),
(19, 1, 'Full', 2),
(20, 2, 'Available', 2),
(21, 3, 'Available', 2),
(22, 2, 'Available', 2),
(23, 4, 'Available', 2),
(24, 3, 'Available', 2),
(25, 2, 'Available', 2),
(26, 2, 'Available', 2),
(27, 1, 'Available', 2),
(28, 1, 'Available', 2),
(29, 4, 'Available', 2),
(30, 1, 'Available', 2),
(31, 1, 'Available', 2),
(32, 4, 'Available', 3),
(33, 4, 'Available', 3),
(34, 4, 'Available', 3),
(35, 3, 'Available', 3),
(36, 1, 'Available', 3),
(37, 1, 'Available', 3),
(38, 1, 'Available', 3),
(39, 1, 'Available', 3),
(40, 1, 'Available', 3),
(41, 1, 'Available', 3),
(42, 2, 'Available', 3),
(43, 2, 'Available', 3),
(44, 1, 'Available', 3),
(45, 1, 'Available', 3),
(46, 3, 'Available', 3),
(47, 1, 'Available', 4),
(48, 1, 'Available', 4),
(49, 1, 'Available', 4),
(50, 2, 'Available', 4),
(51, 2, 'Available', 4),
(52, 2, 'Available', 4),
(53, 4, 'Available', 4),
(54, 4, 'Available', 4),
(55, 3, 'Available', 4),
(56, 3, 'Available', 4),
(57, 2, 'Available', 4),
(58, 1, 'Available', 4),
(59, 1, 'Available', 4),
(60, 1, 'Available', 4),
(61, 2, 'Available', 4),
(62, 1, 'Available', 4),
(63, 1, 'Available', 4),
(64, 2, 'Available', 5),
(65, 4, 'Available', 5),
(66, 4, 'Available', 5),
(67, 3, 'Available', 5),
(68, 4, 'Available', 5),
(69, 3, 'Available', 5),
(70, 2, 'Available', 5),
(71, 1, 'Available', 5),
(72, 1, 'Available', 5),
(73, 1, 'Available', 5),
(74, 1, 'Available', 5),
(75, 1, 'Available', 5),
(76, 1, 'Available', 5),
(77, 1, 'Available', 5),
(78, 1, 'Available', 5),
(79, 1, 'Available', 6),
(80, 4, 'Available', 6),
(81, 4, 'Available', 6),
(82, 3, 'Available', 6),
(83, 3, 'Available', 6),
(84, 3, 'Available', 6),
(85, 3, 'Available', 6),
(86, 1, 'Available', 6),
(87, 2, 'Available', 6),
(88, 2, 'Available', 6),
(89, 1, 'Available', 6),
(90, 1, 'Available', 6),
(91, 1, 'Available', 6),
(92, 1, 'Available', 6),
(93, 1, 'Available', 6),
(94, 4, 'Available', 7),
(95, 4, 'Available', 7),
(96, 3, 'Available', 7),
(97, 3, 'Available', 7),
(98, 3, 'Available', 7),
(99, 1, 'Available', 7),
(100, 1, 'Available', 7),
(101, 1, 'Full', 7),
(102, 1, 'Available', 7),
(103, 2, 'Available', 7),
(104, 1, 'Available', 7),
(105, 2, 'Available', 7),
(106, 4, 'Available', 7),
(107, 4, 'Available', 7),
(108, 2, 'Available', 7),
(109, 3, 'Available', 7),
(110, 3, 'Available', 7),
(111, 1, 'Available', 7),
(112, 1, 'Available', 7),
(113, 2, 'Available', 7),
(114, 3, 'Available', 8),
(115, 3, 'Available', 8),
(116, 2, 'Available', 8),
(117, 4, 'Available', 8),
(118, 4, 'Available', 8),
(119, 2, 'Available', 8),
(120, 1, 'Available', 8),
(121, 1, 'Available', 8),
(122, 1, 'Available', 8),
(123, 3, 'Available', 8),
(124, 2, 'Available', 8),
(125, 4, 'Available', 8),
(126, 1, 'Available', 8),
(127, 1, 'Available', 8),
(128, 1, 'Available', 8),
(129, 1, 'Available', 8),
(130, 1, 'Available', 8),
(131, 1, 'Available', 8),
(132, 1, 'Available', 8),
(133, 2, 'Available', 8),
(134, 3, 'Available', 8),
(135, 4, 'Available', 8),
(136, 4, 'Available', 8),
(137, 3, 'Available', 8),
(138, 1, 'Available', 8);

-- --------------------------------------------------------

--
-- Table structure for table `pet`
--

CREATE TABLE `pet` (
  `petNo` int(11) NOT NULL,
  `petName` varchar(50) DEFAULT NULL,
  `petType` varchar(50) DEFAULT NULL,
  `description` varchar(225) DEFAULT NULL,
  `DoB` date DEFAULT NULL,
  `registrationDate` date DEFAULT NULL,
  `currentStatus` varchar(20) DEFAULT NULL,
  `ownerNo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pet`
--

INSERT INTO `pet` (`petNo`, `petName`, `petType`, `description`, `DoB`, `registrationDate`, `currentStatus`, `ownerNo`) VALUES
(1, 'Lucky', 'Dog', 'Golden Retriever; Checkup', '2012-12-19', '2026-02-17', 'Alive', 11),
(2, 'Mavis', 'Cat', 'Bombay Cat; Grooming', '1995-01-09', '2026-02-17', 'Alive', 90),
(5, 'Nemo', 'Fish', 'Goldfish; Swim Bladder Disorder', NULL, '2026-02-18', 'Alive', 3),
(6, 'Smoky', 'Parrot', 'African Grey Parrot; Checkup', '2001-09-21', '2026-02-18', 'Alive', 5),
(11, 'Atlas', 'Falcon', 'Red-Tailed Hawk; Pneumonia', '2003-06-06', '2026-02-18', 'Alive', 34),
(12, 'Bella', 'Dog', 'Rottweiler; Vaccine and Checkup', '2020-01-01', '2026-02-19', 'Alive', 2),
(21, 'Hamlet', 'Hamster', 'Russian Dwarf Hamster; Eye Infection ', NULL, '2026-02-20', 'Alive', 99),
(32, 'Skittles', 'Parrot', 'Scarlet Macaw; Broken Wing', '1975-02-08', '2026-02-20', 'Alive', 65),
(33, 'Toast', 'Rabbit', 'Lop Rabbit; Dental Disease', '2020-01-05', '2026-02-20', 'Alive', 76),
(43, 'Max', 'Dog', 'Rottweiler; Vaccine and Checkup', '2006-01-01', '2026-02-20', 'Alive', 98),
(54, 'Tiger', 'Cat', 'Tabby Cat; Neuter', '2026-02-12', '2026-02-21', 'Alive', 1),
(55, 'Bear', 'Dog', 'Rottweiler; Vaccine and Checkup and Bloodwork', '2026-01-01', '2026-02-22', 'Alive', 97),
(66, 'Luna', 'Dog', 'Rottweiler; Vaccine and Checkup and Bloodwork', '2026-01-01', '2026-02-22', 'Alive', 97),
(67, 'Coco', 'Dog', 'Rottweiler; Vaccine and Checkup and Bloodwork', '2026-01-01', '2026-02-22', 'Alive', 97),
(68, 'Roscoe', 'Dog', 'Rottweiler; Vaccine and Checkup and Bloodwork', '2026-01-01', '2026-02-22', 'Alive', 97),
(69, 'Snickers', 'Dog', 'Rottweiler; Vaccine and Checkup and Bloodwork', '2026-01-01', '2026-02-22', 'Alive', 97),
(78, 'Rio', 'Parrot', 'Budgerigar; Respiratory Distress', '2024-09-21', '2026-02-25', 'Alive', 54);

-- --------------------------------------------------------

--
-- Table structure for table `petowner`
--

CREATE TABLE `petowner` (
  `ownerNo` int(11) NOT NULL,
  `fName` varchar(50) DEFAULT NULL,
  `lName` varchar(50) DEFAULT NULL,
  `street` varchar(50) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `postcode` varchar(20) DEFAULT NULL,
  `homeTelNo` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `petowner`
--

INSERT INTO `petowner` (`ownerNo`, `fName`, `lName`, `street`, `city`, `postcode`, `homeTelNo`, `email`) VALUES
(1, 'Naomi', 'Zanele', '68 Chapel Street', 'Salford', 'M3 5B2', '014-2213312', 'NaomiZZZanele1998@gmail.com'),
(2, 'Lilly', 'King', '120 Queen Street', 'Glasgow', 'G1 3DS', '010-1122223', 'LillsK1NG96@outlook.com'),
(3, 'Archie', 'Fletcher', '27 Bridge Street', 'Bristol', 'BS1 4XE', '015-3312455', 'ArchieFischer2213@gmail.com'),
(5, 'Norman', 'Fisher', '45 King Street', 'Manchester', 'M1 4AB', '016-8879012', 'FishyNorm4N8891@outlook.com'),
(11, 'Alex', 'Murphy', '14 High Street ', 'Oxford', 'OX1 4BJ', '017-7112130', 'AlexMp88@gmail.com'),
(34, 'Robinson', 'White', '88 Station Road', 'Leeds', 'LS1 3AA', '012-2109221', 'RobbieWh1te22@gmail.com'),
(54, 'Arthur', 'Moss', '22 Union Street', 'Aberdeen', 'AB10 1TL', '012-8890121', 'Arth7rM0ss22@hotmail.com'),
(65, 'Bill', 'Clarke', '19 Victoria Avenue', 'Newcastle', 'NE1 5DL', '018-2332112', 'BillCClark389@gmail.com'),
(76, 'Alice', 'Lee', '60 Park Lane', 'London', 'W1K 7AH', '016-1323112', 'AliceL3311@gmail.com'),
(90, 'Sarah', 'Evans', '72 Market Street', 'Cambridge', 'CB2 3QJ', '011-1221332', 'EvansS77@hotmail.com'),
(97, 'Conner', 'Hawthorne', '40 Albert Road', 'Portsmouth', 'PO1 2SW', '012-2290932', 'HawthorneC0nn@gmail.com'),
(98, 'Taylor', 'Miller', '18 College Green', 'Bristol', 'BS1 5TB', '018-1121332', 'MillerT4yT4y@outlook.com'),
(99, 'Jacky', 'Jackson', '33 Church Road', 'Liverpool', 'L1 2HF', '019-0991231', 'JJ4CKs0n@outlook.com');

-- --------------------------------------------------------

--
-- Table structure for table `proposes`
--

CREATE TABLE `proposes` (
  `examNo` int(11) NOT NULL,
  `treatmentNo` int(11) NOT NULL,
  `quantityRequired` int(11) DEFAULT NULL,
  `startDate` date DEFAULT NULL,
  `endDate` date DEFAULT NULL,
  `comments` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `proposes`
--

INSERT INTO `proposes` (`examNo`, `treatmentNo`, `quantityRequired`, `startDate`, `endDate`, `comments`) VALUES
(1, 1, 2, '2026-02-17', '2026-05-17', 'Reduce caloric intake; Use high protien foods'),
(2, 2, 2, '2026-02-18', '2026-06-01', 'Use antibiotics; Keep water level shallow to help fish reach surface easily'),
(4, 5, 3, '2026-02-18', '2026-06-18', 'Use antibiotics and nebulizer; Keep bird isolated fom other birds in a warm room with good ventilation; '),
(5, 6, 2, '2026-02-18', '2026-04-18', 'Use topical creams and start with light excercise'),
(6, 11, 2, '2026-02-19', '2026-03-05', 'Use antibiotic drops and keep eyes clean'),
(7, 12, 3, '2026-02-20', '2026-08-20', 'Keep parrot in cage to avoid re-injury; Use antibiotics and change bandages regularly'),
(8, 21, 2, '2026-02-20', '2026-04-20', 'Use hard or leafy foods to encourage dental wear (hay or leafy greens); Use antibiotics'),
(15, 67, 3, '2026-02-22', '2026-05-22', 'Keep parrot in cage to avoid re-injury; use a vaporizer or keep bird in a humid room to clear airways; Do not use scented products');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `staffNo` int(11) NOT NULL,
  `position` varchar(50) DEFAULT NULL,
  `fName` varchar(50) DEFAULT NULL,
  `lName` varchar(50) DEFAULT NULL,
  `street` varchar(50) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `postcode` varchar(20) DEFAULT NULL,
  `DoB` date DEFAULT NULL,
  `sex` varchar(10) DEFAULT NULL,
  `insuranceNo` varchar(50) DEFAULT NULL,
  `qualification` varchar(100) DEFAULT NULL,
  `annualSalary` decimal(10,2) DEFAULT NULL,
  `mentorNo` int(11) DEFAULT NULL,
  `clinicNo` int(11) DEFAULT NULL,
  `startdate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staffNo`, `position`, `fName`, `lName`, `street`, `city`, `postcode`, `DoB`, `sex`, `insuranceNo`, `qualification`, `annualSalary`, `mentorNo`, `clinicNo`, `startdate`) VALUES
(112, 'Veterinary Assistant', 'Mary', 'Smith', '9 Castle Hill', 'Windsor', 'SL4 1PD', '1998-10-01', 'Female', 'AB9909A', 'Masters', 19000.00, 144, 1, '2018-01-01'),
(114, 'Veterinary Receptionist', 'John', 'Jones', '9 Castle Hill', 'Windsor', 'SL4 1PD', '1989-06-21', 'Male', 'BC9908Y', 'Bachelors', 10500.00, 118, 1, '2009-01-01'),
(115, 'Pet Groomer', 'Arya', 'Singh', '77 Duke Street', 'Brighton', 'BN1 1EA', '2000-01-19', 'Female', 'XX0078A', 'Bachelors', 11500.00, 125, 3, '2022-01-01'),
(116, 'Veterinary Technician', 'David', 'Matthews', '221B Baker Street', 'London', 'NW1 6XE', '2001-01-01', 'Male', 'BD0091W', 'Diploma', 11000.00, 168, 5, '2020-01-01'),
(118, 'Veterinary Hospital Manager', 'Anthony', 'Michaels', '56 Mill Road', 'Cambridge', 'CB1 2AZ', '1999-09-26', 'Male', 'WE9812R', 'Masters', 21900.00, NULL, 6, '2003-01-01'),
(119, 'Veterinarian', 'Mason', 'Daniels', '14 High Street', 'Oxford', 'OX1 4BJ', '1999-09-12', 'Male', 'OO0998P', 'Bachelors', 25000.00, 144, 2, '2021-01-01'),
(120, 'Veterinary Radiologist', 'Emma', 'Adams', '5 St Mary\'s Street', 'Cardiff', 'CF10 1DX', '1987-12-21', 'Female', 'PA1221D', 'Doctorate', 27200.00, 168, 7, '2014-01-01'),
(122, 'Falcon Specialist', 'Salem', 'Abdullah', '45 King Street', 'Manchester', 'M1 4AB', '2002-09-08', 'Male', 'AR5567I', 'Bachelors', 18000.00, NULL, 2, '2024-01-01'),
(123, 'Veterinary Pharmacist', 'Xun', 'Zhang', '40 Albert Road', 'Portsmouth', 'PO1 2SW', '1997-04-23', 'Male', 'SD4321A', 'Masters', 16400.00, 144, 5, '2017-01-01'),
(125, 'Pet Groomer', 'Aaron', 'Smith', '12 North Street', 'Exeter', 'EX4 3QS', '2003-10-21', 'Male', 'XW9800E', 'Bachelors', 11500.00, NULL, 8, '2021-01-01'),
(133, 'Veterinary Assistant', 'Crystal', 'Yang', '120 Queen Street', 'Glasgow', 'G1 3DS', '2002-12-07', 'Female', 'PU9908Q', 'Diploma', 19000.00, 119, 3, '2023-01-01'),
(144, 'Veterinarian', 'Phillip', 'Moore', '60 Park Lane', 'London', 'W1K 7AH', '1978-02-28', 'Male', 'CD6008A', 'Doctorate', 25000.00, NULL, 4, '2002-01-01'),
(168, 'Veterinary Surgeon', 'Lillian', 'Peters', '22 Union Street', 'Aberdeen', 'AB10 1TL', '1988-09-28', 'Female', 'CC9890E', 'Doctorate', 27600.00, NULL, 8, '2009-01-01');

-- --------------------------------------------------------

--
-- Table structure for table `stafftelephoneno`
--

CREATE TABLE `stafftelephoneno` (
  `staffNo` int(11) NOT NULL,
  `telephoneNo` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stafftelephoneno`
--

INSERT INTO `stafftelephoneno` (`staffNo`, `telephoneNo`) VALUES
(112, '013-2345442'),
(112, '017-9909887'),
(112, '019-2343243'),
(114, '019-9981212'),
(115, '019-2212211'),
(116, '018-2213456'),
(118, '014-3454345'),
(118, '016-9907651'),
(119, '013-3247788'),
(120, '011-8892321'),
(122, '010-9986545'),
(123, '014-4567788'),
(125, '017-4354455'),
(125, '017-6657786'),
(133, '012-0998776'),
(144, '011-5545667'),
(168, '016-6666231');

-- --------------------------------------------------------

--
-- Table structure for table `treatment`
--

CREATE TABLE `treatment` (
  `treatmentNo` int(11) NOT NULL,
  `description` varchar(225) DEFAULT NULL,
  `cost` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `treatment`
--

INSERT INTO `treatment` (`treatmentNo`, `description`, `cost`) VALUES
(1, 'Checkup', 140.00),
(2, 'Grooming', 80.00),
(3, 'Antibiotics', 40.00),
(5, 'Checkup', 90.00),
(6, 'Nebulization and Antibiotics', 170.00),
(11, 'Vaccine and Checkup', 160.00),
(12, 'Antibiotics', 40.00),
(21, 'Physical Evaluation, Xray and Splint', 260.00),
(32, 'Anesthia, Burring and Antibiotics', 90.00),
(33, 'Vaccine and Checkup', 160.00),
(43, 'Anesthia, Neuter and Post-op ', 80.00),
(54, 'Vaccine and Checkup', 160.00),
(55, 'Vaccine and Checkup', 160.00),
(66, 'Vaccine and Checkup', 160.00),
(67, 'Vaccine and Checkup', 160.00),
(68, 'Vaccine and Checkup', 160.00),
(78, 'Nebulization and Antibiotics', 130.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admittedto`
--
ALTER TABLE `admittedto`
  ADD PRIMARY KEY (`petNo`,`penNo`),
  ADD KEY `penNo` (`penNo`);

--
-- Indexes for table `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`appointmentNo`),
  ADD KEY `petNo` (`petNo`);

--
-- Indexes for table `clinic`
--
ALTER TABLE `clinic`
  ADD PRIMARY KEY (`clinicNo`);

--
-- Indexes for table `dependants`
--
ALTER TABLE `dependants`
  ADD PRIMARY KEY (`staffNo`,`fName`,`lName`);

--
-- Indexes for table `employmenthistory`
--
ALTER TABLE `employmenthistory`
  ADD PRIMARY KEY (`staffNo`,`startDate`,`position`);

--
-- Indexes for table `examination`
--
ALTER TABLE `examination`
  ADD PRIMARY KEY (`examNo`),
  ADD KEY `petNo` (`petNo`),
  ADD KEY `staffNo` (`staffNo`);

--
-- Indexes for table `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`invoiceNo`),
  ADD KEY `ownerNo` (`ownerNo`),
  ADD KEY `examNo` (`examNo`);

--
-- Indexes for table `pen`
--
ALTER TABLE `pen`
  ADD PRIMARY KEY (`penNo`),
  ADD KEY `clinicNo` (`clinicNo`);

--
-- Indexes for table `pet`
--
ALTER TABLE `pet`
  ADD PRIMARY KEY (`petNo`),
  ADD KEY `ownerNo` (`ownerNo`);

--
-- Indexes for table `petowner`
--
ALTER TABLE `petowner`
  ADD PRIMARY KEY (`ownerNo`);

--
-- Indexes for table `proposes`
--
ALTER TABLE `proposes`
  ADD PRIMARY KEY (`examNo`,`treatmentNo`),
  ADD KEY `treatmentNo` (`treatmentNo`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staffNo`),
  ADD UNIQUE KEY `insuranceNo` (`insuranceNo`),
  ADD KEY `clinicNo` (`clinicNo`),
  ADD KEY `mentorNo` (`mentorNo`);

--
-- Indexes for table `stafftelephoneno`
--
ALTER TABLE `stafftelephoneno`
  ADD PRIMARY KEY (`staffNo`,`telephoneNo`);

--
-- Indexes for table `treatment`
--
ALTER TABLE `treatment`
  ADD PRIMARY KEY (`treatmentNo`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admittedto`
--
ALTER TABLE `admittedto`
  ADD CONSTRAINT `admittedto_ibfk_1` FOREIGN KEY (`petNo`) REFERENCES `pet` (`petNo`),
  ADD CONSTRAINT `admittedto_ibfk_2` FOREIGN KEY (`penNo`) REFERENCES `pen` (`penNo`);

--
-- Constraints for table `appointment`
--
ALTER TABLE `appointment`
  ADD CONSTRAINT `appointment_ibfk_1` FOREIGN KEY (`petNo`) REFERENCES `pet` (`petNo`);

--
-- Constraints for table `dependants`
--
ALTER TABLE `dependants`
  ADD CONSTRAINT `dependants_ibfk_1` FOREIGN KEY (`staffNo`) REFERENCES `staff` (`staffNo`);

--
-- Constraints for table `employmenthistory`
--
ALTER TABLE `employmenthistory`
  ADD CONSTRAINT `employmenthistory_ibfk_1` FOREIGN KEY (`staffNo`) REFERENCES `staff` (`staffNo`);

--
-- Constraints for table `examination`
--
ALTER TABLE `examination`
  ADD CONSTRAINT `examination_ibfk_1` FOREIGN KEY (`petNo`) REFERENCES `pet` (`petNo`),
  ADD CONSTRAINT `examination_ibfk_2` FOREIGN KEY (`staffNo`) REFERENCES `staff` (`staffNo`);

--
-- Constraints for table `invoice`
--
ALTER TABLE `invoice`
  ADD CONSTRAINT `invoice_ibfk_1` FOREIGN KEY (`ownerNo`) REFERENCES `petowner` (`ownerNo`),
  ADD CONSTRAINT `invoice_ibfk_2` FOREIGN KEY (`examNo`) REFERENCES `examination` (`examNo`);

--
-- Constraints for table `pen`
--
ALTER TABLE `pen`
  ADD CONSTRAINT `pen_ibfk_1` FOREIGN KEY (`clinicNo`) REFERENCES `clinic` (`clinicNo`);

--
-- Constraints for table `pet`
--
ALTER TABLE `pet`
  ADD CONSTRAINT `pet_ibfk_1` FOREIGN KEY (`ownerNo`) REFERENCES `petowner` (`ownerNo`);

--
-- Constraints for table `proposes`
--
ALTER TABLE `proposes`
  ADD CONSTRAINT `proposes_ibfk_1` FOREIGN KEY (`examNo`) REFERENCES `examination` (`examNo`),
  ADD CONSTRAINT `proposes_ibfk_2` FOREIGN KEY (`treatmentNo`) REFERENCES `treatment` (`treatmentNo`);

--
-- Constraints for table `staff`
--
ALTER TABLE `staff`
  ADD CONSTRAINT `staff_ibfk_1` FOREIGN KEY (`clinicNo`) REFERENCES `clinic` (`clinicNo`),
  ADD CONSTRAINT `staff_ibfk_2` FOREIGN KEY (`mentorNo`) REFERENCES `staff` (`staffNo`);

--
-- Constraints for table `stafftelephoneno`
--
ALTER TABLE `stafftelephoneno`
  ADD CONSTRAINT `stafftelephoneno_ibfk_1` FOREIGN KEY (`staffNo`) REFERENCES `staff` (`staffNo`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

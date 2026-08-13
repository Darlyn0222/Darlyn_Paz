-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for pazbsis3c
CREATE DATABASE IF NOT EXISTS `pazbsis3c` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `pazbsis3c`;

-- Dumping structure for table pazbsis3c.customer
CREATE TABLE IF NOT EXISTS `customer` (
  `CustomerId` varchar(20) NOT NULL,
  `FullName` varchar(50) DEFAULT NULL,
  `Address` varchar(50) DEFAULT NULL,
  `ContactNo` varchar(50) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`CustomerId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table pazbsis3c.customer: ~2 rows (approximately)
INSERT INTO `customer` (`CustomerId`, `FullName`, `Address`, `ContactNo`, `username`, `password`) VALUES
	('001', 'Mark Reyes', 'Baao', '9123456789', 'Darlyn', '123'),
	('002', 'Rose Dela Crus', 'Baao', '9178901234', 'Paz', '123');

-- Dumping structure for table pazbsis3c.inventory
CREATE TABLE IF NOT EXISTS `inventory` (
  `ItemId` int NOT NULL,
  `ItemName` varchar(50) DEFAULT NULL,
  `StockQty` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ItemId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table pazbsis3c.inventory: ~3 rows (approximately)
INSERT INTO `inventory` (`ItemId`, `ItemName`, `StockQty`) VALUES
	(1, 'Short Bond paper(Sub 20)', '40'),
	(2, 'A4 Glossy Photo Paper', '25'),
	(3, 'Binding Spines', '18');

-- Dumping structure for table pazbsis3c.printing_service
CREATE TABLE IF NOT EXISTS `printing_service` (
  `ServiceId` varchar(20) NOT NULL,
  `ServiceType` varchar(50) DEFAULT NULL,
  `Price` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ServiceId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table pazbsis3c.printing_service: ~4 rows (approximately)
INSERT INTO `printing_service` (`ServiceId`, `ServiceType`, `Price`) VALUES
	('SRV-01', 'Black and White', '2'),
	('SRV-02', 'Colored printing', '5'),
	('SRV-03', 'Id Lamination', '15'),
	('SRV-04', 'Document Binding', '35');

-- Dumping structure for table pazbsis3c.shop
CREATE TABLE IF NOT EXISTS `shop` (
  `ShopId` varchar(20) NOT NULL,
  `ShopName` varchar(50) DEFAULT NULL,
  `Location` varchar(50) DEFAULT NULL,
  `ContactNumber` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ShopId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table pazbsis3c.shop: ~2 rows (approximately)
INSERT INTO `shop` (`ShopId`, `ShopName`, `Location`, `ContactNumber`) VALUES
	('PS-001', 'Art Explorer Computer Services', 'Baao', '09171234567'),
	('PS-004', 'Art Explorer Computer Services', 'Baao', '09987654321');

-- Dumping structure for table pazbsis3c.transaction
CREATE TABLE IF NOT EXISTS `transaction` (
  `OrderId` int NOT NULL,
  `CustomerId` varchar(50) DEFAULT NULL,
  `ServiceId` varchar(50) DEFAULT NULL,
  `DateOrdered` varchar(50) DEFAULT NULL,
  `itemId` varchar(50) DEFAULT NULL,
  `ShopID` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`OrderId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table pazbsis3c.transaction: ~4 rows (approximately)
INSERT INTO `transaction` (`OrderId`, `CustomerId`, `ServiceId`, `DateOrdered`, `itemId`, `ShopID`) VALUES
	(1, 'CUST-001', 'SVR-02', '07-1-2026', 'ITM-002', 'PS-001'),
	(2, 'CUST-002', 'SVR-01', '07-1-2026', 'ITM-001', 'PS-002'),
	(3, 'CUST-003', 'SVR-04', '07-1-2026', 'ITM-003', 'PS-003'),
	(4, 'CUST-004', 'SVR-03', '07-1-2026', 'ITM-004', 'PS-004');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;

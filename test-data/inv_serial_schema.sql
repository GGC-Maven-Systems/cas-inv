/*

SQLyog Ultimate v8.55 
MySQL - 5.7.44-log : Database - gcasys_dbf

*********************************************************************

*/



/*!40101 SET NAMES utf8 */;



/*!40101 SET SQL_MODE=''*/;



/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;

/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

/*Table structure for table `inv_serial` */



DROP TABLE IF EXISTS `inv_serial`;



CREATE TABLE `inv_serial` (
  `sSerialID` varchar(12) NOT NULL,
  `sIndstCdx` varchar(2) NOT NULL,
  `sBranchCd` varchar(4) NOT NULL,
  `sWHouseID` varchar(4) DEFAULT NULL,
  `sClientID` varchar(12) DEFAULT NULL,
  `sCoCltID1` varchar(12) DEFAULT NULL,
  `sCoCltID2` varchar(12) DEFAULT NULL,
  `sSerial01` varchar(64) DEFAULT NULL,
  `sSerial02` varchar(64) DEFAULT NULL,
  `nUnitPrce` decimal(10,2) DEFAULT NULL,
  `sStockIDx` varchar(12) DEFAULT NULL,
  `nLedgerNo` varchar(6) DEFAULT NULL,
  `cLocation` char(1) DEFAULT NULL,
  `cSoldStat` char(1) DEFAULT NULL,
  `cUnitType` char(1) DEFAULT NULL,
  `sCompnyID` varchar(4) DEFAULT NULL,
  `sWarranty` varchar(12) DEFAULT NULL,
  `cConditnx` char(1) DEFAULT NULL,
  `sPayloadx` varchar(512) DEFAULT NULL,
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sSerialID`,`sIndstCdx`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;



/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;

/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;

/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


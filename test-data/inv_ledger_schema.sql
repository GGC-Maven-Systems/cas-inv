/*
SQLyog Enterprise - MySQL GUI v8.05 RC 
MySQL - 5.7.44-log : Database - gcasys_dbf
*********************************************************************
*/


/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

/*Table structure for table `inv_ledger` */

CREATE TABLE `inv_ledger` (
  `sStockIDx` varchar(12) NOT NULL,
  `sIndstCdx` varchar(2) NOT NULL,
  `sBranchCd` varchar(4) NOT NULL,
  `sWHouseID` varchar(3) NOT NULL,
  `nLedgerNo` varchar(6) DEFAULT NULL,
  `dTransact` date DEFAULT NULL,
  `sSourceCd` varchar(4) NOT NULL,
  `sSourceNo` varchar(12) NOT NULL,
  `nQtyInxxx` decimal(8,2) DEFAULT NULL,
  `nQtyOutxx` decimal(8,2) DEFAULT NULL,
  `nQtyOrder` decimal(8,2) DEFAULT NULL,
  `nQtyIssue` decimal(8,2) DEFAULT NULL,
  `nPurPrice` decimal(12,4) DEFAULT NULL,
  `nUnitPrce` decimal(12,4) DEFAULT NULL,
  `nQtyOnHnd` decimal(8,2) DEFAULT NULL,
  `dExpiryxx` date DEFAULT NULL,
  `cConditnx` char(1) NOT NULL,
  `cReversex` char(1) NOT NULL DEFAULT '+',
  `sModified` varchar(32) DEFAULT NULL,
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sStockIDx`,`sIndstCdx`,`sBranchCd`,`sWHouseID`,`sSourceCd`,`sSourceNo`,`cConditnx`,`cReversex`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
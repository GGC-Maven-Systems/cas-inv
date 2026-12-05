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

/*Table structure for table `inv_master` */



DROP TABLE IF EXISTS `inv_master`;



CREATE TABLE `inv_master` (
  `sStockIDx` varchar(12) NOT NULL,
  `sIndstCdx` varchar(2) NOT NULL,
  `sBranchCd` varchar(4) NOT NULL,
  `sWHouseID` varchar(4) NOT NULL,
  `sLocatnID` varchar(7) DEFAULT NULL,
  `sBinNumbr` varchar(7) DEFAULT NULL,
  `dAcquired` date DEFAULT NULL,
  `dBegInvxx` date DEFAULT NULL,
  `nBegQtyxx` decimal(8,2) DEFAULT NULL,
  `nQtyOnHnd` decimal(8,2) DEFAULT NULL,
  `nLedgerNo` varchar(6) DEFAULT NULL,
  `nMinLevel` decimal(8,2) DEFAULT NULL,
  `nMaxLevel` decimal(8,2) DEFAULT NULL,
  `nAvgMonSl` decimal(8,2) DEFAULT NULL,
  `nAvgCostx` decimal(12,4) DEFAULT NULL,
  `cClassify` char(1) DEFAULT 'F',
  `nBackOrdr` decimal(8,2) DEFAULT NULL,
  `nResvOrdr` decimal(8,2) DEFAULT NULL,
  `nFloatQty` decimal(8,2) DEFAULT NULL,
  `dLastTran` date DEFAULT NULL,
  `cPrimaryx` char(1) DEFAULT NULL,
  `nReorderx` decimal(8,2) DEFAULT NULL,
  `nMinIssue` decimal(8,2) DEFAULT NULL,
  `cAutoComp` char(1) DEFAULT NULL,
  `cConditnx` char(1) DEFAULT NULL,
  `sPayLoadx` varchar(512) DEFAULT NULL,
  `cRecdStat` char(1) DEFAULT NULL,
  `sModified` varchar(32) DEFAULT NULL,
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sBranchCd`,`sStockIDx`,`sWHouseID`,`sIndstCdx`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;



/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;

/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;

/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


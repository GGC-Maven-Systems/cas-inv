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

/*Table structure for table `inv_serial_ledger` */



DROP TABLE IF EXISTS `inv_serial_ledger`;



CREATE TABLE `inv_serial_ledger` (
  `sSerialID` varchar(12) NOT NULL,
  `sIndstCdx` char(2) NOT NULL,
  `sBranchCd` varchar(4) NOT NULL,
  `sWHouseID` varchar(4) NOT NULL,
  `nLedgerNo` smallint(6) DEFAULT NULL,
  `dTransact` date DEFAULT NULL,
  `sSourceCd` varchar(4) NOT NULL,
  `sSourceNo` varchar(12) NOT NULL,
  `cSoldStat` char(1) DEFAULT '0',
  `cLocation` char(1) DEFAULT NULL,
  `cConditnx` char(1) DEFAULT NULL,
  `cReversex` char(1) NOT NULL DEFAULT '+',
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sSerialID`,`sIndstCdx`,`sBranchCd`,`sSourceCd`,`sSourceNo`,`cReversex`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;



/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;

/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;

/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


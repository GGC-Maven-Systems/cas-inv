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

/*Table structure for table `ap_client_ledger` */



DROP TABLE IF EXISTS `ap_client_ledger`;



CREATE TABLE `ap_client_ledger` (
  `sClientID` varchar(12) NOT NULL,
  `sCategrCd` varchar(7) NOT NULL,
  `nLedgerNo` varchar(6) NOT NULL,
  `dTransact` date NOT NULL,
  `sSourceCd` varchar(4) NOT NULL,
  `sSourceNo` varchar(12) NOT NULL,
  `nAmountIn` decimal(10,2) DEFAULT NULL,
  `nAmountOt` decimal(10,2) DEFAULT NULL,
  `dPostedxx` date DEFAULT NULL,
  `nABalance` decimal(13,2) DEFAULT NULL,
  `cRecdStat` char(1) DEFAULT NULL,
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sClientID`,`sCategrCd`,`sSourceCd`,`sSourceNo`),
  KEY `sClientID` (`sClientID`,`sCategrCd`,`nLedgerNo`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;



/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;

/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;

/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


/*
SQLyog Enterprise - MySQL GUI v8.05 RC 
MySQL - 5.7.44-log : Database - gcasys_dbf
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

/*Table structure for table `journal_detail` */

DROP TABLE IF EXISTS `journal_detail`;

CREATE TABLE `journal_detail` (
  `sTransNox` char(12) NOT NULL,
  `nEntryNox` smallint(5) unsigned NOT NULL,
  `sAcctCode` char(7) NOT NULL,
  `nDebitAmt` decimal(12,2) DEFAULT NULL,
  `nCredtAmt` decimal(12,2) DEFAULT NULL,
  `dForMonth` date DEFAULT NULL,
  `cReversex` char(1) DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sTransNox`,`nEntryNox`,`sAcctCode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
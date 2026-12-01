/*
SQLyog Enterprise - MySQL GUI v8.05 RC 
MySQL - 5.7.44-log : Database - gcasys_dbf
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

/*Table structure for table `xxxtransactionsourcetable` */

DROP TABLE IF EXISTS `xxxtransactionsourcetable`;

CREATE TABLE `xxxtransactionsourcetable` (
  `sSourceCD` varchar(4) NOT NULL,
  `sTableNme` varchar(64) NOT NULL,
  `cTablePri` char(1) DEFAULT NULL,
  `cTableTyp` char(1) DEFAULT NULL,
  `cRecdStat` char(1) DEFAULT '1',
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sSourceCD`,`sTableNme`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
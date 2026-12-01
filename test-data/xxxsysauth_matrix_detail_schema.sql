/*
SQLyog Enterprise - MySQL GUI v8.05 RC 
MySQL - 5.7.44-log : Database - gcasys_dbf
*********************************************************************
*/


/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

/*Table structure for table `xxxsysauth_matrix_detail` */

CREATE TABLE `xxxsysauth_matrix_detail` (
  `sAuthIDxx` varchar(12) NOT NULL,
  `sAuthType` varchar(24) NOT NULL,
  `sEmployID` varchar(12) NOT NULL,
  `sUserIDxx` varchar(12) NOT NULL,
  `sDeptIDxx` varchar(4) NOT NULL,
  `sAreaCode` varchar(4) NOT NULL,
  `sMobileNo` varchar(32) NOT NULL,
  `sEmailAdd` varchar(64) NOT NULL,
  `sAuthTokn` varchar(128) NOT NULL,
  `sRemarksx` varchar(512) NOT NULL,
  `nAuthEqlx` smallint(6) NOT NULL,
  `cRecdStat` char(1) DEFAULT '0',
  `sModified` varchar(32) DEFAULT NULL,
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sAuthIDxx`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
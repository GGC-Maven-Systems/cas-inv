/*
SQLyog Enterprise - MySQL GUI v8.05 RC 
MySQL - 5.7.44-log : Database - gcasys_dbf
*********************************************************************
*/


/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

/*Table structure for table `transaction_authorization_recipient` */

DROP TABLE IF EXISTS `transaction_authorization_recipient`;

CREATE TABLE `transaction_authorization_recipient` (
  `sTransNox` varchar(12) NOT NULL,
  `sSourceNo` varchar(12) NOT NULL,
  `sEmployID` varchar(12) NOT NULL,
  `sUserIDxx` varchar(12) NOT NULL,
  `nAuthLevl` smallint(6) NOT NULL,
  `sRemarksx` varchar(512) NOT NULL,
  `sAppSrcNo` varchar(12) DEFAULT NULL,
  `cSentStat` char(1) DEFAULT '0',
  `dSendDate` datetime DEFAULT NULL,
  `dApproved` datetime DEFAULT NULL,
  `dProccesd` datetime DEFAULT NULL,
  `cTranStat` char(1) DEFAULT '0',
  `sModified` varchar(32) DEFAULT NULL,
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sTransNox`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
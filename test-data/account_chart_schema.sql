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
/*Table structure for table `account_chart` */

DROP TABLE IF EXISTS `account_chart`;

CREATE TABLE `account_chart` (
  `sAcctCode` varchar(8) NOT NULL,
  `sDescript` varchar(64) DEFAULT NULL,
  `cAcctType` varchar(1) DEFAULT NULL,
  `cBalTypex` varchar(1) DEFAULT NULL,
  `sParentCd` varchar(7) NOT NULL,
  `sContraTo` varchar(7) DEFAULT NULL,
  `cNaturexx` char(1) DEFAULT NULL,
  `sRemarksx` varchar(256) DEFAULT NULL,
  `cIsCashxx` char(1) DEFAULT NULL,
  `sGLCodexx` varchar(32) DEFAULT NULL,
  `sIndstCde` char(2) NOT NULL,
  `cRecdStat` char(1) DEFAULT NULL,
  `sModified` char(32) DEFAULT NULL,
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sAcctCode`,`sParentCd`,`sIndstCde`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

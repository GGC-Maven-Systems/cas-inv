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

/*Table structure for table `barangay` */



DROP TABLE IF EXISTS `barangay`;



CREATE TABLE `barangay` (
  `sBrgyIDxx` varchar(7) NOT NULL,
  `sBrgyName` varchar(30) DEFAULT NULL,
  `sTownIDxx` varchar(4) DEFAULT NULL,
  `cHasRoute` char(1) DEFAULT NULL,
  `cBlackLst` char(1) DEFAULT '0',
  `cRecdStat` char(1) DEFAULT NULL,
  `sModified` varchar(32) DEFAULT NULL,
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sBrgyIDxx`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;



/*Table structure for table `province` */



DROP TABLE IF EXISTS `province`;



CREATE TABLE `province` (
  `sProvIDxx` char(4) NOT NULL,
  `sDescript` char(32) NOT NULL,
  `sRegionID` varchar(2) DEFAULT NULL,
  `cRecdStat` char(1) DEFAULT '1',
  `sModified` char(32) DEFAULT NULL,
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sProvIDxx`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;



/*Table structure for table `region` */



DROP TABLE IF EXISTS `region`;



CREATE TABLE `region` (
  `sRegionID` char(2) NOT NULL,
  `sDescript` char(64) NOT NULL,
  `nMinWages` decimal(11,0) DEFAULT NULL,
  `nColaAmtx` decimal(10,2) DEFAULT NULL,
  `nMinWage2` decimal(11,0) DEFAULT NULL,
  `nColaAmt2` decimal(10,2) DEFAULT NULL,
  `cRecdStat` char(1) DEFAULT '1',
  `sModified` char(32) DEFAULT NULL,
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sRegionID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;



/*Table structure for table `towncity` */



DROP TABLE IF EXISTS `towncity`;



CREATE TABLE `towncity` (
  `sTownIDxx` char(4) NOT NULL,
  `sTownName` char(30) DEFAULT NULL,
  `sZippCode` char(4) DEFAULT NULL,
  `sProvIDxx` char(4) DEFAULT NULL,
  `sMuncplCd` char(6) DEFAULT NULL,
  `cHasRoute` char(1) DEFAULT NULL,
  `cBlackLst` char(1) DEFAULT '0',
  `cRecdStat` char(1) DEFAULT NULL,
  `sModified` char(32) DEFAULT NULL,
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sTownIDxx`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;



/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;

/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;

/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


/*
SQLyog Enterprise - MySQL GUI v8.05 RC 
MySQL - 5.7.44-log : Database - gcasys_dbf
*********************************************************************
*/


/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

/*Table structure for table `journal_master` */

DROP TABLE IF EXISTS `journal_master`;

CREATE TABLE `journal_master` (
  `sTransNox` char(12) NOT NULL,
  `sIndstCdx` char(2) DEFAULT NULL,
  `sCompnyCd` char(4) DEFAULT NULL,
  `dTransact` date DEFAULT NULL,
  `sRemarksx` varchar(256) DEFAULT NULL,
  `sActPerID` char(7) DEFAULT NULL,
  `sBranchCd` char(4) DEFAULT NULL,
  `sDeptIDxx` char(4) DEFAULT NULL,
  `sSourceCD` char(4) DEFAULT NULL,
  `sSourceNo` char(12) DEFAULT NULL,
  `nEntryNox` smallint(5) unsigned DEFAULT NULL,
  `cTranStat` char(1) DEFAULT NULL,
  `sModified` char(32) DEFAULT NULL,
  `dModified` datetime DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`sTransNox`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
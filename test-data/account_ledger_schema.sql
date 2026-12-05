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
/*Table structure for table `account_ledger` */

DROP TABLE IF EXISTS `account_ledger`;

CREATE TABLE `account_ledger` (
  `sBranchCd` char(4) NOT NULL,
  `sAcctCode` char(7) NOT NULL,
  `nEntryNox` smallint(5) unsigned DEFAULT NULL,
  `dTransact` date DEFAULT NULL,
  `nCredtAmt` decimal(12,2) DEFAULT NULL,
  `nDebitAmt` decimal(12,2) DEFAULT NULL,
  `sSourceNo` char(12) NOT NULL,
  `sSourceCD` char(4) NOT NULL,
  `nEffectve` decimal(12,2) DEFAULT NULL,
  `dEffectve` date DEFAULT NULL,
  `cConfirmd` char(1) DEFAULT NULL,
  `cPostedxx` char(1) DEFAULT NULL,
  `dPostedxx` date DEFAULT NULL,
  `sPostedxx` char(32) DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sBranchCd`,`sAcctCode`,`sSourceNo`,`sSourceCD`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

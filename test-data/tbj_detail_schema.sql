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
/*Table structure for table `tbj_detail` */

DROP TABLE IF EXISTS `tbj_detail`;

CREATE TABLE `tbj_detail` (
  `sGLTranNo` varchar(12) NOT NULL,
  `nEntryNox` smallint(5) NOT NULL,
  `sTableNme` varchar(64) DEFAULT NULL,
  `cIsReqrdx` char(1) DEFAULT NULL,
  `cAcctNoSr` char(1) DEFAULT NULL,
  `sAcctNoxx` varchar(7) DEFAULT NULL,
  `sFieldSrc` varchar(9) DEFAULT NULL,
  `sPreCondx` varchar(128) DEFAULT NULL,
  `cAcctType` char(1) DEFAULT NULL,
  `sDervdFld` varchar(128) DEFAULT NULL,
  `cActivexx` char(1) DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sGLTranNo`,`nEntryNox`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

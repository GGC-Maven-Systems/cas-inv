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

/*Table structure for table `inv_serial_registration` */



DROP TABLE IF EXISTS `inv_serial_registration`;



CREATE TABLE `inv_serial_registration` (
  `sSerialID` varchar(12) NOT NULL,
  `sIndstCdx` varchar(2) NOT NULL,
  `sFileNoxx` varchar(20) DEFAULT NULL,
  `sRegORNox` varchar(15) DEFAULT NULL,
  `sCRENoxxx` varchar(10) DEFAULT NULL,
  `sCRNoxxxx` varchar(10) DEFAULT NULL,
  `sCStckrNo` varchar(10) DEFAULT NULL,
  `sPlateNoP` varchar(8) DEFAULT NULL,
  `sPlateNoH` varchar(8) DEFAULT NULL,
  `sStickrNo` varchar(8) DEFAULT NULL,
  `nYearModl` smallint(6) DEFAULT NULL,
  `dRegister` date DEFAULT NULL,
  `sLocatnCR` varchar(4) DEFAULT NULL,
  `cScannedx` char(1) DEFAULT '0',
  `sPNPClrNo` varchar(50) DEFAULT NULL,
  `sCSRValNo` varchar(50) DEFAULT NULL,
  `sRegAppNo` varchar(30) DEFAULT NULL,
  `dTimeStmp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sSerialID`,`sIndstCdx`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;



/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;

/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;

/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


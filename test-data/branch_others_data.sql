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
/*Data for the table `branch_others` */
-- Minimal seed rows for tests; keep values within declared column lengths.
insert into `branch_others` (`sBranchCD`, `xBranchCD`, `tBranchCD`, `sAreaCode`, `cDivision`, `cShopType`, `sRegionID`, `cAccredtd`, `cRealTime`, `cAllowQMx`)
values ('A001', 'A001', 'A001', '0025', '2', '0', '01', '1', '1', '1');
insert into `branch_others` (`sBranchCD`, `xBranchCD`, `tBranchCD`, `sAreaCode`, `cDivision`, `cShopType`, `sRegionID`, `cAccredtd`, `cRealTime`, `cAllowQMx`)
values ('A002', 'A002', 'A002', '0025', '2', '1', '03', '1', '1', '1');
insert into `branch_others` (`sBranchCD`, `xBranchCD`, `tBranchCD`, `sAreaCode`, `cDivision`, `cShopType`, `sRegionID`, `cAccredtd`, `cRealTime`, `cAllowQMx`)
values ('C001', 'M001', 'M001', '0010', '0', '0', '03', '0', '0', '0');
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

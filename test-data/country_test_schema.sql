DROP TABLE IF EXISTS `country`;

CREATE TABLE `country` (
  `sCntryIDx` CHAR(2) NOT NULL,
  `sDescript` CHAR(32) NOT NULL,
  `sNational` CHAR(32) DEFAULT NULL,
  `cRecdStat` CHAR(1) DEFAULT '1',
  `sModified` CHAR(32) DEFAULT NULL,
  `dModified` DATETIME DEFAULT NULL,
  `dTimeStmp` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`sCntryIDx`)
);


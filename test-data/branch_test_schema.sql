DROP TABLE IF EXISTS branch;
DROP TABLE IF EXISTS industry;
DROP TABLE IF EXISTS company;
DROP TABLE IF EXISTS towncity;
DROP TABLE IF EXISTS province;
DROP TABLE IF EXISTS region;

CREATE TABLE region (
    sRegionID CHAR(2) NOT NULL,
    sDescript CHAR(64) NOT NULL,
    nMinWages DECIMAL(11,0),
    nColaAmtx DECIMAL(10,2),
    nMinWage2 DECIMAL(11,0),
    nColaAmt2 DECIMAL(10,2),
    cRecdStat CHAR(1) DEFAULT '1',
    sModified CHAR(32),
    dModified TIMESTAMP,
    dTimeStmp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (sRegionID)
);

CREATE TABLE province (
    sProvIDxx CHAR(4) NOT NULL,
    sDescript CHAR(32) NOT NULL,
    sRegionID VARCHAR(2),
    cRecdStat CHAR(1) DEFAULT '1',
    sModified CHAR(32),
    dModified TIMESTAMP,
    dTimeStmp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (sProvIDxx)
);

CREATE TABLE towncity (
    sTownIDxx CHAR(4) NOT NULL,
    sTownName CHAR(30),
    sZippCode CHAR(4),
    sProvIDxx CHAR(4),
    sMuncplCd CHAR(6),
    cHasRoute CHAR(1),
    cBlackLst CHAR(1) DEFAULT '0',
    cRecdStat CHAR(1) DEFAULT '1',
    sModified CHAR(32),
    dModified TIMESTAMP,
    dTimeStmp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (sTownIDxx)
);

CREATE TABLE company (
    sCompnyID CHAR(4) NOT NULL,
    sCompnyNm VARCHAR(128),
    sCompnyCd VARCHAR(8),
    sAddressx VARCHAR(50),
    sTownIDxx VARCHAR(4),
    sTaxIDNox VARCHAR(15),
    sEmplyrNo VARCHAR(30),
    cRecdStat CHAR(1),
    sModified VARCHAR(32),
    dModified TIMESTAMP,
    dTimeStmp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (sCompnyID)
);

CREATE TABLE industry (
    sIndstCdx CHAR(2) NOT NULL,
    sDescript CHAR(64) NOT NULL,
    sCompnyID CHAR(128),
    cIsIndstr CHAR(1),
    cRecdStat CHAR(1) DEFAULT '1',
    sModified CHAR(32),
    dModified TIMESTAMP,
    dTimeStmp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (sIndstCdx)
);

CREATE TABLE branch (
    sBranchCd VARCHAR(4) NOT NULL,
    sBranchNm VARCHAR(50),
    sDescript VARCHAR(50),
    sCompnyID VARCHAR(4),
    sIndstCdx VARCHAR(64),
    sAddressx VARCHAR(50),
    sTownIDxx VARCHAR(4),
    sManagerx VARCHAR(12),
    sSellCode VARCHAR(2),
    cWareHous CHAR(1),
    sTelNumbr VARCHAR(50),
    cRecdStat CHAR(1),
    sContactx VARCHAR(50),
    sEMailAdd VARCHAR(50),
    dExportxx VARCHAR(50),
    cSrvcCntr CHAR(1),
    cAutomate CHAR(1),
    cMainOffc CHAR(1),
    sModified VARCHAR(32),
    dModified TIMESTAMP,
    dTimeStmp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (sBranchCd)
);


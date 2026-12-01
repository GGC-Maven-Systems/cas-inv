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


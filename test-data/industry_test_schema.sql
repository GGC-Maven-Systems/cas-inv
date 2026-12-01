DROP TABLE IF EXISTS industry;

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


INSERT INTO region (sRegionID, sDescript, nMinWages, nColaAmtx, nMinWage2, nColaAmt2, cRecdStat, sModified, dModified)
VALUES ('03', 'Region III', 0, 0, 0, 0, '1', 'tester', CURRENT_TIMESTAMP);

INSERT INTO province (sProvIDxx, sDescript, sRegionID, cRecdStat, sModified, dModified)
VALUES ('01', 'Pangasinan', '03', '1', 'tester', CURRENT_TIMESTAMP);

INSERT INTO towncity (sTownIDxx, sTownName, sZippCode, sProvIDxx, sMuncplCd, cHasRoute, cBlackLst, cRecdStat, sModified, dModified)
VALUES ('0314', 'Dagupan', '2400', '01', '772400', '1', '0', '1', 'tester', CURRENT_TIMESTAMP);

INSERT INTO company (sCompnyID, sCompnyNm, sCompnyCd, sAddressx, sTownIDxx, sTaxIDNox, sEmplyrNo, cRecdStat, sModified, dModified)
VALUES ('M001', 'Guanzon Merchandising Corp.', 'GMC', 'Perez Blvd', '0314', '000-000-000', 'EMP-0001', '1', 'tester', CURRENT_TIMESTAMP);

INSERT INTO industry (sIndstCdx, sDescript, sCompnyID, cIsIndstr, cRecdStat, sModified, dModified)
VALUES ('08', 'Main Office', 'M001', '0', '1', 'tester', CURRENT_TIMESTAMP);

INSERT INTO branch (sBranchCd, sBranchNm, sDescript, sCompnyID, sIndstCdx, sAddressx, sTownIDxx, sManagerx, sSellCode, cWareHous, sTelNumbr, cRecdStat, sContactx, cSrvcCntr, cAutomate, cMainOffc, sModified, dModified)
VALUES ('B001', 'Branch One', 'Primary branch', 'M001', '08', 'Perez Blvd', '0314', 'MGR0001', 'S1', '0', '555-0001', '1', '09170000001', '0', '1', '1', 'tester', CURRENT_TIMESTAMP);


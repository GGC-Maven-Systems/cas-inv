package org.guanzon.cas.inv.utility;

/**
 * Recomputes Inv_Master (nQtyOnHnd, nBackOrdr, nResvOrdr, nLedgerNo) from Inv_Ledger.
 *
 * Usage (whole branch):
 *   InventoryRecompute loRecompute = new InventoryRecompute(gRiderCAS, "M001");
 *   int lnFixed = loRecompute.UpdateRecord();   // backup CSV is written automatically, then Inv_Master is updated
 *   System.out.println(lnFixed + " fixed, backup: " + loRecompute.getBackupFile());
 *
 * Optional filters before UpdateRecord(): setStockID, setStockIDs, setIndustry, setCondition.
 *
 * Formula (per branch + stock + industry + condition, same key as Inv_Master):
 *   nQtyOnHnd = nBegQtyxx + SUM(nQtyInxxx) - SUM(nQtyOutxx)
 *   nBackOrdr = SUM(nQtyOrder)
 *   nResvOrdr = SUM(nQtyIssue)
 *   nLedgerNo = MAX(nLedgerNo)
 *
 * Reversals need no special handling: InventoryTransaction.saveTransaction already
 * writes the reversed quantities into the in/out/order/issue columns of Inv_Ledger.
 */
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.guanzon.appdriver.base.GRiderCAS;
import org.guanzon.appdriver.base.GuanzonException;
import org.guanzon.appdriver.base.SQLUtil;

public class InventoryRecompute {
    private static final double TOLERANCE = 0.0001;

    private final GRiderCAS poDriver;
    private final String psBranchCD;
    private final String psUserIDxx;

    private String psStockIDx = "";
    private String psIndstCdx = "";
    private String psConditnx = "";
    private final Set<String> paStockIDs = new LinkedHashSet<>();
    private boolean pbIncludeBegQty = true;

    private String psBackupFolder = System.getProperty("user.dir") + File.separator + "recompute_backup";
    private String psBackupFile = "";

    private final List<Result> paResult = new ArrayList<>();

    public InventoryRecompute(GRiderCAS foGRider, String fsBranchCD) {
        poDriver = foGRider;
        psBranchCD = fsBranchCD;
        psUserIDxx = poDriver.getUserID();
    }

    /** Limit the run to one stock item (empty = all). */
    public void setStockID(String fsStockIDx) {
        psStockIDx = fsStockIDx == null ? "" : fsStockIDx;
    }

    /** Limit the run to a set of stock IDs, e.g. the items sampled for a count (empty = all). */
    public void setStockIDs(Collection<String> fasStockIDs) {
        paStockIDs.clear();
        if (fasStockIDs != null) {
            for (String lsStockID : fasStockIDs) {
                if (lsStockID != null && !lsStockID.trim().isEmpty()) {
                    paStockIDs.add(lsStockID);
                }
            }
        }
    }

    /** Limit the run to one industry (empty = all). */
    public void setIndustry(String fsIndstCdx) {
        psIndstCdx = fsIndstCdx == null ? "" : fsIndstCdx;
    }

    /** Limit the run to one condition code (empty = all). Inventory counts post with condition "0". */
    public void setCondition(String fcConditnx) {
        psConditnx = fcConditnx == null ? "" : fcConditnx;
    }

    /** Add Inv_Master.nBegQtyxx to the computed quantity (default true). Turn off if beginning stock is already in the ledger. */
    public void setIncludeBeginningQty(boolean fbValue) {
        pbIncludeBegQty = fbValue;
    }

    /** Folder where the automatic backup CSV is written. Keep it somewhere durable: it is the only record of the old values. */
    public void setBackupFolder(String fsFolder) {
        if (fsFolder != null && !fsFolder.trim().isEmpty()) {
            psBackupFolder = fsFolder;
        }
    }

    /** Full path of the last backup CSV written by UpdateRecord() (empty if none was needed). */
    public String getBackupFile() {
        return psBackupFile;
    }

    /** Builds the optional stock/industry/condition filters for the given table alias ("" = no alias). */
    private String filters(String fsAlias) {
        String lsPfx = fsAlias.isEmpty() ? "" : fsAlias + ".";
        StringBuilder loSQL = new StringBuilder();

        if (!psStockIDx.isEmpty()) {
            loSQL.append(" AND ").append(lsPfx).append("sStockIDx = ").append(SQLUtil.toSQL(psStockIDx));
        }
        if (!paStockIDs.isEmpty()) {
            List<String> laQuoted = new ArrayList<>();
            for (String lsStockID : paStockIDs) {
                laQuoted.add(SQLUtil.toSQL(lsStockID));
            }
            loSQL.append(" AND ").append(lsPfx).append("sStockIDx IN (").append(String.join(", ", laQuoted)).append(")");
        }
        if (!psIndstCdx.isEmpty()) {
            loSQL.append(" AND ").append(lsPfx).append("sIndstCdx = ").append(SQLUtil.toSQL(psIndstCdx));
        }
        if (!psConditnx.isEmpty()) {
            loSQL.append(" AND ").append(lsPfx).append("cConditnx = ").append(SQLUtil.toSQL(psConditnx));
        }
        return loSQL.toString();
    }

    /**
     * Loads Inv_Master next to the Inv_Ledger totals and computes the new
     * values. Writes nothing.
     */
    private void load() throws SQLException, GuanzonException {
        paResult.clear();

        String lsLedger = "SELECT sBranchCd, sStockIDx, sIndstCdx, cConditnx"
                + ", SUM(nQtyInxxx) nQtyInxx"
                + ", SUM(nQtyOutxx) nQtyOutx"
                + ", SUM(nQtyOrder) nQtyOrdr"
                + ", SUM(nQtyIssue) nQtyIssu"
                + ", MAX(nLedgerNo) nMaxLdgr"
                + ", COUNT(*) nRowCnt"
                + " FROM Inv_Ledger"
                + " WHERE sBranchCd = " + SQLUtil.toSQL(psBranchCD)
                + filters("")
                + " GROUP BY sBranchCd, sStockIDx, sIndstCdx, cConditnx";

        String lsSQL = "SELECT a.sBranchCd, a.sStockIDx, a.sIndstCdx, a.cConditnx, a.sWHouseID"
                + ", a.nBegQtyxx, a.nQtyOnHnd, a.nBackOrdr, a.nResvOrdr, a.nLedgerNo"
                + ", IFNULL(b.nQtyInxx, 0) nQtyInxx"
                + ", IFNULL(b.nQtyOutx, 0) nQtyOutx"
                + ", IFNULL(b.nQtyOrdr, 0) nQtyOrdr"
                + ", IFNULL(b.nQtyIssu, 0) nQtyIssu"
                + ", IFNULL(b.nMaxLdgr, 0) nMaxLdgr"
                + ", IFNULL(b.nRowCnt, 0) nRowCnt"
                + " FROM Inv_Master a"
                + " LEFT JOIN (" + lsLedger + ") b"
                + " ON a.sBranchCd = b.sBranchCd"
                + " AND a.sStockIDx = b.sStockIDx"
                + " AND a.sIndstCdx = b.sIndstCdx"
                + " AND a.cConditnx = b.cConditnx"
                + " WHERE a.sBranchCd = " + SQLUtil.toSQL(psBranchCD)
                + filters("a")
                + " ORDER BY a.sStockIDx, a.cConditnx";

        System.out.println("Recompute Query : " + lsSQL);
        ResultSet loRS = poDriver.executeQuery(lsSQL);

        while (loRS.next()) {
            Result loRes = new Result();
            loRes.psBranchCd = loRS.getString("sBranchCd");
            loRes.psStockIDx = loRS.getString("sStockIDx");
            loRes.psIndstCdx = loRS.getString("sIndstCdx");
            loRes.pcConditnx = loRS.getString("cConditnx");
            loRes.psWHouseID = loRS.getString("sWHouseID");
            loRes.pnBegQty = loRS.getDouble("nBegQtyxx");
            loRes.pnStoredQty = loRS.getDouble("nQtyOnHnd");
            loRes.pnStoredBack = loRS.getDouble("nBackOrdr");
            loRes.pnStoredResv = loRS.getDouble("nResvOrdr");
            loRes.pnStoredLdg = loRS.getInt("nLedgerNo");
            loRes.pnLedgerIn = loRS.getDouble("nQtyInxx");
            loRes.pnLedgerOut = loRS.getDouble("nQtyOutx");
            loRes.pnCalcBack = loRS.getDouble("nQtyOrdr");
            loRes.pnCalcResv = loRS.getDouble("nQtyIssu");
            loRes.pnMaxLdg = loRS.getInt("nMaxLdgr");
            loRes.pnRowCnt = loRS.getInt("nRowCnt");
            loRes.pnCalcQty = (pbIncludeBegQty ? loRes.pnBegQty : 0) + loRes.pnLedgerIn - loRes.pnLedgerOut;
//            //no ledger rows = zero on hand; otherwise beginning qty + in - out
//            if (loRes.pnRowCnt == 0) {
//                loRes.pnCalcQty = 0;
//            } else {
//                loRes.pnCalcQty = (pbIncludeBegQty ? loRes.pnBegQty : 0)
//                        + loRes.pnLedgerIn - loRes.pnLedgerOut;
//            }
//            
            loRes.buildFlags();
            paResult.add(loRes);

        }
    }

    /**
     * Ledger-computed quantity per stock ID (nothing is written).
     * If a stock has several master rows under the current filters they are summed,
     * so call setCondition("0") first for inventory counts.
     */
    public Map<String, Double> getComputedQuantities() throws SQLException, GuanzonException {
        load();
        Map<String, Double> laQty = new LinkedHashMap<>();
        for (Result loRes : paResult) {
            laQty.merge(loRes.psStockIDx, loRes.pnCalcQty, Double::sum);
        }
        return laQty;
    }

    /** Only the records whose stored quantity differs from the ledger-computed quantity (nothing is written). */
    public List<Result> getQuantityDrift() throws SQLException, GuanzonException {
        load();
        List<Result> laDrift = new ArrayList<>();
        for (Result loRes : paResult) {
            if (Math.abs(loRes.getVariance()) > TOLERANCE) {
                laDrift.add(loRes);
            }
        }
        return laDrift;
    }

    /**
     * Recomputes and updates Inv_Master right away.
     * 1. Reloads Inv_Master and Inv_Ledger totals for the current filters.
     * 2. If anything differs, writes a backup CSV of every loaded record first (see getBackupFile()).
     * 3. Updates only the records that differ.
     * Nothing is written, not even a backup, when everything already matches.
     * Call inside your own transaction if GRiderCAS provides one (beginTrans/commitTrans).
     *
     * @return number of Inv_Master records corrected
     */
    public int UpdateRecord() throws SQLException, GuanzonException, IOException {
        load();
        psBackupFile = "";

        boolean lbHasChanges = false;
        for (Result loRes : paResult) {
            if (loRes.hasMasterVariance()) {
                lbHasChanges = true;
                break;
            }
        }
        if (!lbHasChanges) {
            return 0;
        }

        writeBackup();

        int lnFixed = 0;
        for (Result loRes : paResult) {
            if (!loRes.hasMasterVariance()) continue;

            //keep the ledger counter at or above the highest ledger row so the next insert never collides
            int lnLedgerNo = Math.max(loRes.pnStoredLdg, loRes.pnMaxLdg);

            String lsSQL = "UPDATE Inv_Master SET" +
                                "  nQtyOnHnd = " + SQLUtil.toSQL(loRes.pnCalcQty) +
                                ", nBackOrdr = " + SQLUtil.toSQL(loRes.pnCalcBack) +
                                ", nResvOrdr = " + SQLUtil.toSQL(loRes.pnCalcResv) +
                                ", nLedgerNo = " + SQLUtil.toSQL(lnLedgerNo) +
                                ", sModified = " + SQLUtil.toSQL(psUserIDxx) +
                                ", dModified = " + SQLUtil.toSQL(poDriver.getServerDate()) +
                           " WHERE sBranchCd = " + SQLUtil.toSQL(loRes.psBranchCd) +
                             " AND sStockIDx = " + SQLUtil.toSQL(loRes.psStockIDx) +
                             " AND sIndstCdx = " + SQLUtil.toSQL(loRes.psIndstCdx) +
                             " AND cConditnx = " + SQLUtil.toSQL(loRes.pcConditnx);

            System.out.println(lsSQL);
            poDriver.executeQuery(lsSQL, "Inv_Master", psBranchCD, "", loRes.psIndstCdx);
            lnFixed++;
        }
        return lnFixed;
    }

    /** Writes the before-state of every loaded record to a new timestamped CSV in the backup folder. */
    private void writeBackup() throws IOException {
        File loFolder = new File(psBackupFolder);
        if (!loFolder.exists() && !loFolder.mkdirs()) {
            throw new IOException("Unable to create backup folder: " + psBackupFolder);
        }

        String lsStamp = new SimpleDateFormat("yyyyMMdd_HHmmss").format(new Date());
        File loFile = new File(loFolder, "Inv_Master_backup_" + psBranchCD + "_" + lsStamp + ".csv");

        try (PrintWriter loOut = new PrintWriter(loFile, "UTF-8")) {
            loOut.println("Branch,Stock,Industry,Condition,Warehouse,BegQty,LedgerIn,LedgerOut," +
                    "StoredQty,ComputedQty,Variance,StoredBackOrdr,ComputedBackOrdr," +
                    "StoredResvOrdr,ComputedResvOrdr,StoredLedgerNo,MaxLedgerNo,LedgerRows,Flags");
            for (Result loRes : paResult) {
                loOut.println(String.join(",",
                        csv(loRes.psBranchCd), csv(loRes.psStockIDx), csv(loRes.psIndstCdx),
                        csv(loRes.pcConditnx), csv(loRes.psWHouseID),
                        String.valueOf(loRes.pnBegQty), String.valueOf(loRes.pnLedgerIn),
                        String.valueOf(loRes.pnLedgerOut), String.valueOf(loRes.pnStoredQty),
                        String.valueOf(loRes.pnCalcQty), String.valueOf(loRes.getVariance()),
                        String.valueOf(loRes.pnStoredBack), String.valueOf(loRes.pnCalcBack),
                        String.valueOf(loRes.pnStoredResv), String.valueOf(loRes.pnCalcResv),
                        String.valueOf(loRes.pnStoredLdg), String.valueOf(loRes.pnMaxLdg),
                        String.valueOf(loRes.pnRowCnt), csv(loRes.psFlags)));
            }
        }
        psBackupFile = loFile.getAbsolutePath();
        System.out.println("Backup written: " + psBackupFile);
    }

    private static String csv(String fsValue) {
        if (fsValue == null) return "";
        return "\"" + fsValue.replace("\"", "\"\"") + "\"";
    }

    public static class Result {
        public String psBranchCd;
        public String psStockIDx;
        public String psIndstCdx;
        public String pcConditnx;
        public String psWHouseID;
        public double pnBegQty;
        public double pnLedgerIn;
        public double pnLedgerOut;
        public double pnStoredQty;
        public double pnCalcQty;
        public double pnStoredBack;
        public double pnCalcBack;
        public double pnStoredResv;
        public double pnCalcResv;
        public int pnStoredLdg;
        public int pnMaxLdg;
        public int pnRowCnt;
        public String psFlags = "";

        /** Positive = master shows more than the ledger supports; negative = master is short. */
        public double getVariance() {
            return pnStoredQty - pnCalcQty;
        }

        public boolean hasMasterVariance() {
            return Math.abs(pnStoredQty - pnCalcQty) > TOLERANCE
                || Math.abs(pnStoredBack - pnCalcBack) > TOLERANCE
                || Math.abs(pnStoredResv - pnCalcResv) > TOLERANCE
                || pnStoredLdg < pnMaxLdg;
        }

        void buildFlags() {
            List<String> laFlags = new ArrayList<>();
            if (Math.abs(pnStoredQty - pnCalcQty) > TOLERANCE) laFlags.add("QTY_MISMATCH");
            if (Math.abs(pnStoredBack - pnCalcBack) > TOLERANCE) laFlags.add("BACKORDER_MISMATCH");
            if (Math.abs(pnStoredResv - pnCalcResv) > TOLERANCE) laFlags.add("RESERVED_MISMATCH");
            if (pnStoredLdg < pnMaxLdg) laFlags.add("LEDGER_NO_BEHIND");
            if (pnRowCnt > 0 && pnRowCnt != pnMaxLdg) laFlags.add("LEDGER_GAP_OR_DUPLICATE");
            if (pnCalcQty < -TOLERANCE) laFlags.add("NEGATIVE_QTY");
            psFlags = String.join("|", laFlags);
        }
    }
}

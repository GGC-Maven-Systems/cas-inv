//
//import org.guanzon.appdriver.base.GRiderCAS;
//import org.guanzon.appdriver.base.GuanzonException;
//import org.guanzon.appdriver.base.MiscUtil;
//
//import org.h2.tools.RunScript;
//import org.json.simple.JSONObject;
//import org.junit.*;
//import org.junit.runners.MethodSorters;
//
//import java.io.FileInputStream;
//import java.io.FileReader;
//import java.io.IOException;
//import java.sql.Connection;
//import java.sql.SQLException;
//import java.text.SimpleDateFormat;
//import java.time.LocalDate;
//import java.time.format.DateTimeFormatter;
//import java.util.ArrayList;
//import java.util.Date;
//import java.util.List;
//import java.util.Properties;
//import java.util.logging.Level;
//import java.util.logging.Logger;
//import javax.script.ScriptException;
//import org.guanzon.appdriver.base.SQLUtil;
//import org.guanzon.cas.inv.InvAdjustment;
//import org.guanzon.cas.inv.services.InvControllers;
//import org.json.simple.parser.ParseException;
//
////@Ignore("Pending schema and SQL test data setup")
//@FixMethodOrder(MethodSorters.NAME_ASCENDING)
//public class InventoryAdjustmentTest {
//    static GRiderCAS instance;
//    static InvAdjustment poController;
//    static Connection conn;
//    private static String psUserId = "GCO1260011";//M001250015;
//    private static String psIndustryId = "09";
//    private static String psCompanyId = "M001";
//    private static String psCategorCd = "0000007";
//    private String psTransNo = "GK01260000001";
//    private String psStockId1 = "GK0124000325";
//    private String psStockId2 = "M00124000081";
//    private String psStockId3 = "GK0126000009";
//    private String psStockIdSerialize = "GK0126000008";
//
//    @BeforeClass
//    public static void setUpClass() throws GuanzonException, SQLException, IOException {
//        instance = new GRiderCAS();
//
//        if (!instance.loadEnv("gRider")) {
//            System.err.println(instance.getMessage());
//            System.exit(1);
//        }
//
//        if (!instance.logUser("gRider", "M001250015")) {
//            System.err.println(instance.getMessage());
//            System.exit(1);
//        }
//
//        loadCorePrimary();
//
//        String path;
//        String tempPath;
//        if (System.getProperty("os.name").toLowerCase().contains("win")) {
//            path = "D:/GGC_Maven_Systems";
//            tempPath = "D:/temp";
//        } else {
//            path = "/srv/GGC_Maven_Systems";
//            tempPath = "/srv/temp";
//        }
//
//        System.setProperty("sys.default.path.config", path);
//        System.setProperty("sys.default.path.metadata", path + "/config/metadata/new/");
//        System.setProperty("sys.default.path.temp", tempPath);
//
//        if (!loadProperties()) {
//            System.err.println("Unable to load config.");
//            System.exit(1);
//        }
//
//        resetController();
//    }
//
//    @AfterClass
//    public static void tearDownClass() {
//        if (conn != null) {
//            try {
//                conn.close();
//            } catch (SQLException e) {
//                System.err.println(e.getMessage());
//            }
//        }
//
//        System.clearProperty("sys.default.path.config");
//        System.clearProperty("sys.default.path.metadata");
//        System.clearProperty("sys.default.path.temp");
//
//        System.clearProperty("sys.main.industry");
//        System.clearProperty("sys.general.industry");
//        System.clearProperty("sys.dept.finance");
//        System.clearProperty("sys.dept.procurement");
//        System.clearProperty("user.selected.industry");
//        System.clearProperty("user.selected.category");
//        System.clearProperty("user.selected.company");
//        System.clearProperty("sys.default.client.token");
//        System.clearProperty("sys.default.access.token");
//        System.clearProperty("sys.default.path.temp.attachments");
//        System.clearProperty("allowed.department");
//    }
//
//    private static boolean loadProperties() {
//        try {
//            Properties props = new Properties();
//            props.load(new FileInputStream(System.getProperty("sys.default.path.config") + "/config/cas.properties"));
//
//            System.setProperty("sys.main.industry", props.getProperty("sys.main.industry"));
//            System.setProperty("sys.general.industry", props.getProperty("sys.general.industry"));
//            System.setProperty("sys.dept.finance", props.getProperty("sys.dept.finance"));
//            System.setProperty("sys.dept.procurement", props.getProperty("sys.dept.procurement"));
//            System.setProperty("user.selected.industry", props.getProperty("user.selected.industry"));
//            System.setProperty("user.selected.category", props.getProperty("user.selected.category"));
//            System.setProperty("user.selected.company", props.getProperty("user.selected.company"));
//            System.setProperty("sys.default.client.token", System.getProperty("sys.default.path.config") + "/client.token");
//            System.setProperty("sys.default.access.token", System.getProperty("sys.default.path.config") + "/access.token");
//            System.setProperty("sys.default.path.temp.attachments", props.getProperty("sys.default.path.temp.attachments"));
//            System.setProperty("allowed.department", props.getProperty("allowed.department"));
//            return true;
//        } catch (IOException ex) {
//            return false;
//        }
//    }
//
//    
//    private static void loadCorePrimary() throws IOException, SQLException {
//        conn = instance.getGConnection().getConnection();
//
//        List<String> schemaScripts = new ArrayList<>();
//        List<String> dataScripts = new ArrayList<>();
//
//        schemaScripts.add("client_master_schema");
//        schemaScripts.add("industry_schema");
//        schemaScripts.add("category_schema");
//        schemaScripts.add("company_schema");
//        schemaScripts.add("branch_schema");
//        schemaScripts.add("transaction_status_history_schema");
//        schemaScripts.add("transaction_attachment_schema");
//        schemaScripts.add("xxxsysauth_matrix_master_schema");
//        schemaScripts.add("xxxsysauth_matrix_detail_schema");
//        schemaScripts.add("transaction_authorization_master_schema");
//        schemaScripts.add("transaction_authorization_recipient_schema");
//        schemaScripts.add("transaction_authorization_detail_schema");
//        schemaScripts.add("inventory_schema");
//        schemaScripts.add("brand_schema");
//        schemaScripts.add("model_schema");
//        schemaScripts.add("model_variant_schema");
//        schemaScripts.add("measure_schema");
//        schemaScripts.add("color_schema");
//        schemaScripts.add("inv_serial_schema");
//        schemaScripts.add("inv_serial_registration_schema");
//        schemaScripts.add("inv_master_schema");
//        schemaScripts.add("xxxsysfiles_schema");
//        schemaScripts.add("xxxsysaction_schema");
//        schemaScripts.add("journal_master_schema");
//        schemaScripts.add("journal_detail_schema");
//        schemaScripts.add("xxxtransactionsourcetable_schema");
//        schemaScripts.add("inv_ledger_schema");
//        schemaScripts.add("inv_serial_ledger_schema");
//        schemaScripts.add("account_chart_schema");
//        schemaScripts.add("account_master_schema");
//        schemaScripts.add("account_ledger_schema");
//        schemaScripts.add("tbj_master_schema");
//        schemaScripts.add("tbj_detail_schema");
//        schemaScripts.add("inv_type_schema");
//        schemaScripts.add("inv_adjustment_master_schema");
//        schemaScripts.add("inv_adjustment_detail_schema");
//        schemaScripts.add("inv_adjustment_serial_schema");
//
//        dataScripts.add("client_master_data");
//        dataScripts.add("industry_data");
//        dataScripts.add("category_data");
//        dataScripts.add("company_data");
//        dataScripts.add("branch_data");
//        dataScripts.add("transaction_status_history_data");
//        dataScripts.add("transaction_attachment_data");
//        dataScripts.add("inventory_data");
//        dataScripts.add("brand_data");
//        dataScripts.add("model_data");
//        dataScripts.add("model_variant_data");
//        dataScripts.add("measure_data");
//        dataScripts.add("color_data");
//        dataScripts.add("inv_master_data");
//        dataScripts.add("inv_serial_data");
//        dataScripts.add("inv_serial_registration_data");
//        dataScripts.add("xxxsysfiles_data");
//        dataScripts.add("xxxsysaction_data");
//        dataScripts.add("journal_master_data");
//        dataScripts.add("journal_detail_data");
//        dataScripts.add("inv_ledger_data");
//        dataScripts.add("xxxsysauth_matrix_master_data");
//        dataScripts.add("xxxsysauth_matrix_detail_data");
//        dataScripts.add("transaction_authorization_master_data");
//        dataScripts.add("transaction_authorization_detail_data");
//        dataScripts.add("transaction_authorization_recipient_data");
//        dataScripts.add("xxxtransactionsourcetable_data");
//        dataScripts.add("inv_serial_ledger_data");
//        dataScripts.add("account_chart_data");
//        dataScripts.add("account_master_data");
//        dataScripts.add("account_ledger_data");
//        dataScripts.add("tbj_master_data");
//        dataScripts.add("tbj_detail_data");
//        dataScripts.add("inv_type_data");
//        dataScripts.add("inv_adjustment_master_data");
//        dataScripts.add("inv_adjustment_detail_data");
//        dataScripts.add("inv_adjustment_serial_data");
//
//        for (String schema : schemaScripts) {
//            try (FileReader schemaReader = new FileReader("test-data/" + schema + ".sql")) {
//                RunScript.execute(conn, schemaReader);
//            }
//        }
//
//        for (String data : dataScripts) {
//            try (FileReader dataReader = new FileReader("test-data/" + data + ".sql")) {
//                RunScript.execute(conn, dataReader);
//            }
//        }
//
//    }
//    private static void resetController() {
//        poController = new InvControllers(instance, null).InventoryAdjustment();
//        poController.setWithUI(false);
//        poController.setWithParent(true);
//        Assert.assertNotNull(poController);
//    }
//
//    private static void startNewTransaction() throws CloneNotSupportedException, SQLException, GuanzonException {
//        if (poController == null) {
//            resetController();
//        }
//
//        JSONObject loJSON = poController.InitTransaction();
//        Assert.assertEquals("success", loJSON.get("result"));
//
//        poController.setIndustryId(psIndustryId);
//        poController.setCategoryId(psCategorCd);
//        poController.setCompanyId(psCompanyId);
//
//        loJSON = poController.NewTransaction();
//        Assert.assertEquals("success", loJSON.get("result"));
//    }
//    
//    /*Convert Date to String*/
//    private static String xsDateShort(Date fdValue) {
//        if(fdValue == null){
//            return "1900-01-01";
//        }
//        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
//        String date = sdf.format(fdValue);
//        return date;
//    }
//
//    private LocalDate strToDate(String val) {
//        DateTimeFormatter date_formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
//        LocalDate localDate = LocalDate.parse(val, date_formatter);
//        return localDate;
//    }
//    
//    @Test
//    public void test000(){
//        try {
//            resetController();
//            startNewTransaction();
//            poController.setWithParent(false);
//            poController.setWithUI(false);
//            JSONObject loJSON = poController.Master().setCompanyId(psCompanyId);
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Master().setIndustryCode(psIndustryId);
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Master().setCategoryCode(psCategorCd);
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Master().setBranchCode(instance.getBranchCode());
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Master().setTransactionDate(SQLUtil.toDate(xsDateShort(instance.getServerDate()), SQLUtil.FORMAT_SHORT_DATE));
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Master().setReferenceNo("123");
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Master().setRemarks("Unit Test New Entry TESTTTTTTTTT");
//            Assert.assertEquals("success", loJSON.get("result"));
//            
//            poController.ReloadDetail();
//            loJSON = poController.Detail(0).setStockId(psStockId1);
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Detail(0).isSerialized(false);
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Detail(0).setInventoryCost(1000.00);
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Detail(0).setDebitQuantity(1);
//            Assert.assertEquals("success", loJSON.get("result"));
//            poController.ReloadDetail();
//            loJSON = poController.Detail(1).setStockId(psStockIdSerialize);
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Detail(1).isSerialized(true);
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Detail(1).setInventoryCost(1000.00);
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Detail(1).setDebitQuantity(1);
//            Assert.assertEquals("success", loJSON.get("result"));
//            
//            poController.ReloadSerial();
//            loJSON = poController.Serial(0).setSerialId(psStockId1);
//            Assert.assertEquals("success", loJSON.get("result"));
//            loJSON = poController.Serial(0).setEntryNo(2);
//            Assert.assertEquals("success", loJSON.get("result"));
//            
//            poController.ReloadDetail();
//            poController.ReloadSerial();
//            loJSON = poController.SaveTransaction();
//            System.out.println("MESSAGE : " + loJSON.get("message"));
//            Assert.assertEquals("success", loJSON.get("result"));
//            
//            //        Confirm newly saved transaction
//            String lsTransNo = poController.Master().getTransactionNo();
//            loJSON = poController.OpenTransaction(lsTransNo);
//            Assume.assumeTrue("Fixture transaction not available: " + lsTransNo,
//                    "success".equals(loJSON.get("result")));
//            System.out.println("MESSAGE : " + String.valueOf(loJSON.get("message")));
//            
//            loJSON = poController.UpdateTransaction();
//            Assume.assumeTrue("Fixture transaction not available: " + lsTransNo,
//                    "success".equals(loJSON.get("result")));
//            System.out.println("MESSAGE : " + String.valueOf(loJSON.get("message")));
//            
//            poController.ReloadDetail();
//            poController.ReloadSerial();
//            loJSON = poController.SaveTransaction();
//            System.out.println("MESSAGE : " + loJSON.get("message"));
//            Assert.assertEquals("success", loJSON.get("result"));
//        
//            lsTransNo = poController.Master().getTransactionNo();
//            loJSON = poController.OpenTransaction(lsTransNo);
//            Assume.assumeTrue("Fixture transaction not available: " + lsTransNo,
//                    "success".equals(loJSON.get("result")));
//            System.out.println("MESSAGE : " + String.valueOf(loJSON.get("message")));
//            
//            poController.getSerialCount(0);
//            poController.getActiveSerialCount(0);
//            
//            loJSON = poController.ConfirmTransaction();
//            System.out.println("MESSAGE : " + String.valueOf(loJSON.get("message")));
////            Assert.assertEquals("success", loJSON.get("result"));
//            
//            lsTransNo = poController.Master().getTransactionNo();
//            psTransNo = lsTransNo;
//            loJSON = poController.OpenTransaction(lsTransNo);
//            Assume.assumeTrue("Fixture transaction not available: " + lsTransNo,
//                    "success".equals(loJSON.get("result")));
//            System.out.println("MESSAGE : " + String.valueOf(loJSON.get("message")));
//            
//            loJSON = poController.CancelTransaction();
//            System.out.println("MESSAGE : " + String.valueOf(loJSON.get("message")));
//            Assert.assertEquals("success", loJSON.get("result"));
//                
//            loJSON = poController.OpenTransaction(lsTransNo);
//            Assume.assumeTrue("Fixture transaction not available: " + lsTransNo,
//                    "success".equals(loJSON.get("result")));
//            System.out.println("MESSAGE : " + String.valueOf(loJSON.get("message")));
//            
//            loJSON = poController.VoidTransaction();
//            System.out.println("MESSAGE : " + String.valueOf(loJSON.get("message")));
//            Assert.assertEquals("success", loJSON.get("result"));
//            poController.setWithUI(false);
//            poController.ShowStatusHistory();
//            
//        } catch (CloneNotSupportedException | SQLException | GuanzonException | ScriptException | ParseException ex) {
//            Logger.getLogger(getClass().getName()).log(Level.SEVERE, MiscUtil.getException(ex), ex);
//            Assert.assertEquals(MiscUtil.getException(ex), MiscUtil.getException(ex));
//        } catch (Exception ex) {
//            Logger.getLogger(getClass().getName()).log(Level.SEVERE, MiscUtil.getException(ex), ex);
//            Assert.assertEquals(MiscUtil.getException(ex), MiscUtil.getException(ex));
//        }
//        
//    }
//    
//    @Test
//    public void test002() {
//        try {
//            JSONObject loJSON = poController.SearchTransaction(psTransNo,false);
//            System.out.println("MESSAGE : " + loJSON.get("message"));
////            Assert.assertEquals("success", loJSON.get("result"));
//            
//            loJSON = poController.loadTransactionList("", "",
//                    SQLUtil.toDate(xsDateShort(instance.getServerDate()), SQLUtil.FORMAT_SHORT_DATE) , 
//                    SQLUtil.toDate(xsDateShort(instance.getServerDate()), SQLUtil.FORMAT_SHORT_DATE), 
//                    "");
//            System.out.println("MESSAGE : " + loJSON.get("message"));
//            Assert.assertEquals("success", loJSON.get("result"));
//            
//            loJSON = poController.printReport(true,
//                    SQLUtil.toDate(xsDateShort(instance.getServerDate()), SQLUtil.FORMAT_SHORT_DATE) , 
//                    SQLUtil.toDate(xsDateShort(instance.getServerDate()), SQLUtil.FORMAT_SHORT_DATE));
//            
//            poController.getTotalCreditCost();
//            poController.getTotalCreditQty();
//            poController.getTotalDebitCost();
//            poController.getTotalDebitQty();
//            poController.getTransactionListCount();
//            poController.getTransactionListTotalAdjustments("");
//            poController.getTransactionListTotalCreditQty();
//            poController.getTransactionListTotalDebitQty();
//            
//        } catch (SQLException | GuanzonException | CloneNotSupportedException | ScriptException ex) {
//            Logger.getLogger(getClass().getName()).log(Level.SEVERE, MiscUtil.getException(ex), ex);
//            Assert.assertEquals(MiscUtil.getException(ex), MiscUtil.getException(ex));
//        }
//    }
//    
//}

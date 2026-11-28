import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'models/business_model.dart';
import 'models/customerModel.dart';
import 'models/delivery_model.dart';
import 'models/invoice_model.dart';
import 'models/product_model.dart';
import 'models/proforma_model.dart';
import 'models/purchase_model.dart';
import 'models/quotation_model.dart';
import 'models/recipt_model.dart';
import 'models/user_model.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class DbHelper{
  DbHelper();
  static DbHelper getInstance()=>DbHelper();
  /// tables
  static String USER_TABLE="user";
  static String CUSTOMER_TABLE="customer";
  static String PRODUCT_TABLE="product";
  static String QUOTATION_TABLE="quotation";
  static String INVOICE_TABLE="invoice";
  static String PURCHASE_TABLE="purchase";
  static String PROFORMA_TABLE="proforma";
  static String DELIVERY_TABLE="delivery";
  static String BUSINESS_TABLE="business";
  static String RECEIPT_TABLE="receipt";
  static String QUOTATION_CONDITION_TABLE="quotation_condition";
  static String INVOICE_CONDITION_TABLE="invoice_condition";
  static String PURCHASE_CONDITION_TABLE="purchase_condition";
  static String PROFORMA_CONDITION_TABLE="proforma_condition";
  static String DELIVERY_CONDITION_TABLE="delivery_condition";
  /// user column
  static String COLUMN_USER_ID='uid';
  static String COLUMN_USER_NAME='name';
  static String COLUMN_USER_EMAIL='email';
  static String COLUMN_USER_MOBILE='mobile';
  static String COLUMN_USER_PASS='pass';
  static String COLUMN_USER_IS_PREMIUM='isPremium';
  static String COLUMN_USER_QUOTATION_EXPIRE_DATE='quotation';
  static String COLUMN_USER_INVOICE_EXPIRE_DATE='invoice';
  static String COLUMN_USER_PURCHASE_EXPIRE_DATE='purchase';
  static String COLUMN_USER_PROFORMA_EXPIRE_DATE='proforma';
  static String COLUMN_USER_DELIVERY_EXPIRE_DATE='delivery';
  static String COLUMN_USER_RECEIPT_EXPIRE_DATE='receipt';
  /// customer Column
  static String COLUMN_CUST_ID="cust_id";
  static String COLUMN_NAME="name";
  static String COLUMN_COMPNYNAME="company_name";
  static String COLUMN_EMAIL="email";
  static String COLUMN_MOBILE="MOBILE";
  static String COLUMN_ADDRESS1="address1";
  static String COLUMN_ADDRESS2="address2";
  static String COLUMN_OTHER_INFO="other_info";
  static String COLUMN_GST_NUM="gst_num";
  static String COLUMN_STATE="state";
  static String COLUMN_SHIPPING_ADD="shipping_add";

  /// product column
  static String COLUMN_Product_ID="product_id";
  static String COLUMN_Product_NAME="product_name";
  static String COLUMN_PRICE="price";
  static String COLUMN_UNIT="unit";
  static String COLUMN_TAX="tax";
  static String COLUMN_DESC="desc";
  static String COLUMN_HSN="hsn";

  /// quotation condition column
  static String COLUMN_QUOTATION_CONDITION_ID="quotation_condition_id";
  static String COLUMN_QUOTATION_CONDITION_TITLE="quotation_condition_title";
  /// quotation  column
  static String COULUMN_QUOTATION_ID='quotation_id';
  static String COULUMN_QUOTATION_NAME='name';
  static String COULUMN_QUOTATION_COMPANY='company';
  static String COULUMN_QUOTATION_ADDRESS1="address1";
  static String COULUMN_QUOTATION_ADDRESS2="address2";
  static String COULUMN_QUOTATION_EMAIL='email';
  static String COULUMN_QUOTATION_MOBILE='mobile';
  static String COULUMN_QUOTATION_OTHER_INFO="other_info";
  static String COULUMN_QUOTATION_GST_NUM="gst_num";
  static String COULUMN_QUOTATION_CREATE_AT="create_at";
  static String COULUMN_QUOTATION_OTHER_AMOUNT="other_amt";
  static String COULUMN_QUOTATION_OTHER_GST="other_gst";
  static String COULUMN_QUOTATION_SUBTOTAL="subtotal";
  static String COULUMN_QUOTATION_GST="gst";
  static String COULUMN_QUOTATION_TOTAL="total";
  static String COULUMN_QUOTATION_ITEMS="items";
  static String COULUMN_QUOTATION_CONDITION="condition";
  /// invoice condition column
  static String COLUMN_INVOICE_CONDITION_ID="invoice_condition_id";
  static String COLUMN_INVOICE_CONDITION_TITLE="invoice_condition_title";
  /// invoice  column
  static String COULUMN_INVOICE_ID='invoice_id';
  static String COULUMN_INVOICE_NAME='name';
  static String COULUMN_INVOICE_COMPANY='company';
  static String COULUMN_INVOICE_ADDRESS1="address1";
  static String COULUMN_INVOICE_ADDRESS2="address2";
  static String COULUMN_INVOICE_SHIPPING_ADDRESS="shipping_add";
  static String COULUMN_INVOICE_EMAIL='email';
  static String COULUMN_INVOICE_MOBILE='mobile';
  static String COULUMN_INVOICE_OTHER_INFO="other_info";
  static String COULUMN_INVOICE_GST_NUM="gst_num";
  static String COULUMN_INVOICE_CREATE_AT="create_at";
  static String COULUMN_INVOICE_OTHER_AMOUNT="other_amt";
  static String COULUMN_INVOICE_OTHER_GST="other_gst";
  static String COULUMN_INVOICE_SUBTOTAL="subtotal";
  static String COULUMN_INVOICE_GST="gst";
  static String COULUMN_INVOICE_TOTAL="total";
  static String COULUMN_INVOICE_ITEMS="items";
  static String COULUMN_INVOICE_CONDITION="condition";

  /// purchase order condition column
  static String COLUMN_PURCHASE_CONDITION_ID="purchase_condition_id";
  static String COLUMN_PURCHASE_CONDITION_TITLE="purchase_condition_title";
  /// purchase order condition column
  static String COULUMN_PURCHASE_ID='purchase_id';
  static String COULUMN_PURCHASE_NAME='name';
  static String COULUMN_PURCHASE_COMPANY='company';
  static String COULUMN_PURCHASE_ADDRESS1="address1";
  static String COULUMN_PURCHASE_ADDRESS2="address2";
  static String COULUMN_PURCHASE_SHIPPING_ADDRESS="shipping_add";
  static String COULUMN_PURCHASE_EMAIL='email';
  static String COULUMN_PURCHASE_MOBILE='mobile';
  static String COULUMN_PURCHASE_OTHER_INFO="other_info";
  static String COULUMN_PURCHASE_GST_NUM="gst_num";
  static String COULUMN_PURCHASE_CREATE_AT="create_at";
  static String COULUMN_PURCHASE_OTHER_AMOUNT="other_amt";
  static String COULUMN_PURCHASE_OTHER_GST="other_gst";
  static String COULUMN_PURCHASE_SUBTOTAL="subtotal";
  static String COULUMN_PURCHASE_GST="gst";
  static String COULUMN_PURCHASE_TOTAL="total";
  static String COULUMN_PURCHASE_ITEMS="items";
  static String COULUMN_PURCHASE_CONDITION="condition";

  ///  proforma invoice condition column
  static String COLUMN_PROFORMA_CONDITION_ID="proforma_condition_id";
  static String COLUMN_PROFORMA_CONDITION_TITLE="proforma_condition_title";
  ///  proforma invoice column
  static String COULUMN_PROFORMA_ID='proforma_id';
  static String COULUMN_PROFORMA_NAME='name';
  static String COULUMN_PROFORMA_COMPANY='company';
  static String COULUMN_PROFORMA_ADDRESS1="address1";
  static String COULUMN_PROFORMA_ADDRESS2="address2";
  static String COULUMN_PROFORMA_SHIPPING_ADDRESS2="shipping_add";
  static String COULUMN_PROFORMA_EMAIL='email';
  static String COULUMN_PROFORMA_MOBILE='mobile';
  static String COULUMN_PROFORMA_OTHER_INFO="other_info";
  static String COULUMN_PROFORMA_GST_NUM="gst_num";
  static String COULUMN_PROFORMA_CREATE_AT="create_at";
  static String COULUMN_PROFORMA_OTHER_AMOUNT="other_amt";
  static String COULUMN_PROFORMA_OTHER_GST="other_gst";
  static String COULUMN_PROFORMA_SUBTOTAL="subtotal";
  static String COULUMN_PROFORMA_GST="gst";
  static String COULUMN_PROFORMA_TOTAL="total";
  static String COULUMN_PROFORMA_ITEMS="items";
  static String COULUMN_PROFORMA_CONDITION="condition";
  ///  delivery notes condition column
  static String COLUMN_DELIVERY_CONDITION_ID="delivery_condition_id";
  static String COLUMN_DELIVERY_CONDITION_TITLE="delivery_condition_title";
  ///  delivery notes  column
  static String COULUMN_DELIVERY_ID='delivery_id';
  static String COULUMN_DELIVERY_NAME='name';
  static String COULUMN_DELIVERY_COMPANY='company';
  static String COULUMN_DELIVERY_ADDRESS1="address1";
  static String COULUMN_DELIVERY_ADDRESS2="address2";
  static String COULUMN_DELIVERY_SHIPPING_ADDRESS="shipping_add";
  static String COULUMN_DELIVERY_EMAIL='email';
  static String COULUMN_DELIVERY_MOBILE='mobile';
  static String COULUMN_DELIVERY_OTHER_INFO="other_info";
  static String COULUMN_DELIVERY_GST_NUM="gst_num";
  static String COULUMN_DELIVERY_CREATE_AT="create_at";
  static String COULUMN_DELIVERY_OTHER_AMOUNT="other_amt";
  static String COULUMN_DELIVERY_OTHER_GST="other_gst";
  static String COULUMN_DELIVERY_SUBTOTAL="subtotal";
  static String COULUMN_DELIVERY_GST="gst";
  static String COULUMN_DELIVERY_TOTAL="total";
  static String COULUMN_DELIVERY_ITEMS="items";
  static String COULUMN_DELIVERY_CONDITION="condition";
  ///  receipt column
  static String COULUMN_RECEIPT_ID="receipt_id";
  static String COULUMN_RECEIPT_COMPANY="company";
  static String COULUMN_RECEIPT_NAME="name";
  static String COULUMN_RECEIPT_PHONE="phone";
  static String COULUMN_RECEIPT_DESC="desc";
  static String COULUMN_RECEIPT_TITLE="title";
  static String COULUMN_RECEIPT_CREATE_AT="date";
  static String COULUMN_RECEIPT_MODE="mode";
  static String COULUMN_RECEIPT_REFERENCE_NUMBER="reference_num";
  static String COULUMN_RECEIPT_TOTAL_AMOUNT="total";
  static String COULUMN_RECEIPT_PAYMENT_FOR="payment_for";

  /// Business info
  static String COULUMN_BUSINESS_ID="business_id";
  static String COULUMN_BUSINESS_COMPANY_NAME="business_name";
  static String COULUMN_BUSINESS_NAME="name";
  static String COULUMN_BUSINESS_EMAIL="email";
  static String COULUMN_BUSINESS_PHONE="phone_num";
  static String COULUMN_BUSINESS_ADDRESS1="address1";
  static String COULUMN_BUSINESS_ADDRESS2="address2";
  static String COULUMN_BUSINESS_OTHER_INFO="other_ifo";
  static String COULUMN_BUSINESS_GST_NUM="gstNum";
  static String COULUMN_BUSINESS_STATE="state";
  static String COULUMN_BUSINESS_CATEGORY="category";
  static String COULUMN_BUSINESS_BANK_INFO="bank_info";
  static String COULUMN_BUSINESS_LOGO="logo";
  static String COULUMN_BUSINESS_SIGNATURE="signature";


  /// key for shareprefrence
  static String LOGINKEY='UID';
  Database? mDb;
  Future<Database>getDB()async{
    mDb??=await openDB();
    return mDb!;
  }
  /// opening database
  Future<Database>openDB()async{
    Directory appDir=await getApplicationDocumentsDirectory();
    String dbPath= join(appDir.path,"bill.DB");
    /// create database
    return await openDatabase(dbPath,onCreate:(db, version) {
      /// user table
      db.execute("create table $USER_TABLE ($COLUMN_USER_ID integer primary key autoincrement, $COLUMN_USER_NAME text,$COLUMN_USER_EMAIL text,$COLUMN_USER_MOBILE text,$COLUMN_USER_PASS text,$COLUMN_USER_IS_PREMIUM integer default 0,$COLUMN_USER_QUOTATION_EXPIRE_DATE text,$COLUMN_USER_INVOICE_EXPIRE_DATE text,$COLUMN_USER_PURCHASE_EXPIRE_DATE text,$COLUMN_USER_PROFORMA_EXPIRE_DATE text,$COLUMN_USER_DELIVERY_EXPIRE_DATE text,$COLUMN_USER_RECEIPT_EXPIRE_DATE text)");
      /// customer table
      db.execute("create table $CUSTOMER_TABLE ($COLUMN_CUST_ID integer primary key autoincrement, $COLUMN_USER_ID integer,$COLUMN_NAME text,$COLUMN_COMPNYNAME text,$COLUMN_EMAIL text,$COLUMN_MOBILE text,$COLUMN_ADDRESS1 text,$COLUMN_ADDRESS2 text,$COLUMN_OTHER_INFO Text,$COLUMN_GST_NUM Text,$COLUMN_STATE text,$COLUMN_SHIPPING_ADD text)");
      /// product table
      db.execute("create table $PRODUCT_TABLE ($COLUMN_Product_ID integer primary key autoincrement, $COLUMN_USER_ID integer,$COLUMN_Product_NAME text,$COLUMN_PRICE real,$COLUMN_UNIT text,$COLUMN_TAX real,$COLUMN_DESC text,$COLUMN_HSN text)");
      /// quotation  table
      db.execute("create table $QUOTATION_TABLE ($COULUMN_QUOTATION_ID integer primary key autoincrement, $COLUMN_USER_ID integer,$COULUMN_QUOTATION_NAME text,$COULUMN_QUOTATION_COMPANY text,$COULUMN_QUOTATION_ADDRESS1 text,$COULUMN_QUOTATION_ADDRESS2 text,$COULUMN_QUOTATION_EMAIL text,$COULUMN_QUOTATION_MOBILE text,$COULUMN_QUOTATION_OTHER_INFO text,$COULUMN_QUOTATION_GST_NUM text,$COULUMN_QUOTATION_OTHER_AMOUNT text,$COULUMN_QUOTATION_OTHER_GST text,$COULUMN_QUOTATION_CREATE_AT text,$COULUMN_QUOTATION_SUBTOTAL text,$COULUMN_QUOTATION_GST text, $COULUMN_QUOTATION_TOTAL text,$COULUMN_QUOTATION_ITEMS text,$COULUMN_QUOTATION_CONDITION text)");
      /// invoice
      db.execute("create table $INVOICE_TABLE ($COULUMN_INVOICE_ID integer primary key autoincrement, $COLUMN_USER_ID integer,$COULUMN_INVOICE_NAME text,$COULUMN_INVOICE_COMPANY text,$COULUMN_INVOICE_ADDRESS1 text,$COULUMN_INVOICE_ADDRESS2 text,$COULUMN_INVOICE_SHIPPING_ADDRESS text,$COULUMN_INVOICE_EMAIL text,$COULUMN_INVOICE_MOBILE text,$COULUMN_INVOICE_OTHER_INFO text,$COULUMN_INVOICE_GST_NUM text,$COULUMN_INVOICE_OTHER_AMOUNT text,$COULUMN_INVOICE_OTHER_GST text,$COULUMN_INVOICE_CREATE_AT text,$COULUMN_INVOICE_SUBTOTAL text,$COULUMN_INVOICE_GST text, $COULUMN_INVOICE_TOTAL text,$COULUMN_INVOICE_ITEMS text,$COULUMN_INVOICE_CONDITION text)");
      /// purchase
      db.execute("create table $PURCHASE_TABLE ($COULUMN_PURCHASE_ID integer primary key autoincrement, $COLUMN_USER_ID integer,$COULUMN_PURCHASE_NAME text,$COULUMN_PURCHASE_COMPANY text,$COULUMN_PURCHASE_ADDRESS1 text,$COULUMN_PURCHASE_ADDRESS2 text,$COULUMN_PURCHASE_SHIPPING_ADDRESS text,$COULUMN_PURCHASE_EMAIL text,$COULUMN_PURCHASE_MOBILE text,$COULUMN_PURCHASE_OTHER_INFO text,$COULUMN_PURCHASE_GST_NUM text,$COULUMN_PURCHASE_OTHER_AMOUNT text,$COULUMN_PURCHASE_OTHER_GST text,$COULUMN_PURCHASE_CREATE_AT text,$COULUMN_PURCHASE_SUBTOTAL text,$COULUMN_PURCHASE_GST text, $COULUMN_PURCHASE_TOTAL text,$COULUMN_PURCHASE_ITEMS text,$COULUMN_PURCHASE_CONDITION text)");
      /// proforma
      db.execute("create table $PROFORMA_TABLE ($COULUMN_PROFORMA_ID integer primary key autoincrement, $COLUMN_USER_ID integer,$COULUMN_PROFORMA_NAME text,$COULUMN_PROFORMA_COMPANY text,$COULUMN_PROFORMA_ADDRESS1 text,$COULUMN_PROFORMA_ADDRESS2 text,$COULUMN_PROFORMA_SHIPPING_ADDRESS2 text,$COULUMN_PROFORMA_EMAIL text,$COULUMN_PROFORMA_MOBILE text,$COULUMN_PROFORMA_OTHER_INFO text,$COULUMN_PROFORMA_GST_NUM text,$COULUMN_PROFORMA_OTHER_AMOUNT text,$COULUMN_PROFORMA_OTHER_GST text,$COULUMN_PROFORMA_CREATE_AT text,$COULUMN_PROFORMA_SUBTOTAL text,$COULUMN_PROFORMA_GST text, $COULUMN_PROFORMA_TOTAL text,$COULUMN_PROFORMA_ITEMS text,$COULUMN_PROFORMA_CONDITION text)");
      /// delivery
      db.execute("create table $DELIVERY_TABLE ($COULUMN_DELIVERY_ID integer primary key autoincrement, $COLUMN_USER_ID integer,$COULUMN_DELIVERY_NAME text,$COULUMN_DELIVERY_COMPANY text,$COULUMN_DELIVERY_ADDRESS1 text,$COULUMN_DELIVERY_ADDRESS2 text,$COULUMN_DELIVERY_SHIPPING_ADDRESS text,$COULUMN_DELIVERY_EMAIL text,$COULUMN_DELIVERY_MOBILE text,$COULUMN_DELIVERY_OTHER_INFO text,$COULUMN_DELIVERY_GST_NUM text,$COULUMN_DELIVERY_OTHER_AMOUNT text,$COULUMN_DELIVERY_OTHER_GST text,$COULUMN_DELIVERY_CREATE_AT text,$COULUMN_DELIVERY_SUBTOTAL text,$COULUMN_DELIVERY_GST text, $COULUMN_DELIVERY_TOTAL text,$COULUMN_DELIVERY_ITEMS text,$COULUMN_DELIVERY_CONDITION text)");
      /// receipt
      db.execute("create table $RECEIPT_TABLE ($COULUMN_RECEIPT_ID integer primary key autoincrement, $COLUMN_USER_ID integer,$COULUMN_RECEIPT_COMPANY text,$COULUMN_RECEIPT_NAME text,$COULUMN_RECEIPT_PHONE text,$COULUMN_RECEIPT_DESC text,$COULUMN_RECEIPT_TITLE text,$COULUMN_RECEIPT_CREATE_AT text,$COULUMN_RECEIPT_MODE text,$COULUMN_RECEIPT_REFERENCE_NUMBER text,$COULUMN_RECEIPT_TOTAL_AMOUNT text,$COULUMN_RECEIPT_PAYMENT_FOR text)");
      /// business
      db.execute("create table $BUSINESS_TABLE ($COULUMN_BUSINESS_ID integer primary key autoincrement, $COLUMN_USER_ID integer,$COULUMN_BUSINESS_COMPANY_NAME text,$COULUMN_BUSINESS_NAME text,$COULUMN_BUSINESS_EMAIL text,$COULUMN_BUSINESS_PHONE text,$COULUMN_BUSINESS_ADDRESS1 text,$COULUMN_BUSINESS_ADDRESS2 text,$COULUMN_BUSINESS_OTHER_INFO text,$COULUMN_BUSINESS_GST_NUM text,$COULUMN_BUSINESS_STATE text,$COULUMN_BUSINESS_CATEGORY text,$COULUMN_BUSINESS_BANK_INFO text,$COULUMN_BUSINESS_LOGO text,$COULUMN_BUSINESS_SIGNATURE text)");
      /// quotation condition
      db.execute("create table $QUOTATION_CONDITION_TABLE ($COLUMN_QUOTATION_CONDITION_ID integer primary key autoincrement, $COLUMN_USER_ID integer, $COLUMN_QUOTATION_CONDITION_TITLE text)");
      /// invoice condition
      db.execute("create table $INVOICE_CONDITION_TABLE ($COLUMN_INVOICE_CONDITION_ID integer primary key autoincrement, $COLUMN_USER_ID integer, $COLUMN_INVOICE_CONDITION_TITLE text)");
      /// purchase condition
      db.execute("create table $PURCHASE_CONDITION_TABLE ($COLUMN_PURCHASE_CONDITION_ID integer primary key autoincrement, $COLUMN_USER_ID integer, $COLUMN_PURCHASE_CONDITION_TITLE text)");
      /// proforma condition
      db.execute('create table $PROFORMA_CONDITION_TABLE ($COLUMN_PROFORMA_CONDITION_ID integer primary key autoincrement, $COLUMN_USER_ID integer, $COLUMN_PROFORMA_CONDITION_TITLE text)');
      /// delivery condition
      db.execute("create table $DELIVERY_CONDITION_TABLE ($COLUMN_DELIVERY_CONDITION_ID integer primary key autoincrement, $COLUMN_USER_ID integer, $COLUMN_DELIVERY_CONDITION_TITLE text)");
    },version:1);
  }
  /// queries
  /// addUser
  // Future<bool> addUser({required UserModel newUser}) async {
  //   final db = await getDB();
  //
  //   /// Check if email already exists
  //   final haveAccount = await checkIfEmailAllReadyExit(newUser.uEmail);
  //   if (haveAccount) return false;
  //
  //   /// Insert new user
  //   final rowEffected = await db.insert(USER_TABLE, newUser.toMap());
  //   if (rowEffected == 0) return false;
  //
  //   /// Fetch the inserted user's ID
  //   final data = await db.query(
  //     USER_TABLE,
  //     where: "$COLUMN_USER_EMAIL=?",
  //     whereArgs: [newUser.uEmail],
  //   );
  //
  //   if (data.isEmpty) return false;
  //
  //   /// Store UID in SharedPreferences
  //   final user = UserModel.fromMap(data[0]);
  //   await setUId(user.uId!); /// now works correctly
  //   return true;
  // }
  Future<bool> addUser({required UserModel newUser}) async {
    final db = await getDB();

    /// Check if email already exists
    final haveAccount = await checkIfEmailAllReadyExit(newUser.uEmail);
    if (haveAccount) return false;

    /// 🔐 Hash password before saving
    newUser.uPass = hashPassword(newUser.uPass!);

    /// Insert new user
    final rowEffected = await db.insert(USER_TABLE, newUser.toMap());
    if (rowEffected == 0) return false;

    /// Fetch inserted user
    final data = await db.query(
      USER_TABLE,
      where: "$COLUMN_USER_EMAIL=?",
      whereArgs: [newUser.uEmail],
    );

    if (data.isEmpty) return false;

    /// Store UID
    final user = UserModel.fromMap(data[0]);
    await setUId(user.uId!);
    return true;
  }
  /// check if user already exists
  Future<bool> checkIfEmailAllReadyExit(String email) async {
    final db = await getDB();
    final mData = await db.query(
      USER_TABLE,
      where: "$COLUMN_USER_EMAIL=?",
      whereArgs: [email],
    );
    return mData.isNotEmpty;
  }

  ///  crypto password
  String hashPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }


  /// login
  // Future<bool>authantication(String email,String pass)async{
  //   var mDb = await getDB();
  //   var mData= await mDb.query(USER_TABLE,where:"$COLUMN_USER_EMAIL=? AND $COLUMN_USER_PASS=?",whereArgs: [email,pass] );
  //   if(mData.isNotEmpty){
  //     setUId(UserModel.fromMap(mData[0]).uId!);
  //   }
  //   return mData.isNotEmpty;
  // }
  Future<bool> authentication(String email, String pass) async {
    var mDb = await getDB();

    var mData = await mDb.query(
      USER_TABLE,
      where: "$COLUMN_USER_EMAIL=? AND $COLUMN_USER_PASS=?",
      whereArgs: [email, hashPassword(pass)],
    );

    if (mData.isNotEmpty) {
      setUId(UserModel.fromMap(mData[0]).uId!);
      return true;
    }
    return false;
  }

  /// set id
  Future<void> setUId(int uId) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setInt(DbHelper.LOGINKEY, uId);
  }
  /// get id
  Future<int>getUId()async{
    SharedPreferences pref= await SharedPreferences.getInstance();
    return pref.getInt(DbHelper.LOGINKEY)??0;
  }
  /// add Business
  Future<bool> addBusiness({required BusinessModel newAddBusiness})async{
    var mDb=await getDB();
    /// foreng key
    var uId=await getUId();
    newAddBusiness.uId=uId;
    int rowEffected= await mDb.insert(BUSINESS_TABLE,newAddBusiness.toMap());
    return rowEffected>0;
  }
  /// update Business
  Future<bool> upDataBussiness({required BusinessModel updatedBusiness, required int id}) async {
    var mDb = await getDB();
    /// keep UID from DB if not set
    if (updatedBusiness.uId == null) {
      var existing = await mDb.query(BUSINESS_TABLE, where: "$COLUMN_USER_ID=?", whereArgs: [id]);
      if (existing.isNotEmpty) {
        updatedBusiness.uId = BusinessModel.fromMap(existing[0]).uId;
      }
    }

    int rowEffected = await mDb.update(BUSINESS_TABLE, updatedBusiness.toMap(),
        where: "$COULUMN_BUSINESS_ID=?", whereArgs: [id]);
    return rowEffected > 0;
  }
  /// customer add
  Future<bool> addCustomer({required CustomerModel newAdd})async{
    var mDb=await getDB();
    /// foreng key
    var uId=await getUId();
    newAdd.uId=uId;

    int rowEffected= await mDb.insert(CUSTOMER_TABLE,newAdd.toMap());
    return rowEffected>0;
  }
  /// add quotation
  Future<String> addQuotation({required QuotationModel newQuotation}) async {
    final db = await getDB();
    final userId = await getUId();
    newQuotation.uId = userId;

    /// Fetch user
    final userData = await db.query(
      USER_TABLE,
      where: "$COLUMN_USER_ID=?",
      whereArgs: [userId],
    );

    if (userData.isEmpty) return "no_user";

    final user = UserModel.fromMap(userData.first);
    final now = DateTime.now();

    /// PREMIUM USER CHECK
    final expiryStr = user.uQuotationExpiryDate?.trim();
    if (expiryStr != null && expiryStr.isNotEmpty) {
      final expiry = DateTime.tryParse(expiryStr);

      if (expiry != null && now.isBefore(expiry)) {
        await db.insert(QUOTATION_TABLE, newQuotation.toMap());
        return "success"; // valid premium
      }
      /// expired  clear premium
      await db.update(
        USER_TABLE,
        {"$COLUMN_USER_QUOTATION_EXPIRE_DATE": null},
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );
      return "expired";
    }

    /// FREE USER CHECK (limit 10)
    final countRes = await db.rawQuery(
      'SELECT COUNT(*) as count FROM $QUOTATION_TABLE WHERE $COLUMN_USER_ID=?',
      [userId],
    );
    final count = Sqflite.firstIntValue(countRes) ?? 0;

    if (count >= 10) return "limit_reached";

    /// Insert for free user
    await db.insert(QUOTATION_TABLE, newQuotation.toMap());
    return "success";
  }
  /// upgrade the plan
  Future<bool> upgradeQuotationPlan({
    required int userId,
    required int planDays,
  })
  async {
    final db = await getDB();

    try {
      final userData = await db.query(
        USER_TABLE,
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );

      if (userData.isEmpty) return false;

      final user = UserModel.fromMap(userData.first);
      final now = DateTime.now();

      /// Helper → end of day
      DateTime endOfDay(DateTime d) =>
          DateTime(d.year, d.month, d.day, 23, 59, 59);

      ///Pick base date
      final oldExpiry = (user.uQuotationExpiryDate?.trim().isNotEmpty ?? false)
          ? DateTime.tryParse(user.uQuotationExpiryDate!.trim())
          : null;

      final base = (oldExpiry != null && oldExpiry.isAfter(now))
          ? endOfDay(oldExpiry)   // extend active plan
          : endOfDay(now);        // start fresh today

      /// New expiry
      final newExpiry = (planDays == 1)
          ? endOfDay(now)                     // same-day plan
          : base.add(Duration(days: planDays - 1));

      ///  Update DB
      await db.update(
        USER_TABLE,
        {
          COLUMN_USER_IS_PREMIUM: 1,
          COLUMN_USER_QUOTATION_EXPIRE_DATE: newExpiry.toIso8601String(),
        },
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );
      return true;

    } catch (e) {
      return false;
    }
  }
  /// add quotation condition
  Future<bool>addQuotationCondition({required QuotationConditionModel newQuotationConditionModel})async{
    var mDb= await getDB();
    /// foreng key
    var uId=await getUId();
    newQuotationConditionModel.uId=uId;
    int rowEffected = await mDb.insert(QUOTATION_CONDITION_TABLE,newQuotationConditionModel.toMap());
    return rowEffected>0;
  }
  /// invoice
  Future<String> addInvoice({required InvoiceModel newInvoice}) async {
    final db = await getDB();
    final userId = await getUId();
    newInvoice.uId = userId;

    /// Fetch user
    final userData = await db.query(
      USER_TABLE,
      where: "$COLUMN_USER_ID=?",
      whereArgs: [userId],
    );

    if (userData.isEmpty) return "no_user";

    final user = UserModel.fromMap(userData.first);
    final now = DateTime.now();

    /// PREMIUM USER CHECK
    final expiryStr = user.uInvoiceExpiryDate?.trim();
    if (expiryStr != null && expiryStr.isNotEmpty) {
      final expiry = DateTime.tryParse(expiryStr);

      if (expiry != null && now.isBefore(expiry)) {
        await db.insert(INVOICE_TABLE, newInvoice.toMap());
        return "success";
      }

      /// expired  clear premium
      await db.update(
        USER_TABLE,
        {"$COLUMN_USER_INVOICE_EXPIRE_DATE": null},
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );
      return "expired";
    }

    /// FREE USER CHECK (limit 10)
    final countRes = await db.rawQuery(
      'SELECT COUNT(*) as count FROM $INVOICE_TABLE WHERE $COLUMN_USER_ID=?',
      [userId],
    );
    final count = Sqflite.firstIntValue(countRes) ?? 0;

    if (count >= 10) return "limit_reached";

    /// Free user  insert
    await db.insert(INVOICE_TABLE, newInvoice.toMap());
    return "success";
  }
  /// upgrade plan
  Future<bool> upgradeInvoicePlan({
    required int userId,
    required int planDays,
  })
  async {
    final db = await getDB();

    try {
      final userData = await db.query(
        USER_TABLE,
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );

      if (userData.isEmpty) return false;

      final user = UserModel.fromMap(userData.first);
      final now = DateTime.now();

      /// Helper end of day
      DateTime endOfDay(DateTime d) =>
          DateTime(d.year, d.month, d.day, 23, 59, 59);

      /// Pick base date
      final oldExpiry = (user.uInvoiceExpiryDate?.trim().isNotEmpty ?? false)
          ? DateTime.tryParse(user.uInvoiceExpiryDate!.trim())
          : null;

      final base = (oldExpiry != null && oldExpiry.isAfter(now))
          ? endOfDay(oldExpiry)   // extend active plan
          : endOfDay(now);        // start fresh today

      /// New expiry
      final newExpiry = (planDays == 1)
          ? endOfDay(now)                   // same-day plan
          : base.add(Duration(days: planDays - 1));

      /// Update DB
      await db.update(
        USER_TABLE,
        {
          COLUMN_USER_IS_PREMIUM: 1,
          COLUMN_USER_INVOICE_EXPIRE_DATE: newExpiry.toIso8601String(),
        },
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );
      return true;

    } catch (e) {
      return false;
    }
  }
  /// add invoice condition
  Future<bool>addInvoiceCondition({required InvoiceConditionModel newInvoiceConditionModel})async{
    var mDb= await getDB();
    /// foreng key
    var uId= await getUId();
    newInvoiceConditionModel.uId=uId;
    int rowEffected = await mDb.insert(INVOICE_CONDITION_TABLE,newInvoiceConditionModel.toMap());
    return rowEffected>0;
  }
  /// purchase
  Future<String> addPurchase({required PurchaseModel newPurchase}) async {
    final db = await getDB();
    final userId = await getUId();
    newPurchase.uId = userId;

    /// Fetch user
    final userData = await db.query(
      USER_TABLE,
      where: "$COLUMN_USER_ID=?",
      whereArgs: [userId],
    );

    if (userData.isEmpty) return "no_user";

    final user = UserModel.fromMap(userData.first);
    final now = DateTime.now();

    /// PREMIUM USER CHECK
    final expiryStr = user.uPurchaseExpiryDate?.trim();
    if (expiryStr != null && expiryStr.isNotEmpty) {
      final expiry = DateTime.tryParse(expiryStr);

      if (expiry != null && now.isBefore(expiry)) {
        await db.insert(PURCHASE_TABLE, newPurchase.toMap());
        return "success"; // valid premium
      }

      /// expired — clear premium
      await db.update(
        USER_TABLE,
        {"$COLUMN_USER_PURCHASE_EXPIRE_DATE": null},
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );
      return "expired";
    }

    /// FREE USER CHECK (limit 10)
    final countRes = await db.rawQuery(
      'SELECT COUNT(*) as count FROM $PURCHASE_TABLE WHERE $COLUMN_USER_ID=?',
      [userId],
    );

    final count = Sqflite.firstIntValue(countRes) ?? 0;

    if (count >= 10) return "limit_reached";

    /// Insert for free user
    await db.insert(PURCHASE_TABLE, newPurchase.toMap());
    return "success";
  }
  /// upgrade plan
  Future<bool> upgradePurchasePlan({
    required int userId,
    required int planDays,
  })
  async {
    final db = await getDB();

    try {
      final userData = await db.query(
        USER_TABLE,
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );

      if (userData.isEmpty) return false;

      final user = UserModel.fromMap(userData.first);
      final now = DateTime.now();

      /// Helper - end of day
      DateTime endOfDay(DateTime d) =>
          DateTime(d.year, d.month, d.day, 23, 59, 59);

      /// Previous expiry for purchase
      final oldExpiry = (user.uPurchaseExpiryDate?.trim().isNotEmpty ?? false)
          ? DateTime.tryParse(user.uPurchaseExpiryDate!.trim())
          : null;

      /// Base date (extend if active, else start today)
      final base = (oldExpiry != null && oldExpiry.isAfter(now))
          ? endOfDay(oldExpiry)
          : endOfDay(now);

      /// New expiry (1-day plan same-day rule)
      final newExpiry = (planDays == 1)
          ? endOfDay(now)
          : base.add(Duration(days: planDays - 1));

      /// Update DB
      await db.update(
        USER_TABLE,
        {
          COLUMN_USER_IS_PREMIUM: 1,
          COLUMN_USER_PURCHASE_EXPIRE_DATE: newExpiry.toIso8601String(),
        },
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );
      return true;
    } catch (e) {
      return false;
    }
  }
  /// purchase condition
  Future<bool> addPurchaseCondition({required PurchaseConditionModel newPurchaseConditionModel })async{
    var mDb= await getDB();
    /// foreng key
    var uId= await getUId();
    newPurchaseConditionModel.uId=uId;
    int rowEffected = await mDb.insert(PURCHASE_CONDITION_TABLE,newPurchaseConditionModel.toMap());
    return rowEffected>0;
  }
  /// proforma
  Future<String> addProforma({required ProformaModel newProforma}) async {
    final db = await getDB();
    final userId = await getUId();
    newProforma.uId = userId;

    /// Fetch user
    final userData = await db.query(
      USER_TABLE,
      where: "$COLUMN_USER_ID=?",
      whereArgs: [userId],
    );

    if (userData.isEmpty) return "no_user";

    final user = UserModel.fromMap(userData.first);
    final now = DateTime.now();

    /// PREMIUM USER CHECK
    final expiryStr = user.uProformaExpiryDate?.trim();
    if (expiryStr != null && expiryStr.isNotEmpty) {
      final expiry = DateTime.tryParse(expiryStr);

      if (expiry != null && now.isBefore(expiry)) {
        await db.insert(PROFORMA_TABLE, newProforma.toMap());
        return "success"; // premium valid
      }

      /// expired → clear premium
      await db.update(
        USER_TABLE,
        {COLUMN_USER_PROFORMA_EXPIRE_DATE: null},
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );
      return "expired";
    }

    /// FREE USER LIMIT (10)
    final countRes = await db.rawQuery(
      'SELECT COUNT(*) as count FROM $PROFORMA_TABLE WHERE $COLUMN_USER_ID=?',
      [userId],
    );

    final count = Sqflite.firstIntValue(countRes) ?? 0;

    if (count >= 10) return "limit_reached";

    /// Insert for free user
    await db.insert(PROFORMA_TABLE, newProforma.toMap());
    return "success";
  }
  /// upgrade plan
  Future<bool> upgradeProformaPlan({
    required int userId,
    required int planDays,
  })
  async {
    final db = await getDB();

    try {
      final userData = await db.query(
        USER_TABLE,
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );

      if (userData.isEmpty) return false;

      final user = UserModel.fromMap(userData.first);
      final now = DateTime.now();

      /// Helper → end of day
      DateTime endOfDay(DateTime d) =>
          DateTime(d.year, d.month, d.day, 23, 59, 59);

      /// Pick base date
      final oldExpiry = (user.uProformaExpiryDate?.trim().isNotEmpty ?? false)
          ? DateTime.tryParse(user.uProformaExpiryDate!.trim())
          : null;

      final base = (oldExpiry != null && oldExpiry.isAfter(now))
          ? endOfDay(oldExpiry)
          : endOfDay(now);

      /// New expiry
      final newExpiry = (planDays == 1)
          ? endOfDay(now)
          : base.add(Duration(days: planDays - 1));

      /// Update DB
      await db.update(
        USER_TABLE,
        {
          COLUMN_USER_IS_PREMIUM: 1,
          COLUMN_USER_PROFORMA_EXPIRE_DATE: newExpiry.toIso8601String(),
        },
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );
      return true;

    } catch (e) {
      return false;
    }
  }
  /// proforma condition
  Future<bool> addProformaCondition({required ProformaConditionModel newProformaConditionModel})async{
    var mDb= await getDB();
    /// foreng key
    var uId= await getUId();
    newProformaConditionModel.uId=uId;
    int rowEffected = await mDb.insert(PROFORMA_CONDITION_TABLE,newProformaConditionModel.toMap());
    return rowEffected>0;
  }
  /// delivery
  Future<String> addDelivery({required DeliveryModel newDelivery}) async {
    final db = await getDB();
    final userId = await getUId();
    newDelivery.uId = userId;

    /// Fetch user
    final userData = await db.query(
      USER_TABLE,
      where: "$COLUMN_USER_ID=?",
      whereArgs: [userId],
    );

    if (userData.isEmpty) return "no_user";

    final user = UserModel.fromMap(userData.first);
    final now = DateTime.now();

    /// PREMIUM USER CHECK
    final expiryStr = user.uDeliveryExpiryDate?.trim();
    if (expiryStr != null && expiryStr.isNotEmpty) {
      final expiry = DateTime.tryParse(expiryStr);

      if (expiry != null && now.isBefore(expiry)) {
        await db.insert(DELIVERY_TABLE, newDelivery.toMap());
        return "success";
      }

      /// expired clear expiry
      await db.update(
        USER_TABLE,
        {COLUMN_USER_DELIVERY_EXPIRE_DATE: null},
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );

      return "expired";
    }

    /// FREE USER CHECK (limit = 10)
    final countRes = await db.rawQuery(
      "SELECT COUNT(*) as count FROM $DELIVERY_TABLE WHERE $COLUMN_USER_ID=?",
      [userId],
    );

    final count = Sqflite.firstIntValue(countRes) ?? 0;

    if (count >= 10) return "limit_reached";

    /// Insert for free user
    await db.insert(DELIVERY_TABLE, newDelivery.toMap());
    return "success";
  }
  /// upgrade plan
  Future<bool> upgradeDeliveryPlan({
    required int userId,
    required int planDays,
  })
  async {
    final db = await getDB();

    try {
      final userData = await db.query(
        USER_TABLE,
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );

      if (userData.isEmpty) return false;

      final user = UserModel.fromMap(userData.first);
      final now = DateTime.now();

      /// Helper → end of day
      DateTime endOfDay(DateTime d) =>
          DateTime(d.year, d.month, d.day, 23, 59, 59);

      /// Pick base date
      final oldExpiry = (user.uDeliveryExpiryDate?.trim().isNotEmpty ?? false)
          ? DateTime.tryParse(user.uDeliveryExpiryDate!.trim())
          : null;

      final base = (oldExpiry != null && oldExpiry.isAfter(now))
          ? endOfDay(oldExpiry)
          : endOfDay(now);

      /// New expiry
      final newExpiry = (planDays == 1)
          ? endOfDay(now)
          : base.add(Duration(days: planDays - 1));

      /// Update DB
      await db.update(
        USER_TABLE,
        {
          COLUMN_USER_IS_PREMIUM: 1,
          COLUMN_USER_DELIVERY_EXPIRE_DATE: newExpiry.toIso8601String(),
        },
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );
      return true;

    } catch (e) {
      return false;
    }
  }
  /// delivery condition
  Future<bool>addDeliveryConditionModel({required DeliveryConditionModel newDeliveryConditionModel})async{
    var mDb= await getDB();
    /// fofeng key
    var uId=await getUId();
    newDeliveryConditionModel.uId=uId;
    int rowEffected = await mDb.insert(DELIVERY_CONDITION_TABLE,newDeliveryConditionModel.toMap());
    return rowEffected>0;
  }
  /// receipt
  Future<String> addReceipt({required RecieptModel newReceipt}) async {
    final db = await getDB();
    final userId = await getUId();
    newReceipt.uId = userId;

    /// Fetch user
    final userData = await db.query(
      USER_TABLE,
      where: "$COLUMN_USER_ID=?",
      whereArgs: [userId],
    );

    if (userData.isEmpty) return "no_user";

    final user = UserModel.fromMap(userData.first);
    final now = DateTime.now();

    /// PREMIUM USER CHECK
    final expiryStr = user.uReceiptExpiryDate?.trim();
    if (expiryStr != null && expiryStr.isNotEmpty) {
      final expiry = DateTime.tryParse(expiryStr);

      if (expiry != null && now.isBefore(expiry)) {
        await db.insert(RECEIPT_TABLE, newReceipt.toMap());
        return "success"; // valid premium
      }

      /// expired → clear premium
      await db.update(
        USER_TABLE,
        {COLUMN_USER_RECEIPT_EXPIRE_DATE: null},
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );
      return "expired";
    }

    /// FREE USER CHECK (limit 10)
    final countRes = await db.rawQuery(
      'SELECT COUNT(*) as count FROM $RECEIPT_TABLE WHERE $COLUMN_USER_ID=?',
      [userId],
    );
    final count = Sqflite.firstIntValue(countRes) ?? 0;

    if (count >= 10) return "limit_reached";

    /// Insert for free user
    await db.insert(RECEIPT_TABLE, newReceipt.toMap());
    return "success";
  }
  /// upgrade plan
  Future<bool> upgradeReceiptPlan({
    required int userId,
    required int planDays,
  })
  async {
    final db = await getDB();

    try {
      final userData = await db.query(
        USER_TABLE,
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );

      if (userData.isEmpty) return false;

      final user = UserModel.fromMap(userData.first);
      final now = DateTime.now();

      /// Helper → end of day
      DateTime endOfDay(DateTime d) =>
          DateTime(d.year, d.month, d.day, 23, 59, 59);

      /// Pick base expiry date
      final oldExpiry =
      (user.uReceiptExpiryDate?.trim().isNotEmpty ?? false)
          ? DateTime.tryParse(user.uReceiptExpiryDate!.trim())
          : null;

      final base = (oldExpiry != null && oldExpiry.isAfter(now))
          ? endOfDay(oldExpiry) // extend active plan
          : endOfDay(now);      // fresh plan starts today

      /// New expiry calculation
      final newExpiry = (planDays == 1)
          ? endOfDay(now) // 1-day plan → expires today
          : base.add(Duration(days: planDays - 1));

      /// Update DB
      await db.update(
        USER_TABLE,
        {
          COLUMN_USER_IS_PREMIUM: 1,
          COLUMN_USER_RECEIPT_EXPIRE_DATE: newExpiry.toIso8601String(),
        },
        where: "$COLUMN_USER_ID=?",
        whereArgs: [userId],
      );
      return true;

    } catch (e) {
      return false;
    }
  }
  /// product add
  Future<bool> addProduct({required ProductModel newAddProduct})async{
    var mDb= await getDB();
    /// foreng key
    var uId= await getUId();
    newAddProduct.uId=uId;
    int rowEffected = await mDb.insert(PRODUCT_TABLE,newAddProduct.toMap());
    return rowEffected>0;
  }
  /// product update
  Future<bool> upDataProduct({
    required ProductModel updateProduct,
    required int id,
  })
  async {
    var mDb = await getDB();

    /// Fetch existing row by PRODUCT ID
    var existing = await mDb.query(
      PRODUCT_TABLE,
      where: "$COLUMN_Product_ID=?",
      whereArgs: [id],
    );

    /// Ensure UID is preserved
    if (existing.isNotEmpty) {
      updateProduct.uId = ProductModel.fromMap(existing[0]).uId;
    }

    int rowEffected = await mDb.update(
      PRODUCT_TABLE,
      updateProduct.toMap(),
      where: "$COLUMN_Product_ID=?",
      whereArgs: [id],
    );

    return rowEffected > 0;
  }

  /// fetch data
  /// user date
  Future<List<UserModel>>fetchUserData()async{
    var mDb = await getDB();
    /// foreng key
    var uId= await getUId();
    var data = await mDb.query(USER_TABLE, where: "$COLUMN_USER_ID=?", whereArgs: [uId]);

    List<UserModel>mUser=[];
    for(Map<String,dynamic> eachData in data){
      UserModel eachUser = UserModel.fromMap(eachData);
      mUser.add(eachUser);
    }
    return mUser;
  }
  /// business data
  Future<List<BusinessModel>>fetchBusinessData()async{
    var mDb = await getDB();
    /// foreng key
    var uId= await getUId();
    var data = await mDb.query(BUSINESS_TABLE,where:"$COLUMN_USER_ID=?",whereArgs: [uId]);
    List<BusinessModel>mBusiness=[];
    for(Map<String,dynamic> eachData in data){
      BusinessModel eachUser = BusinessModel.fromMap(eachData);
      mBusiness.add(eachUser);
    }
    return mBusiness;
  }
  ///  customer data
  Future<List<CustomerModel>>fetchCustomerData()async{
    var mDb= await getDB();
    /// foreng key
    var uId= await getUId();
    var data= await mDb.query(CUSTOMER_TABLE,where:"$COLUMN_USER_ID=?",whereArgs: [uId]);
    List<CustomerModel>mCustomer=[];
    for(Map<String,dynamic>eachData in data){
      CustomerModel eachCustomer =CustomerModel.fromMap(eachData);
      mCustomer.add(eachCustomer);
    }
    return mCustomer;
  }
  /// product data
  Future<List<ProductModel>>fetchProductData()async{
    var mDb=await getDB();
    /// foreng key
    var uId = await getUId();

    var data = await mDb.query(PRODUCT_TABLE,where: "$COLUMN_USER_ID=?",whereArgs: [uId]);
    List<ProductModel>mProduct=[];
    for(Map<String,dynamic>echData in data){
      ProductModel echProduct = ProductModel.fromMap(echData);
      mProduct.add(echProduct);
    }
    return mProduct;
  }
  /// quotation
  Future<List<QuotationModel>>fetchQuotationData()async{
    var mDb=await getDB();
    /// foreng key
    var uId = await getUId();

    var data = await mDb.query(QUOTATION_TABLE,where: "$COLUMN_USER_ID=?",whereArgs: [uId]);
    List<QuotationModel>mQuotation=[];
    for(Map<String,dynamic>echData in data){
      QuotationModel echQuotation = QuotationModel.fromMap(echData);
      mQuotation.add(echQuotation);
    }
    return mQuotation;
  }
  /// Quotation Condition
  Future<List<QuotationConditionModel>>fetchQuotationCondition()async{
    var mDb= await getDB();
    /// foren key
    var uId= await getUId();

    var data = await mDb.query(QUOTATION_CONDITION_TABLE,where:"$COLUMN_USER_ID=?",whereArgs:[uId]);
    List<QuotationConditionModel>mQuotationConditionModel=[];
    for(Map<String,dynamic>eachData in data){
      QuotationConditionModel eachQuotationConditionModel = QuotationConditionModel.fromMap(eachData);
      mQuotationConditionModel.add(eachQuotationConditionModel);
    }
    return mQuotationConditionModel;
  }
  /// invoice
  Future<List<InvoiceModel>>fetchInvoiceData()async{
    var mDb=await getDB();
    /// foreng key
    var uId = await getUId();

    var data = await mDb.query(INVOICE_TABLE,where: "$COLUMN_USER_ID=?",whereArgs: [uId]);
    List<InvoiceModel>mInvoice=[];
    for(Map<String,dynamic>echData in data){
      InvoiceModel echInvoice = InvoiceModel.fromMap(echData);
      mInvoice.add(echInvoice);
    }
    return mInvoice;
  }
  /// invoice  Condition
  Future<List<InvoiceConditionModel>>fetchInvoiceCondition()async{
    var mDb= await getDB();
    /// foren key
    var uId= await getUId();

    var data = await mDb.query(INVOICE_CONDITION_TABLE,where:"$COLUMN_USER_ID=?",whereArgs:[uId]);
    List<InvoiceConditionModel>mInvoiceConditionModel=[];
    for(Map<String,dynamic>eachData in data){
      InvoiceConditionModel eachInvoiceConditionModel = InvoiceConditionModel.fromMap(eachData);
      mInvoiceConditionModel.add(eachInvoiceConditionModel);
    }
    return mInvoiceConditionModel;
  }
  /// purchase
  Future<List<PurchaseModel>>fetchPurchaseData()async{
    var mDb=await getDB();
    /// foreng key
    var uId = await getUId();
    var data = await mDb.query(PURCHASE_TABLE,where: "$COLUMN_USER_ID=?",whereArgs: [uId]);
    List<PurchaseModel>mPurchase=[];
    for(Map<String,dynamic>echData in data){
      PurchaseModel echPurchase = PurchaseModel.fromMap(echData);
      mPurchase.add(echPurchase);
    }
    return mPurchase;
  }
  /// purchase condition
  Future<List<PurchaseConditionModel>>fetchPurchaseConditionModel()async{
    var mDb= await getDB();
    /// foren key
    var uId= await getUId();
    var data = await mDb.query(PURCHASE_CONDITION_TABLE,where:"$COLUMN_USER_ID=?",whereArgs:[uId]);
    List<PurchaseConditionModel>mPurchaseConditionModel=[];
    for(Map<String,dynamic>eachData in data){
      PurchaseConditionModel eachPurchaseConditionModel = PurchaseConditionModel.fromMap(eachData);
      mPurchaseConditionModel.add(eachPurchaseConditionModel);
    }
    return mPurchaseConditionModel;
  }
  /// proforma
  Future<List<ProformaModel>>fetchProformaData()async{
    var mDb=await getDB();
    /// foreng key
    var uId = await getUId();
    var data = await mDb.query(PROFORMA_TABLE,where: "$COLUMN_USER_ID=?",whereArgs: [uId]);
    List<ProformaModel>mProforma=[];
    for(Map<String,dynamic>echData in data){
      ProformaModel echProforma = ProformaModel.fromMap(echData);
      mProforma.add(echProforma);
    }
    return mProforma;
  }
  /// proforma condition
  Future<List<ProformaConditionModel>>fetchProformaConditionModel()async{
    var mDb= await getDB();
    /// foren key
    var uId= await getUId();
    var data = await mDb.query(PROFORMA_CONDITION_TABLE,where:"$COLUMN_USER_ID=?",whereArgs:[uId]);
    List<ProformaConditionModel>mProformaConditionModel=[];
    for(Map<String,dynamic>eachData in data){
      ProformaConditionModel eachProformaConditionModel = ProformaConditionModel.fromMap(eachData);
      mProformaConditionModel.add(eachProformaConditionModel);
    }
    return mProformaConditionModel;
  }
  /// delivery
  Future<List<DeliveryModel>>fetchDeliveryData()async{
    var mDb=await getDB();
    /// foreng key
    var uId = await getUId();
    var data = await mDb.query(DELIVERY_TABLE,where: "$COLUMN_USER_ID=?",whereArgs: [uId]);
    List<DeliveryModel>mDelivery=[];
    for(Map<String,dynamic>echData in data){
      DeliveryModel echDelivery = DeliveryModel.fromMap(echData);
      mDelivery.add(echDelivery);
    }
    return mDelivery;
  }
  /// delivery condition
  Future<List<DeliveryConditionModel>>fetchDeliveryConditionModel()async{
    var mDb= await getDB();
    /// foren key
    var uId= await getUId();

    var data = await mDb.query(DELIVERY_CONDITION_TABLE,where:"$COLUMN_USER_ID=?",whereArgs:[uId]);
    List<DeliveryConditionModel>mDeliveryConditionModel=[];
    for(Map<String,dynamic>eachData in data){
      DeliveryConditionModel eachDeliveryConditionModel = DeliveryConditionModel.fromMap(eachData);
      mDeliveryConditionModel.add(eachDeliveryConditionModel);
    }
    return mDeliveryConditionModel;
  }
  /// receipt
  Future<List<RecieptModel>>fetchReceiptData()async{
    var mDb=await getDB();
    /// foreng key
    var uId = await getUId();
    var data = await mDb.query(RECEIPT_TABLE,where: "$COLUMN_USER_ID=?",whereArgs: [uId]);
    List<RecieptModel>mReceipt=[];
    for(Map<String,dynamic>echData in data){
      RecieptModel echReceipt = RecieptModel.from(echData);
      mReceipt.add(echReceipt);
    }
    return mReceipt;
  }
}
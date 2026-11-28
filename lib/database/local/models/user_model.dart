import '../db_helper.dart';
class UserModel {
  int? uId;
  String uName;
  String uEmail;
  String uPhoneNum;
  String uPass;
  bool uIsPremium;

  /// 🕒 Expiry Dates for Each Plan
  String? uQuotationExpiryDate;
  String? uInvoiceExpiryDate;
  String? uPurchaseExpiryDate;
  String? uProformaExpiryDate;
  String? uDeliveryExpiryDate;
  String? uReceiptExpiryDate;

  UserModel({
    this.uId,
    required this.uName,
    required this.uEmail,
    required this.uPhoneNum,
    required this.uPass,
    required this.uIsPremium,
    this.uQuotationExpiryDate,
    this.uInvoiceExpiryDate,
    this.uPurchaseExpiryDate,
    this.uProformaExpiryDate,
    this.uDeliveryExpiryDate,
    this.uReceiptExpiryDate,
  });

  /// 🧭 Convert from Map (Database → Model)
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uId: map[DbHelper.COLUMN_USER_ID],
      uName: map[DbHelper.COLUMN_USER_NAME],
      uEmail: map[DbHelper.COLUMN_USER_EMAIL],
      uPhoneNum: map[DbHelper.COLUMN_USER_MOBILE],
      uPass: map[DbHelper.COLUMN_USER_PASS],
      uIsPremium: map[DbHelper.COLUMN_USER_IS_PREMIUM] == 1,
      uQuotationExpiryDate: map[DbHelper.COLUMN_USER_QUOTATION_EXPIRE_DATE],
      uInvoiceExpiryDate: map[DbHelper.COLUMN_USER_INVOICE_EXPIRE_DATE],
      uPurchaseExpiryDate: map[DbHelper.COLUMN_USER_PURCHASE_EXPIRE_DATE],
      uProformaExpiryDate: map[DbHelper.COLUMN_USER_PROFORMA_EXPIRE_DATE],
      uDeliveryExpiryDate: map[DbHelper.COLUMN_USER_DELIVERY_EXPIRE_DATE],
      uReceiptExpiryDate: map[DbHelper.COLUMN_USER_RECEIPT_EXPIRE_DATE],
    );
  }

  /// 🧾 Convert to Map (Model → Database)
  Map<String, dynamic> toMap() {
    return {
      DbHelper.COLUMN_USER_ID:uId,
      DbHelper.COLUMN_USER_NAME:uName,
      DbHelper.COLUMN_USER_EMAIL:uEmail,
      DbHelper.COLUMN_USER_MOBILE:uPhoneNum,
      DbHelper.COLUMN_USER_PASS:uPass,
      DbHelper.COLUMN_USER_IS_PREMIUM:uIsPremium ? 1 : 0,
      DbHelper.COLUMN_USER_QUOTATION_EXPIRE_DATE:uQuotationExpiryDate,
      DbHelper.COLUMN_USER_INVOICE_EXPIRE_DATE:uInvoiceExpiryDate,
      DbHelper.COLUMN_USER_PURCHASE_EXPIRE_DATE:uPurchaseExpiryDate,
      DbHelper.COLUMN_USER_PROFORMA_EXPIRE_DATE:uProformaExpiryDate,
      DbHelper.COLUMN_USER_DELIVERY_EXPIRE_DATE:uDeliveryExpiryDate,
      DbHelper.COLUMN_USER_RECEIPT_EXPIRE_DATE:uReceiptExpiryDate,
    };
  }
}




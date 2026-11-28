import '../db_helper.dart';

class BusinessModel{
  int? businessId;
  int? uId;
  String bBusinessName;
  String bName;
  String bEmail;
  String bPhone;
  String bAddress1;
  String bAddress2;
  String bState;
  String bOther_info;
  String bGst_num;
  String bCat;
  String bBank;
  String? bLogo;
  String? bSignature;
  /// constructor
  BusinessModel({this.businessId,this.uId,required this.bBusinessName,required this.bName,required this.bEmail,required this.bPhone,required this.bAddress1,required this.bAddress2,required this.bState,required this.bOther_info,required this.bGst_num,required this.bCat,required this.bBank,required this.bLogo,required this.bSignature});
  /// from  model
  factory BusinessModel.fromMap(Map<String,dynamic>map){
    return BusinessModel(businessId:map[DbHelper.COULUMN_BUSINESS_ID],uId:map[DbHelper.COLUMN_USER_ID],bBusinessName: map[DbHelper.COULUMN_BUSINESS_COMPANY_NAME], bName: map[DbHelper.COULUMN_BUSINESS_NAME], bEmail: map[DbHelper.COULUMN_BUSINESS_EMAIL], bPhone:map[DbHelper.COULUMN_BUSINESS_PHONE], bAddress1:map[DbHelper.COULUMN_BUSINESS_ADDRESS1], bAddress2:map[DbHelper.COULUMN_BUSINESS_ADDRESS2],bState:map[DbHelper.COULUMN_BUSINESS_STATE], bOther_info: map[DbHelper.COULUMN_BUSINESS_OTHER_INFO], bGst_num: map[DbHelper.COULUMN_BUSINESS_GST_NUM], bCat:map[DbHelper.COULUMN_BUSINESS_CATEGORY], bBank:map[DbHelper.COULUMN_BUSINESS_BANK_INFO],bLogo:map[DbHelper.COULUMN_BUSINESS_LOGO],bSignature:map[DbHelper.COULUMN_BUSINESS_SIGNATURE]);
  }
  /// to map
  Map<String,dynamic>toMap(){
    return{
      DbHelper.COLUMN_USER_ID:uId,
      DbHelper.COULUMN_BUSINESS_COMPANY_NAME:bBusinessName,
      DbHelper.COULUMN_BUSINESS_NAME:bName,
      DbHelper.COULUMN_BUSINESS_EMAIL:bEmail,
      DbHelper.COULUMN_BUSINESS_PHONE:bPhone,
      DbHelper.COULUMN_BUSINESS_ADDRESS1:bAddress1,
      DbHelper.COULUMN_BUSINESS_ADDRESS2:bAddress2,
      DbHelper.COULUMN_BUSINESS_STATE:bState,
      DbHelper.COULUMN_BUSINESS_OTHER_INFO:bOther_info,
      DbHelper.COULUMN_BUSINESS_GST_NUM:bGst_num,
      DbHelper.COULUMN_BUSINESS_CATEGORY:bCat,
      DbHelper.COULUMN_BUSINESS_BANK_INFO:bBank,
      DbHelper.COULUMN_BUSINESS_LOGO:bLogo==null ?"":bLogo!,
      DbHelper.COULUMN_BUSINESS_SIGNATURE:bSignature==null ?"":bSignature!,

    };
  }
}
import '../db_helper.dart';

class RecieptModel{
  int? recieptId;
  int? uId;
  String rCompany;
  String rName;
  String rPhone;
  String rDesc;
  String rTitle;
  String rDate;
  String rPayFor;
  String rMode;
  String rRefNo;
  String rTotal;
  /// constructor
  RecieptModel({this.recieptId,this.uId,required this.rCompany,required this.rName,required this.rPhone,required this.rDesc,
    required this.rTitle,required this.rDate,required this.rPayFor,required this.rMode,required this.rRefNo,required this.rTotal,});
  /// map to model
  factory RecieptModel.from(Map<String,dynamic>map){
    return RecieptModel(recieptId:map[DbHelper.COULUMN_RECEIPT_ID],uId:map[DbHelper.COLUMN_USER_ID],rCompany:map[DbHelper.COULUMN_RECEIPT_COMPANY], rName:map[DbHelper.COULUMN_RECEIPT_NAME], rPhone:map[DbHelper.COULUMN_RECEIPT_PHONE], rDesc:map[DbHelper.COULUMN_RECEIPT_DESC], rTitle:map[DbHelper.COULUMN_RECEIPT_TITLE], rDate:map[DbHelper.COULUMN_RECEIPT_CREATE_AT], rPayFor:map[DbHelper.COULUMN_RECEIPT_PAYMENT_FOR], rMode:map[DbHelper.COULUMN_RECEIPT_MODE], rRefNo:map[DbHelper.COULUMN_RECEIPT_REFERENCE_NUMBER], rTotal:map[DbHelper.COULUMN_RECEIPT_TOTAL_AMOUNT]);
  }
  /// model to map
  Map<String,dynamic> toMap(){
    return{
      DbHelper.COLUMN_USER_ID:uId,
      DbHelper.COULUMN_RECEIPT_COMPANY:rCompany,
      DbHelper.COULUMN_RECEIPT_NAME:rName,
      DbHelper.COULUMN_RECEIPT_PHONE:rPhone,
      DbHelper.COULUMN_RECEIPT_DESC:rDesc,
      DbHelper.COULUMN_RECEIPT_TITLE:rTitle,
      DbHelper.COULUMN_RECEIPT_CREATE_AT:rDate,
      DbHelper.COULUMN_RECEIPT_PAYMENT_FOR:rPayFor,
      DbHelper.COULUMN_RECEIPT_MODE:rMode,
      DbHelper.COULUMN_RECEIPT_REFERENCE_NUMBER:rRefNo,
      DbHelper.COULUMN_RECEIPT_TOTAL_AMOUNT:rTotal,

    };
  }
}

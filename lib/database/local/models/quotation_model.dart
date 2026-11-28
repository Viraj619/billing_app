import 'dart:convert';
import '../db_helper.dart';
import 'delivery_model.dart';

class QuotationModel {
  int? quotationId;
  int? uId;
  String qName;
  String qCompany;
  String qAdd1;
  String qAdd2;
  String qEmail;
  String qMobile;
  String qDesc;
  String qGstNum;
  String qOtherGst;
  String qOthersAmt;
  String qCreate_at;
  String qSubtotal;
  String qGst;
  String qTotal;
  List<ItemModel> qQuotationList;
  List<ConditionModel> qQuotationConditionList;
  /// constructor
  QuotationModel({
    this.quotationId,
    this.uId,
    required this.qName,
    required this.qCompany,
    required this.qAdd1,
    required this.qAdd2,
    required this.qEmail,
    required this.qMobile,
    required this.qDesc,
    required this.qGstNum,
    required this.qOtherGst,
    required this.qOthersAmt,
    required this.qCreate_at,
    required this.qSubtotal,
    required this.qGst,
    required this.qTotal,
    required this.qQuotationList,
    required this.qQuotationConditionList,
  });

  factory QuotationModel.fromMap(Map<String, dynamic> map) {
    return QuotationModel(
      quotationId: map[DbHelper.COULUMN_QUOTATION_ID],
      uId: map[DbHelper.COLUMN_USER_ID],
      qName: map[DbHelper.COULUMN_QUOTATION_NAME],
      qCompany: map[DbHelper.COULUMN_QUOTATION_COMPANY],
      qAdd1: map[DbHelper.COULUMN_QUOTATION_ADDRESS1],
      qAdd2: map[DbHelper.COULUMN_QUOTATION_ADDRESS2],
      qEmail: map[DbHelper.COULUMN_QUOTATION_EMAIL],
      qMobile: map[DbHelper.COULUMN_QUOTATION_MOBILE],
      qDesc: map[DbHelper.COULUMN_QUOTATION_OTHER_INFO],
      qGstNum: map[DbHelper.COULUMN_QUOTATION_GST_NUM],
      qOtherGst: map[DbHelper.COULUMN_QUOTATION_OTHER_GST],
      qOthersAmt: map[DbHelper.COULUMN_QUOTATION_OTHER_AMOUNT],
      qCreate_at: map[DbHelper.COULUMN_QUOTATION_CREATE_AT],
      qSubtotal: map[DbHelper.COULUMN_QUOTATION_SUBTOTAL],
      qGst: map[DbHelper.COULUMN_QUOTATION_GST],
      qTotal: map[DbHelper.COULUMN_QUOTATION_TOTAL],
      qQuotationList: (json.decode(map[DbHelper.COULUMN_QUOTATION_ITEMS]) as List).map((item) => ItemModel.fromMap(item)).toList(),
      qQuotationConditionList: (json.decode(map[DbHelper.COULUMN_QUOTATION_CONDITION]) as List).map((item)=>ConditionModel.fromMap(item)).toList(),

    );
  }

  Map<String, dynamic> toMap() {
    return {
      DbHelper.COLUMN_USER_ID: uId,
      DbHelper.COULUMN_QUOTATION_NAME: qName,
      DbHelper.COULUMN_QUOTATION_COMPANY: qCompany,
      DbHelper.COULUMN_QUOTATION_ADDRESS1: qAdd1,
      DbHelper.COULUMN_QUOTATION_ADDRESS2: qAdd2,
      DbHelper.COULUMN_QUOTATION_EMAIL: qEmail,
      DbHelper.COULUMN_QUOTATION_MOBILE: qMobile,
      DbHelper.COULUMN_QUOTATION_OTHER_INFO: qDesc,
      DbHelper.COULUMN_QUOTATION_GST_NUM: qGstNum,
      DbHelper.COULUMN_QUOTATION_OTHER_GST: qOtherGst,
      DbHelper.COULUMN_QUOTATION_OTHER_AMOUNT: qOthersAmt,
      DbHelper.COULUMN_QUOTATION_CREATE_AT: qCreate_at,
      DbHelper.COULUMN_QUOTATION_SUBTOTAL: qSubtotal,
      DbHelper.COULUMN_QUOTATION_GST: qGst,
      DbHelper.COULUMN_QUOTATION_TOTAL: qTotal,
      DbHelper.COULUMN_QUOTATION_ITEMS: json.encode(qQuotationList.map((item) => item.toMap()).toList()),
      DbHelper.COULUMN_QUOTATION_CONDITION: json.encode(qQuotationConditionList.map((item) => item.toMap()).toList()),
    };
  }
}
/// item model for all
class ItemModel {
  int?itemId;
  int? uId;
  String name,desc;
  int qty;
  int tax;
  double price;
  double gstTotal;
  double amount;
  ItemModel({
    this.itemId,
    this.uId,
    required this.name,
    required this.desc,
    required this.qty,
    required this.tax,
    required this.price,
    required this.gstTotal,
    required this.amount,

  });

  factory ItemModel.fromMap(Map<String, dynamic> map) {
    return ItemModel(
      itemId: map['itemId'],
      uId: map['uId'],
      desc:map['desc']??"",
      name: map['name'],
      qty: map['qty'],
      tax: map['tax'],
      price: map['price'],
      gstTotal: map['gstTotal'],
      amount: map['amount'],
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'uId': uId,
      'name': name,
      'qty': qty,
      'tax': tax,
      'desc':desc,
      'price': price,
      'gstTotal': gstTotal,
      'amount': amount,
    };
  }
}
/// quotation condition model
class QuotationConditionModel{
  int? quotationConditionId;
  int? uId;
  String quotationConditionTitle;
  QuotationConditionModel({this.quotationConditionId,this.uId,required this.quotationConditionTitle});

  /// from map
  factory QuotationConditionModel.fromMap(Map<String,dynamic>map){
    return QuotationConditionModel(quotationConditionId:map[DbHelper.COLUMN_QUOTATION_CONDITION_ID],uId:map[DbHelper.COLUMN_USER_ID],quotationConditionTitle:map[DbHelper.COLUMN_QUOTATION_CONDITION_TITLE]);
  }

  /// to map
  Map<String,dynamic> toMap(){
    return {
      DbHelper.COLUMN_USER_ID:uId,
      DbHelper.COLUMN_QUOTATION_CONDITION_TITLE:quotationConditionTitle,
    };
  }
}



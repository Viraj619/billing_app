import 'dart:convert';

import 'package:billing/database/local/models/quotation_model.dart';

import '../db_helper.dart';
import 'delivery_model.dart';

class InvoiceModel {
  int? invoiceId;
  int? uId;
  String iName;
  String iCompany;
  String iAdd1;
  String iAdd2;
  String iShippingAdd;
  String iEmail;
  String iMobile;
  String iDesc;
  String iGstNum;
  String iOtherGst;
  String iOthersAmt;
  String iCreate_at;
  String iSubtotal;
  String iGst;
  String iTotal;
  List<ItemModel> iItemList;
  List<ConditionModel> iInvoiceConditionList;

  InvoiceModel({
    this.invoiceId,
    this.uId,
    required this.iName,
    required this.iCompany,
    required this.iAdd1,
    required this.iAdd2,
    required this.iShippingAdd,
    required this.iEmail,
    required this.iMobile,
    required this.iDesc,
    required this.iGstNum,
    required this.iOtherGst,
    required this.iOthersAmt,
    required this.iCreate_at,
    required this.iSubtotal,
    required this.iGst,
    required this.iTotal,
    required this.iItemList,
    required this.iInvoiceConditionList,
  });

  factory InvoiceModel.fromMap(Map<String, dynamic> map) {
    return InvoiceModel(
      invoiceId: map[DbHelper.COULUMN_INVOICE_ID],
      uId: map[DbHelper.COLUMN_USER_ID],
      iName: map[DbHelper.COULUMN_INVOICE_NAME],
      iCompany: map[DbHelper.COULUMN_INVOICE_COMPANY],
      iAdd1: map[DbHelper.COULUMN_INVOICE_ADDRESS1],
      iAdd2: map[DbHelper.COULUMN_INVOICE_ADDRESS2],
      iShippingAdd: map[DbHelper.COULUMN_INVOICE_SHIPPING_ADDRESS],
      iEmail: map[DbHelper.COULUMN_INVOICE_EMAIL],
      iMobile: map[DbHelper.COULUMN_INVOICE_MOBILE],
      iDesc: map[DbHelper.COULUMN_INVOICE_OTHER_INFO],
      iGstNum: map[DbHelper.COULUMN_INVOICE_GST_NUM],
      iOtherGst: map[DbHelper.COULUMN_INVOICE_OTHER_GST],
      iOthersAmt: map[DbHelper.COULUMN_INVOICE_OTHER_AMOUNT],
      iCreate_at: map[DbHelper.COULUMN_INVOICE_CREATE_AT],
      iSubtotal: map[DbHelper.COULUMN_INVOICE_SUBTOTAL],
      iGst: map[DbHelper.COULUMN_INVOICE_GST],
      iTotal: map[DbHelper.COULUMN_INVOICE_TOTAL],
      iItemList: (json.decode(map[DbHelper.COULUMN_INVOICE_ITEMS]) as List).map((item) => ItemModel.fromMap(item)).toList(),
      iInvoiceConditionList: (json.decode(map[DbHelper.COULUMN_INVOICE_CONDITION]) as List).map((item) => ConditionModel.fromMap(item)).toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      DbHelper.COLUMN_USER_ID: uId,
      DbHelper.COULUMN_INVOICE_NAME: iName,
      DbHelper.COULUMN_INVOICE_COMPANY: iCompany,
      DbHelper.COULUMN_INVOICE_ADDRESS1: iAdd1,
      DbHelper.COULUMN_INVOICE_ADDRESS2: iAdd2,
      DbHelper.COULUMN_INVOICE_SHIPPING_ADDRESS:iShippingAdd,
      DbHelper.COULUMN_INVOICE_EMAIL: iEmail,
      DbHelper.COULUMN_INVOICE_MOBILE: iMobile,
      DbHelper.COULUMN_INVOICE_OTHER_INFO: iDesc,
      DbHelper.COULUMN_INVOICE_GST_NUM: iGstNum,
      DbHelper.COULUMN_INVOICE_OTHER_GST: iOtherGst,
      DbHelper.COULUMN_INVOICE_OTHER_AMOUNT: iOthersAmt,
      DbHelper.COULUMN_INVOICE_CREATE_AT: iCreate_at,
      DbHelper.COULUMN_INVOICE_SUBTOTAL: iSubtotal,
      DbHelper.COULUMN_INVOICE_GST: iGst,
      DbHelper.COULUMN_INVOICE_TOTAL: iTotal,
      DbHelper.COULUMN_INVOICE_ITEMS: json.encode(iItemList.map((item) => item.toMap()).toList()),
      DbHelper.COULUMN_INVOICE_CONDITION: json.encode(iInvoiceConditionList.map((item) => item.toMap()).toList()),
    };
  }
}

/// invoice condition model
class InvoiceConditionModel{
  int? invoiceConditionId;
  int? uId;
  String invoiceConditionTitle;
  /// constructor
  InvoiceConditionModel({this.invoiceConditionId,this.uId,required this.invoiceConditionTitle});
  /// from map
  factory InvoiceConditionModel.fromMap(Map<String,dynamic>map){
    return InvoiceConditionModel(invoiceConditionId:map[DbHelper.COLUMN_INVOICE_CONDITION_ID],uId:map[DbHelper.COLUMN_USER_ID],invoiceConditionTitle:map[DbHelper.COLUMN_INVOICE_CONDITION_TITLE]);
  }
  /// to map
  Map<String,dynamic> toMap(){
    return{
      DbHelper.COLUMN_USER_ID:uId,
      DbHelper.COLUMN_INVOICE_CONDITION_TITLE:invoiceConditionTitle,
    };
  }
}
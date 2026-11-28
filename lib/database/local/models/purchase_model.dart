import 'dart:convert';

import 'package:billing/database/local/models/quotation_model.dart';

import '../db_helper.dart';
import 'delivery_model.dart';

class PurchaseModel {
  int? purchaseId;
  int? uId;
  String pName;
  String pCompany;
  String pAdd1;
  String pAdd2;
  String pShipping_Add;
  String pEmail;
  String pMobile;
  String pDesc;
  String pGstNum;
  String pOtherGst;
  String pOthersAmt;
  String pCreate_at;
  String pSubtotal;
  String pGst;
  String pTotal;
  List<ItemModel> pPurchaseList;
  List<ConditionModel> pPurchaseConditionList;

  PurchaseModel({
    this.purchaseId,
    this.uId,
    required this.pName,
    required this.pCompany,
    required this.pAdd1,
    required this.pAdd2,
    required this.pShipping_Add,
    required this.pEmail,
    required this.pMobile,
    required this.pDesc,
    required this.pGstNum,
    required this.pOtherGst,
    required this.pOthersAmt,
    required this.pCreate_at,
    required this.pSubtotal,
    required this.pGst,
    required this.pTotal,
    required this.pPurchaseList,
    required this.pPurchaseConditionList
  });

  factory PurchaseModel.fromMap(Map<String, dynamic> map) {
    return PurchaseModel(
      purchaseId: map[DbHelper.COULUMN_PURCHASE_ID],
      uId: map[DbHelper.COLUMN_USER_ID],
      pName: map[DbHelper.COULUMN_PURCHASE_NAME],
      pCompany: map[DbHelper.COULUMN_PURCHASE_COMPANY],
      pAdd1: map[DbHelper.COULUMN_PURCHASE_ADDRESS1],
      pAdd2: map[DbHelper.COULUMN_PURCHASE_ADDRESS2],
      pShipping_Add: map[DbHelper.COULUMN_PURCHASE_SHIPPING_ADDRESS],
      pEmail: map[DbHelper.COULUMN_PURCHASE_EMAIL],
      pMobile: map[DbHelper.COULUMN_PURCHASE_MOBILE],
      pDesc: map[DbHelper.COULUMN_PURCHASE_OTHER_INFO],
      pGstNum: map[DbHelper.COULUMN_PURCHASE_GST_NUM],
      pOtherGst: map[DbHelper.COULUMN_PURCHASE_OTHER_GST],
      pOthersAmt: map[DbHelper.COULUMN_PURCHASE_OTHER_AMOUNT],
      pCreate_at: map[DbHelper.COULUMN_PURCHASE_CREATE_AT],
      pSubtotal: map[DbHelper.COULUMN_PURCHASE_SUBTOTAL],
      pGst: map[DbHelper.COULUMN_PURCHASE_GST],
      pTotal: map[DbHelper.COULUMN_PURCHASE_TOTAL],
      pPurchaseList: (json.decode(map[DbHelper.COULUMN_PURCHASE_ITEMS]) as List).map((item) => ItemModel.fromMap(item)).toList(),
      pPurchaseConditionList: (json.decode(map[DbHelper.COULUMN_PURCHASE_CONDITION]) as List).map((item) =>ConditionModel.fromMap(item)).toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      DbHelper.COLUMN_USER_ID: uId,
      DbHelper.COULUMN_PURCHASE_NAME: pName,
      DbHelper.COULUMN_PURCHASE_COMPANY: pCompany,
      DbHelper.COULUMN_PURCHASE_ADDRESS1: pAdd1,
      DbHelper.COULUMN_PURCHASE_ADDRESS2: pAdd2,
      DbHelper.COULUMN_PURCHASE_SHIPPING_ADDRESS:pShipping_Add,
      DbHelper.COULUMN_PURCHASE_EMAIL: pEmail,
      DbHelper.COULUMN_PURCHASE_MOBILE: pMobile,
      DbHelper.COULUMN_PURCHASE_OTHER_INFO: pDesc,
      DbHelper.COULUMN_PURCHASE_GST_NUM: pGstNum,
      DbHelper.COULUMN_PURCHASE_OTHER_GST: pOtherGst,
      DbHelper.COULUMN_PURCHASE_OTHER_AMOUNT: pOthersAmt,
      DbHelper.COULUMN_PURCHASE_CREATE_AT: pCreate_at,
      DbHelper.COULUMN_PURCHASE_SUBTOTAL: pSubtotal,
      DbHelper.COULUMN_PURCHASE_GST: pGst,
      DbHelper.COULUMN_PURCHASE_TOTAL: pTotal,
      DbHelper.COULUMN_PURCHASE_ITEMS: json.encode(pPurchaseList.map((item) => item.toMap()).toList()),
      DbHelper.COULUMN_PURCHASE_CONDITION: json.encode(pPurchaseConditionList.map((item) => item.toMap()).toList()),
    };
  }
}

/// purchase condition model
class PurchaseConditionModel{
  int? purchaseConditionModel;
  int? uId;
  String purchaseConditionTitle;

  /// constructor
  PurchaseConditionModel({this.purchaseConditionModel,this.uId,required this.purchaseConditionTitle});

  /// from map
  factory PurchaseConditionModel.fromMap(Map<String,dynamic>map){
    return PurchaseConditionModel(purchaseConditionModel:map[DbHelper.COLUMN_PURCHASE_CONDITION_ID],uId:map[DbHelper.COLUMN_USER_ID],purchaseConditionTitle:map[DbHelper.COLUMN_PURCHASE_CONDITION_TITLE]);
  }
  /// to mao
  Map<String,dynamic> toMap(){
    return {
      DbHelper.COLUMN_USER_ID:uId,
      DbHelper.COLUMN_PURCHASE_CONDITION_TITLE:purchaseConditionTitle,
    };
  }
}

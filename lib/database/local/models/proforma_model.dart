import 'dart:convert';

import 'package:billing/database/local/models/quotation_model.dart';

import '../db_helper.dart';
import 'delivery_model.dart';

class ProformaModel {
  int? proformaId;
  int? uId;
  String pName;
  String pCompany;
  String pAdd1;
  String pAdd2;
  String pShipping_add;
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
  List<ItemModel> pProformaList;
  List<ConditionModel> pProformaConditionList;

  ProformaModel({
    this.proformaId,
    this.uId,
    required this.pName,
    required this.pCompany,
    required this.pAdd1,
    required this.pAdd2,
    required this.pShipping_add,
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
    required this.pProformaList,
    required this.pProformaConditionList,
  });

  factory ProformaModel.fromMap(Map<String, dynamic> map) {
    return ProformaModel(
      proformaId: map[DbHelper.COULUMN_PROFORMA_ID],
      uId: map[DbHelper.COLUMN_USER_ID],
      pName: map[DbHelper.COULUMN_PROFORMA_NAME],
      pCompany: map[DbHelper.COULUMN_PROFORMA_COMPANY],
      pAdd1: map[DbHelper.COULUMN_PROFORMA_ADDRESS1],
      pAdd2: map[DbHelper.COULUMN_PROFORMA_ADDRESS2],
      pShipping_add: map[DbHelper.COULUMN_PROFORMA_SHIPPING_ADDRESS2],
      pEmail: map[DbHelper.COULUMN_PROFORMA_EMAIL],
      pMobile: map[DbHelper.COULUMN_PROFORMA_MOBILE],
      pDesc: map[DbHelper.COULUMN_PROFORMA_OTHER_INFO],
      pGstNum: map[DbHelper.COULUMN_PROFORMA_GST_NUM],
      pOtherGst: map[DbHelper.COULUMN_PROFORMA_OTHER_GST],
      pOthersAmt: map[DbHelper.COULUMN_PROFORMA_OTHER_AMOUNT],
      pCreate_at: map[DbHelper.COULUMN_PROFORMA_CREATE_AT],
      pSubtotal: map[DbHelper.COULUMN_PROFORMA_SUBTOTAL],
      pGst: map[DbHelper.COULUMN_PROFORMA_GST],
      pTotal: map[DbHelper.COULUMN_PROFORMA_TOTAL],
      pProformaList: (json.decode(map[DbHelper.COULUMN_PROFORMA_ITEMS]) as List).map((item) => ItemModel.fromMap(item)).toList(),
      pProformaConditionList: (json.decode(map[DbHelper.COULUMN_PROFORMA_CONDITION]) as List).map((item) => ConditionModel.fromMap(item)).toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      DbHelper.COLUMN_USER_ID: uId,
      DbHelper.COULUMN_PROFORMA_NAME: pName,
      DbHelper.COULUMN_PROFORMA_COMPANY: pCompany,
      DbHelper.COULUMN_PROFORMA_ADDRESS1: pAdd1,
      DbHelper.COULUMN_PROFORMA_ADDRESS2: pAdd2,
      DbHelper.COULUMN_PROFORMA_SHIPPING_ADDRESS2:pShipping_add,
      DbHelper.COULUMN_PROFORMA_EMAIL: pEmail,
      DbHelper.COULUMN_PROFORMA_MOBILE: pMobile,
      DbHelper.COULUMN_PROFORMA_OTHER_INFO: pDesc,
      DbHelper.COULUMN_PROFORMA_GST_NUM: pGstNum,
      DbHelper.COULUMN_PROFORMA_OTHER_GST: pOtherGst,
      DbHelper.COULUMN_PROFORMA_OTHER_AMOUNT: pOthersAmt,
      DbHelper.COULUMN_PROFORMA_CREATE_AT: pCreate_at,
      DbHelper.COULUMN_PROFORMA_SUBTOTAL: pSubtotal,
      DbHelper.COULUMN_PROFORMA_GST: pGst,
      DbHelper.COULUMN_PROFORMA_TOTAL: pTotal,
      DbHelper.COULUMN_PROFORMA_ITEMS: json.encode(pProformaList.map((item) => item.toMap()).toList()),
      DbHelper.COULUMN_PROFORMA_CONDITION: json.encode(pProformaConditionList.map((item) => item.toMap()).toList()),
    };
  }
}

class ProformaConditionModel{
  int? proformaConditionId;
  int? uId;
  String proformaConditionTitle;

  /// constructor
  ProformaConditionModel({this.proformaConditionId,this.uId,required this.proformaConditionTitle});

  /// from map
  factory ProformaConditionModel.fromMap(Map<String,dynamic>map){
    return ProformaConditionModel(proformaConditionId:map[DbHelper.COLUMN_PROFORMA_CONDITION_ID],uId:map[DbHelper.COLUMN_USER_ID],proformaConditionTitle:map[DbHelper.COLUMN_PROFORMA_CONDITION_TITLE]);
  }

  /// to map
  Map<String,dynamic> toMap(){
    return {
      DbHelper.COLUMN_USER_ID:uId,
      DbHelper.COLUMN_PROFORMA_CONDITION_TITLE:proformaConditionTitle,
    };
  }
}
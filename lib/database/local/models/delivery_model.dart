import 'dart:convert';

import 'package:billing/database/local/models/quotation_model.dart';

import '../db_helper.dart';

class DeliveryModel {
  int? deliveryId;
  int? uId;
  String dName;
  String dCompany;
  String dAdd1;
  String dAdd2;
  String dShipping_add;
  String dEmail;
  String dMobile;
  String dDesc;
  String dGstNum;
  String dOtherGst;
  String dOthersAmt;
  String dCreate_at;
  String dSubtotal;
  String dGst;
  String dTotal;
  List<ItemModel> dDeliveryList;
  List<ConditionModel> dDeliveryConditionList;

  DeliveryModel({
    this.deliveryId,
    this.uId,
    required this.dName,
    required this.dCompany,
    required this.dAdd1,
    required this.dAdd2,
    required this.dShipping_add,
    required this.dEmail,
    required this.dMobile,
    required this.dDesc,
    required this.dGstNum,
    required this.dOtherGst,
    required this.dOthersAmt,
    required this.dCreate_at,
    required this.dSubtotal,
    required this.dGst,
    required this.dTotal,
    required this.dDeliveryList,
    required this.dDeliveryConditionList,
  });

  factory DeliveryModel.fromMap(Map<String, dynamic> map) {
    return DeliveryModel(
      deliveryId: map[DbHelper.COULUMN_DELIVERY_ID],
      uId: map[DbHelper.COLUMN_USER_ID],
      dName: map[DbHelper.COULUMN_DELIVERY_NAME],
      dCompany: map[DbHelper.COULUMN_DELIVERY_COMPANY],
      dAdd1: map[DbHelper.COULUMN_DELIVERY_ADDRESS1],
      dAdd2: map[DbHelper.COULUMN_DELIVERY_ADDRESS2],
      dShipping_add: map[DbHelper.COULUMN_DELIVERY_SHIPPING_ADDRESS],
      dEmail: map[DbHelper.COULUMN_DELIVERY_EMAIL],
      dMobile: map[DbHelper.COULUMN_DELIVERY_MOBILE],
      dDesc: map[DbHelper.COULUMN_DELIVERY_OTHER_INFO],
      dGstNum: map[DbHelper.COULUMN_DELIVERY_GST_NUM],
      dOtherGst: map[DbHelper.COULUMN_DELIVERY_OTHER_GST],
      dOthersAmt: map[DbHelper.COULUMN_DELIVERY_OTHER_AMOUNT],
      dCreate_at: map[DbHelper.COULUMN_DELIVERY_CREATE_AT],
      dSubtotal: map[DbHelper.COULUMN_DELIVERY_SUBTOTAL],
      dGst: map[DbHelper.COULUMN_DELIVERY_GST],
      dTotal: map[DbHelper.COULUMN_DELIVERY_TOTAL],
      dDeliveryList: (json.decode(map[DbHelper.COULUMN_DELIVERY_ITEMS]) as List).map((item) => ItemModel.fromMap(item)).toList(),
      dDeliveryConditionList : (json.decode(map[DbHelper.COULUMN_DELIVERY_CONDITION]) as List).map((item) => ConditionModel.fromMap(item)).toList(),
    );
  }
  Map<String, dynamic> toMap() {
    return {
      DbHelper.COLUMN_USER_ID: uId,
      DbHelper.COULUMN_DELIVERY_NAME: dName,
      DbHelper.COULUMN_DELIVERY_COMPANY: dCompany,
      DbHelper.COULUMN_DELIVERY_ADDRESS1: dAdd1,
      DbHelper.COULUMN_DELIVERY_ADDRESS2: dAdd2,
      DbHelper.COULUMN_DELIVERY_SHIPPING_ADDRESS:dShipping_add,
      DbHelper.COULUMN_DELIVERY_EMAIL: dEmail,
      DbHelper.COULUMN_DELIVERY_MOBILE: dMobile,
      DbHelper.COULUMN_DELIVERY_OTHER_INFO: dDesc,
      DbHelper.COULUMN_DELIVERY_GST_NUM: dGstNum,
      DbHelper.COULUMN_DELIVERY_OTHER_GST: dOtherGst,
      DbHelper.COULUMN_DELIVERY_OTHER_AMOUNT: dOthersAmt,
      DbHelper.COULUMN_DELIVERY_CREATE_AT: dCreate_at,
      DbHelper.COULUMN_DELIVERY_SUBTOTAL: dSubtotal,
      DbHelper.COULUMN_DELIVERY_GST: dGst,
      DbHelper.COULUMN_DELIVERY_TOTAL: dTotal,
      DbHelper.COULUMN_DELIVERY_ITEMS: json.encode(dDeliveryList.map((item) => item.toMap()).toList()),
      DbHelper.COULUMN_DELIVERY_CONDITION: json.encode(dDeliveryConditionList.map((item) => item.toMap()).toList()),
    };
  }
}
/// all condition for invoice
class ConditionModel{
  int? uId;
  String condition;
  /// constructor
  ConditionModel({this.uId,required this.condition});
  /// from map
  factory ConditionModel.fromMap(Map<String,dynamic>map){
    return ConditionModel(uId: map['uId'],condition:map['condition']);
  }
  /// to map
  Map<String,dynamic> toMap(){
    return {
      'uId': uId,
      'condition':condition,
    };
  }
}

/// delivery condition
class DeliveryConditionModel{
  int? deliveryConditionId;
  int? uId;
  String deliveryConditionTitle;

  /// constructor
  DeliveryConditionModel({this.deliveryConditionId,this.uId,required this.deliveryConditionTitle});

  /// from map
  factory DeliveryConditionModel.fromMap(Map<String,dynamic>map){
    return DeliveryConditionModel(deliveryConditionId:map[DbHelper.COLUMN_DELIVERY_CONDITION_ID],uId:map[DbHelper.COLUMN_USER_ID],deliveryConditionTitle:map[DbHelper.COLUMN_DELIVERY_CONDITION_TITLE]);
  }
  /// to map
  Map<String,dynamic> toMap(){
    return {
      DbHelper.COLUMN_USER_ID:uId,
      DbHelper.COLUMN_DELIVERY_CONDITION_TITLE:deliveryConditionTitle,
    };
  }
}
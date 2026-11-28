import '../db_helper.dart';

class ProductModel{
  int? productId;
  int? uId;
  String bProductName;
  num bPrice;
  String bUnit;
  num bTax;
  String bDec;
  String bHsn;

  /// constructor
  ProductModel({this.productId,this.uId,required this.bProductName,required this.bPrice,required this.bUnit,required this.bTax,required this.bDec,required this.bHsn});
  /// map to model
  factory ProductModel.fromMap(Map<String,dynamic>map){
    return ProductModel(productId:map[DbHelper.COLUMN_Product_ID],uId:map[DbHelper.COLUMN_USER_ID],bProductName:map[DbHelper.COLUMN_Product_NAME], bPrice:map[DbHelper.COLUMN_PRICE], bUnit:map[DbHelper.COLUMN_UNIT], bTax:map[DbHelper.COLUMN_TAX], bDec:map[DbHelper.COLUMN_DESC], bHsn:map[DbHelper.COLUMN_HSN]);
  }
  /// model to map
  Map<String,dynamic>toMap(){
    return {
      DbHelper.COLUMN_USER_ID:uId,
      DbHelper.COLUMN_Product_NAME:bProductName,
      DbHelper.COLUMN_PRICE:bPrice,
      DbHelper.COLUMN_UNIT:bUnit,
      DbHelper.COLUMN_TAX:bTax,
      DbHelper.COLUMN_DESC:bDec,
      DbHelper.COLUMN_HSN:bHsn,

    };
  }
}
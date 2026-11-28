import '../db_helper.dart';

class CustomerModel{
  int? custId;
  int? uId;
  String bName;
  String bCompanyName;
  String bEmail;
  String bMobile;
  String bAddress1;
  String bAddress2;
  String bOtherInfo;
  String bGSTNUm;
  String bState;
  String bShippingAdd;
  /// constructor
  CustomerModel({this.custId,this.uId,required this.bName,required this.bCompanyName,
    required this.bEmail,required this.bMobile,required this.bAddress1,required this.bAddress2,required this.bOtherInfo,
    required this.bGSTNUm,required this.bState,required this.bShippingAdd});

  ///Map to Model
  factory CustomerModel.fromMap(Map<String,dynamic>map){
    return CustomerModel(custId:map[DbHelper.COLUMN_CUST_ID],uId:map[DbHelper.COLUMN_USER_ID],bName:map[DbHelper.COLUMN_NAME], bCompanyName:map[DbHelper.COLUMN_COMPNYNAME], bEmail:map[DbHelper.COLUMN_EMAIL], bMobile:map[DbHelper.COLUMN_MOBILE],
        bAddress1:map[DbHelper.COLUMN_ADDRESS1], bAddress2:map[DbHelper.COLUMN_ADDRESS2], bOtherInfo:map[DbHelper.COLUMN_OTHER_INFO], bGSTNUm:map[DbHelper.COLUMN_GST_NUM], bState:map[DbHelper.COLUMN_STATE], bShippingAdd:map[DbHelper.COLUMN_SHIPPING_ADD]);
  }
  /// model to map
  Map<String,dynamic>toMap(){
    return{
      DbHelper.COLUMN_USER_ID:uId,
      DbHelper.COLUMN_NAME:bName,
      DbHelper.COLUMN_COMPNYNAME:bCompanyName,
      DbHelper.COLUMN_EMAIL:bEmail,
      DbHelper.COLUMN_MOBILE:bMobile,
      DbHelper.COLUMN_ADDRESS1:bAddress1,
      DbHelper.COLUMN_ADDRESS2:bAddress2,
      DbHelper.COLUMN_OTHER_INFO:bOtherInfo,
      DbHelper.COLUMN_GST_NUM:bGSTNUm,
      DbHelper.COLUMN_STATE:bState,
      DbHelper.COLUMN_SHIPPING_ADD:bShippingAdd,
    };
  }
}
/// customer list data
class Customer{
  String id;
  String name;
  String phone;
  String company;
  String add1;
  String add2;
  String email;
  String gstNo;
  String desc;
  String shippAdd;

  /// constructor
  Customer({required this.id,required this.name,required this.phone,required this.email,required this.company,required this.add1,required this.add2,required this.gstNo,required this.desc,required this.shippAdd});
}
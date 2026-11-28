import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
class AppConstance{
  /// for text charactor
  static  bool isHidden= true;
  static String pattern=r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  static String gstRegExp = r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$';
  static  String phoneRegExp =r'^(?:\+91[-\s]?|0)?[6-9]\d{9}$';
  static DateFormat mFormat=DateFormat.yMEd();
  /// list of state
  static Set<String>state={
    'Andhra Pradesh',
    'Arunachal Pradesh',
    'Andaman and Nicobar Islands',
    "Assam",
    'Bihar',
    'Chhattisgarh',
    'Chandigarh',
    'Dadra and Nagar Haveli and Daman and Diu',
    'Delhi (NCT)',
    'Goa',
    'Gujarat',
    'Haryana',
    'Himachal Pradesh',
    'Jharkhand',
    'Jammu and Kashmir',
    'Karnataka',
    'Kerala',
    'Ladakh',
    'Lakshadweep',
    'Madhya Pradesh',
    'Maharashtra',
    'Manipur',
    'Meghalaya',
    'Mizoram',
    'Nagaland',
    'Odisha',
    'Punjab',
    'Puducherry',
    'Rajasthan',
    'Sikkim',
    'Tamil Nadu',
    'Telangana',
    'Tripura',
    'Uttar Pradesh',
    'Uttarakhand',
    'West Bengal',
  };
  /// types of payment
  static Set<String>paymentType={
    "Cash",
    "Cheque",
    "Debit Card",
    "Credit Card",
    "Bank",
    "PayPal",
    "Ach",
    "Digital Wallet",
    "Upi",
    "Gift Card",
    "Wire Transfer",
    "Mobile Money",
  };
  /// condition list
  static  List<String>type=["Quotation","Invoice","Purchase Order","Proforma Invoice","Delivery Note"];
  static List<Map<String,dynamic>>homeList=[

    {
      'image':"assert/icons/notes.webp",
      'title':'Make Quotation',
      'subtitle':'Create a new  Quotation'
    },
    {
      'image':"assert/icons/notes.webp",
      'title':'Quotation List',
      'subtitle':'Manage all Quotations'
    },
    {
      "image":"assert/icons/notes.webp",
      "title":" Make Invoice",
      'subtitle':'Create a new Invoice'
    },
    {
      "image":"assert/icons/notes.webp",
      "title":"Invoice List",
      'subtitle':'Manage all Invoice'
    },
    {
      'image':"assert/icons/notes.webp",
      "title":"Purchase Order",
      'subtitle':'Manage all Purchase Order'

    },
    {
      'image':"assert/icons/notes.webp",
      "title":"Proforma Invoice",
      'subtitle':'Manage all Proforma Invoice'

    },
    {
      'image':"assert/icons/notes.webp",
      "title":"Delivery Note",
      'subtitle':'Manage all Delivery Notes/Challans'

    },
    {
      'image':"assert/icons/notes.webp",
      "title":"Receipt",
      'subtitle':'Manage all Receipts'

    },
    {
      "image":"assert/icons/settings.webp",
      "title":"Setting",
      'subtitle':'Manage app Settings'
    },
    {
      "image":"assert/icons/support.webp",
      "title":"Contact us",
      'subtitle':'Contact Support WhatsApp'
    },
  ];
  static List<Map<String,dynamic>>homeHorizontal=[

    {
      'image':"assert/icons/Business.webp",
      'title':'Business',

    },
    {
      'image':"assert/icons/customer.webp",
      'title':'Customer',
    },
    {
      "image":"assert/icons/product.webp",
      "title":"Product",
    },
    {
      "image":"assert/icons/term.webp",
      "title":"Terms",

    },
  ];
  static  List<Map<String, dynamic>>otherCharges =[];
  /// 1 day
  static List<Map<String, dynamic>> plans = [
    {
      "name": "Premium Plan For Quotation",
      "Year": "1 Day",
      "price": "₹49",
      "description": "Create unlimited records for 1 Day.",
      "days": 1,
      "type": "quotation"
    },
    {
      "name": "Premium Plan For Invoice",
      "Year": "1 Day",
      "price": "₹49",
      "description": "Create unlimited records for 1 Day.",
      "days": 1,
      "type": "invoice"
    },
    {
      "name": "Premium Plan For Purchase Order",
      "Year": "1 Day",
      "price": "₹49",
      "description": "Create unlimited records for 1 Day.",
      "days": 1,
      "type": "purchase"
    },
    {
      "name": "Premium Plan For Proforma Invoice",
      "Year": "1 Day",
      "price": "₹49",
      "description": "Create unlimited records for 1 Day.",
      "days": 1,
      "type": "proforma"
    },
    {
      "name": "Premium Plan For Delivery Note",
      "Year": "1 Day",
      "price": "₹49",
      "description": "Create unlimited records for 1 Day.",
      "days": 1,
      "type": "delivery"
    },
    {
      "name": "Premium Plan For Receipt",
      "Year": "1 Day",
      "price": "₹49",
      "description": "Create unlimited records for 1 Day.",
      "days": 1,
      "type": "receipt"
    },
  ];
  /// for 1 year
 /* static List<Map<String, dynamic>> plans = [
    {
      "name": "Premium Plan For Quotation",
      "Year": "1",
      "price": "₹499",
      "description": "Create unlimited records for 1 Year.",
      "days": 365,
      "type": "quotation"
    },
    {
      "name": "Premium Plan For Invoice",
      "Year": "1",
      "price": "₹499",
      "description": "Create unlimited records for 1 Year.",
      "days": 365,
      "type": "invoice"
    },
    {
      "name": "Premium Plan For Purchase Order",
      "Year": "1",
      "price": "₹499",
      "description": "Create unlimited records for 1 Year.",
      "days": 365,
      "type": "purchase"
    },
    {
      "name": "Premium Plan For Proforma Invoice",
      "Year": "1",
      "price": "₹499",
      "description": "Create unlimited records for 1 Year.",
      "days": 365,
      "type": "proforma"
    },
    {
      "name": "Premium Plan For Delivery Note",
      "Year": "1",
      "price": "₹499",
      "description": "Create unlimited records for 1 Year.",
      "days": 365,
      "type": "delivery"
    },
    {
      "name": "Premium Plan For Receipt",
      "Year": "1",
      "price": "₹499",
      "description": "Create unlimited records for 1 Year.",
      "days": 365,
      "type": "receipt"
    },
  ];*/
  /// whats App
  static Future<void>  whatsApp(BuildContext context)async{
    String contactNumber = '+917284065329';
    var androidUrl="whatsapp://send?phone="+contactNumber+"&text=Need help";
    var iosUrl="https://wa.me/$contactNumber?text=${Uri.parse("Need help")}";
    if(Platform.isAndroid){
      await launchUrl(Uri.parse(androidUrl));
    }else if(Platform.isIOS){
      /// for ios
      await launchUrl(Uri.parse(iosUrl));
    }
    else{
      showDialog(context: context, builder:(context) {
        return Dialog(
          child:Container(
            width: 200,
            height:200,
            color:Colors.orange,
          ),
        );
      },);
    }
  }
  /// Helper function for smooth navigation
  static void navigatePush(BuildContext context, Widget page) {
    Navigator.push(
      context,
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black54,
        transitionDuration: const Duration(milliseconds: 200),
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, animation, __, child) {
          final fade = Tween(begin: 0.0, end: 1.0).animate(animation);
          final scale = Tween(begin: 0.9, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          );
          return FadeTransition(
            opacity: fade,
            child: ScaleTransition(scale: scale, child: child),
          );
        },
      ),
    );

  }
  static void pushReplacement(BuildContext context, Widget page) {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        opaque: true,
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, animation, __, child) {
          /// Simulate popup with fade + scale
          final fade = Tween(begin: 0.0, end: 1.0).animate(
            animation
          );
          final scale = Tween(begin: 0.9, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          );
          return FadeTransition(
            opacity: fade,
            child: ScaleTransition(scale: scale, child: child),
          );
        },
      ),
    );
  }
}
/// product model
class Products {
  String name;
  String desc;
  int qty;
  double price;
  double tax;
  Products({
    required this.name,
    required this.qty,
    required this.price,
    required this.tax,
    this.desc="",
  });
  double get amount => qty * price;
  double get gstAmount => amount * (tax / 100);
}
/// invoice list data
class ItemList {
  String name, desc;
  int qty;
  double price;
  double tax;
  double amount;
  double gstTotal;
  double grandTotal;
  ItemList({
    required this.name,
    required this.desc,
    required this.qty,
    required this.price,
    required this.tax,
    required this. amount,
    required this.gstTotal,
    required this.grandTotal
  });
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
///  Receipt
class Receipt{
  String paymentMode;
  String reference;
  String totalPaid;
  String paymentFor;
  Receipt({
    required this.paymentMode,required this.reference,required this.totalPaid,required this.paymentFor
});
}






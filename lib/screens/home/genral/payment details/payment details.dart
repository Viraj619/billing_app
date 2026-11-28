import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../ui helper/app_constance.dart';
import '../../../../ui helper/widgets.dart';
import '../genral_page.dart';

class PaymentDetails extends StatefulWidget {
  PaymentDetails({super.key});

  @override
  State<PaymentDetails> createState() => _PaymentDetailsState();
}

class _PaymentDetailsState extends State<PaymentDetails> {
  final TextEditingController referenceController = TextEditingController();

  final TextEditingController totalPaidController = TextEditingController();

  final TextEditingController paymentForController = TextEditingController();

  final FocusNode referenceFocus = FocusNode();

  final FocusNode totalFocus = FocusNode();

  final FocusNode paymentFocus = FocusNode();


  String selectedState = '';

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    referenceController.dispose();
    totalPaidController.dispose();
    paymentForController.dispose();

    referenceFocus.dispose();
    totalFocus.dispose();
    paymentFocus.dispose();
    super.dispose();
  }

  /// validation logic
  void handleSave(BuildContext context, String selectedMenuItem,int flag) {
    if (_formKey.currentState!.validate() && selectedMenuItem.isNotEmpty) {
      if (flag == 8) {
        AppConstance.pushReplacement(
          context,
          GeneralPage(
            flag: 8,
            paymentFor: paymentForController.text,
            paymentMode: selectedMenuItem,
            reNo: referenceController.text,
            totalPay: totalPaidController.text,
          ),
        );
      }
    } else {
      SnackbarHelper.error(context,"Please fill all Required fields!!");
    }
  }

  @override
  Widget build(BuildContext context) {
    final flag = context.watch<GeneralState>().genralIndex;
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leadingWidth: double.infinity,
        leading: TitleContainer(
          title: "Receipt Payment Info",
          onTap: () => Navigator.pop(context),
          icon: const SizedBox(),
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Height(),
                  CustomHeadingText(text: "Payment Mode"),
                  Height(),
                  Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: CustomDropdown(
          menu: AppConstance.paymentType.toList(),
          hintText:"Select Payment Mode",
          value: selectedState,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Please select category";
            }
            return null;
          },
          onSelected: (v) {
            setState(() {
              selectedState = v!;
            });
          },
        ),
      ),
                  CustomTextField(
                    controller: referenceController,
                    hintText: 'Payment Reference Number',
                    label: 'Payment Reference Number',
                    textInputType: TextInputType.number,
                    validation: (value) =>
                    (value == null || value.isEmpty) ? "Enter valid Reference Number" : null,
                    focusNode: referenceFocus,
                    nextFocusNode: totalFocus,
                  ),
                  CustomTextField(
                    controller: totalPaidController,
                    hintText: 'Total Amount Paid',
                    label: 'Total Amount Paid',
                    textInputType: TextInputType.number,
                    validation: (value) =>
                    (value == null || value.isEmpty) ? "Enter valid Total Amount" : null,
                    focusNode: totalFocus,
                    nextFocusNode: paymentFocus,
                  ),
                  CustomTextField(
                    controller: paymentForController,
                    hintText: 'Payment For',
                    label: 'Payment For',
                    textInputType: TextInputType.text,
                    validation: (value) =>
                    (value == null || value.isEmpty) ? "Enter valid Payment For" : null,
                    focusNode: paymentFocus,
                    submitted: (_) {
                      if (_formKey.currentState!.validate()) {
                        handleSave(context, selectedState,flag);
                      }
                    },
                  ),
                ],
              ),
            ),
      ),
      floatingActionButtonLocation:FloatingActionButtonLocation.centerFloat,
      floatingActionButton:CustomAddButton(
        onTap: () => handleSave(context, selectedState,flag),
        width: MediaQuery.of(context).size.width / 1.25,
        title: "Save",
      ),
    );
  }
}



// class GeneralState extends ChangeNotifier {
//   /// Data lists
//   int genralIndex =0;
//   List<ItemList> itemList = [];
//   List<ItemModel> itemsModelList = [];
//   List<Map<String, String>> otherCharges = [];
//   List<ConditionModel> conditions = [];
//   Customer? customer;
//
//   /// Computed / cached totals
//   double _subtotal = 0.0;
//   double _gstTotal = 0.0;
//   double _otherAmount = 0.0;
//   double _otherGst = 0.0;
//   double _grandTotal = 0.0;
//   double _total = 0.0;
//   double _totalGst = 0.0;
//
//   /// Customer / company info
//   String company = "";
//   String name = "";
//   String address1 = "";
//   String address2 = "";
//   String phone = "";
//   String email = "";
//   String gst = "";
//   String desc = "";
//   String shippingAdd = "";
//   GeneralState({List<ConditionModel>? initialConditions,})
//   /// condition
//   {
//     if (initialConditions != null) {
//       conditions = List.from(initialConditions);
//     }
//   }
//   /// Call this AFTER provider is ready to safely sync data
//   void init() {
//     syncFromAppConstance();
//     notifyListeners();
//   }
//
//   int get GenralIndex => genralIndex;
//    /// setting general page index
//   void setGenralIndex(int value) {
//     if (genralIndex != value) {
//       genralIndex = value;
//       notifyListeners();
//     }
//   }
//   /// payment info
//   void syncFromAppConstance() {
//     itemList.clear();
//     itemsModelList.clear();
//
//     for (final item in AppConstance.product) {
//       final amount = item.price * item.qty;
//       final gstAmt = amount * item.tax / 100;
//       final total = amount + gstAmt;
//       itemList.add(ItemList(
//         name: item.name,
//         qty: item.qty,
//         price: item.price,
//         tax: item.tax,
//         desc:item.desc,
//         amount: amount,
//         gstTotal: gstAmt,
//         grandTotal: total,
//       ));
//       itemsModelList.add(ItemModel(
//         desc:item.desc,
//         name: item.name,
//         qty: item.qty,
//         tax: item.tax.toInt(),
//         price: item.price,
//         gstTotal: gstAmt,
//         amount: total,
//       ));
//     }
//     otherCharges = List.from(AppConstance.otherCharges.map((e) => Map<String,String>.from(e)));
//
//     recalcTotals();
//     notifyListeners();
//   }
//
//   /// add other charges
//   void addOtherCharge(String label, String amountStr, String taxStr) {
//     otherCharges.add({
//       'otherCharge': label,
//       'amount': amountStr,
//       'tax': taxStr,
//     });
//     AppConstance.otherCharges = List.from(otherCharges);
//     recalcTotals();
//     notifyListeners();
//   }
//   /// delete other charges
//   void removeOtherCharge(int index) {
//     otherCharges.removeAt(index);
//     AppConstance.otherCharges = List.from(otherCharges);
//     recalcTotals();
//     notifyListeners();
//   }
//   /// add condition
//   void addCondition(ConditionModel conditions){
//     AppConstance.condition.add(conditions);
//     notifyListeners();
//   }
//   /// add  customer
//   void addCustomer(Customer customer) {
//     if (AppConstance.customerList.isEmpty) {
//       AppConstance.customerList.add(customer);
//     } else {
//       AppConstance.customerList[0] = customer;
//     }
//     notifyListeners();
//   }
//   /// delete customer
//   void removeCustomer(){
//     AppConstance.customerList.clear();
//     notifyListeners();
//   }
//   /// add product
//   void addProduct(Products product){
//     AppConstance.product.add(product);
//     notifyListeners();
//   }
//   /// update product
//   void updateProductAtIndex(int index, Products updatedProduct) {
//     if (index >= 0 && index < AppConstance.product.length) {
//       AppConstance.product[index] = updatedProduct;
//       notifyListeners();
//     }
//   }
//   /// delete product
//   void removeProduct(int index) {
//     AppConstance.product.removeAt(index);
//     syncFromAppConstance();
//   }
//   /// reference
//   void refresh() {
//     notifyListeners();
//   }
//   /// total
//   void recalcTotals() {
//     _subtotal = itemList.fold(0.0, (a, e) => a + e.amount);
//     _gstTotal = itemList.fold(0.0, (a, e) => a + e.gstTotal);
//
//     _otherAmount = 0.0;
//     _otherGst = 0.0;
//     for (var o in otherCharges) {
//       final amt = double.tryParse(o['amount']?.trim() ?? "") ?? 0.0;
//       final tx = double.tryParse(o['tax']?.trim() ?? "") ?? 0.0;
//       _otherAmount += amt;
//       _otherGst += amt * tx / 100;
//     }
//     _totalGst=_gstTotal+_otherGst;
//     _grandTotal = _subtotal + _gstTotal;
//     _total = _grandTotal + _otherAmount;
//   }
//
//   /// Getters
//   double get subtotal => _subtotal;
//    double get gstTotal =>_totalGst;
//   double get otherAmount => _otherAmount;
//   double get otherGst => _otherGst;
//   double get grandTotal => _grandTotal;
//   double get total => _total;
//
//   ///Prepare and dispatch depending on flag
//   void generate({
//     required int flag,
//     /// required conte
//   })
//   {/// Set customer info from AppConstance
//     if (AppConstance.customerList.isNotEmpty) {
//       final c = AppConstance.customerList[0];
//       company = c.company;
//       name = c.name;
//       address1 = c.add1;
//       address2 = c.add2;
//       phone = c.phone;
//       email = c.email;
//       gst = c.gstNo;
//       desc = c.desc;
//       shippingAdd = c.shippAdd;
//     }
//   }
// }


import 'dart:async';
import 'package:billing/database/local/models/delivery_model.dart';
import 'package:billing/database/local/models/invoice_model.dart';
import 'package:billing/database/local/models/quotation_model.dart';
import 'package:billing/screens/home/genral/invoice/invoice.dart';
import 'package:billing/screens/home/genral/payment%20details/payment%20details.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/condition_page.dart';
import 'package:billing/screens/home/home_page.dart';
import 'package:billing/screens/home/setting/plans/plans_page.dart';
import 'package:billing/screens/selector/select_page.dart';
import 'package:billing/ui%20helper/app_constance.dart';
import 'package:billing/ui%20helper/text_helper.dart';
import 'package:billing/ui%20helper/widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../database/local/db_helper.dart';
import '../../../database/local/models/proforma_model.dart';
import '../../../database/local/models/purchase_model.dart';
import '../../../database/local/models/recipt_model.dart';
/// ui class
class GeneralPage extends StatefulWidget {
  final int flag;
  final List<ConditionModel> initialConditions;
  final String paymentMode, reNo, totalPay, paymentFor;

  const GeneralPage({
    Key? key,
    required this.flag,
    this.initialConditions = const [],
    this.paymentMode = "",
    this.reNo = "",
    this.totalPay = "",
    this.paymentFor = "",
  }) : super(key: key);

  @override
  State<GeneralPage> createState() => _GeneralPageState();
}
class _GeneralPageState extends State<GeneralPage> {

  @override
  void initState() {
    super.initState();

    ///  SAFE: runs once after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GeneralState>().setGenralIndex(widget.flag);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xffF3F3F3),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: TitleContainer(
          title: _titleForFlag(),
          onTap: () {
            AppConstance.pushReplacement(context, HomePage());
            context.read<GeneralState>().clearAllData();
          },
          icon: const SizedBox(),
        ),
        leadingWidth: double.infinity,
      ),
      body: SafeArea(
        child: Column(
          children: [
            _DateInfoRow(flag: widget.flag),
            Expanded(
              child: SingleChildScrollView(
                child: widget.flag == 8
                    ? ReceiptForm(
                  paymentMode: widget.paymentMode,
                  reNo: widget.reNo,
                  totalPay: widget.totalPay,
                  paymentFor: widget.paymentFor,
                )
                    : NormalForm(flag: widget.flag),
              ),
            ),
            _GenerateButtonRow(
              flag: widget.flag,
              paymentMode: widget.paymentMode,
              isLoading: false,
              reNo: widget.reNo,
              totalPay: widget.totalPay,
              paymentFor: widget.paymentFor,
            ),
          ],
        ),
      ),
    );
  }

  String _titleForFlag() {
    switch (widget.flag) {
      case 3:
        return "Make Quotation";
      case 4:
        return "Make Invoice";
      case 5:
        return "Make Purchase Order";
      case 6:
        return "Make Proforma Invoice";
      case 7:
        return "Make Delivery Note";
      case 8:
        return "Make Receipt";
      default:
        return "Make Quotation";
    }
  }
}
/// date class
class _DateInfoRow extends StatelessWidget {
  final int flag;
  const _DateInfoRow({Key? key, required this.flag}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateString = DateFormat('dd/MM/yyyy').format(now);
    String label;
    switch (flag) {
      case 3:
        label = "Quotation Date";
        break;
      case 4:
        label = "Invoice Date";
        break;
      case 5:
        label = "Purchase Order Date";
        break;
      case 6:
        label = "Proforma Invoice Date";
        break;
      case 7:
        label = "Delivery Note Date";
        break;
      case 8:
        label = "Receipt Date";
        break;
      default:
        label = "Date";
    }
    return Container(
      color: Colors.grey.withOpacity(0.4),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(text: label),
              CustomHeadingText(text: dateString),
              CustomText(text: 'Other Info'),
            ],
          ),
          Column(
            children: [
              CustomText(text: _titleForFlag()),
              CustomText(text: '-'),
            ],
          ),
        ],
      ),
    );
  }

  String _titleForFlag() {
    switch (flag) {
      case 3:
        return "Quotation";
      case 4:
        return "Invoice";
      case 5:
        return "Purchase Order";
      case 6:
        return "Proforma Invoice";
      case 7:
        return "Delivery Note";
      case 8:
        return "Receipt";
      default:
        return "Document";
    }
  }
}
/// This widget handles the “normal” form (customer, product, other charges, conditions)
class NormalForm extends StatelessWidget {
  final int flag;
  const NormalForm({Key? key, required this.flag}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final state = context.watch<GeneralState>();
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      switchInCurve: Curves.easeIn,
      switchOutCurve: Curves.easeOut,
      child: Column(
        key: ValueKey(state.genralIndex),
        children: [
          /// customer button
          CustomButton(
            onTap: () {
              AppConstance.pushReplacement(context,SelectorPage(flag: 1));
            },
            title: "To(Customer)",
          ),
          if (state.customerList.isNotEmpty)
            CustomAnimation(child: CustomerListWidget()),
          /// product button
          CustomButton(
            onTap: () {
              AppConstance.pushReplacement(context,SelectorPage(flag:2));
            },
            title: "Product",
          ),
          if (state.products.isNotEmpty)
            CustomAnimation(child:ProductListWidget()),
          if (flag != 7)
            CustomButton(
              onTap: () {
                showOtherChargeBottomSheet(context,isWant:true);
              },
              title: "Other Charge",
            ),
          if (state.otherCharges.isNotEmpty)
            CustomAnimation(child:OtherChargesListWidget()),
          /// condition button
          CustomButton(
            onTap: () {
              AppConstance.pushReplacement(context,ConditionPage(flag: flag));
            },
            title: "Terms & Conditions",
          ),
          if (state.conditions.isNotEmpty)
            CustomAnimation(child:ConditionsListWidget()),
        ],
      ),
    );
  }
  /// bottom sheet
  static void showOtherChargeBottomSheet(BuildContext context, {bool isWant = false}) {
    final state = context.read<GeneralState>();
    final otherCtrl = TextEditingController();
    final amtCtrl = TextEditingController();
    final taxCtrl = TextEditingController();
    bool isTax = false;

    showModalBottomSheet(
      backgroundColor: const Color(0xffF3F3F3),
      isScrollControlled: true,
      context: context,
      builder: (_) {
        return isWant==true? StatefulBuilder(builder: (ctx, sbSet) {
          return Padding(
            padding: EdgeInsets.only(
              left: 16.w,
              right: 16.w,
              top: 16.h,
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 16.h,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Other Charge Info", style:mText18()),
                  CustomTextField(
                    controller: otherCtrl,
                    label: "Other Charges",
                    hintText: "Other Charges",
                    textInputType: TextInputType.text,
                    validation: (_) => null,
                    submitted: (_) => null,
                  ),
                  CustomTextField(
                    controller: amtCtrl,
                    label: "Other Charges Amount",
                    hintText: "Other Charges Amount",
                    textInputType: TextInputType.number,
                    validation: (_) => null,
                    submitted: (_) => null,
                  ),
                  CustomCheckBox(
                    condition: "isTaxable?",
                    value: isTax,
                    onChanged: (val) {
                      sbSet(() {
                        isTax = val ?? false;
                      });
                    },
                  ),
                  if (isTax)
                    CustomTextField(
                      controller: taxCtrl,
                      label: "TAX(IN %)",
                      hintText: "TAX(IN %)",
                      textInputType: TextInputType.number,
                      validation: (_) => null,
                      submitted: (_) => null,
                    )
                  else
                  SizedBox(height: 20.h),
                  /// save button
                  CustomAddButton(
                    onTap: () {
                      if (otherCtrl.text.trim().isEmpty ||
                          amtCtrl.text.trim().isEmpty) {
                        SnackbarHelper.warning(ctx, "Please fill all required fields");
                        return;
                      }

                      final amount = double.tryParse(amtCtrl.text.trim());
                      final tax = double.tryParse(
                          taxCtrl.text.trim().isEmpty ? "0" : taxCtrl.text.trim());

                      if (amount == null || tax == null) {
                        SnackbarHelper.warning(ctx, "Enter valid numeric values");
                        return;
                      }

                      state.addOtherCharge(
                        otherCtrl.text.trim(),
                        amount.toString(),
                        tax.toString(),
                      );

                      Navigator.pop(ctx);
                    },
                    width: MediaQuery.of(ctx).size.width / 1.25,
                    title: "Save",
                  ),

                  // CustomAddButton(
                  //   onTap: () {
                  //     if (otherCtrl.text.isNotEmpty && amtCtrl.text.isNotEmpty) {
                  //       state.addOtherCharge(
                  //           otherCtrl.text, amtCtrl.text, taxCtrl.text);
                  //       Navigator.pop(ctx);
                  //     } else {
                  //       SnackbarHelper.warning(context,"Please Fill the blanks!!");
                  //     }
                  //   },
                  //   width: MediaQuery.of(context).size.width / 1.25,
                  //   title: "Save",
                  // ),
                ],
              ),
            ),
          );
        })
        :
            /// plan bottom sheet
        SizedBox(
          height:200.h,
          width:double.infinity,
          child:Padding(
            padding:  EdgeInsets.symmetric(horizontal:15.h,vertical:10.h),
            child: Column(
              children: [
                /// title
                Row(
                  children: [
                    Text("Usage Limit Exceeded",style:mText18(),),
                    Spacer(),
                    IconButton(onPressed:(){Navigator.pop(context);}, icon:Icon(Icons.cancel_outlined,size:25.dm,))
                  ],
                ),
                Height(height:20.h,),
               GestureDetector(
                 onTap: () {
                   Navigator.pop(context);
                   Future.delayed(Duration(milliseconds: 200),() {
                     Navigator.push(
                       context,
                       MaterialPageRoute(builder: (_) => PlansPage()),
                     ).then((value) {
                       if (value == "refresh") {
                         /// Rebuild UI or refresh provider
                         Provider.of<GeneralState>(context, listen: false).refresh();
                       }
                     });
                   });
                 },
                 child: Container(
                  height:100.h,
                   decoration:BoxDecoration(
                     borderRadius:BorderRadius.circular(15.w),
                     color:Colors.deepPurple,
                   ),
                   child:ListTile(leading:Icon(Icons.stacked_bar_chart,size:50.dg,color:Colors.white, ),
                   title:Text("Subscription(Monthly yearly)",style:mText16(mColors:Colors.white),),
                     subtitle:Text("Generate Unlimited",style:mText11(),),
                   ),
                 ),
               ),
              ],
            ),
          ),
        );
      },
    );
  }
}
/// Customer list widget
class CustomerListWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:310.w,
      child:Consumer<GeneralState>(builder:(context,state,_) {
        return Column(
          children: List.generate(
            state.customerList.length,
                (idx) {
              final c =state.customerList[idx];
              return Card(
                color: Colors.white,
                child: ListTile(
                  title: Text(c.name),
                  subtitle: Text(c.phone),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, size: 25),
                    onPressed: () {
                      context.read<GeneralState>().removeCustomer();
                    },
                  ),
                ),
              );
            },
          ),
        );
      },)
    );
  }
}
/// Product list widget
class ProductListWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final state = context.watch<GeneralState>();
    return SizedBox(
      width:310.w,
      child: Column(
        children: List.generate(
          state.products.length,
              (idx) {
            final item = state.products[idx];
            final sub = item.price * item.qty;
            final gstAmt = sub * item.tax / 100;
            final tot = sub + gstAmt;
            return Card(
              color: Colors.white,
              child: ListTile(
                title: Row(
                  children: [
                    Text(item.name),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => state.removeProduct(idx),
                    ),
                  ],
                ),
                subtitle: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Amount"),
                        Text("TAX(${item.tax}%)"),
                        const Text("Total Amount"),
                      ],
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("${item.qty} × ${item.price} = $sub"),
                        Text("$gstAmt"),
                        Text("$tot"),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
/// Other charges list widget
class OtherChargesListWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final state = context.watch<GeneralState>();
    return SizedBox(
      width:310.w,
      child: Column(
        children:List.generate(state.otherCharges.length,(index) {
          final other=state.otherCharges[index];
          return CustomCardDelete(title:other['otherCharge'] ?? "", subttitle: "Amount = ${other['amount'] ?? ""}.00",gst: (other['tax'] == null || other['tax'].toString().isEmpty || other['tax'] == 0)
              ? ""
              : "Tax (${other['tax']}%) = ${state.otherGst}",
              onTap:(){ state.removeOtherCharge(index);});
        },),
      ),
    );
  }
}
/// Conditions list widget
class ConditionsListWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final state = context.watch<GeneralState>();
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: state.conditions.length,
      itemBuilder: (_, idx) {
        final c = state.conditions[idx];
        return Padding(
          padding:  EdgeInsets.symmetric(horizontal: 15.w),
          child: CustomCardDelete(
            title: c.condition,
            subttitle: "",
            onTap: () {
              context.read<GeneralState>().removeCondition(idx);
            },
          ),
        );
      },
    );
  }
}
/// For “Receipt” special form
class ReceiptForm extends StatelessWidget {
  final String paymentMode, reNo, totalPay, paymentFor;
  const ReceiptForm({
    Key? key,
    required this.paymentMode,
    required this.reNo,
    required this.totalPay,
    required this.paymentFor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<GeneralState>(builder:(context,state,_) {
      return Column(
        children: [
          CustomButton(
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (_) => SelectorPage(flag: 1)));
            },
            title: "Received From(Customer)",
          ),
          if (state.customerList.isNotEmpty) CustomerListWidget(),
          CustomButton(
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (_) => PaymentDetails()));
            },
            title: "Payment Info",
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: SizedBox(
              height:220.h,
              child: Card(
                elevation: 5,
                color: const Color(0xffF3F3F3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 15.h),
                    CustomPayment(
                      child: paymentMode.isNotEmpty
                          ? RowButton(title: "paymentMode :", subTitle: paymentMode)
                          : Text("paymentMode :", style: mText15Heading()),
                    ),
                    CustomPayment(
                      child: reNo.isNotEmpty
                          ? RowButton(title: "Reference No :", subTitle: reNo)
                          : Text("Reference No :", style: mText15Heading()),
                    ),
                    CustomPayment(
                      child: totalPay.isNotEmpty
                          ? RowButton(title: "Total Paid :", subTitle: totalPay)
                          : Text("Total Paid :", style: mText15Heading()),
                    ),
                    CustomPayment(
                      child: paymentFor.isNotEmpty
                          ? RowButton(title: "Payment For :", subTitle: paymentFor)
                          : Text("Payment For :", style: mText15Heading()),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    },);
  }
}
/// The bottom “Generate” button & totals row
class _GenerateButtonRow extends StatefulWidget {
  final int flag;
  final bool isLoading;
  final String paymentMode, reNo, totalPay, paymentFor;

  const _GenerateButtonRow({
    Key? key,
    required this.flag,
    required this.isLoading,
    required this.paymentMode,
    required this.paymentFor,
    required this.totalPay,
    required this.reNo,
  }) : super(key: key);

  @override
  State<_GenerateButtonRow> createState() => GenerateButtonRowState();
}
class GenerateButtonRowState extends State<_GenerateButtonRow> {
  final db = DbHelper();
  bool _isLoading = false;
  /// Common Plan Result Handler
  void handlePlanResult(
      BuildContext context,
      String result,
      VoidCallback onSuccess,
      )
  {
    switch (result) {
      case "success":
        onSuccess();
        /// Clear data only on success
        context.read<GeneralState>().clearAllData();
        break;
      case "expired":
      case "limit_reached":
        NormalForm.showOtherChargeBottomSheet(context);
        break;

      default:
        SnackbarHelper.error(context,"Something went wrong. Please try again.");
    }
  }
  @override
  Widget build(BuildContext context) {
    final state = context.watch<GeneralState>();
    final now = DateTime.now();

    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(bottom: 20.h),
        child: widget.flag == 7
            ? /// DELIVERY
        CalTax(
          onTap: () async {
            if (state.customerList.isEmpty || state.products.isEmpty) {
              snackBar(context);
              return;
            }
            if (!mounted) return;
            setState(() => _isLoading = true);

            await Future.delayed(const Duration(seconds:2));
            try {
              state.generate(flag: widget.flag);
              final result = await db.addDelivery(
                newDelivery: DeliveryModel(
                  dName: state.name,
                  dCompany: state.company,
                  dAdd1: state.address1,
                  dAdd2: state.address2,
                  dEmail: state.email,
                  dMobile: state.phone,
                  dDesc: state.desc,
                  dGstNum: state.gst,
                  dShipping_add: state.shippingAdd,
                  dOtherGst: state.otherGst.toString(),
                  dOthersAmt: state.otherAmount.toString(),
                  dCreate_at: DateFormat('dd/MM/yyyy').format(now),
                  dSubtotal: state.subtotal.toString(),
                  dGst: state.gstTotal.toString(),
                  dTotal: state.total.toString(),
                  dDeliveryList: state.itemsModelList,
                  dDeliveryConditionList:state.conditions,
                ),
              );
              handlePlanResult(context, result, () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>  Invoice(
                      flag: 5,
                      companyName: state.company,
                      name: state.name,
                      address: state.address1,
                      mobileNum: state.phone,
                      date: DateFormat('dd/MM/yyyy').format(now),
                      email: state.email,
                      gstNum: state.gst,
                      desc: state.desc,
                      subTotal: state.subtotal,
                      gst: state.gstTotal,
                      shippingAddress:state.shippingAdd,
                      otherAmount: state.otherAmount,
                      otherGst: state.otherGst,
                      itemList: state.itemList,
                      conditionList: state.conditions,
                    ),
                  ),
                      (route) => route.isFirst,
                );

              });
            } catch (e) {
              print(" Delivery error: $e");
              SnackbarHelper.error(context,"Something went wrong. Please try again.");
            } finally {
              if (!mounted) return;
              setState(() => _isLoading = false);
            }
          },
          child: _isLoading ? CustomCircularIndigation(colors:Colors.black,) : CustomText(text: "Generate"),
        )
            : widget.flag == 8
            ? /// RECEIPT
        CalTax(
          onTap: () async {
            if (state.customerList.isEmpty) {
              snackBar(context);
              return;
            }
            if (!mounted) return;
            setState(() => _isLoading = true);

            await Future.delayed(const Duration(seconds:2));
            try {
              state.generate(flag: widget.flag);

              final result = await db.addReceipt(
                newReceipt: RecieptModel(
                  rCompany: state.company,
                  rName: state.name,
                  rPhone: state.phone,
                  rDesc: state.desc,
                  rTitle: "title",
                  rDate: DateFormat('dd/MM/yyyy').format(now),
                  rPayFor: widget.paymentFor,
                  rMode: widget.paymentMode,
                  rRefNo: widget.reNo,
                  rTotal: widget.totalPay,
                ),
              );

              handlePlanResult(context, result, () {

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>  Invoice(
                      flag: 6,
                      date: DateFormat('dd/MM/yyyy').format(now),
                      companyName: state.company,
                      name: state.name,
                      address: state.address1,
                      mobileNum: state.phone,
                      email: state.email,
                      desc: state.desc,
                      paymentFor: widget.paymentFor,
                      paymentMode: widget.paymentMode,
                      paymentAmount: widget.totalPay,
                      paymentRef: widget.reNo,
                    ),
                  ),
                      (route) => route.isFirst,
                );

              });
            } catch (e) {
              print(" Receipt error: $e");
              SnackbarHelper.error(context,"Something went wrong. Please try again.");
            } finally {
              if (!mounted) return;
              setState(() => _isLoading = false);
            }
          },
          TotalText: "Paid Amount",
          subtotal: widget.totalPay.isNotEmpty
              ? "\u{20B9} ${widget.totalPay}"
              : "\u{20B9} 0",
          child: _isLoading ? CustomCircularIndigation(colors:Colors.black,) : CustomText(text: "Generate"),
        )
            : /// INVOICE / PURCHASE / PROFORMA / QUOTATION
        CalTax(
          onTap: () async {
            if (state.customerList.isEmpty || state.products.isEmpty) {
              snackBar(context);
              return;
            }

            setState(() => _isLoading = true);
            await Future.delayed(const Duration(seconds:2));

            try {
              state.generate(flag: widget.flag);
              final dateStr = DateFormat('dd/MM/yyyy').format(now);

              String result = "failed";

              switch (widget.flag) {
                case 4: // Invoice
                  result = await db.addInvoice(
                    newInvoice: InvoiceModel(
                      iName: state.name,
                      iCompany: state.company,
                      iAdd1: state.address1,
                      iAdd2: state.address2,
                      iShippingAdd: state.shippingAdd,
                      iEmail: state.email,
                      iMobile: state.phone,
                      iDesc: state.desc,
                      iGstNum: state.gst,
                      iOtherGst: state.otherGst.toString(),
                      iOthersAmt: state.otherAmount.toString(),
                      iCreate_at: dateStr,
                      iSubtotal: state.subtotal.toString(),
                      iGst: state.gstTotal.toString(),
                      iTotal: state.total.toString(),
                      iItemList: state.itemsModelList,
                      iInvoiceConditionList: state.conditions,
                    ),
                  );
                  break;

                case 5: // Purchase
                  result = await db.addPurchase(
                    newPurchase: PurchaseModel(
                      pName: state.name,
                      pCompany: state.company,
                      pAdd1: state.address1,
                      pAdd2: state.address2,
                      pShipping_Add: state.shippingAdd,
                      pEmail: state.email,
                      pMobile: state.phone,
                      pDesc: state.desc,
                      pGstNum: state.gst,
                      pOtherGst: state.otherGst.toString(),
                      pOthersAmt: state.otherAmount.toString(),
                      pCreate_at: dateStr,
                      pSubtotal: state.subtotal.toString(),
                      pGst: state.gstTotal.toString(),
                      pTotal: state.total.toString(),
                      pPurchaseList: state.itemsModelList,
                      pPurchaseConditionList: state.conditions,
                    ),
                  );
                  break;

                case 6: /// Proforma
                  result = await db.addProforma(
                    newProforma: ProformaModel(
                      pName: state.name,
                      pCompany: state.company,
                      pAdd1: state.address1,
                      pAdd2: state.address2,
                      pShipping_add: state.shippingAdd,
                      pEmail: state.email,
                      pMobile: state.phone,
                      pDesc: state.desc,
                      pGstNum: state.gst,
                      pOtherGst: state.otherGst.toString(),
                      pOthersAmt: state.otherAmount.toString(),
                      pCreate_at: dateStr,
                      pSubtotal: state.subtotal.toString(),
                      pGst: state.gstTotal.toString(),
                      pTotal: state.total.toString(),
                      pProformaList: state.itemsModelList,
                      pProformaConditionList: state.conditions,
                    ),
                  );
                  break;

                case 3: /// Quotation
                  result = await db.addQuotation(
                    newQuotation: QuotationModel(
                      qName: state.name,
                      qCompany: state.company,
                      qAdd1: state.address1,
                      qAdd2: state.address2,
                      qEmail: state.email,
                      qMobile: state.phone,
                      qDesc: state.desc,
                      qGstNum: state.gst,
                      qOtherGst: state.otherGst.toString(),
                      qOthersAmt: state.otherAmount.toString(),
                      qCreate_at: dateStr,
                      qSubtotal: state.subtotal.toString(),
                      qGst: state.gstTotal.toString(),
                      qTotal: state.total.toString(),
                      qQuotationList: state.itemsModelList,
                      qQuotationConditionList: state.conditions,
                    ),
                  );
                  break;
              }
              handlePlanResult(context, result, () {
                final List<ConditionModel> conditionSnapshot =
                List<ConditionModel>.from(state.conditions);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Invoice(
                      flag: widget.flag == 4
                          ? 2
                          : widget.flag == 5
                          ? 3
                          : widget.flag == 6
                          ? 4
                          : 1,
                      companyName: state.company,
                      name: state.name,
                      address: state.address1,
                      mobileNum: state.phone,
                      date: dateStr,
                      email: state.email,
                      gstNum: state.gst,
                      desc: state.desc,
                      subTotal: state.subtotal,
                      gst: state.gstTotal,
                      shippingAddress: state.shippingAdd,
                      otherAmount: state.otherAmount,
                      otherGst: state.otherGst,
                      itemList: state.itemList,
                      conditionList:conditionSnapshot,
                    ),
                  ),
                      (route) => route.isFirst,
                );
              });
            } catch (e) {
              SnackbarHelper.error(context,"Something went wrong. Please try again.");
            } finally {
              if (!mounted) return;
              setState(() => _isLoading = false);
            }
          },
          TotalText: "Total Tax",
          AmountDue: "Amount Due",
          subtotal: "\u{20B9} ${state.gstTotal.toStringAsFixed(2)}",
          total: "\u{20B9} ${state.total.toStringAsFixed(2)}",
          child: _isLoading ? CustomCircularIndigation(colors:Colors.black,) : CustomText(text: "Generate"),
        ),
      ),
    );
  }
  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> snackBar(BuildContext context) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            SizedBox(width: 10.w),
          Text("Please add Customer and Product",style: mText13(mColors: Colors.white)),
          ],
        ),
      ),
    );
  }
}
/// change notify
class GeneralState extends ChangeNotifier {
  /// PAGE INDEX
  int _genralIndex = 0;

  int get genralIndex => _genralIndex;

  void setGenralIndex(int value) {
    if (_genralIndex != value) {
      _genralIndex = value;
      notifyListeners();
    }
  }

  /// DATA LISTS
  List<ItemList> itemList = [];
  List<Products> products = [];
  List<Customer>customerList=[];
  List<ItemModel> itemsModelList = [];
  List<Map<String, String>> otherCharges = [];
  List<ConditionModel> conditions = [];

  /// TOTALS
  double _subtotal = 0;
  double _gstTotal = 0;
  double _otherAmount = 0;
  double _otherGst = 0;
  double _total = 0;

  double get subtotal => _subtotal;
  double get gstTotal => _gstTotal + _otherGst;
  double get otherAmount => _otherAmount;
  double get otherGst => _otherGst;
  double get total => _total;

  ///  CUSTOMER INFO
  String company = "";
  String name = "";
  String address1 = "";
  String address2 = "";
  String phone = "";
  String email = "";
  String gst = "";
  String desc = "";
  String shippingAdd = "";

  /// CONSTRUCTOR
  GeneralState({List<ConditionModel>? initialConditions}) {
    if (initialConditions != null) {
      conditions = List.from(initialConditions);
    }
  }
  /// PRODUCT
  void addProduct(Products product) {
    products.add(product);
    _syncProducts();
  }

  void updateProductAtIndex(int index, Products updated) {
    if (index >= 0 && index < products.length) {
     products[index] = updated;
      _syncProducts();
    }
  }

  void removeProduct(int index) {
    products.removeAt(index);
    _syncProducts();
  }

  void removeAllProduct() {
    products.clear();
    _syncProducts();
  }

  ///  OTHER CHARGES
  void addOtherCharge(String title, String amount, String tax) {
    otherCharges.add({
      'otherCharge': title,
      'amount': amount,
      'tax': tax,
    });
    _recalculate();
  }
  /// remove others
  void removeOtherCharge(int index) {
    otherCharges.removeAt(index);
    otherCharges = List.from(otherCharges);
    _recalculate();
  }
  ///  CUSTOMER
  void addCustomer(Customer customer) {
    customerList
      ..clear()
      ..add(customer);
    notifyListeners();
  }
  /// clear customer
  void removeCustomer() {
   customerList.clear();
    notifyListeners();
  }
  /// clear all list
  void clearAllData() {
   customerList.clear();
   products.clear();
   otherCharges.clear();
    conditions.clear();
    notifyListeners();
  }
  /// CONDITIONS
  void addCondition(ConditionModel model) {
    conditions.add(model);
    notifyListeners();
  }
  void removeCondition(int index) {
    conditions.removeAt(index);
    notifyListeners();
  }
  ///  GENERATE
  void generate({ required int flag}) {
    if (customerList.isNotEmpty) {
      final c = customerList.first;
      company = c.company;
      name = c.name;
      address1 = c.add1;
      address2 = c.add2;
      phone = c.phone;
      email = c.email;
      gst = c.gstNo;
      desc = c.desc;
      shippingAdd = c.shippAdd;
    }
  }
  /// INTERNAL
  void _syncProducts() {
    itemList.clear();
    itemsModelList.clear();

    for (final p in products) {
      final amount = p.price * p.qty;
      final gstAmt = amount * p.tax / 100;

      itemList.add(ItemList(
        name: p.name,
        qty: p.qty,
        price: p.price,
        tax: p.tax,
        desc: p.desc,
        amount: amount,
        gstTotal: gstAmt,
        grandTotal: amount + gstAmt,
      ));

      itemsModelList.add(ItemModel(
        name: p.name,
        qty: p.qty,
        price: p.price,
        tax: p.tax.toInt(),
        desc: p.desc,
        amount: amount,
        gstTotal: gstAmt,
      ));
    }

    _recalculate();
  }

  void _recalculate() {
    _subtotal = itemList.fold(0, (a, b) => a + b.amount);
    _gstTotal = itemList.fold(0, (a, b) => a + b.gstTotal);

    _otherAmount = 0;
    _otherGst = 0;

    for (final o in otherCharges) {
      final amt = double.tryParse(o['amount'] ?? '') ?? 0;
      final tax = double.tryParse(o['tax'] ?? '') ?? 0;
      _otherAmount += amt;
      _otherGst += amt * tax / 100;
    }

    _total = _subtotal + _gstTotal + _otherAmount + _otherGst;
    notifyListeners();
  }
  ///  FORCE REFRESH
  void refresh() => notifyListeners();
}



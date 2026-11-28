import 'dart:convert';
import 'package:billing/screens/home/home_page.dart';
import 'package:billing/screens/home/setting/business/business%20bloc/business_event.dart';
import 'package:billing/screens/home/setting/business/business%20bloc/business_state.dart';
import 'package:billing/screens/home/setting/business/business%20bloc/bussiness_bloc.dart';
import 'package:billing/ui%20helper/text_helper.dart';
import 'package:billing/ui%20helper/widgets.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:io';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart'as pw;
import 'package:printing/printing.dart';

class Invoice extends StatefulWidget {
  final int flag;
  final List itemList;
  final List conditionList;
  final String id,
      name,
      companyName,
      address,
      shippingAddress,
      mobileNum,
      email,
      gstNum,
      desc,
      date,
      total,
      paymentMode,
      paymentRef,
      paymentAmount,
      paymentFor;
  final double gst, subTotal, otherAmount, otherGst;

/*  Invoice({
    this.flag = 0,
    this.id = '',
    this.name = "",
    this.companyName = '',
    this.address = '',
    this.shippingAddress = "",
    this.mobileNum = '',
    this.email = '',
    this.gstNum = '',
    this.desc = '',
    this.date = '',
    this.gst = 0,
    this.total = '',
    this.subTotal = 0,
    this.otherAmount = 0,
    this.otherGst = 0,
    this.paymentMode = "",
    this.paymentRef = "",
    this.paymentFor = "",
    this.paymentAmount = "",
    this.itemList ?? [],
    this.conditionList,
  });*/
  Invoice({
    this.flag = 0,
    this.id = '',
    this.name = "",
    this.companyName = '',
    this.address = '',
    this.shippingAddress = "",
    this.mobileNum = '',
    this.email = '',
    this.gstNum = '',
    this.desc = '',
    this.date = '',
    this.gst = 0,
    this.total = '',
    this.subTotal = 0,
    this.otherAmount = 0,
    this.otherGst = 0,
    this.paymentMode = "",
    this.paymentRef = "",
    this.paymentFor = "",
    this.paymentAmount = "",
    List? itemList,
    List? conditionList,
  })  : itemList = itemList ?? [],
        conditionList = conditionList ?? [];

  @override
  State<Invoice> createState() => _InvoiceState();
}

class _InvoiceState extends State<Invoice> {
  String businessName = '';
  String businessPhone = '';
  String businessEmail = '';
  String? logo;
  String? signatureImg;
  pw.TextStyle? headerStyle;

  @override
  void initState() {
    super.initState();
    context.read<BusinessBloc>().add(FetchAllBusiness());
  }

  double grandTotal() {
    double total=0;
   total= widget.subTotal + widget.gst + widget.otherAmount + widget.otherGst;
   return total;
  }

  /// Load image safely
  Future<Uint8List?> loadImageBytes(String? path) async {
    if (path == null || path.isEmpty) return null;
    try {
      String cleaned = path.replaceFirst(RegExp(r"^File:"), "")
          .replaceAll('"', '')
          .replaceAll("'", '')
          .trim();
      final file = File(cleaned);
      if (!await file.exists()) return null;
      return await file.readAsBytes();
    } catch (e) {
       SnackbarHelper.error(context,"Logo Load failed:$e");
       return null;
    }
  }

  ///  signature safely
  pw.MemoryImage? getSignatureImage(String? base64String) {
    if (base64String == null || base64String.isEmpty) return null;
    try {
      final bytes = base64Decode(base64String);
      if (bytes.isEmpty) return null;
      return pw.MemoryImage(bytes);
    } catch (_) {
      return null;
    }
  }
  /// generating pdf
  Future<pw.Document> generatePdf() async {
    /// load the Mon
    final montserrat = pw.Font.ttf(await rootBundle.load("assert/fonts/Poppins-SemiBold.ttf"));

    pw.Widget rupeeText(String value, {bool isBold = false}) {
      return pw.Text(
        "\u{20B9} $value",
        style: pw.TextStyle(
          font: montserrat,
          fontSize: isBold ? 15.sp : 12.sp,
          fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
        ),
      );
    }

    final pdf = pw.Document();
    final logoBytes = await loadImageBytes(logo);
    final signatureImage = getSignatureImage(signatureImg);

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              /// Header user data
              pw.Row(
                children: [
                  if (logoBytes != null)
                    pw.Image(pw.MemoryImage(logoBytes), height: 50.h)
                  else
                    pw.SizedBox(height: 50.h),
                  pw.SizedBox(width: 10.w),
                      pw.Text("Name:$businessName"),
                  pw.SizedBox(width: 10.w),
                      pw.Row(
                        children: [
                          pw.Text("Pho no:$businessPhone"),
                          pw.SizedBox(width: 10.w),
                          pw.Text("Email:$businessEmail"),
                        ],
                      ),
                  pw.Spacer(),
                  pw.Text(
                    widget.flag == 1
                        ? "Quotation ${widget.id}"
                        : widget.flag == 2
                        ? "Invoice ${widget.id}"
                        : widget.flag == 3
                        ? "Purchase Order ${widget.id}"
                        : widget.flag == 4
                        ? "Proforma Invoice ${widget.id}"
                        : widget.flag == 5
                        ? "Delivery Note ${widget.id}"
                        : widget.flag == 6
                        ? "Receipt ${widget.id}"
                        : "",
                    style: PdfStyles.titleStyle,
                  ),
                ],
              ),
              pw.Divider(thickness: 2.w),
              /// shipping and date
              pw.Row(
                  children:[
                    inquiry("TO",widget.companyName,0,),
                    widget.flag==1||widget.flag==6?pw.SizedBox():pw.Spacer(),
                    widget.flag==1 || widget.flag==6?pw.SizedBox():
                    pw.Column(
                        mainAxisAlignment:pw.MainAxisAlignment.center,
                        children:[
                          text("Shipping To",PdfStyles.valueStyle),
                          text(widget.shippingAddress,PdfStyles.valueStyle),
                        ]
                    ),
                    pw. Spacer(),
                    /// date  and number
                    pw.Column(
                        children:[
                          title(widget.flag,PdfStyles.labelStyle,isId:true),
                          text("Date:${widget.date}",PdfStyles.valueStyle)
                        ]
                    ),
                  ]
              ),
              /// Consumer info
                  pw.Text(widget.name),
                  pw.Text(widget.address),
                  pw.Text(widget.mobileNum),
                  pw.Text(widget.email),
                  pw.Text(widget.gstNum),
                  pw.Text(widget.desc),
                  pw.SizedBox(height: 10.h),
              /// subject
              widget.flag==1?
              inquiry("Dear Sir/Mam","Thank you for your valuable inquiry. We are pleased to quote as below",1.h)
                  :pw.SizedBox(),
              pw.SizedBox(height:10.h),
              /// table for quotation invoice purchase proforma delivery
              widget.flag==6?
              pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                /// The Payment Details table
                pw.Table(border: pw.TableBorder.all(color: PdfColors.grey), columnWidths: {
                  0: const pw.FlexColumnWidth(2),
                  1: const pw.FlexColumnWidth(3),
                }, children: [
                  /// Header row
                  pw.TableRow(decoration: const pw.BoxDecoration(color: PdfColors.grey300), children: [
                    text("Payment Details", PdfStyles.titleStyle),
                  ],),
                  /// Payment For row
                  tableRow("Payment For",widget.paymentFor),
                  tableRow("Payment Method",widget.paymentMode),
                  tableRow("Reference #",widget.paymentRef),
                ]),
                /// total amount of receipt
                pw.Row(children:[
                  text("Paid Amount ",PdfStyles.titleStyle),
                  sizeBox(20.w),
                  rupeeText("${widget.paymentAmount}.00",isBold:true),
                  pw.Spacer(),
                  pw.Column(
                      children:[
                        pw.SizedBox(height:10.h),
                        text(" For ${widget.companyName}",PdfStyles.titleStyle),
                        text("AUTHORIZED SIGNATURE",PdfStyles.labelStyle),
                        /// signature
                        if (signatureImage != null)
                          signature(signatureImage)
                      ]
                  )
                ])
              ],)
              /// table for quotation invoice purchase proforma delivery
                  : pw.Column(children:[
                /// heading
                container(table("#","DESCRIPTION", "QTY", "PRICE","TAX","TOTAL",PdfStyles.titleStyle),),
                /// details
                pw.Table(
                    border:const pw.TableBorder(bottom:pw.BorderSide(color:PdfColors.grey200)),
                    columnWidths: const {
                      0:pw.FixedColumnWidth(40),
                      1:pw. FlexColumnWidth(),
                      2:pw. FixedColumnWidth(40),
                      3:pw. FixedColumnWidth(70),
                      4:pw. FixedColumnWidth(70),
                      5:pw. FixedColumnWidth(70),
                    },
                    children:[
                      if(widget.itemList.isNotEmpty)
                      ...List.generate(widget.itemList.length,(index) {
                        var data= widget. itemList[index];
                        return  pw.TableRow(
                            decoration:const pw.BoxDecoration(border:pw.Border(bottom:pw.BorderSide(color:PdfColors.grey,width:2))),
                            children: [
                              pw.Text("${index+1}"),
                              pw.Text("${data.name}\n${data.desc}"),
                              pw.Text(data.qty.toString()),
                              rupeeText(data.price.toString()),
                              rupeeText("${data.gstTotal.toStringAsFixed(2)}\nTax:${data.tax} %"),
                              rupeeText(data.amount.toStringAsFixed(2)),
                              pw.SizedBox(height:35.h)
                            ]
                        );
                      },)
                    ]
                ),
                pw.SizedBox(height:20.h),
                /// condition
                pw.Row(children:[
                  if(widget.conditionList.isNotEmpty)
                  pw.Column(
                    children: List.generate(
                      widget.conditionList.length,
                          (index) {
                        var data = widget.conditionList[index];
                        return pw.Text(data.condition);
                      },
                    ),
                  ),
                  pw.Spacer(),
                  /// total amount
                  row("","",rupeeText(widget.subTotal.toStringAsFixed(2)),rupeeText(widget.otherAmount.toStringAsFixed(2)),rupeeText(widget.otherGst.toStringAsFixed(2)),rupeeText(widget.gst.toStringAsFixed(2)),rupeeText(grandTotal().toStringAsFixed(2)),isLoad:true),
                ]),

                row(" For: ${widget.companyName}", "Authorized Signature","","","","",""),
                /// signature
                if (signatureImage != null)
                  pw.Padding(padding:pw.EdgeInsets.only(right:40.w),
                  child:signature(signatureImage),
                  )
              ]),
            ],
          );
        },
      ),
    );

    return pdf;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leadingWidth:300.w,
        leading: TitleContainer(
          title: widget.flag == 1
              ? "Quotation Invoice"
              : widget.flag == 2
              ? "Invoice"
              : widget.flag == 3
              ? "Purchase Order Invoice"
              : widget.flag == 4
              ? "Proforma Invoice"
              : widget.flag == 5
              ? "Delivery Invoice"
              : widget.flag == 6
              ? "Receipt Invoice"
              : "",
          onTap: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => HomePage()),
                  (Route<dynamic> route) => false,
            );
          },
          icon: const SizedBox(),
        ),
      ),
      body: BlocBuilder<BusinessBloc,BusinessState>(
        builder: (context, state) {
          if (state is BusinessLoadedState && state.mBusinessModel.isNotEmpty) {
            businessName = state.mBusinessModel[0].bName ?? '';
            businessEmail = state.mBusinessModel[0].bEmail ?? '';
            businessPhone = state.mBusinessModel[0].bPhone ?? '';
            logo = state.mBusinessModel[0].bLogo;
            signatureImg = state.mBusinessModel[0].bSignature;
            return PdfPreview(
              pdfPreviewPageDecoration: const BoxDecoration(
                color: Colors.white,
              ),
              canChangePageFormat: false,
              canChangeOrientation: false,
              canDebug: false,
              build: (format) async {
                final pdf = await generatePdf();
                return pdf.save();
              },
              actionBarTheme:PdfActionBarTheme(backgroundColor:const Color(0xffF3F3F3),iconColor:Colors.black),
              padding: EdgeInsets.only(top: 100.h),
              loadingWidget: CustomCircularIndigation(colors: Colors.black),
            );
          }
          return  const CircularProgressIndicator();
        },
      ),
    );
  }

  /// title function
  pw. Widget title(int flag,var textStyle,{bool isId=false}){
    return  pw.Text(flag==1?"Quotation  ${isId?widget.id:""}":flag==2?"Invoice  ${isId?widget.id:""}":flag==3?"Purchase Order  ${isId?widget.id:""}":flag==4?"Proforma Invoice  ${isId?widget.id:""}":flag==5?"Delivery Note  ${isId?widget.id:""}":flag==6?"Receipt  ${isId?widget.id:""}":"",style:textStyle);
  }
  /// width
  pw. Widget sizeBox(double width){
    return  pw.SizedBox(width:width);
  }
  /// table
  pw.Widget table(String index,String title,String qty,String price,String gst,String total,var textStyle){
    return  pw.Table(
        columnWidths: const {
          0:pw.FixedColumnWidth(40),
          1:pw. FlexColumnWidth(),
          2:pw. FixedColumnWidth(40),
          3:pw. FixedColumnWidth(70),
          4:pw. FixedColumnWidth(70),
          5:pw. FixedColumnWidth(70),
        },
        children:[
          pw.TableRow(
              children: [
                pw.Text(index,style:textStyle),
                pw.Text(title,style:textStyle),
                pw.Text(qty,style:textStyle),
                pw.Text(price,style:textStyle),
                pw.Text(gst,style:textStyle),
                pw.Text(total,style:textStyle),
              ]),
        ]
    );
  }
  /// container decoration
  pw.Widget container( var child){
    return  pw.Container(
      height:20.h,
      decoration:const pw.BoxDecoration(
          color:PdfColors.grey200,
          border:pw.Border.symmetric(horizontal:pw.BorderSide(color:PdfColors.black))
      ),
      child:child,
    );
  }
  /// custom row for total sub total
  pw.Widget customRow(String title,String amount,double width){
    return pw.Row(
        children:[
          pw.Text(title),
          pw.SizedBox(width:width),
          pw.Text(amount),
        ]
    );
  }
  /// customRow
  pw.Widget row(String companyName, String signature, var subtotal,var othercharges,var othergst, var totaltax, var grandtotal, {bool isLoad = false}) {
    return pw.Padding(
      padding: pw.EdgeInsets.symmetric(horizontal: 20.w),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.end,
        children: [
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              isLoad ? total("SUB TOTAL",Text:subtotal ) : pw.SizedBox(),
              widget.otherAmount != 0 ? pw.SizedBox(height: 10.h) : pw.SizedBox(),
              isLoad
                  ? widget.otherAmount != 0
                  ? total("OTHER CHARGES",Text:othercharges)
                  : pw.SizedBox()
                  : pw.SizedBox(),
              widget.otherGst != 0 ? pw.SizedBox(height: 10.h) : pw.SizedBox(),
              isLoad
                  ? widget.otherGst != 0
                  ? total("OTHER GST",Text:othergst)
                  : pw.SizedBox()
                  : pw.SizedBox(),
              pw.SizedBox(height: 5.h),
              isLoad ? total("TOTAL TAX",Text:totaltax) : pw.SizedBox(),
              pw.SizedBox(height: 15.h),
              isLoad ? container(total("GRAND TOTAL",Text:grandtotal)) : pw.SizedBox(),
              pw.Text(companyName, style: PdfStyles.valueStyle),
              pw.SizedBox(height: 5.h),
              pw.Text(signature),
            ],
          ),
        ],
      ),
    );
  }
  pw.Widget total(String title,{var Text}) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.start,
      children: [
        pw.SizedBox(
          width: 150.w,
          child: pw.Text(title,style:PdfStyles.valueStyle),
        ),
        Text,
      ],
    );
  }
  /// heading (dear mam/sir)
  pw.Widget inquiry(String title,String subTitle,double height){
    return pw.Column(
        crossAxisAlignment:pw.CrossAxisAlignment.start,
        children:[
          text(title,PdfStyles.valueStyle),
          pw.SizedBox(height:height),
          text(subTitle,PdfStyles.valueStyle),
        ]
    );
  }
  /// consumer details
  pw.Widget consumer(){
    return pw.Column(
        crossAxisAlignment:pw.CrossAxisAlignment.start,
        children:[
          pw.Text(widget.name),
          pw.SizedBox(height:5.h),
          pw.Text(widget.address),
          pw.SizedBox(height:5.h),
          pw.Text(widget.mobileNum),
          pw.SizedBox(height:5.h),
          pw.Text(widget.email),
          pw.SizedBox(height:5.h),
          pw.Text(widget.gstNum),
          pw.SizedBox(height:5.h),
          pw.Text(widget.desc),
        ]
    );
  }
  /// custom text
  pw.Widget text(String title,var textStyle){
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Text(title,style:textStyle),
    );
  }
  /// custom table row
  pw.TableRow tableRow( String title,String amount){
    return  pw.TableRow(
      children: [
        text(title,PdfStyles.labelStyle),
        text(amount,PdfStyles.valueStyle),
      ],
    );
  }
  /// signature
  pw.Widget signature(var signature){
    return   pw.Row(
        mainAxisAlignment:pw.MainAxisAlignment.end,
        children:[pw.Image(signature, height: 50.h),
        ]
    );
  }
}






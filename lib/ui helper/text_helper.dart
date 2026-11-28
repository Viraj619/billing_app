import 'dart:ui';
import 'package:pdf/widgets.dart'as pw;
import 'package:pdf/pdf.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

TextStyle mText18({FontWeight mFontWeight = FontWeight.bold,Color mColors=Colors.black}) {
  return TextStyle(fontSize:18.sp, fontWeight: mFontWeight,color:mColors);
}

TextStyle mText16({FontWeight mFontWeight = FontWeight.w700,Color mColors=Colors.black}) {
  return TextStyle(fontSize:16.sp, fontWeight: mFontWeight,color:mColors);
}

TextStyle mText15Heading({FontWeight mFontWeight = FontWeight.bold}) {
  return TextStyle(fontSize:15, fontWeight: mFontWeight,color:Colors.black);
}

TextStyle mText13({FontWeight mFontWeight = FontWeight.w700,Color mColors=Colors.black}) {
  return TextStyle(fontSize:14, fontWeight: mFontWeight,color:mColors);
}

TextStyle mText11({FontWeight mFontWeight = FontWeight.w500}) {
  return TextStyle(fontSize:11, fontWeight: mFontWeight,color:Colors.white);
}

/// pdf text style

class PdfStyles {
  static pw.TextStyle titleStyle = pw.TextStyle(
    fontSize:15,
    fontWeight: pw.FontWeight.bold,
    color: PdfColors.black,
  );

  static pw.TextStyle labelStyle = pw.TextStyle(
    fontSize:14.sp,
    fontWeight: pw.FontWeight.bold,
    color: PdfColors.black,
  );

  static pw.TextStyle valueStyle = pw.TextStyle(
    fontSize:12.sp,
    fontWeight: pw.FontWeight.bold,
    color: PdfColors.black,
  );
}
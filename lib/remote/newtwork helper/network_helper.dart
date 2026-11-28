import 'dart:io';
import 'package:billing/ui%20helper/widgets.dart';
import 'package:flutter/material.dart';

class NetworkHelper {
  static Future<bool> hasInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
  static void showNoInternetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: CustomHeadingText(text:"No Internet"),
        content: CustomHeadingText(text: "Please check your internet connection."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:  CustomHeadingText(text:"OK"),
          )
        ],
      ),
    );
  }
}




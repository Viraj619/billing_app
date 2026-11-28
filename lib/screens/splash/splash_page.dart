import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Ui helper/app_constance.dart';
import '../../database/local/db_helper.dart';
import '../../ui helper/text_helper.dart';
import '../../ui helper/widgets.dart';
import '../home/home_page.dart';
import '../login and signup/login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    final pref = await SharedPreferences.getInstance();
    final int userId = pref.getInt(DbHelper.LOGINKEY) ?? 0;

    final Widget nextPage =
    userId != 0 ? HomePage() : LoginPage();

    AppConstance.pushReplacement(context, nextPage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assert/icons/billing_logo.webp", height: 200.w, width: 200.w, fit: BoxFit.contain,),
            Height(height: 30.h),
            Text(
              "Easy way to monitor your expenses\n"
                  "Save your future by managing\n"
                  "your expenses right now",
              style: mText16(),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}


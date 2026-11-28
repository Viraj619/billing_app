import 'package:billing/screens/login%20and%20signup/singup_page.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Ui helper/app_constance.dart';
import '../../database/local/db_helper.dart';
import '../../ui helper/text_helper.dart';
import '../../ui helper/widgets.dart';
import '../home/home_page.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final FocusNode emailFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();
  final ValueNotifier<bool> _isHiddenNotifier = ValueNotifier(true);
  final _formKey = GlobalKey<FormState>();

  final RegExp regExp = RegExp(AppConstance.pattern);

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    _isHiddenNotifier.dispose();
    super.dispose();
  }
  ///  Validation Logic
  Future<void> _validateAndLogin(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final mDb = DbHelper.getInstance();

    final email = emailController.text.trim();
    final password = passController.text.trim();

    final check = await mDb.authentication(email, password);

    if (check) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => HomePage()),
            (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter valid Email or Password")),
      );
    }
  }
  /// Reusable text button
  Widget textButton(VoidCallback onTap, String title1, String title2) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 5.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title1, style: mText13()),
            SizedBox(width: 3.w),
            Text(title2, style: mText15Heading()),
          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xffF3F3F3),
        appBar: AppBar(
          backgroundColor: Colors.black,
          elevation: 0,
          leadingWidth: double.infinity,
          leading: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Login", style: mText16(mColors: Colors.white)),
                    Text("Sign in to continue back",
                        style: mText13(mColors: Colors.white)),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () async {
                    if (!await launchUrl(Uri.parse("https://www.youtube.com/"))) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Could not open link")),
                      );
                    }
                  },
                  icon: Image.asset("assert/icons/youtube.webp",
                    width: 40.w,
                    height: 40.h,
                  ),
                ),
              ],
            ),
          ),
        ),
        body: Center(
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              reverse: true,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Column(
                children: [
                  /// Email Field
                  CustomTextField(
                    controller: emailController,
                    hintText: 'Email',
                    label: 'Email',
                    icon: const Icon(Icons.email_outlined),
                    textInputType: TextInputType.emailAddress,
                    focusNode: emailFocus,
                    nextFocusNode: passwordFocus,
                    validation: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter valid Email";
                      } else if (!regExp.hasMatch(value)) {
                        return "Enter a valid Email";
                      }
                      return null;
                    },
                  ),
                  Height(),
                  ///Password Field
                  ValueListenableBuilder<bool>(
                    valueListenable: _isHiddenNotifier,
                    builder: (context, isHidden, _) {
                      return AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: CustomTextField(
                          controller: passController,
                          hintText: 'Password',
                          label: 'Password',
                          textInputType: TextInputType.visiblePassword,
                          focusNode: passwordFocus,
                          isVisible: isHidden,
                          obscuringCharacter: "*",
                          validation: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter valid password";
                            }
                            return null;
                          },
                          submitted: (_) async {
                            if (_formKey.currentState!.validate()) {
                              await _validateAndLogin(context);
                            }
                          },
                          icon: IconButton(
                            onPressed: () => _isHiddenNotifier.value =
                            !_isHiddenNotifier.value,
                            icon: Icon(isHidden
                                ? Icons.visibility
                                : Icons.visibility_off_outlined),
                          ),
                        ),
                      );
                    },
                  ),
                  Height(height:20.h,),
                  /// Login Button
                  AnimatedOpacity(
                    opacity: 1,
                    duration: const Duration(milliseconds: 250),
                    child: CustomAddButton(
                      onTap: () async {
                        if (_formKey.currentState!.validate()) {
                          await _validateAndLogin(context);
                        }
                      },
                      width: width / 1.25,
                      title: "Sign In",
                    ),
                  ),
                  Height(height:20.h,),
                  textButton(
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SignupPage()),
                    ),
                    "Don't have an account?",
                    "Sign up here.",
                  ),
                  Height(height: 20.h),
                  textButton(
                        () => launchUrl(Uri.parse("https://yourappsupportpage.com")),
                    "Need help?",
                    "Contact us.",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}



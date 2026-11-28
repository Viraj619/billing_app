/*
import 'package:billing/screens/home/setting/business/business_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../database/local/db_helper.dart';
import '../../database/local/models/user_model.dart';
import '../../ui helper/app_constance.dart';
import '../../ui helper/text_helper.dart';
import '../../ui helper/widgets.dart';
import 'login_page.dart';

class SingupPage extends StatelessWidget {
  TextEditingController  nameController=TextEditingController();

  TextEditingController  emailController=TextEditingController();

  TextEditingController  mobileController=TextEditingController();

  TextEditingController  passController=TextEditingController();

  FocusNode nameFocus = FocusNode();
  FocusNode emailFocus = FocusNode();
  FocusNode mobileFocus = FocusNode();
  FocusNode passFocus = FocusNode();

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    RegExp regExp =RegExp(AppConstance.pattern);
    RegExp phone =RegExp(AppConstance.phoneRegExp);
    return Scaffold(
      backgroundColor:const Color(0xffF3F3F3),
      appBar:AppBar(
        backgroundColor:Colors.black,
        leading:Padding(
          padding: EdgeInsets.only(left:10.w),
          child: Text("Sign Up",style:mText16(mColors:Colors.white),),
        ),
        leadingWidth:double.infinity,
      ),
      body: Center(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            physics:BouncingScrollPhysics(),
            reverse:true,
            child: Column(
              children: [
                CustomTextField(controller:nameController,
                  hintText:'User Name ',
                  label:'User Name ',
                  icon:const Icon(Icons.account_circle),
                  textInputType: TextInputType.text,
                  validation: (value){
                    if(value== null || value.isEmpty){
                      return "Enter valid User Name";
                    }else{
                      return null;
                    }
                  },
                  focusNode:nameFocus,
                  nextFocusNode:emailFocus,
                ),
                CustomTextField(controller:emailController,
                  hintText:'Email ',
                  label:'Email ',
                  icon:const Icon(Icons.email_outlined),
                  textInputType: TextInputType.emailAddress,
                  validation: (value){
                    if(value== null || value.isEmpty){
                      return "Enter valid Email";
                    }else if(!regExp.hasMatch(value)){
                      return "Enter the valid Email";
                    }
                  },
                  focusNode:emailFocus,
                  nextFocusNode:mobileFocus,
                ),
                CustomTextField(controller:mobileController,
                  hintText:'Mobile No ',
                  label:'Mobile No ',
                  icon:const Icon(Icons.phone),
                  textInputType: TextInputType.number,
                  validation: (value){
                    if(value== null || value.isEmpty){
                      return "Enter valid Mobile No";
                    }else if(!phone.hasMatch(value)){
                      return "Enter the valid Phone Number";
                    }
                  },
                  focusNode:mobileFocus,
                  nextFocusNode:passFocus,

                ),
                StatefulBuilder(builder:(context, setState) {
                  return CustomTextField(controller:passController,
                    hintText:'password',
                    label:'password',
                    textInputType: TextInputType.visiblePassword,
                    isVisible:AppConstance.isHidden,
                    validation: (value){
                      if(value== null || value.isEmpty){
                        return "Enter valid quantity";
                      }else{
                        return null;
                      }
                    },
                    obscuringCharacter:"*",
                    submitted:(value){
                      if (_formKey.currentState!.validate() || value!.trim().isNotEmpty) {
                        passController.text=value!.trim();
                        validation(context);
                      }
                      else{
                      }
                    },
                    focusNode:passFocus,
                    icon:IconButton(onPressed: (){
                      AppConstance. isHidden=!AppConstance.isHidden;
                      setState((){});
                    }, icon:AppConstance. isHidden?const Icon(Icons.visibility):const Icon(Icons.visibility_outlined)),
                  );
                },),
                Height(),
                /// sign up button
                CustomAddButton(onTap:()async{
                  if(_formKey.currentState!.validate()){
                    validation(context);
                  }
                }, width:MediaQuery.of(context).size.width/1.25, title:"Sign Up"),
                Height(),
              ],
            ),
          ),
        ),
      ),
    );
  }
  /// validation
  void validation(BuildContext context) async {
    FocusScope.of(context).unfocus();

    // Extra safety: DO NOT insert if email or phone format is wrong
    RegExp regExp = RegExp(AppConstance.pattern);
    RegExp phone = RegExp(AppConstance.phoneRegExp);

    if (!regExp.hasMatch(emailController.text.trim())) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Enter valid Email")));
      return;
    }

    if (!phone.hasMatch(mobileController.text.trim())) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Enter valid Phone Number")));
      return;
    }

    // Insert into DB only when everything is valid
    bool isCreated = await DbHelper.getInstance().addUser(
      newUser: UserModel(
        uName: nameController.text.trim(),
        uEmail: emailController.text.trim(),
        uPhoneNum: mobileController.text.trim(),
        uPass: passController.text.trim(),
        uIsPremium: false,
      ),
    );

    if (isCreated) {
      AppConstance.pushReplacement(context, BusinessPage(flag: 0));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Email already Exists !!!"),
          action: SnackBarAction(
            label: "Login now",
            onPressed: () {
              AppConstance.pushReplacement(context, LoginPage());
            },
          ),
        ),
      );
    }
  }

}





*/


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../Ui helper/app_constance.dart';
import '../../database/local/db_helper.dart';
import '../../database/local/models/user_model.dart';
import '../../ui helper/text_helper.dart';
import '../../ui helper/widgets.dart';
import '../home/setting/business/business_info.dart';
import '../login and signup/login_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  final FocusNode nameFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode mobileFocus = FocusNode();
  final FocusNode passFocus = FocusNode();

  bool _isPasswordHidden = true;

  final RegExp emailRegExp = RegExp(AppConstance.pattern);
  final RegExp phoneRegExp = RegExp(AppConstance.phoneRegExp);

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    passController.dispose();

    nameFocus.dispose();
    emailFocus.dispose();
    mobileFocus.dispose();
    passFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Sign Up", style: mText16(mColors: Colors.white)),
      ),
      body: Center(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                /// USER NAME
                CustomTextField(
                  controller: nameController,
                  hintText: 'User Name',
                  label: 'User Name',
                  icon: const Icon(Icons.account_circle),
                  textInputType: TextInputType.text,
                  focusNode: nameFocus,
                  nextFocusNode: emailFocus,
                  validation: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Enter valid User Name";
                    }
                    return null;
                  },
                ),

                /// EMAIL
                CustomTextField(
                  controller: emailController,
                  hintText: 'Email',
                  label: 'Email',
                  icon: const Icon(Icons.email_outlined),
                  textInputType: TextInputType.emailAddress,
                  focusNode: emailFocus,
                  nextFocusNode: mobileFocus,
                  validation: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Enter Email";
                    } else if (!emailRegExp.hasMatch(value.trim())) {
                      return "Enter valid Email";
                    }
                    return null;
                  },
                ),

                /// MOBILE
                CustomTextField(
                  controller: mobileController,
                  hintText: 'Mobile No',
                  label: 'Mobile No',
                  icon: const Icon(Icons.phone),
                  textInputType: TextInputType.number,
                  focusNode: mobileFocus,
                  nextFocusNode: passFocus,
                  validation: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Enter Mobile Number";
                    } else if (!phoneRegExp.hasMatch(value.trim())) {
                      return "Enter valid Phone Number";
                    }
                    return null;
                  },
                ),

                /// PASSWORD
                CustomTextField(
                  controller: passController,
                  hintText: 'Password',
                  label: 'Password',
                  textInputType: TextInputType.visiblePassword,
                  isVisible: _isPasswordHidden,
                  obscuringCharacter: "*",
                  focusNode: passFocus,
                  validation: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Enter Password";
                    } else if (value.trim().length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                  icon: IconButton(
                    icon: Icon(
                      _isPasswordHidden
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordHidden = !_isPasswordHidden;
                      });
                    },
                  ),
                ),

                Height(height: 20.h),

                /// SIGN UP BUTTON
                CustomAddButton(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      _registerUser();
                    }
                  },
                  width: MediaQuery.of(context).size.width / 1.25,
                  title: "Sign Up",
                ),

                Height(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// REGISTER USER
  Future<void> _registerUser() async {
    FocusScope.of(context).unfocus();

    final isCreated = await DbHelper.getInstance().addUser(
      newUser: UserModel(
        uName: nameController.text.trim(),
        uEmail: emailController.text.trim(),
        uPhoneNum: mobileController.text.trim(),
        uPass: passController.text.trim(),
        uIsPremium: false,
      ),
    );

    if (!mounted) return;

    if (isCreated) {
      AppConstance.pushReplacement(
        context,
        BusinessPage(flag: 0),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Email already exists"),
          action: SnackBarAction(
            label: "Login",
            onPressed: () {
              AppConstance.pushReplacement(context, LoginPage());
            },
          ),
        ),
      );
    }
  }
}


import 'package:billing/Ui%20helper/app_constance.dart';
import 'package:billing/screens/home/setting/business/business_info.dart';
import 'package:billing/screens/home/setting/contact%20us/contact_us.dart';
import 'package:billing/screens/home/setting/plans/plans_page.dart';
import 'package:billing/screens/home/setting/profile/profile_page.dart';
import 'package:billing/screens/login%20and%20signup/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../ui helper/widgets.dart';

class SettingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar:AppBar(
          backgroundColor:Colors.black,
          leadingWidth:200.w,
          leading:TitleContainer(title:"Setting",onTap:(){Navigator.pop(context);}, icon:const SizedBox())),
      body:SingleChildScrollView(
        child: Column(
          children: [
            CustomLable(title:"Account", height:50.h),
            Height(),
            /// profile button
            CustomRowButton(mIcon:Icon(Icons.account_circle), text:"Profile", onTap:(){
              AppConstance.navigatePush(context,ProfilePage());
            }),
            Height(),
            /// business button
            CustomRowButton(mIcon:Icon(Icons.business), text:"Business", onTap:(){
              AppConstance.navigatePush(context,BusinessPage(flag:1,));
            }),
            Height(),
            /// log out button
            CustomRowButton(mIcon:Icon(Icons.logout), text:"Log Out", onTap:()async{
              SharedPreferences pref= await SharedPreferences.getInstance();
              await pref.clear();
              AppConstance.pushReplacement(context,LoginPage());
            }),
            CustomLable(title:"Subscription", height:50.h),
            CustomRowButton(mIcon:Icon(Icons.stacked_bar_chart), text:"Subscription", onTap:(){
              AppConstance.navigatePush(context,PlansPage());
            }),
            CustomLable(title:"Support", height:50.h),
            Height(),
            CustomRowButton(mIcon:Icon(Icons.headset_mic_outlined), text:"Contact us", onTap:(){
              AppConstance.navigatePush(context,ContactUsPage());
            }),
            CustomRowButton(mIcon:Icon(Icons.headset_mic_outlined), text:"Chat With Support Team", onTap:(){AppConstance.whatsApp(context);}),
          ],
        ),
      ),
    );
  }
}

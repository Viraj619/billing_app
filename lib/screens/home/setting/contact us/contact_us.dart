import 'package:billing/Ui%20helper/app_constance.dart';
import 'package:billing/ui%20helper/text_helper.dart';
import 'package:billing/ui%20helper/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsPage extends StatelessWidget {
  const ContactUsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar: AppBar(
        title:Text("Contact Us",style:mText16(mColors:Colors.white),),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              /// COMPANY CARD
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.w),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10.w,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: Column(
                  children: [
                    ///  Company logo
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15.w),
                      child: Image.network("https://www.shutterstock.com/image-vector/one-side-luxury-clean-style-600nw-2534656399.jpg",
                        height: 100.w,
                        width: 150.w,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Height(),
                    Text("Mi Tech Vision Software Solutions",style:mText18(),),
                    Height(),
                    Text("We are always happy to help you.",style:mText13(mColors:Colors.grey,mFontWeight:FontWeight.normal)),
                  ],
                ),
              ),
              Height(height: 20.h),
              /// CONTACT DETAILS CARD
              Card(
                elevation:10,
                color:Colors.white,
                child: Padding(
                  padding:  EdgeInsets.all(10.0.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      contactRow(
                        icon: Icons.email_rounded,
                        title: "Email",
                        value: "mitech@gmail.com",
                        onTap: () async {
                          final Uri emailUri = Uri(
                            scheme: 'mailto',
                            path: 'mitech@gmail.com',
                          );
                          if (await canLaunchUrl(emailUri)) {
                            await launchUrl(
                              emailUri,
                              mode: LaunchMode.externalApplication,
                            );
                          } else {
                            SnackbarHelper.error(context, "Cannot open email app");
                          }
                        },
                      ),

                      Divider(height: 10.h),
                      contactRow(
                        icon: Icons.phone_rounded,
                        title: "Phone",
                        value: "+91 9876543210",
                        onTap: () async {
                          final Uri phoneUri = Uri(scheme: 'tel', path: '+919876543210');
                          if (await canLaunchUrl(phoneUri)) {
                            await launchUrl(phoneUri);
                          } else {
                            SnackbarHelper.error(context,"Cannot open Dialer");
                          }
                        },
                      ),
                      Divider(height:10.h),
                    ],
                  ),
                ),
              ),
              Height(height: 20.h),
              /// CONTACT FORM (Optional)
              CustomAddButton(onTap:(){
                AppConstance.whatsApp(context);
              }, width:MediaQuery.of(context).size.width/1.25, title:"Chat on WhatsApp")
            ],
          ),
        ),
      ),
    );
  }
  /// custom widget
  Widget contactRow({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 30.dg, color: Colors.black),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: mText13(
                      mColors: Colors.grey,
                      mFontWeight: FontWeight.normal,
                    ),
                  ),
                  Height(),
                  Text(value, style: mText16()),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

}

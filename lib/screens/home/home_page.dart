import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../ui helper/app_constance.dart';
import '../../ui helper/text_helper.dart';
import '../../ui helper/widgets.dart';
import '../selector/select_page.dart';
import 'genral/genral_page.dart';
import 'genral/terms and condition/condition_page.dart';
import 'setting/business/business_info.dart';
import 'setting/setting_page.dart';
import '../../screens/login and signup/user bloc/user_bloc.dart';
import '../../screens/login and signup/user bloc/user_state.dart';
import '../../screens/login and signup/user bloc/user_event.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final String youTubeUrl = "https://www.youtube.com/";
  @override
  void initState() {
    super.initState();
    context.read<UserBloc>().add(FetchUser());
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child:Scaffold(
        backgroundColor: const Color(0xffF3F3F3),
        body:CustomScrollView(
          slivers: [
            SliverAppBar(
        backgroundColor: const Color(0xffF3F3F3),
        expandedHeight: 200.h,
        automaticallyImplyLeading: false,
        flexibleSpace: FlexibleSpaceBar(
          stretchModes: const [
            StretchMode.zoomBackground,
            StretchMode.blurBackground,
          ],
          background: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical:10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    BlocBuilder<UserBloc, UserState>(
                      builder: (context, state) {
                        if (state is UserLoadedState) {
                          var data = state.mUserModel;
                          return Text(
                            "Welcome\n${data[0].uName}",
                            style: mText18(),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                    const Spacer(),
                    GestureButton(
                      onTap: () async {
                        try {
                          if (await canLaunchUrl(Uri.parse(youTubeUrl))) {
                            await launchUrl(Uri.parse(youTubeUrl));
                          } else {
                            SnackbarHelper.error(context,"Cannot open YouTube");
                          }
                        } catch (e) {
                          SnackbarHelper.error(context,e.toString());
                        }
                      },
                      image: "assert/icons/youtube.webp",
                    ),
                    SizedBox(width: 10.w),
                    GestureButton(
                      onTap: () {
                        AppConstance.navigatePush(context, SettingPage());
                      },
                      image: "assert/icons/settings.webp",
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                CustomHeadingText(text: "Manage"),
                SizedBox(
                  height: 75.w,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: AppConstance.homeHorizontal.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 9.w),
                        child: CustomCard(
                          height: 70.w,
                          width: 70.w,
                          onTap: () => navigationManage(index, context),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                AppConstance.homeHorizontal[index]["image"],
                                width: 30.w,
                                height: 30.w,
                              ),
                              SizedBox(height: 5.h),
                              Text(
                                AppConstance.homeHorizontal[index]['title'],
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

        ),

            ),
            /// Discover Section with SliverGrid
            SliverToBoxAdapter(
              child: Container(
                  decoration:BoxDecoration(
                    borderRadius:BorderRadius.vertical(top:Radius.circular(25.w)),
                    border:Border(top:BorderSide(color:Colors.black.withOpacity(0.7),width:5.w))
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left:10.w,top:10.h),
                    child: CustomHeadingText(text: "Discover"),
                  )),
            ),
            /// Discover Section
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w,),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 1,
                        crossAxisSpacing: 5.r,
                        mainAxisSpacing: 5.r,
                      ),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: AppConstance.homeList.length,
                      itemBuilder: (context,index) {
                        return CustomCard(
                          height: 50.w,
                          width: 50.w,
                          onTap: () => navigation(index,context),
                          child: Padding(
                            padding: EdgeInsets.all(15.r),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  AppConstance.homeList[index]["image"],
                                  width: 50.w,
                                  height: 50.w,
                                ),
                                SizedBox(height: 5.h),
                                CustomHeadingText(
                                  text: AppConstance.homeList[index]['title'],
                                ),
                                SizedBox(height: 5.h),
                                Text(
                                  AppConstance.homeList[index]['subtitle'],
                                  style:mText13(mColors: Colors.black54,mFontWeight: FontWeight.w100,)
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    Height(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  /// WhatsApp
  Future<void> whatsApp(BuildContext context) async {
    const contactNumber = '+917284065329';
    final androidUrl = "whatsapp://send?phone=$contactNumber&text=Need help";
    final iosUrl = "https://wa.me/$contactNumber?text=${Uri.parse("Need help")}";
    if (Platform.isAndroid) {
      await launchUrl(Uri.parse(androidUrl));
    } else if (Platform.isIOS) {
      await launchUrl(Uri.parse(iosUrl));
    }else{
      SnackbarHelper.warning(context,"WhatsApp not Supported on this Device");
    }
  }
  /// Manage navigation
  void navigationManage(int index, BuildContext context) {
    switch (index) {
      case 0:
        AppConstance.navigatePush(context, BusinessPage(flag: 1));
        break;
      case 1:
        AppConstance.navigatePush(context, SelectorPage(flag: 1));
        break;
      case 2:
        AppConstance.navigatePush(context, SelectorPage(flag: 2));
        break;
      case 3:
        AppConstance.navigatePush(context, ConditionPage(flag: 3));
        break;
    }
  }
  /// Discover navigation
  void navigation(int index, BuildContext context) {
    switch (index) {
      case 0:
        AppConstance.navigatePush(context, GeneralPage(flag: 3));
        break;
      case 1:
        AppConstance.navigatePush(context, SelectorPage(flag: 3));
        break;
      case 2:
        AppConstance.navigatePush(context, GeneralPage(flag: 4));
        break;
      case 3:
        AppConstance.navigatePush(context, SelectorPage(flag: 4));
        break;
      case 4:
        AppConstance.navigatePush(context, SelectorPage(flag: 5));
        break;
      case 5:
        AppConstance.navigatePush(context, SelectorPage(flag: 6));
        break;
      case 6:
        AppConstance.navigatePush(context, SelectorPage(flag: 7));
        break;
      case 7:
        AppConstance.navigatePush(context, SelectorPage(flag: 8));
        break;
      case 8:
        AppConstance.navigatePush(context, SettingPage());
        break;
      case 9:
        whatsApp(context);
        break;
    }
  }
}




import 'package:billing/ui%20helper/app_constance.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../ui helper/widgets.dart';
import '../../../login and signup/login_page.dart';
import '../../../login and signup/user bloc/user_bloc.dart';
import '../../../login and signup/user bloc/user_event.dart';
import '../../../login and signup/user bloc/user_state.dart';

class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<UserBloc>().add(FetchUser());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar:AppBar(
          backgroundColor:Colors.black,
          leadingWidth:200.w,
          leading:TitleContainer(title:"Profile",onTap:(){Navigator.pop(context);}, icon:const SizedBox())),
      body:Column(
        children: [
          Height(),
          /// profile logo
          Image.asset("assert/icons/customer.webp",width:100.w,height:100.w,),
          Height(),
          BlocBuilder<UserBloc,UserState>(builder:(context, state){
            if(state is UserLoadingState){
              return CustomCircularIndigation(colors:Colors.black,);
            }
            if(state is UserErrorState){
              return CenterTextError(error:state.error);
            }
            if(state is UserLoadedState){
              var user=state.mUserModel;
              return SizedBox(
                height:300.h,
                child: ListView.builder(
                  physics:const NeverScrollableScrollPhysics(),
                  itemCount: user.length,
                  itemBuilder:(context, index) {
                    var data= user[index];
                    return  Column(
                      children: [
                        CustomContainer(title:data.uName),
                        Height(),
                        CustomContainer(title:data.uEmail),
                        Height(),
                        CustomContainer(title:data.uPhoneNum),
                      ],
                    );
                  },),
              );
            }
            return const SizedBox();
          },),
          CustomAddButton(onTap:()async{SharedPreferences pref= await SharedPreferences.getInstance();
          await pref.clear();
          AppConstance.pushReplacement(context,LoginPage());
          }, width:MediaQuery.of(context).size.width/1.25, title:"Log Out"),
        ],
      ),
    );
  }
}

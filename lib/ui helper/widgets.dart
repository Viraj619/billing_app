import 'package:billing/ui%20helper/text_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/home/genral/payment details/payment details.dart';

class NoHandleSelectionControls extends MaterialTextSelectionControls {
  @override
  Widget buildHandle(
      BuildContext context,
      TextSelectionHandleType type,
      double textLineHeight, [
        VoidCallback? onTap,
      ]) {
    // Remove the selection handle
    return const SizedBox.shrink();
  }
}

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String label;
  final TextInputType textInputType;
  final String? Function(String?)? validation;
  final Function(String?)? submitted;
  final bool isVisible;
  final bool Lines;
  final String obscuringCharacter;
  final Widget? icon;

  /// For smooth keyboard navigation
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.hintText,
    required this.label,
    required this.textInputType,
     this.validation,
    this.submitted,
    this.icon,
    this.isVisible = false,
    this.Lines = false,
    this.obscuringCharacter = "*",
    this.focusNode,
    this.nextFocusNode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        cursorColor: Colors.black,
        selectionControls: NoHandleSelectionControls(),
        validator: validation,
        keyboardType: textInputType,
        obscureText: isVisible,
        maxLines: Lines ? 5 : 1,
        obscuringCharacter: obscuringCharacter,
        textInputAction:
        nextFocusNode != null ? TextInputAction.next : TextInputAction.done,
        /// Smooth focus shifting
        onFieldSubmitted: (value) {
          if (nextFocusNode != null) {
            FocusScope.of(context).requestFocus(nextFocusNode);
          } else {
            FocusScope.of(context).unfocus();
          }
          submitted?.call(value);
        },
        decoration: InputDecoration(
          hintText: hintText,
          labelText: label,
          suffixIcon: icon,
          hintStyle: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w400,color:Colors.black),
          labelStyle: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w400,color:Colors.black),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.w),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.w),
            borderSide: const BorderSide(color: Colors.black, width: 2),
          ),
        ),
      ),
    );
  }
}

class CustomDropdown extends StatelessWidget {
  final List<String> menu;
  final String hintText;
  final String? Function(String?) validator;
  final void Function(String?) onSelected;
  final String? value;

  const CustomDropdown({
    super.key,
    required this.menu,
    required this.hintText,
    required this.validator,
    required this.onSelected,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: validator,
      initialValue: value,
      builder: (state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height:53.h,
              width:330.w,
              decoration:BoxDecoration(
                border:Border.all(strokeAlign:BorderSide.strokeAlignOutside),
                color:const Color(0xffF3F3F3) ,
                borderRadius:BorderRadius.circular(15.w),
              ),
              child: Padding(
                padding:  EdgeInsets.only(left:10.w),
               child:DropdownMenu(
                 initialSelection: value,
                 inputDecorationTheme: const InputDecorationTheme(
                   border: InputBorder.none,
                 ),
                 menuStyle: const MenuStyle(
                   backgroundColor: WidgetStatePropertyAll(Colors.white),
                   fixedSize: WidgetStatePropertyAll(
                     Size(300, double.infinity),
                   ),
                 ),
                 width: 325.w,
                 hintText: hintText,
                 textStyle: mText15Heading(mFontWeight: FontWeight.normal),
                 dropdownMenuEntries: menu
                     .map((e) => DropdownMenuEntry(value: e, label: e))
                     .toList(),
                 onSelected: (v) {
                   state.didChange(v);
                   onSelected(v);
                 },
               ),
              ),
            ),
            /// error text
            if (state.hasError)
              Padding(
                padding: EdgeInsets.only(left: 10.w, top: 4.h),
                child: Text(
                  state.errorText ?? "",
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              )
          ],
        );
      },
    );
  }
}

class CustomButton extends StatelessWidget{
  VoidCallback onTap;
  String title;
  CustomButton({required this.onTap,required this.title,});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 20.w,vertical:5.h),
      child: GestureDetector(
        onTap:(){
          onTap();
        },
        child: Container(
          height:60.h,
          decoration:BoxDecoration(
            color:Colors.grey.withOpacity(0.2),
            borderRadius:BorderRadius.circular(20.w),
          ),
          child:Padding(
            padding:  EdgeInsets.symmetric(horizontal:15.w),
            child: Row(
              mainAxisAlignment:MainAxisAlignment.spaceBetween,
              children: [
                Text(title,style:mText15Heading(),),
                Container(
                  width:30.w,
                  height:30.w,
                  decoration:BoxDecoration(
                    color:Colors.black,
                    borderRadius:BorderRadius.circular(10),
                  ),
                  child:Center(
                    child:Icon(Icons.add,size:25.dg,color:Colors.white,),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CalTax extends StatelessWidget {
  VoidCallback onTap;
  String TotalText;
  String AmountDue;
  var child;
  String subtotal;
  String total;
  CalTax({required this.onTap, this.TotalText="", this.AmountDue="", this.subtotal="", this.total="",required this.child});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal:20.w),
      child:Card(
        elevation:20,
        color:Colors.black,
        shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(30.w)),
        child:Padding(
          padding:  EdgeInsets.symmetric(horizontal:20.w,vertical:5.h),
          child: Row(
            mainAxisAlignment:MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment:CrossAxisAlignment.start,
                children: [
                  Text(TotalText,style:mText13(mColors:Colors.white),),
                  Text("$subtotal",style:mText13(mColors:Colors.white),),
                ],
              ),
              Column(
                crossAxisAlignment:CrossAxisAlignment.start,
                children: [
                  Text(AmountDue,style:mText13(mColors:Colors.white),),
                  Text("$total",style:mText13(mColors:Colors.white),),
                ],
              ),
              TextButton(onPressed:(){
                onTap();
              },style:TextButton.styleFrom(backgroundColor:Colors.white,foregroundColor:Colors.black),child:child),
            ],
          ),
        ),
      ),
    );
  }
}

class editContainer extends StatelessWidget{
  VoidCallback onTap;
  var child;
  editContainer({required this.onTap,required this.child});
  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: (){
        onTap();
      },
      child: Stack(
        children: [
          Container(
            width:100.w,
            height:100.w,
            decoration:BoxDecoration(
                borderRadius:BorderRadius.circular(20.w),
                color:Colors.black,
            ),
            child:child),
          Positioned(
            left:80,
            top:-2,
            child: Container(
                width:20,
                height:20,
                decoration:BoxDecoration(
                    color:Colors.white,
                    shape:BoxShape.circle,
                    border:Border.all(color:Colors.black)
                ),
                child: Icon(Icons.edit,size:15,)),
          )
        ],
      ),
    );
  }
}

class CenterText extends StatelessWidget {
  String title;
  CenterText({required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(title,style:TextStyle(color:Colors.white),textAlign:TextAlign.center,),);
  }
}

class CustomAddButton extends StatelessWidget{
  VoidCallback onTap;
  String title;
  double width;
  CustomAddButton({required this.onTap,required this.width,required this.title, SizedBox? child});
  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap:(){
        onTap();
      },
      child: Container(
        width:width,
        height:55,
        decoration:BoxDecoration(
          color:Colors.black,
          borderRadius:BorderRadius.circular(10),
        ),
        child:Center(child:Text(title,style:mText18(mColors:Colors.white),),),
      ),
    );
  }
}

class TitleContainer extends StatelessWidget{
  VoidCallback onTap;
  String title;
  var icon;
  TitleContainer({required this.title, required this.onTap, required this.icon});
  @override
  Widget build(BuildContext context) {
    return Container(
      child:Row(
        children: [
          IconButton(onPressed:(){
            onTap();
          }, icon:Icon(Icons.arrow_back_ios_new_rounded,size:25.dg,color:Colors.white,)),
          Text(title,style:mText16(mColors:Colors.white),),
          const Spacer(),
          icon
        ],
      ),
    );
  }
}

class CustomPayment extends StatelessWidget {
  var child;
  CustomPayment({required this.child});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        crossAxisAlignment:CrossAxisAlignment.start,
        children: [
          SizedBox(height:3.h,),
          GestureDetector(
              onTap:(){
                Navigator.pushReplacement(context,MaterialPageRoute(builder:(context) =>PaymentDetails()));
              },
              child:child),
          Divider(),
          SizedBox(height:5.h,)
        ],
      ),
    );
  }
}

class RowButton extends StatelessWidget {
  String title;
  String subTitle;
  RowButton({required this.title,required this.subTitle});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap:(){
          Navigator.pushReplacement(context,MaterialPageRoute(builder:(context) =>PaymentDetails()));
        },
        child: Row(children: [Text(title,style:mText15Heading(),), Spacer(), Text(subTitle,style:mText15Heading(mFontWeight:FontWeight.normal),)],));
  }
}

class Details extends StatelessWidget{
  VoidCallback onTap;
  String id, date, companyName, name, phone, total, desc, tax;
  bool companyLoad, desLoad, mobileLoad, dateLoad, quotationLoad, totalLoad, taxLoad;

  Details({ this.id="", this.date="", this.companyName="",required this.name,required this.onTap,this.phone="",this.totalLoad=false,this.total="",this.tax="", this.desc="",this.companyLoad=false,this.dateLoad=false,this.desLoad=false,this.mobileLoad=false,this.quotationLoad=false,this.taxLoad=false});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:(){
        onTap();
      },
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal:5.w,vertical:0.h),
        child: Card(
          color:Colors.white,
          child:Padding(
            padding:  EdgeInsets.all(10.w),
            child: Row(
              mainAxisAlignment:MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment:CrossAxisAlignment.start,
                  children: [
                    CustomText(text:"Name : $name"),
                    companyLoad==true? CustomText(text:"company : $companyName"): const SizedBox(),
                    desLoad==true? CustomText(text:"Desc : $desc"):const SizedBox(),
                    mobileLoad== true? CustomText(text:"phone : $phone"):const SizedBox(),
                  ],
                ),

                Column(
                  crossAxisAlignment:CrossAxisAlignment.start,
                  children: [
                    quotationLoad== true? CustomText(text:id):const SizedBox(),
                    dateLoad==true ? CustomText(text:"date: $date"):const SizedBox(),
                    totalLoad==true? CustomText(text:"Total : \u{20B9}$total"):const SizedBox(),
                    taxLoad==true? CustomText(text:"Tax : $tax"):const SizedBox(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GestureButton extends StatelessWidget{
  VoidCallback onTap;
  String image;
  GestureButton({required this.onTap,required this.image});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:(){
        onTap();
      },
      child: Card(
        color:Colors.white,
        child: Padding(
          padding:  EdgeInsets.all(10.w),
          child: SizedBox(
            width:25.w,
            height:25.w,
            child:Image.asset(image,width:15.w,height:15.w,fit:BoxFit.cover,),
          ),
        ),
      ),
    );
  }
}

class CustomHeadingText extends StatelessWidget{
  String text;
  var mStyle;
  var mFontBold;
  CustomHeadingText({required this.text, this.mStyle,});
  @override
  Widget build(BuildContext context) {
    return Text(text,style:mStyle=mText15Heading(),);
  }
}

class CustomText extends StatelessWidget{
  String text;
  var mStyle;
  var mFontBold;
  CustomText({required this.text, this.mStyle,});
  @override
  Widget build(BuildContext context) {
    return Text(text,style:mStyle=mText15Heading(mFontWeight:FontWeight.normal),);
  }
}

class Height extends StatelessWidget {
  double height;
  Height({ this.height=10});
  @override
  Widget build(BuildContext context) {
    return SizedBox(height:height.h,);
  }
}

class CustomCard extends StatelessWidget {
  VoidCallback onTap;
  double height;
  double width ;
  var child;
  CustomCard({required this.height,required this.width,required this.onTap,required this.child,});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:(){
        onTap();
      },
      child: SizedBox(
        width:width,
        height:height,
        child:Card(
          elevation:8,
          color:Colors.white,
          child:child,
        ),
      ),
    );
  }
}

class CustomCircularIndigation extends StatelessWidget {
  final Color colors;

  const CustomCircularIndigation({super.key, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 25.w,
        height: 25.w,
        child: CircularProgressIndicator(
          color: colors,
          strokeWidth: 3,
        ),
      ),
    );
  }
}

class CustomLable extends StatelessWidget {
  String title,subttitle;
  bool isNeed;
  double height;
  CustomLable({required this.title,required this.height,this.subttitle="",this.isNeed=false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width:double.infinity,
      height:height,
      color:Colors.grey.shade500,
      child:Padding(
        padding:  EdgeInsets.symmetric(horizontal:10.w,vertical:10.h),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            Text(title,style:mText15Heading(),),
            isNeed? Text(subttitle,style:mText13(),): const SizedBox(),
          ],
        ),
      ),
    );
  }
}

class CustomCardDelete extends StatelessWidget{
  String title,subttitle,gst;
  VoidCallback onTap;

  CustomCardDelete({required this.title,required this.subttitle,this.gst="",required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Card(
      color:Colors.white,
      child: ListTile(
        title: Text(title),
        subtitle: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            Text(subttitle),
            Text(gst)
          ],
        ),
        trailing: IconButton(onPressed:(){
              onTap();
            }, icon:const Icon(Icons.delete,size:25,)),

      ),
    );
  }
}

class CenterTextError extends StatelessWidget{
  String error;
  CenterTextError({super.key, required this.error});
  @override
  Widget build(BuildContext context) {
    return Center(child:Text(error,style:mText16(),),);
  }
}

class CustomContainer extends StatelessWidget{
  String title;
  CustomContainer({required this.title});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal:10.w),
      child: Container(
        width:double.infinity,
        height: 60.h,
        decoration:BoxDecoration(
            borderRadius:BorderRadius.circular(15),
            border:Border.all(color:Colors.black,width:2)
        ),
        child:Padding(
          padding:  EdgeInsets.all(10.w),
          child: Text(title,style:mText16(),),
        ),
      ),
    );
  }
}

class CustomCheckBox extends StatelessWidget{
 String condition;
 bool value;
 final ValueChanged<bool?> onChanged;

 CustomCheckBox({required this.condition,required this.value,required this.onChanged});
  @override
  Widget build(BuildContext context) {
    return  CheckboxListTile(
      title: Text(condition),
      value: value,
      onChanged: (val) {
        onChanged(val);
      },
      activeColor: Colors.black,
    );
  }
}

class CustomRowButton extends StatelessWidget {
  VoidCallback onTap;
  String text;
  var mIcon;
  CustomRowButton({required this.mIcon,required this.text,required this.onTap,});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap:(){
            onTap();
            },
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal:5.w),
                child: Row(
                  children: [
                    mIcon,
                    SizedBox(width:5.w,),
                    Text(text,style:mText16(),),
                    Spacer(),
                    Icon(Icons.navigate_next,size:30.dg,)
                  ],
                ),
              ),
            ],
          ),
        ),
        Divider(color:Colors.grey,)
      ],
    );
  }
}

class LogoShow extends StatelessWidget {
  var image;
  LogoShow({required this.image});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:EdgeInsets.all(5.w),
      child: SizedBox(
        child:image,),
    );
  }
}

class CustomWillPop extends StatelessWidget {
  final Widget child;
  final Future<bool> Function()? onBack;

  const CustomWillPop({
    super.key,
    required this.child,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onBack ??
              () async {
                // GenerateButtonRowState.clearList();
            return true; // default allow back
          },
      child: child,
    );
  }
}

class CustomAnimation extends StatelessWidget{
  var child;
  CustomAnimation({required this.child});
  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 400),
      opacity: 1,
      child:child,
    );
  }
}

class SnackbarHelper {
  /// Show a simple message
  static void show(BuildContext context, String message, {Color backgroundColor = Colors.black}) {
    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: backgroundColor,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  /// Show success message
  static void success(BuildContext context, String message) {
    show(context, message, backgroundColor: Colors.green);
  }

  /// Show error message
  static void error(BuildContext context, String message) {
    show(context, message, backgroundColor: Colors.red);
  }

  /// Show warning message
  static void warning(BuildContext context, String message) {
    show(context, message, backgroundColor: Colors.orange);
  }
}










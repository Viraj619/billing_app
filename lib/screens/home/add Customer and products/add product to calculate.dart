import 'package:billing/screens/home/add%20Customer%20and%20products/product%20bloc/product%20bloc.dart';
import 'package:billing/screens/home/add%20Customer%20and%20products/product%20bloc/product%20event.dart';
import 'package:billing/ui%20helper/app_constance.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import '../../../database/local/models/product_model.dart';
import '../../../ui helper/widgets.dart';
import '../genral/genral_page.dart';

class AddQuatationPage extends StatefulWidget {
  int sno,index;
  String name,prices,unit,tax,desc,hsn;
  /// cunstructor
  AddQuatationPage({required this.sno,required this.name,required this.prices,required this.unit,required this.index, this.hsn="",
    required this.tax,required this.desc,});

  @override
  State<AddQuatationPage> createState() => _AddQuatationPageState();
}

class _AddQuatationPageState extends State<AddQuatationPage> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController productNameController = TextEditingController();

  TextEditingController priceController = TextEditingController();

  TextEditingController measureController = TextEditingController();

  TextEditingController taxController = TextEditingController();

  TextEditingController decController = TextEditingController();

  @override
  void initState() {
    super.initState();
    productNameController = TextEditingController(text: widget.name);
    priceController = TextEditingController(text: widget.prices);
    measureController = TextEditingController(text: widget.unit);
    taxController = TextEditingController(text: widget.tax);
    decController = TextEditingController(text: widget.desc);
  }
  @override
  void dispose() {
    productNameController.dispose();
    priceController.dispose();
    measureController.dispose();
    taxController.dispose();
    decController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final flag = context.watch<GeneralState>().genralIndex;
     return CustomWillPop(
         onBack:()async{
           context.read<GeneralState>().removeAllProduct();
           context.read<GeneralState>().removeCustomer();
           return true;
         },
         child:Scaffold(
       backgroundColor:const Color(0xffF3F3F3),
       appBar:AppBar(
         backgroundColor:Colors.black,
         leadingWidth:double.infinity,
         leading:TitleContainer(title:flag==3?"Make Quotation":flag==4?"Make Invoice":flag==5?"Make Purchase Order":flag==6?"Make Proforma Invoice":flag==7?"Make Delivery Note":flag==8?"Make Receipt":"Make Quotation", onTap:(){Navigator.pop(context);},icon:const SizedBox(),),),
       body:SingleChildScrollView(
         child: Column(
           children: [
             Form(
               key: _formKey,
               child: Column(
                 children: [
                   /// item text field
                   CustomTextField(controller:productNameController,
                     hintText:'Product Name',
                     label:"Product",
                     textInputType: TextInputType.name,
                     validation: (value){
                       if(value== null || value.isEmpty){
                         return "Enter valid Product Name";
                       }else{
                         return null;
                       }
                     },
                     submitted: (_){
                       if (_formKey.currentState!.validate()) {
                         FocusScope.of(context).nextFocus();
                       }
                       return null;
                     }
                     ,),
                   CustomTextField(controller:measureController,
                     hintText:'Unit Of Measure(SET,KG etc)',
                     label:'Quantity',
                     textInputType: TextInputType.number,
                     validation: (value){
                       if(value== null || value.isEmpty){
                         return "Enter valid Unit";
                       }else{
                         return null;
                       }
                     },
                     submitted: (_){
                       if (_formKey.currentState!.validate()) {
                         FocusScope.of(context).nextFocus();
                       }
                       return null;
                     },),
                   CustomTextField(controller: priceController,
                     hintText:'Price',
                     label:'Price',
                     textInputType: TextInputType.number,
                     validation: (value){
                       if(value== null || value.isEmpty){
                         return "Enter valid Price";
                       }else{
                         return null;
                       }
                     },
                     submitted: (_){
                       if (_formKey.currentState!.validate()) {
                         FocusScope.of(context).nextFocus();
                       }
                     },),
                   CustomTextField(controller:taxController,
                     hintText:'Tax',
                     label:"TAX (IN %)",
                     textInputType: TextInputType.number,
                     validation: (value){
                       if(value== null || value.isEmpty){
                         return "Enter valid Tax";
                       }else{
                         return null;
                       }
                     },
                     submitted: (_){
                       if (_formKey.currentState!.validate()) {
                         FocusScope.of(context).nextFocus();
                       }
                     },),
                   CustomTextField(controller:decController,
                     hintText:"Description",
                     label:"Description",
                     textInputType: TextInputType.name,
                     validation: (value){
                       if(value== null || value.isEmpty){
                         return "Enter valid Description";
                       }else{
                         return null;
                       }
                     },
                     submitted: (_){
                       if (_formKey.currentState!.validate()) {
                         FocusScope.of(context).nextFocus();
                       }
                     },),
                 ],
               ),
             ),
           ],
         ),
       ),

       floatingActionButtonLocation:FloatingActionButtonLocation.centerFloat,
       /// add button
       floatingActionButton:CustomAddButton(onTap:() {
         if(_formKey.currentState!.validate()){
           /// navigation
           navigation( context,flag);
           context.read<ProductBloc>().add(UpdateProduct(updateModel:ProductModel(bProductName:productNameController.text, bPrice:num.parse(priceController.text), bUnit:measureController.text, bTax:num.parse(taxController.text), bDec:decController.text, bHsn:widget.hsn), id:widget.sno));
           context.read<GeneralState>().updateProductAtIndex(
             widget.index,
             Products(
               name: productNameController.text,
               qty: int.tryParse(measureController.text)?? 0,
               price: double.tryParse(priceController.text) ?? 0,
               tax: double.tryParse(taxController.text) ?? 0,
               desc: decController.text,
             ),
           );
         }
       }, width:MediaQuery.of(context).size.width/1.25, title:flag==3?"Add To Quotation":flag==4?"Add To Invoice":flag==5?"Add To Purchase Order":flag==6?"Add To Proforma Invoice":flag==7?"Add To Delivery Note":flag==8?"Add To Receipt":"Add To Quotation"),
     ));
  }

  /// navigation
  void navigation(BuildContext context,int flag){

    if(flag==2){
      AppConstance.pushReplacement(context,GeneralPage(flag:3));
    }
    if(flag==3){
      AppConstance.pushReplacement(context,GeneralPage(flag:3));
    }
    if(flag==4){
      AppConstance.pushReplacement(context,GeneralPage(flag:4));
    }
    if(flag==5){
      AppConstance.pushReplacement(context,GeneralPage(flag:5));
    }
    if(flag==6){
      AppConstance.pushReplacement(context,GeneralPage(flag:6));
    }
    if(flag==7){
      AppConstance.pushReplacement(context,GeneralPage(flag:7));
    }
    if(flag==8){
      AppConstance.pushReplacement(context,GeneralPage(flag:8));
    }
  }
}







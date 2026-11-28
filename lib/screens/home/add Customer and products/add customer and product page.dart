import 'dart:async';
import 'package:billing/screens/home/add%20Customer%20and%20products/product%20bloc/product%20bloc.dart';
import 'package:billing/screens/home/add%20Customer%20and%20products/product%20bloc/product%20event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Ui helper/app_constance.dart';
import '../../../database/local/models/customerModel.dart';
import '../../../database/local/models/product_model.dart';
import '../../../ui helper/widgets.dart';
import 'customer bloc/customer bloc.dart';
import 'customer bloc/customer event.dart';

class Addpage extends StatefulWidget {
  final int flag;
  Addpage({required this.flag, super.key});

  @override
  State<Addpage> createState() => _AddpageState();
}

class _AddpageState extends State<Addpage> {
  final _formKey = GlobalKey<FormState>();

  /// All controllers
  final nameController = TextEditingController();

  final companyNameController = TextEditingController();

  final emailController = TextEditingController();

  final mobileController = TextEditingController();

  final address1Controller = TextEditingController();

  final address2Controller = TextEditingController();

  final otherInfoController = TextEditingController();

  final gstInnubController = TextEditingController();

  final shippingAddressController = TextEditingController();

  final productNameController = TextEditingController();

  final priceController = TextEditingController();

  final measureController = TextEditingController();

  final taxController = TextEditingController();

  final descriptionController = TextEditingController();

  final hsnController = TextEditingController();

  /// customer
  FocusNode nameFocus =FocusNode();

  FocusNode companyFocus =FocusNode();

  FocusNode emailFocus =FocusNode();

  FocusNode mobileFocus =FocusNode();

  FocusNode address1Focus =FocusNode();

  FocusNode address2Focus =FocusNode();

  FocusNode otherFocus =FocusNode();

  FocusNode gstInFocus =FocusNode();

  FocusNode shippingFocus =FocusNode();

  /// product
  FocusNode productFocus = FocusNode();

  FocusNode priceFocus = FocusNode();

  FocusNode measureFocus = FocusNode();

  FocusNode taxFocus = FocusNode();

  FocusNode descFocus = FocusNode();

  FocusNode hsbFocus = FocusNode();

  String selectedMenuItem = "";

  @override
  void dispose() {
    /// Dispose all controllers
    nameController.dispose();
    companyNameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    address1Controller.dispose();
    address2Controller.dispose();
    otherInfoController.dispose();
    gstInnubController.dispose();
    shippingAddressController.dispose();
    productNameController.dispose();
    priceController.dispose();
    measureController.dispose();
    taxController.dispose();
    descriptionController.dispose();
    hsnController.dispose();

    /// Dispose all focus nodes
    nameFocus.dispose();
    companyFocus.dispose();
    emailFocus.dispose();
    mobileFocus.dispose();
    address1Focus.dispose();
    address2Focus.dispose();
    otherFocus.dispose();
    gstInFocus.dispose();
    shippingFocus.dispose();
    productFocus.dispose();
    priceFocus.dispose();
    measureFocus.dispose();
    taxFocus.dispose();
    descFocus.dispose();
    hsbFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final regExp = RegExp(AppConstance.pattern);
    final gsRegExp = RegExp(AppConstance.gstRegExp);
    final phone = RegExp(AppConstance.phoneRegExp);
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(), // dismiss keyboard on tap outside
      child: Scaffold(
        backgroundColor: const Color(0xffF3F3F3),
        appBar: AppBar(
          backgroundColor: Colors.black,
          leading: widget.flag == 1
              ? TitleContainer(
            title: "Add Customer",
            onTap: () => Navigator.pop(context),
            icon: const SizedBox(),
          )
              : widget.flag == 2
              ? TitleContainer(
            title: "Add Product",
            onTap: () => Navigator.pop(context),
            icon: const SizedBox(),
          )
              : const SizedBox(),
          leadingWidth: double.infinity,
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              bottom:70.h,
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Form(
                key: _formKey,
                child: ScrollConfiguration(
                  behavior: const ScrollBehavior().copyWith(overscroll: false),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 8.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: widget.flag == 1
                              ? _buildCustomerForm(context, regExp, gsRegExp, phone)
                              : _buildProductForm(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        ///  CENTER FLOATING BUTTON
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton:  CustomAddButton(
          onTap: () {
            if (_formKey.currentState!.validate()) {
              addData(context, widget.flag);
            }
          },
          width: MediaQuery.of(context).size.width / 1.25,
          title:widget.flag==1?"Add Customer" :"Add Product",
        ) ,
      ),
    );
  }

  ///  Customer Form
  Widget _buildCustomerForm(BuildContext context, RegExp regExp, RegExp gsRegExp, RegExp phone) {
    return Column(
      children: [
        /// name text field
        CustomTextField(controller:nameController,
          hintText:'Name',
          label:'Name',
          textInputType: TextInputType.name,
          validation: (value){
            if(value== null || value.isEmpty){
              return "Enter valid Name";
            }else{
              return null;
            }
          },
          focusNode:nameFocus,
          nextFocusNode:companyFocus,
        ),
        /// company text field
        CustomTextField(controller: companyNameController,
          hintText:'Company Name',
          label:'Company Name',
          textInputType: TextInputType.name,
          validation: (value){
            if(value== null || value.isEmpty){
              return "Enter valid Company Name";
            }else{
              return null;
            }
          },
          focusNode:companyFocus,
          nextFocusNode:emailFocus,

        ),
        /// email text field
        CustomTextField(controller:emailController,
          hintText:'Email',
          label:'Email',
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
        /// phone number text field
        CustomTextField(controller:mobileController,
          hintText:'Mobile',
          label:'Mobile',
          textInputType: TextInputType.number,
          validation: (value) {
            if(value == null || value.isEmpty){
              return "Enter valid Mobile";
            } else if(!phone.hasMatch(value)){
              return "Enter valid Phone Number";
            } else if(value.length != 10){ // example for India
              return "Mobile must be 10 digits";
            }
            return null;
          },

          focusNode:mobileFocus,
          nextFocusNode:address1Focus,

        ),
        /// address 1 text field
        CustomTextField(controller: address1Controller,
          hintText:'Address 1',
          label:'Address 1',
          textInputType: TextInputType.text,
          validation: (value){
            if(value== null || value.isEmpty){
              return "Enter valid Address 1";
            }else{
              return null;
            }
          },
          focusNode:address1Focus,
          nextFocusNode:address2Focus,

        ),
        /// address 2 text field
        CustomTextField(controller: address2Controller,
          hintText:'Address 2',
          label:'Address 2',
          textInputType: TextInputType.text,
          validation: (value){
            if(value== null || value.isEmpty){
              return "Enter valid Address 2";
            }else{
              return null;
            }
          },
          focusNode:address2Focus,
          nextFocusNode:otherFocus,
        ),
        /// other text field
        CustomTextField(controller: otherInfoController,
          hintText:'Other Info',
          label:'Other Info',
          textInputType: TextInputType.text,
          validation: (value){
            if(value== null || value.isEmpty){
              return "Enter valid Other Info";
            }else{
              return null;
            }
          },
          focusNode:otherFocus,
          nextFocusNode:gstInFocus,
        ),
        /// gst in text field
        CustomTextField(
          controller: gstInnubController,
          label: 'GSTIN/PAN',
          hintText: 'GSTIN/PAN Number',
          validation: (v) {
            if (v == null || v.isEmpty) return null;
            if (!gsRegExp.hasMatch(v)) return "Enter a valid GSTIN or PAN";
            return null;
          },
          textInputType: TextInputType.visiblePassword,
          focusNode: gstInFocus,
          nextFocusNode: shippingFocus,
        ),
        Height(height:15.h,),
        /// select state
        CustomDropdown(hintText:"Select State ",
          menu:AppConstance.state.toList(),
          onSelected:(value){ selectedMenuItem=value!;},
          validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please select category";
          }
          return null;
        },
        ),
        Height(height:15.h,),
        CustomLable(title:"Shipping Details",height:50.h,),
        /// shipping text field
        CustomTextField(controller: shippingAddressController,
          hintText:'Shipping Address\n\n\n',
          Lines:true,
          label:'Shipping Address',
          textInputType: TextInputType.text,
          validation: (value){
            if(value== null || value.isEmpty){
              return "Enter valid Shipping Address";
            }else{
              return null;
            }
          },
          focusNode:shippingFocus,
          submitted: (_){
            if (_formKey.currentState!.validate()) {
              addData(context, 1);
            }
          },),
      ],
    );
  }

  ///  Product Form
  Widget _buildProductForm(BuildContext context) {
    return Column(
      key: const ValueKey(2),
      children: [
        /// product name text field
        CustomTextField(controller:productNameController,
          hintText:'Product Name',
          label:'Product Name',
          textInputType: TextInputType.name,
          validation: (value){
            if(value== null || value.isEmpty){
              return "Enter valid Product Name";
            }else{
              return null;
            }
          },
         focusNode:productFocus,
          nextFocusNode:priceFocus,
         ),
        /// price text field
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
          focusNode:priceFocus,
          nextFocusNode:measureFocus,

        ),
        /// qty text field
        CustomTextField(controller:measureController,
          hintText:'Unit Of Measure(SET,KG etc)',
          label:'Unit Of Measure(SET,KG etc)',
          textInputType: TextInputType.number,
          validation: (value){
            if(value== null || value.isEmpty){
              return "Enter valid Unit";
            }else{
              return null;
            }
          },
          focusNode:measureFocus,
          nextFocusNode:taxFocus,

        ),
        /// tax text field
        CustomTextField(controller:taxController,
          hintText:'Tax',
          label:'Tax',
          textInputType: TextInputType.number,
          validation: (value){
            if(value== null || value.isEmpty){
              return "Enter valid Tax";
            }else{
              return null;
            }
          },
         focusNode:taxFocus,
          nextFocusNode:descFocus,
        ),
        /// description text field
        CustomTextField(controller:descriptionController,
          hintText:'Description\n  \n  \n   \n',
          label:'Description',
          Lines:true,
          textInputType: TextInputType.text,
          validation: (value){
            if(value== null || value.isEmpty){
              return "Enter valid Description";
            }else{
              return null;
            }
          },
          focusNode: descFocus,
          nextFocusNode:hsbFocus,
        ),
        /// Hsn text field
        CustomTextField(controller: hsnController,
          hintText:'HSN',
          label:'HSN',
          textInputType: TextInputType.text,
          focusNode:hsbFocus,
          submitted: (value){
            if (_formKey.currentState!.validate() || value!.trim().isNotEmpty) {
              hsnController.text=value!.trim();
              addData(context, widget.flag);
            }
          },),
      ],
    );
  }
  ///  Add data
  void addData(BuildContext context, int flag) {
    if (flag == 1) {
      context.read<CustomberBloc>().add(AddCustomerEvent(
        addCustomer: CustomerModel(
          bName: nameController.text,
          bCompanyName: companyNameController.text,
          bEmail: emailController.text,
          bMobile: mobileController.text,
          bAddress1: address1Controller.text,
          bAddress2: address2Controller.text,
          bOtherInfo: otherInfoController.text,
          bGSTNUm: gstInnubController.text,
          bState: selectedMenuItem,
          bShippingAdd: shippingAddressController.text,
        ),
      ));
    } else if (flag == 2) {
      context.read<ProductBloc>().add(AddProduct(
        addProduct: ProductModel(
          bProductName: productNameController.text,
          bPrice: int.tryParse(priceController.text) ?? 0,
          bUnit: measureController.text,
          bTax: int.tryParse(taxController.text) ?? 0,
          bDec: descriptionController.text,
          bHsn: hsnController.text,
        ),
      ));
    }

    Navigator.pop(context);
    _clearFields();
  }

  ///  Clears form after delay
  void _clearFields() {
      nameController.clear();
      companyNameController.clear();
      emailController.clear();
      mobileController.clear();
      address1Controller.clear();
      address2Controller.clear();
      otherInfoController.clear();
      gstInnubController.clear();
      shippingAddressController.clear();
      productNameController.clear();
      priceController.clear();
      measureController.clear();
      taxController.clear();
      descriptionController.clear();
      hsnController.clear();
  }
}


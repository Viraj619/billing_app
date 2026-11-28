import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:billing/database/local/models/business_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:signature/signature.dart';
import '../../../../Ui helper/app_constance.dart';
import '../../../../ui helper/text_helper.dart';
import '../../../../ui helper/widgets.dart';
import '../../../login and signup/login_page.dart';
import 'business bloc/business_event.dart';
import 'business bloc/business_state.dart';
import 'business bloc/bussiness_bloc.dart';

class BusinessPage extends StatefulWidget {
  final int flag;
  const BusinessPage({super.key, required this.flag});

  @override
  State<BusinessPage> createState() => _BusinessPageState();
}

class _BusinessPageState extends State<BusinessPage> {
  final _formKey = GlobalKey<FormState>();
  /// Controllers
  final businessNameController = TextEditingController();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileNoController = TextEditingController();
  final address1Controller = TextEditingController();
  final address2Controller = TextEditingController();
  final otherInfoController = TextEditingController();
  final gstNoController = TextEditingController();
  final bankInfoController = TextEditingController();
  final businessCatController = TextEditingController();

  /// Focus nodes
  final businessFocus = FocusNode();
  final nameFocus = FocusNode();
  final emailFocus = FocusNode();
  final mobileFocus = FocusNode();
  final address1Focus = FocusNode();
  final address2Focus = FocusNode();
  final otherFocus = FocusNode();
  final gstFocus = FocusNode();
  final bankFocus = FocusNode();
  final categoryFocus = FocusNode();

  String selectedState = '';
  String? logoPic, signatureImageBytes;
  int? id;
  bool _dataFilled = false;
  late SignatureController controller;
  @override
  void initState() {
    super.initState();
    controller = SignatureController(
      penStrokeWidth: 2,
      exportBackgroundColor: Colors.grey.shade100,
      exportPenColor: Colors.black,
    );
    context.read<BusinessBloc>().add(FetchAllBusiness());
  }
  @override
  void dispose() {
    businessNameController.dispose();
    nameController.dispose();
    emailController.dispose();
    mobileNoController.dispose();
    address1Controller.dispose();
    address2Controller.dispose();
    otherInfoController.dispose();
    gstNoController.dispose();
    bankInfoController.dispose();
    businessCatController.dispose();
    controller.dispose();

    businessFocus.dispose();
    nameFocus.dispose();
    emailFocus.dispose();
    mobileFocus.dispose();
    address1Focus.dispose();
    address2Focus.dispose();
    otherFocus.dispose();
    gstFocus.dispose();
    bankFocus.dispose();
    categoryFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final emailRegex = RegExp(AppConstance.pattern);
    final phoneRegex = RegExp(AppConstance.phoneRegExp);
    final gstRegex = RegExp(AppConstance.gstRegExp);

    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leadingWidth:200.w,
        leading: Row(
          children: [
            widget.flag == 1
                ? IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.arrow_back_ios_new,
                  color: Colors.white, size: 25.dg),
            )
                : const SizedBox(),
            SizedBox(width: widget.flag == 1 ? 0 : 20.w),
            Text("Business Info", style: mText16(mColors: Colors.white)),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(bottom: 70.h),
          child:widget.flag == 0
              ? buildForm(emailRegex, phoneRegex, gstRegex)
              : BlocListener<BusinessBloc, BusinessState>(
            listener: (context, state) {
              if (state is BusinessLoadedState &&
                  state.mBusinessModel.isNotEmpty &&
                  !_dataFilled) {
                final business = state.mBusinessModel.first;

                _dataFilled = true;
                id = business.businessId;

                businessNameController.text = business.bBusinessName;
                nameController.text = business.bName;
                emailController.text = business.bEmail;
                mobileNoController.text = business.bPhone;
                address1Controller.text = business.bAddress1;
                address2Controller.text = business.bAddress2;
                otherInfoController.text = business.bOther_info;
                gstNoController.text = business.bGst_num;
                selectedState = business.bState;
                businessCatController.text = business.bCat;
                bankInfoController.text = business.bBank;
                logoPic ??= business.bLogo;
                signatureImageBytes ??= business.bSignature;
              }
            },
            child: BlocBuilder<BusinessBloc, BusinessState>(
              builder: (context, state) {
                if (state is BusinessLoadingState) {
                  return CustomCircularIndigation(colors: Colors.black);
                }
                return buildForm(emailRegex, phoneRegex, gstRegex);
              },
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton:CustomAddButton(
        title: widget.flag == 1? "Update Business" : "Add Business",
        width: MediaQuery.of(context).size.width / 1.25,
        onTap: () {
          if (_formKey.currentState!.validate()) {
            addOrUpdateBusiness(context);
          }
        },
      ),
    );
  }
  Widget buildForm(RegExp emailRegex, RegExp phoneRegex, RegExp gstRegex) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            /// Logo + Signature row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                editContainer(
                  onTap: pickLogo,
                  child: logoPic != null && logoPic!.isNotEmpty
                      ? LogoShow(image: Image.file(File(logoPic!),
                   errorBuilder:(_,_,_)=>CenterTextError(error:"Invalid\n Logo"),
                  ))
                      : CenterText(title: "ADD\nLOGO"),
                ),
                SizedBox(width: 20.w),
                editContainer(
                  onTap: () => addSignatureBottomSheet(context),
                  child: signatureImageBytes != null &&
                      signatureImageBytes!.isNotEmpty
                      ? LogoShow(
                    image: Image.memory(
                      base64Decode(signatureImageBytes!),
                    ),
                  )
                      : CenterText(title: "ADD\nSIGNATURE"),
                ),
              ],
            ),
            Height(),
            /// Business Name
            CustomTextField(
              controller: businessNameController,
              label: 'Business Name',
              hintText: 'Business Name',
              validation: (v) =>
              v!.isEmpty ? "Enter Business Name" : null,
              textInputType: TextInputType.text,
              focusNode: businessFocus,
              nextFocusNode: nameFocus,
            ),
            /// Contact Name
            CustomTextField(
              controller: nameController,
              label: 'Contact Name',
              hintText: 'Contact Name',
              validation: (v) =>
              v!.isEmpty ? "Enter Contact Name" : null,
              textInputType: TextInputType.text,
              focusNode: nameFocus,
              nextFocusNode: emailFocus,
            ),
            /// Email
            CustomTextField(
              controller: emailController,
              label: 'Email',
              hintText: 'Email',
              validation: (v) {
                if (v!.isEmpty) return "Enter Email";
                if (!emailRegex.hasMatch(v)) return "Enter Valid Email";
                return null;
              },
              textInputType: TextInputType.emailAddress,
              focusNode: emailFocus,
              nextFocusNode: mobileFocus,
            ),
            /// Phone Number
            CustomTextField(
              controller: mobileNoController,
              label: 'Phone Number',
              hintText: 'Phone Number',
              validation: (v) {
                if (v!.isEmpty) return "Enter Phone Number";
                if (!phoneRegex.hasMatch(v)) return "Invalid Number";
                return null;
              },
              textInputType: TextInputType.number,
              focusNode: mobileFocus,
              nextFocusNode: address1Focus,
            ),
            /// Address 1
            CustomTextField(
              controller: address1Controller,
              label: 'Address 1',
              hintText: 'Address 1',
              validation: (v) =>
              v!.isEmpty ? "Enter Address 1" : null,
              textInputType: TextInputType.text,
              focusNode: address1Focus,
              nextFocusNode: address2Focus,
            ),
            /// Address 2
            CustomTextField(
              controller: address2Controller,
              label: 'Address 2',
              hintText: 'Address 2',
              validation: (v) =>
              v!.isEmpty ? "Enter Address 2" : null,
              textInputType: TextInputType.text,
              focusNode: address2Focus,
              nextFocusNode: otherFocus,
            ),
            /// Other Info
            CustomTextField(
              controller: otherInfoController,
              label: 'Other Info',
              hintText: 'Other Info',
              validation: (v) =>
              v!.isEmpty ? "Enter Other Info" : null,
              textInputType: TextInputType.text,
              focusNode: otherFocus,
              nextFocusNode: gstFocus,
            ),
            /// GST / PAN
            CustomTextField(
              controller: gstNoController,
              label: 'GSTIN/PAN',
              hintText: 'GSTIN/PAN Number',
              validation: (v) {
                if (v == null || v.isEmpty) return null;
                if (!gstRegex.hasMatch(v)) return "Enter a valid GSTIN or PAN";
                return null;
              },
              textInputType: TextInputType.visiblePassword,
              focusNode: gstFocus,
              nextFocusNode: categoryFocus,
            ),
            /// State dropdown
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: CustomDropdown(
                menu: AppConstance.state.toList(),
                hintText: "Select State",
                value: selectedState,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please select a state";
                  }
                  return null;
                },
                onSelected: (v) => selectedState = v!,
              ),
            ),
            /// Business category
            CustomTextField(
              controller: businessCatController,
              label: 'Business Category',
              hintText: 'Business Category',
              validation: (v) =>
              v!.isEmpty ? "Enter Business Category" : null,
              textInputType: TextInputType.text,
              focusNode: categoryFocus,
              nextFocusNode: bankFocus,
            ),
            /// Bank info
            CustomTextField(
              controller: bankInfoController,
              label: 'Bank Info ',
              hintText: 'Bank Name : \nAccount No : \nIFC code :',
              Lines: true,
              validation: (v) =>
              v!.isEmpty ? "Enter Bank Info" : null,
              textInputType: TextInputType.text,
              submitted: (_) {
                if (_formKey.currentState!.validate()) {
                  addOrUpdateBusiness(context);
                }
              },
              focusNode: bankFocus,
            ),
          ],
        ),
      ),
    );
  }
  /// Pick logo
  Future<void> pickLogo() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (!mounted) return;
    if (picked != null) {
      setState(() {
        logoPic = picked.path;
      });
    }
  }

  /// Signature bottom sheet
  void addSignatureBottomSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: const Color(0xffF3F3F3),
      context: context,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Signature(
                controller: controller,
                width: double.infinity,
                height: 200.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      if (controller.isEmpty) {
                        SnackbarHelper.error(context,"Please Sign");
                        return;
                      }

                      Uint8List? png = await controller.toPngBytes();
                      if (!mounted) return;
                      if (png != null) {
                        setState(() {
                          signatureImageBytes = base64Encode(png);
                        });
                        controller.clear();
                        Navigator.of(context).pop();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffF3F3F3)),
                    child: Text("Add Signature", style: mText16()),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffF3F3F3)),
                    child: Text("Cancel", style: mText16()),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  /// Add or update business
  void addOrUpdateBusiness(BuildContext context) {
    if (!mounted) return;
    final business = BusinessModel(
      bBusinessName: businessNameController.text,
      bName: nameController.text,
      bEmail: emailController.text,
      bPhone: mobileNoController.text,
      bAddress1: address1Controller.text,
      bAddress2: address2Controller.text,
      bState: selectedState,
      bOther_info: otherInfoController.text,
      bGst_num: gstNoController.text,
      bCat: businessCatController.text,
      bBank: bankInfoController.text,
      bLogo: logoPic,
      bSignature: signatureImageBytes,
    );

    if (widget.flag == 1 && id != null) {
      context.read<BusinessBloc>().add(
        UpdateBusiness(updateBussiness: business, id: id!),
      );
      SnackbarHelper.success(context,"Updated Successfully");
    } else {
      context.read<BusinessBloc>().add(
        AddBusinessEvent(addBusiness: business),
      );
      SnackbarHelper.success(context,"Added Successfully");

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) =>  LoginPage()),
      );
    }
  }
}


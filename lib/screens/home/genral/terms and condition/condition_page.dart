import 'package:billing/Ui%20helper/app_constance.dart';
import 'package:billing/database/local/models/delivery_model.dart';
import 'package:billing/database/local/models/invoice_model.dart';
import 'package:billing/database/local/models/proforma_model.dart';
import 'package:billing/database/local/models/purchase_model.dart';
import 'package:billing/database/local/models/quotation_model.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/delivery%20condition%20bloc/delivery_condition_bloc.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/delivery%20condition%20bloc/delivery_condition_event.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/delivery%20condition%20bloc/delivery_condition_state.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/invoice_condition_bloc/invoice_condition_bloc.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/invoice_condition_bloc/invoice_condition_event.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/invoice_condition_bloc/invoice_condition_state.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/proforma_condition_bloc/proforma_condition_bloc.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/proforma_condition_bloc/proforma_condition_event.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/proforma_condition_bloc/proforma_condition_state.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/purchase%20condition%20model/purchase_condition_bloc.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/purchase%20condition%20model/purchase_condition_event.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/purchase%20condition%20model/purchase_condition_state.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/quotation%20condition%20model/quotation_condition_bloc.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/quotation%20condition%20model/quotation_condition_event.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/quotation%20condition%20model/quotation_condition_state.dart';
import 'package:billing/screens/home/home_page.dart';
import 'package:billing/ui%20helper/text_helper.dart';
import 'package:billing/ui%20helper/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../genral_page.dart';

class ConditionPage extends StatefulWidget {
  final int flag;
  const ConditionPage({Key? key, required this.flag}) : super(key: key);

  @override
  State<ConditionPage> createState() => _ConditionPageState();
}
class _ConditionPageState extends State<ConditionPage> {
  String selectedMenuItem = "";
  final _formKey = GlobalKey<FormState>();
  final TextEditingController conditionController = TextEditingController();
  /// Local map to hold "isChecked" flags by name (or by id if you have)
  Map<String, bool> checkedMap = {};
  bool selectAll = false;
  @override
  void initState() {
    super.initState();
    fetchCondition();
  }
  /// fetching all condition
  void fetchCondition() {
    /// quotation condition
    if (widget.flag == 3) {
      context.read<QuotationConditionBloc>().add(FetchQuotationConditionEvent());
    }
    /// invoice condition
    if(widget.flag==4){
      context.read<InvoiceConditionBloc>().add(FetchInvoiceCondition());
    }
    /// purchase condition
    if(widget.flag==5){
      context.read<PurchaseConditionBloc>().add(FetchPurchaseCondition());
    }
    /// proforma condition
    if(widget.flag==6){
      context.read<ProformaConditionBloc>().add(FetchProformaCondition());
    }
    /// delivery condition
    if(widget.flag==7){
      context.read<DeliveryConditionBloc>().add(FetchDeliveryCondition());
    }
  }
  /// for all selected check box
  void onToggleSelectAll(bool? value) {
    setState(() {
      selectAll = value ?? false;
      checkedMap.updateAll((key, old) => selectAll);
    });
  }
  /// for individual check box
  void onToggleIndividual(String name, bool? value) {
    setState(() {
      checkedMap[name] = value ?? false;
      selectAll = checkedMap.values.every((v) => v == true);
    });
  }
 /// adding condition
  void onAddCondition() {
    if (selectedMenuItem.isNotEmpty && conditionController.text.isNotEmpty) {
      final text = conditionController.text.trim();
      if (text.isEmpty) return;
      /// Quotation
      if (widget.flag == 3) {
        context.read<QuotationConditionBloc>().add(AddQuotationConditionEvent(
            addQuotationConditionModel: QuotationConditionModel(
                quotationConditionTitle: conditionController.text)));
      }
      /// invoice
      if (widget.flag == 4) {
        context.read<InvoiceConditionBloc>().add(AddInvoiceCondition(
            addInvoiceCondition: InvoiceConditionModel(
                invoiceConditionTitle: conditionController.text)));
      }
      ///purchase
      if (widget.flag == 5) {
        context.read<PurchaseConditionBloc>().add(AddPurchaseCondition(
            addPurchaseCondition: PurchaseConditionModel(
                purchaseConditionTitle: conditionController.text)));
      }
      /// proforma
      if (widget.flag == 6) {
        context.read<ProformaConditionBloc>().add(AddProformaCondition(
            addProformaCondition: ProformaConditionModel(
                proformaConditionTitle: conditionController.text)));
      }
      /// delivery
      if (widget.flag == 7) {
        context.read<DeliveryConditionBloc>().add(AddDeliveryCondition(
            addDeliveryCondition: DeliveryConditionModel(
                deliveryConditionTitle: conditionController.text)));
      }
      /// Clear the input
      conditionController.clear();
      /// Optionally close bottom sheet or do pop
      Navigator.pop(context);
      /// Then fetch again (or BLoC should itself emit the updated list)
      fetchCondition();
    }
    else {
      SnackbarHelper.warning(context,"Fill the blacks !!");
    }
  }
  /// next button
  void goToNextPage() {
    final selectedItems = checkedMap.entries
        .where((e) => e.value)
        .map((e) => ConditionModel(condition: e.key))
        .toList();
    if (selectedItems.isNotEmpty) {
      final generalState = context.read<GeneralState>();
      for (final condition in selectedItems) {
        generalState.addCondition(condition);
      }
    }
    AppConstance.pushReplacement(
      context,
      GeneralPage(flag: widget.flag, initialConditions: selectedItems),
    );
  }
  /// adding condition for check box
  void condition(List<String> names) {
    setState(() {
      for (var name in names) {
        checkedMap[name] = checkedMap[name] ?? false;
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if(widget.flag==3){
         AppConstance.pushReplacement(context,HomePage());
        }else{
          AppConstance.pushReplacement(context,GeneralPage(flag: widget.flag));
        }
            return true; // default allow back
          },
      child: Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar:AppBar(
        backgroundColor:Colors.black,
        leadingWidth:double.infinity,
        leading:TitleContainer(title:"Select Terms and Condition", onTap:(){AppConstance.pushReplacement(context,GeneralPage(flag:widget.flag));},
            icon:IconButton(onPressed:(){
              /// bottom sheet
              showModalBottomSheet(backgroundColor:const Color(0xffF3F3F3),sheetAnimationStyle: AnimationStyle(duration:Duration(milliseconds:600),reverseDuration: Duration(milliseconds:600)),isScrollControlled:true,context: context, builder:(context) { return SizedBox(
                child:Padding(
                  padding: EdgeInsets.only(
                    left: 16.w,
                    right: 16.w,
                    top: 16.h,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 16.h,
                  ),
                  child: Form(
                    key:_formKey,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment:CrossAxisAlignment.start,
                        children: [
                          Center(child: Text("Add Terms and Condition",style:mText18())),
                          Height(),
                          Padding(
                            padding:  EdgeInsets.only(left: 10.w),
                            child: CustomHeadingText(text:"TYPE"),
                          ),
                          Height(),
                          /// dropdonwn
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal:10.w),
                            child: CustomDropdown(hintText:"Select Condition ",menu:AppConstance.type.toList(),onSelected:(value){ selectedMenuItem=value!;},validator: (value){
                          if (value == null || value.isEmpty) {
                          return "Please select category";
                          }
                          return null;
                          },),
                          ),
                          /// textfields
                          CustomTextField(controller: conditionController,
                            hintText:'"Terms and condition"',
                            label:'Terms and condition',
                            textInputType: TextInputType.text,
                            validation: (value){
                              if(value== null || value.isEmpty){
                                return "Enter valid Terms and condition";
                              }else{
                                return null;
                              }
                            },
                            submitted: (_){
                              if (_formKey.currentState!.validate()) {
                                FocusScope.of(context).nextFocus();
                              }
                            },),
                          Height(height:30.h,),
                          /// add button
                          Center(child: CustomAddButton(onTap:(){
                            onAddCondition();
                          }, width:MediaQuery.of(context).size.width/1.25, title:"Add"))
                        ],
                      ),
                    ),
                  ),
                ),
              );},);
            }, icon:Container(width:30.w,height:30.w,decoration:BoxDecoration(borderRadius:BorderRadius.circular(5.w),color:Colors.white),child: Center(child: Icon(Icons.add,size:25.dm,color:Colors.black,)),))),),
      body: Column(
        crossAxisAlignment:CrossAxisAlignment.start,
        children: [
         /// title
         Padding(
                padding:  EdgeInsets.only(left: 10.w),
                child: Container(
                  width:MediaQuery.of(context).size.width/2,
                  decoration:BoxDecoration(
                      border:Border(bottom:BorderSide(color:Colors.black,width:2.w))),
                  child:Center(child:CustomText(text:widget.flag==3?"Make Quotation":widget.flag==4?"Make Invoice":widget.flag==5?"Make Purchase Order":widget.flag==6?"Make Proforma Invoice":widget.flag==7?"Make Delivery Note":"Make Quotation"),),
                ),
              ),
         /// select all condition
         CustomCheckBox(condition:"Select All", value: selectAll, onChanged:onToggleSelectAll),

         /// all condition
         Expanded(
           child:
           widget.flag==3? BlocListener<QuotationConditionBloc, QuotationConditionState>(
             listener: (context, state) {
               if (state is QuotationConditionLoadedState) {
                 /// Sync checkedMap when new data arrives
                 final name = state.mQuotationConditionModel.map((m)=>m.quotationConditionTitle).toList();
                 condition(name);
               }
             },
             child: BlocBuilder<QuotationConditionBloc, QuotationConditionState>(
               builder: (context, state) {
                 if (state is QuotationConditionLoadingState) {
                   return CustomCircularIndigation(colors:Colors.black,);
                 } else if (state is QuotationConditionError) {
                   return CenterTextError(error:state.error);
                 } else if (state is QuotationConditionLoadedState) {
                   final models = state.mQuotationConditionModel;
                   /// Make sure checkedMap is in sync (listener handles it too)
                   return models.isNotEmpty? ListView.builder(
                     itemCount: models.length,
                     itemBuilder: (context, index) {
                       final name = models[index].quotationConditionTitle;
                        return CustomCheckBox(condition:name, value:checkedMap[name]?? false, onChanged:(value){onToggleIndividual(name,value);});
                     },
                   ):CenterTextError(error:"You don't have any Quotation Condition");
                 }
                 return const SizedBox();
               },
             ),
           ):
           widget.flag==4? BlocListener<InvoiceConditionBloc, InvoiceConditionState>(
             listener: (context, state) {
               if (state is InvoiceConditionLoadedState) {
                 /// Sync checkedMap when new data arrives
                 final name = state.mInvoiceConditionModel.map((m)=>m.invoiceConditionTitle).toList();
                 condition(name);
               }
             },
             child: BlocBuilder<InvoiceConditionBloc, InvoiceConditionState>(
               builder: (context, state) {
                 if (state is InvoiceConditionLoadingState) {
                   return CustomCircularIndigation(colors:Colors.black,);
                 } else if (state is InvoiceConditionErrorState) {
                   return CenterTextError(error: state.error);
                 } else if (state is InvoiceConditionLoadedState) {
                   final models = state.mInvoiceConditionModel;
                   /// Make sure checkedMap is in sync (listener handles it too)
                   return models.isNotEmpty? ListView.builder(
                     itemCount: models.length,
                     itemBuilder: (context, index) {
                       final name = models[index].invoiceConditionTitle;
                       return CustomCheckBox(condition:name, value:checkedMap[name]?? false, onChanged:(value){onToggleIndividual(name,value);});
                     },
                   ):CenterTextError(error:"You don't have any Invoice Condition");
                 }
                 return const SizedBox();
               },
             ),
           ):
           widget.flag==5? BlocListener<PurchaseConditionBloc,PurchaseConditionState>(
             listener: (context, state) {
               if (state is PurchaseConditionLoadedState) {
                 /// Sync checkedMap when new data arrives
                 final name = state.mPurchaseConditionModel.map((m)=>m.purchaseConditionTitle).toList();
                 condition(name);
               }
             },
             child: BlocBuilder<PurchaseConditionBloc, PurchaseConditionState>(
               builder: (context, state) {
                 if (state is PurchaseConditionLoadingState) {
                   return CustomCircularIndigation(colors:Colors.black,);
                 } else if (state is PurchaseConditionErrorState) {
                   return CenterTextError(error:state.error);
                 } else if (state is PurchaseConditionLoadedState) {
                   final models = state.mPurchaseConditionModel;
                   /// Make sure checkedMap is in sync (listener handles it too)
                   return models.isNotEmpty? ListView.builder(
                     itemCount: models.length,
                     itemBuilder: (context, index) {
                       final name = models[index].purchaseConditionTitle;
                       return CustomCheckBox(condition:name, value:checkedMap[name]?? false, onChanged:(value){onToggleIndividual(name,value);});
                     },
                   ):CenterTextError(error:"You don't have any Purchase Condition ");
                 }
                 return const SizedBox();
               },
             ),
           ):
           widget.flag==6? BlocListener<ProformaConditionBloc,ProformaConditionState>(
             listener: (context, state) {
               if (state is ProformaConditionLoadedState) {
                 /// Sync checkedMap when new data arrives
                 final name = state.mProformaConditionModel.map((m)=>m.proformaConditionTitle).toList();
                 condition(name);
               }
             },
             child: BlocBuilder<ProformaConditionBloc, ProformaConditionState>(
               builder: (context, state) {
                 if (state is ProformaConditionLoadingState) {
                   return CustomCircularIndigation(colors:Colors.black,);
                 } else if (state is ProformaConditionErrorState) {
                   return CenterTextError(error:state.error);
                 } else if (state is ProformaConditionLoadedState) {
                   final models = state.mProformaConditionModel;
                   /// Make sure checkedMap is in sync (listener handles it too)
                   return models.isNotEmpty? ListView.builder(
                     itemCount: models.length,
                     itemBuilder: (context, index) {
                       final name = models[index].proformaConditionTitle;
                       return CustomCheckBox(condition:name, value:checkedMap[name]?? false, onChanged:(value){onToggleIndividual(name,value);});
                     },
                   ):CenterTextError(error: "You don't have any Proforma Condition");
                 }
                 return const SizedBox();
               },
             ),
           ):
           widget.flag==7? BlocListener<DeliveryConditionBloc,DeliveryConditionState>(
             listener: (context, state) {
               if (state is DeliveryConditionLoadedState) {
                 /// Sync checkedMap when new data arrives
                 final name = state.mDeliveryConditionModel.map((m)=>m.deliveryConditionTitle).toList();
                 condition(name);
               }
             },
             child: BlocBuilder<DeliveryConditionBloc, DeliveryConditionState>(
               builder: (context, state) {
                 if (state is DeliveryConditionLoadingState) {
                   return CustomCircularIndigation(colors:Colors.black,);
                 } else if (state is DeliveryConditionErrorState) {
                   return CenterTextError(error:state.error);
                 } else if (state is DeliveryConditionLoadedState) {
                   final models = state.mDeliveryConditionModel;
                   /// Make sure checkedMap is in sync (listener handles it too)
                   return models.isNotEmpty? ListView.builder(
                     itemCount: models.length,
                     itemBuilder: (context, index) {
                       final name = models[index].deliveryConditionTitle;
                       return CustomCheckBox(condition:name, value:checkedMap[name]?? false, onChanged:(value){onToggleIndividual(name,value);});
                     },
                   ):CenterTextError(error:"You don't have any Delivery Condition");
                 }
                 return const SizedBox();
               },
             ),
           ):
           SizedBox(),
         ),
          /// add button
          Padding(
            padding: EdgeInsets.symmetric(vertical: 15.h),
            child: Center(
              child: CustomAddButton(
                onTap: goToNextPage,
                width: MediaQuery.of(context).size.width / 1.1,
                title: "Done",
              ),
            ),
          ),
        ],
      ),
    ),
    );
  }
}







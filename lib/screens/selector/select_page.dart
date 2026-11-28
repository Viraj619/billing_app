import 'package:billing/screens/home/home_page.dart';
import 'package:billing/screens/selector/delivery%20bloc/delivery%20event.dart';
import 'package:billing/screens/selector/invoice%20bloc/invoice%20event.dart';
import 'package:billing/screens/selector/proforma%20bloc/proforma%20event.dart';
import 'package:billing/screens/selector/purchase%20bloc/purchase%20event.dart';
import 'package:billing/screens/selector/reciept%20bloc/reciept%20event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../ui helper/app_constance.dart';
import '../../ui helper/text_helper.dart';
import '../../ui helper/widgets.dart';
import '../home/add Customer and products/add customer and product page.dart';
import '../home/add Customer and products/add product to calculate.dart';
import '../home/add Customer and products/customer bloc/customer bloc.dart';
import '../home/add Customer and products/customer bloc/customer event.dart';
import '../home/add Customer and products/customer bloc/customer state.dart';
import '../home/add Customer and products/product bloc/product bloc.dart';
import '../home/add Customer and products/product bloc/product event.dart';
import '../home/add Customer and products/product bloc/product state.dart';
import '../home/genral/genral_page.dart';
import '../home/genral/invoice/invoice.dart';
import 'delivery bloc/delivery bloc.dart';
import 'delivery bloc/delivery state.dart';
import 'invoice bloc/invoice bloc.dart';
import 'invoice bloc/invoice state.dart';
import 'proforma bloc/proforma bloc.dart';
import 'proforma bloc/proforma state.dart';
import 'purchase bloc/purchase bloc.dart';
import 'purchase bloc/purchase state.dart';
import 'quotation bloc/quotation bloc.dart';
import 'quotation bloc/quotation event.dart';
import 'quotation bloc/quotation state.dart';
import 'reciept bloc/reciept bloc.dart';
import 'reciept bloc/reciept state.dart';

class SelectorPage extends StatefulWidget {
  final int flag;
  SelectorPage({Key? key, required this.flag}) : super(key: key);
  @override
  State<SelectorPage> createState() => _SelectorPageState();
}
class _SelectorPageState extends State<SelectorPage> {
  String _searchQuery = "";
  @override
  void initState() {
    super.initState();
    ///  BLoC events
    context.read<CustomberBloc>().add(FetchAllCustomer());
    context.read<ProductBloc>().add(FetchAllProduct());
    context.read<QuotationBloc>().add(FetchQuotation());
    context.read<InvoiceBloc>().add(FetchAllInvoice());
    context.read<PurchaseBloc>().add(FetchAllPurchase());
    context.read<ProformaBloc>().add(FetchProforma());
    context.read<DeliveryBloc>().add(FetchDelivery());
    context.read<RecieptBloc>().add(FetchReciept());
  }
  @override
  Widget build(BuildContext context) {
    final flag = context.watch<GeneralState>().genralIndex;
    String title = _title(widget.flag);
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: TitleContainer(
          title: title,
          onTap: () {
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (_) => HomePage()));
          },
          icon: const SizedBox(),
        ),
        leadingWidth:200.w,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 50.h,
            width: double.infinity,
            child: Card(
              color: Colors.white,
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value.trim().toLowerCase();
                  });
                },
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search),
                  hintText: "Search by Name OR Company Name",
                ),
              ),
            ),
          ),
          Expanded(
            child: _listOfData(flag),
          ),
        ],
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          navigation(widget.flag, context);
        },
        child: CircleAvatar(
          maxRadius: 30,
          backgroundColor: Colors.red,
          child: Text(
            _add(widget.flag),
            textAlign: TextAlign.center,
            style: mText11(),
          ),
        ),
      ),
    );
  }

  Widget _listOfData(int flag) {
    switch (widget.flag) {
      case 1:
      /// consumer
        return BlocBuilder<CustomberBloc, CustomerState>(
          builder: (ctx, state) {
            if (state is CustomerLoadingState) {
              return  CustomCircularIndigation(colors:Colors.black,);
            } else if (state is CustomerErrorState) {
              return CenterTextError(error: state.error);
            } else if (state is CustomerLoadedState) {
              final customers = state.mCustomerModel;
              if (customers.isEmpty) {
                return  CenterTextError(error: "You don't have any Customer");
              }
              ///  Filter by search
              final filtered = customers.where((c) {
                final name = (c.bName ?? "").toLowerCase();
                final company = (c.bCompanyName ?? "").toLowerCase();
                return name.contains(_searchQuery) || company.contains(_searchQuery);
              }).toList();
              if (filtered.isEmpty) {
                return CenterTextError(error: "No matching customer found");
              }
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                child: ScrollConfiguration(
                  key: ValueKey(filtered.length),
                  behavior: const ScrollBehavior().copyWith(overscroll: false),
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    cacheExtent: 1200, // preload offscreen items
                    itemCount: filtered.length,
                    itemBuilder: (context, idx) {
                      final c = filtered[idx];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
                        child: Details(
                          name: c.bName,
                          mobileLoad: true,
                          phone: c.bMobile,
                          onTap: () {
                            context.read<GeneralState>().addCustomer(Customer(
                              id: c.custId!.toString(),
                              name: c.bName,
                              phone: c.bMobile,
                              email: c.bEmail,
                              company: c.bCompanyName,
                              add1: c.bAddress1,
                              add2: c.bAddress2,
                              gstNo: c.bGSTNUm,
                              desc: c.bOtherInfo,
                              shippAdd: c.bShippingAdd,
                            ));
                            customerNavigation(context, flag);
                          },
                        ),
                      );
                    },
                  ),
                ),
              );
            } else {
              return const SizedBox();
            }
          },
        );
      case 2:
      /// product
        return BlocBuilder<ProductBloc, ProductState>(
          builder: (ctx, state) {
            if (state is ProductLoadingState) {
              return CustomCircularIndigation(colors:Colors.black,);
            } else if (state is ProductErrorState) {
              return CenterTextError(error:state.error);
            } else if (state is ProductLoadedState) {
              final products = state.mProductModel;
              if (products.isEmpty) {
                return CenterTextError(error:"You don't have any  Products");
              }
              /// filter product
              final filtered = products.where((p) {
                final name = (p.bProductName ?? "").toLowerCase();
                return name.contains(_searchQuery);
              }).toList();
              if (filtered.isEmpty) {
                return CenterTextError(error:"Not Found  products");
              }
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                child: ScrollConfiguration(
                  key: ValueKey(filtered.length),
                  behavior: const ScrollBehavior().copyWith(overscroll: false),
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    cacheExtent: 1200, // preload offscreen items
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final p = filtered[index];
                      return Padding(
                        padding:  EdgeInsets.symmetric(vertical: 4.h, horizontal: 6.w),
                        child: Details(
                          name: p.bProductName,
                          desc:p.bDec,
                          total: p.bPrice.toString(),
                                tax: p.bTax.toString(),
                                desLoad: true,
                                totalLoad: true,
                                taxLoad: true,
                          onTap: () {
                           final state= context.read<GeneralState>();
                          state. addProduct(Products(
                                          name: p.bProductName,
                                          qty: int.tryParse(p.bUnit) ?? 1,
                                          price: p.bPrice.toDouble(),
                                          tax: p.bTax.toDouble(),
                                        ));
                             final correctIndex = state.products.length - 1;
                            /// navigating to AddQuatationPage
                            AppConstance.pushReplacement(context,AddQuatationPage(
                              index: correctIndex,
                              sno: p.productId!,
                              name: p.bProductName,
                              prices: p.bPrice.toStringAsFixed(2),
                              unit: p.bUnit,
                              tax: p.bTax.toStringAsFixed(2),
                              desc: p.bDec,
                            ),);

                          },
                        ),
                      );
                    },
                  ),
                ),
              );
            } else {
              return const SizedBox();
            }
          },
        );
      case 3:
      /// quotation
        return BlocBuilder<QuotationBloc, QuotationState>(
          builder: (context, state) {
            if (state is QuotationLoadingState) {
              return CustomCircularIndigation(colors:Colors.black,);
            }
            if (state is QuotationErrorState) {
              return CenterTextError(error:state.error);
            }
            if (state is QuotationLoadedState) {
              final quotation = state.mQuotationModel;
              if (quotation.isEmpty) {
                return CenterTextError(error:"You don't have any quotation");
              }
              /// filter quotation
              final filtered = quotation.where((mList) {
                final name = (mList.qName ?? "").toLowerCase();
                final company = (mList.qCompany ?? "").toLowerCase();
                return name.contains(_searchQuery) ||
                    company.contains(_searchQuery);
              }).toList();
              if (filtered.isEmpty) {
                return CenterTextError(error:"Not Found  quotation");
              }
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                child: ScrollConfiguration(
                  key: ValueKey(filtered.length),
                  behavior: const ScrollBehavior().copyWith(overscroll: false),
                  child: ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final mList = filtered[index];
                      final displayId = index + 1;
                      return Details(
                        onTap: () {
                          AppConstance.navigatePush(context, Invoice(
                            flag: 1,

                            id: displayId.toString(),
                            date: mList.qCreate_at,
                            name: mList.qName,
                            companyName: mList.qCompany,
                            address: mList.qAdd1,
                            mobileNum: mList.qMobile,
                            email: mList.qEmail,
                            gstNum: mList.qGstNum,
                            desc: mList.qDesc,
                            total: mList.qTotal,
                            subTotal: double.parse(mList.qSubtotal),
                            otherGst: double.parse(mList.qOtherGst),
                            otherAmount: double.parse(mList.qOthersAmt),
                            itemList: mList.qQuotationList,
                            gst: double.parse(mList.qGst),
                            conditionList: mList.qQuotationConditionList,
                          ));
                        },
                        companyLoad: true,
                        dateLoad: true,
                        quotationLoad: true,
                        mobileLoad: true,
                        totalLoad: true,
                        id: "Quotation -$displayId",
                        date: mList.qCreate_at,
                        companyName: mList.qCompany,
                        name: mList.qName,
                        phone: mList.qMobile,
                        total: mList.qTotal,
                      );
                    },
                  ),
                ),
              );
            }
            return const SizedBox();
          },
        );
      case 4:
      /// invoice
        return BlocBuilder<InvoiceBloc, InvoiceState>(
          builder: (context, state) {
            if (state is InvoiceLoadingState) {
              return CustomCircularIndigation(colors:Colors.black,);
            }
            if (state is InvoiceErrorState) {
              return CenterTextError(error:state.error);
            }
            if (state is InvoiceLoadedState) {
              var invoice = state.mInvoiceModel;
              if (invoice.isEmpty) {
                return CenterTextError(error: "You don't have any  Invoice");
              }
              /// filter invoice
              final filtered = invoice.where((mList) {
                final name = (mList.iName ?? "").toLowerCase();
                final company = (mList.iCompany ?? "").toLowerCase();
                return name.contains(_searchQuery) ||
                    company.contains(_searchQuery);
              }).toList();
              if (filtered.isEmpty) {
                return CenterTextError(error:"Not Found Invoice");
              }
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                child: ScrollConfiguration(
                  key: ValueKey(filtered.length),
                  behavior: const ScrollBehavior().copyWith(overscroll: false),
                  child:ListView.builder(
                    itemCount: invoice.length,
                    itemBuilder: (context, index) {
                      final data = invoice[index];
                      final displayId = index + 1;
                      return Details(
                          onTap: () {
                            AppConstance.navigatePush(context,  Invoice(flag: 2,
                              id:displayId.toString(),
                              date: data.iCreate_at,
                              name: data.iName,
                              companyName: data.iCompany,
                              address: data.iAdd1,
                              mobileNum: data.iMobile,
                              email: data.iEmail,
                              gstNum: data.iGstNum,
                              desc: data.iDesc,
                              shippingAddress: data.iShippingAdd,
                              total: data.iTotal,
                              subTotal: double.parse(data.iSubtotal),
                              otherGst: double.parse(data.iOtherGst),
                              itemList: data.iItemList,
                              otherAmount: double.parse(
                                  data.iOthersAmt),
                              gst: double.parse(data.iGst),
                              conditionList: data
                                  .iInvoiceConditionList,));
                          },
                          companyLoad: true,
                          dateLoad: true,
                          quotationLoad: true,
                          mobileLoad: true,
                          totalLoad: true,
                          id: "Invoice -${displayId}",
                          date: data.iCreate_at,
                          companyName: data.iCompany,
                          name: data.iName,
                          phone: data.iMobile,
                          total: data.iTotal);
                    },),
                ),
              );
            }
            return const SizedBox();
          },);
      case 5:
      /// purchase
        return BlocBuilder<PurchaseBloc, PurchaseState>(
          builder: (context, state) {
            if (state is PurchaseLoadingState) {
              return CustomCircularIndigation(colors:Colors.black,);
            }
            if (state is PurchaseErrorState) {
              return CenterTextError(error:state.error);
            }
            if (state is PurchaseLoadedState) {
              var purchase = state.mPurchaseModel;
              if (purchase.isEmpty) {
                return CenterTextError(error: "You don't have any  Purchase");
              }
              /// filter purchase
              final filtered = purchase.where((mList) {
                final name = (mList.pName ?? "").toLowerCase();
                final company = (mList.pCompany ?? "").toLowerCase();
                return name.contains(_searchQuery) ||
                    company.contains(_searchQuery);
              }).toList();
              if (filtered.isEmpty) {
                return CenterTextError(error: "Not Found  Purchase");
              }
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                child: ScrollConfiguration(
                  key: ValueKey(filtered.length),
                  behavior: const ScrollBehavior().copyWith(overscroll: false),
                  child:ListView.builder(
                    itemCount: purchase.length,
                    itemBuilder: (context, index) {
                      final data = purchase[index];
                      int purchaseId = index + 1;
                      return Details(
                          onTap: () {
                            AppConstance.navigatePush(context,  Invoice(flag: 3,
                              id: purchaseId.toString(),
                              date: data.pCreate_at,
                              name: data.pName,
                              companyName: data.pCompany,
                              address: data.pAdd1,
                              mobileNum: data.pMobile,
                              email: data.pEmail,
                              gstNum: data.pGstNum,
                              desc: data.pDesc,
                              shippingAddress: data.pShipping_Add,
                              total: data.pTotal,
                              subTotal: double.parse(data.pSubtotal),
                              otherGst: double.parse(data.pOtherGst),
                              itemList: data.pPurchaseList,
                              otherAmount: double.parse(
                                  data.pOthersAmt),
                              gst: double.parse(data.pGst),
                              conditionList: data
                                  .pPurchaseConditionList,));
                          },
                          companyLoad: true,
                          dateLoad: true,
                          quotationLoad: true,
                          mobileLoad: true,
                          totalLoad: true,
                          id: "Purchase -${purchaseId}",
                          date: data.pCreate_at,
                          companyName: data.pCompany,
                          name: data.pName,
                          phone: data.pMobile,
                          total: data.pTotal);
                    },),
                ),
              );
            }
            return const SizedBox();
          },);
      case 6:
      /// proforma
        return BlocBuilder<ProformaBloc, ProformaState>(
          builder: (context, state) {
            if (state is ProformaLoadingState) {
              return CustomCircularIndigation(colors:Colors.black,);
            }
            if (state is ProformaErrorState) {
              return CenterTextError(error:state.error);
            }
            if (state is ProformaLoadedState) {
              var proforma = state.mProformaModel;
              if (proforma.isEmpty) {
                return CenterTextError(error: "You don't have any  Proforma");
              }
              /// filter proforma
              final filtered = proforma.where((mList) {
                final name = (mList.pName ?? "").toLowerCase();
                final company = (mList.pCompany ?? "").toLowerCase();
                return name.contains(_searchQuery) ||
                    company.contains(_searchQuery);
              }).toList();
              if (filtered.isEmpty) {
                return CenterTextError(error: "Not Found Proforma");
              }
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                child: ScrollConfiguration(
                  key: ValueKey(filtered.length),
                  behavior: const ScrollBehavior().copyWith(overscroll: false),
                  child:ListView.builder(
                    itemCount: proforma.length,
                    itemBuilder: (context, index) {
                      final data = proforma[index];
                      int proformaId = index + 1;
                      return Details(
                          onTap: () {
                            AppConstance.navigatePush(context,Invoice(flag: 4,
                              id: proformaId.toString(),
                              date: data.pCreate_at,
                              name: data.pName,
                              companyName: data.pCompany,
                              address: data.pAdd1,
                              mobileNum: data.pMobile,
                              email: data.pEmail,
                              gstNum: data.pGstNum,
                              desc: data.pDesc,
                              shippingAddress: data.pShipping_add,
                              total: data.pTotal,
                              subTotal: double.parse(
                                  data.pSubtotal),
                              otherGst: double.parse(
                                  data.pOtherGst),
                              itemList: data.pProformaList,
                              otherAmount: double.parse(
                                  data.pOthersAmt),
                              gst: double.parse(data.pGst),
                              conditionList: data
                                  .pProformaConditionList,));
                          },
                          companyLoad: true,
                          dateLoad: true,
                          quotationLoad: true,
                          mobileLoad: true,
                          totalLoad: true,
                          id: "Purchase -${proformaId}",
                          date: data.pCreate_at,
                          companyName: data.pCompany,
                          name: data.pName,
                          phone: data.pMobile,
                          total: data.pTotal);
                    },),
                ),
              );
            }
            return const SizedBox();
          },);
      case 7:
      /// delivery
        return BlocBuilder<DeliveryBloc, DeliveryState>(
          builder: (context, state) {
            if (state is DeliveryLoadingState) {
              return CustomCircularIndigation(colors:Colors.black,);
            }
            if (state is DeliveryErrorState) {
              return CenterTextError(error:state.error);
            }
            if (state is DeliveryLoadedState) {
              var delivery = state.mDeliveryModel;
              if (delivery.isEmpty) {
                return CenterTextError(
                    error: "You don't have any  Delivery");
              }
              /// filter delivery
              final filtered = delivery.where((mList) {
                final name = (mList.dName ?? "").toLowerCase();
                final company = (mList.dCompany ?? "").toLowerCase();
                return name.contains(_searchQuery) ||
                    company.contains(_searchQuery);
              }).toList();
              if (filtered.isEmpty) {
                return CenterTextError(error: "Not found  Delivery");
              }
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                child: ScrollConfiguration(
                  key: ValueKey(filtered.length),
                  behavior: const ScrollBehavior().copyWith(overscroll: false),
                  child:ListView.builder(
                    itemCount: delivery.length,
                    itemBuilder: (context, index) {
                      final data = delivery[index];
                      int deliveryId = index + 1;
                      return Details(
                          onTap: () {
                            AppConstance.navigatePush(context,  Invoice(flag: 5,
                              id: deliveryId.toString(),
                              date: data.dCreate_at,
                              name: data.dName,
                              companyName: data.dCompany,
                              address: data.dAdd1,
                              mobileNum: data.dMobile,
                              email: data.dEmail,
                              gstNum: data.dGstNum,
                              desc: data.dDesc,
                              shippingAddress: data.dShipping_add,
                              total: data.dTotal,
                              subTotal: double.parse(data.dSubtotal),
                              otherGst: double.parse(data.dOtherGst),
                              itemList: data.dDeliveryList,
                              otherAmount: double.parse(
                                  data.dOthersAmt),
                              gst: double.parse(data.dGst),
                              conditionList: data
                                  .dDeliveryConditionList,));
                          },
                          companyLoad: true,
                          dateLoad: true,
                          quotationLoad: true,
                          mobileLoad: true,
                          totalLoad: true,
                          id: "Purchase -${deliveryId}",
                          date: data.dCreate_at,
                          companyName: data.dCompany,
                          name: data.dName,
                          phone: data.dMobile,
                          total: data.dTotal);
                    },),
                ),
              );
            }
            return const SizedBox();
          },);
      case 8:
      /// reciept
        return BlocBuilder<RecieptBloc, RecieptState>(
          builder: (context, state) {
            if (state is RecieptLoadingState) {
              return CustomCircularIndigation(colors:Colors.black,);
            }
            if (state is RecieptErrorState) {
              return CenterTextError(error:state.error);
            }
            if (state is RecieptLoadedState) {
              var reciept = state.mRecieptModel;
              if (reciept.isEmpty) {
                return CenterTextError(
                    error: "You don't have any  Reciept");
              }
              /// filter reciept
              final filtered = reciept.where((mList) {
                final name = (mList.rName ?? "").toLowerCase();
                final company = (mList.rCompany ?? "").toLowerCase();
                return name.contains(_searchQuery) ||
                    company.contains(_searchQuery);
              }).toList();
              if (filtered.isEmpty) {
                return CenterTextError(
                    error: "Not Found  Reciept");
              }
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                child: ScrollConfiguration(
                  key: ValueKey(filtered.length),
                  behavior: const ScrollBehavior().copyWith(overscroll: false),
                  child:ListView.builder(
                    itemCount: reciept.length,
                    itemBuilder: (context, index) {
                      final data = reciept[index];
                      int recieptId = index + 1;
                      return Details(
                          onTap: () {
                            AppConstance.navigatePush(context,Invoice(flag: 6,
                              id: recieptId.toString(),
                              date: data.rDate,
                              name: data.rName,
                              companyName: data.rCompany,
                              mobileNum: data.rPhone,
                              paymentAmount: data.rTotal,
                              paymentFor: data.rPayFor,
                              paymentMode: data.rMode,
                              paymentRef: data.rRefNo,));
                          },
                          companyLoad: true,
                          dateLoad: true,
                          quotationLoad: true,
                          mobileLoad: true,
                          totalLoad: true,
                          id: "Receipt -${recieptId}",
                          date: data.rDate,
                          companyName: data.rCompany,
                          name: data.rName,
                          phone: data.rPhone,
                          total: data.rTotal);
                    },),
                ),
              );
            }
            return const SizedBox();
          },);
      default:
        return const SizedBox();
    }
  }

  String _title(int flag) {
    switch (flag) {
      case 1:
        return "Select Customer";
      case 2:
        return "Select Product";
      case 3:
        return "Quotation";
      case 4:
        return "Invoice";
      case 5:
        return "Purchase Order";
      case 6:
        return "Proforma Invoice";
      case 7:
        return "Delivery Note";
      case 8:
        return "Receipt";
      default:
        return "";
    }
  }

  String _add(int flag) {
    switch (flag) {
      case 1:
        return "ADD\nCustomer";
      case 2:
        return "ADD\nProduct";
      case 3:
        return "Make\nQuotation";
      case 4:
        return "Make\nInvoice";
      case 5:
        return "Make\nPurchase\nOrder";
      case 6:
        return "Make\nProforma\nInvoice";
      case 7:
        return "Make\nDelivery\nNote";
      case 8:
        return "Make\nReceipt";
      default:
        return "";
    }
  }

  /// navigation
  void navigation(int flag, BuildContext context) {
    if (flag == 1) {
      AppConstance.navigatePush(context,Addpage(flag:1));
    }
    if (flag == 2) {
      AppConstance.navigatePush(context,Addpage(flag:2));
    }
    if (flag == 3) {
      AppConstance.navigatePush(context,GeneralPage(flag: 2));
    }
    if (flag == 4) {
      AppConstance.navigatePush(context,GeneralPage(flag: 4));
    }
    if (flag == 5) {
      AppConstance.navigatePush(context,GeneralPage(flag: 5));
    }
    if (flag == 6) {
      AppConstance.navigatePush(context,GeneralPage(flag: 6));
    }
    if (flag == 7) {
      AppConstance.navigatePush(context,GeneralPage(flag: 7));
    }
    if (flag == 8) {
      AppConstance.navigatePush(context,GeneralPage(flag: 8));

    }
  }
  /// customer navigation
  void customerNavigation(BuildContext context,int flag) {
    if (widget.flag == 1) {
      AppConstance.pushReplacement(context,GeneralPage(flag:3));

    }
    if (flag== 3) {
      AppConstance.pushReplacement(context,GeneralPage(flag:3));
    }
    if (flag == 4) {
      AppConstance.pushReplacement(context,GeneralPage(flag:4));
    }
    if (flag == 5) {
      AppConstance.pushReplacement(context,GeneralPage(flag:5));
    }
    if (flag== 6) {
      AppConstance.pushReplacement(context,GeneralPage(flag:6));
    }
    if (flag == 7) {
      AppConstance.pushReplacement(context,GeneralPage(flag:7));
    }
    if (flag == 8) {
      AppConstance.pushReplacement(context,GeneralPage(flag: 8));
    }
  }
}







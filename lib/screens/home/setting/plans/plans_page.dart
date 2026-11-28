import 'package:billing/remote/newtwork%20helper/network_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../Ui helper/app_constance.dart';
import '../../../../database/local/db_helper.dart';
import '../../../../database/local/models/user_model.dart';
import '../../../../remote/payment service/payment_service.dart';
import '../../../../ui helper/text_helper.dart';
import '../../../../ui helper/widgets.dart';
import '../../home_page.dart';

class PlansPage extends StatelessWidget {
  PlansPage({super.key});

  final db = DbHelper();
  final payment = PaymentService();

  /// Global Notifiers
  static final loadingIndex = ValueNotifier<int?>(null);
  static final selectedPlan = ValueNotifier<Map<String, dynamic>?>(null);
  void showSuccess(BuildContext context, String plan, int days) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("$plan activated for $days days"),
        backgroundColor: Colors.black,
        behavior: SnackBarBehavior.floating,
      ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => HomePage()),
            (_) => false,
      );
    });
  }

  void showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red),
    );
  }
  Future<bool> updatePlan(int userId, int days, String type) async {
    switch (type) {
      case "quotation": return db.upgradeQuotationPlan(userId: userId, planDays: days);
      case "invoice": return db.upgradeInvoicePlan(userId: userId, planDays: days);
      case "purchase": return db.upgradePurchasePlan(userId: userId, planDays: days);
      case "proforma": return db.upgradeProformaPlan(userId: userId, planDays: days);
      case "delivery": return db.upgradeDeliveryPlan(userId: userId, planDays: days);
      case "receipt": return db.upgradeReceiptPlan(userId: userId, planDays: days);
    }
    return false;
  }
  Future<void> onPaymentSuccess(BuildContext context) async {
    final plan = selectedPlan.value;
    if (plan == null) return;

    final userId = await db.getUId();
    final days = plan["days"];
    final type = plan["type"];

    final ok = await updatePlan(userId, days, type);
    ok ? showSuccess(context, plan["name"], days) : showError(context, "Plan update failed");

    loadingIndex.value = null;
  }
  Future<void> buyPlan(BuildContext context, Map<String, dynamic> plan, int index) async {
    loadingIndex.value = index;
    selectedPlan.value = plan;

    ///  Check Internet Before Payment
    bool online = await NetworkHelper.hasInternet();
    if (!online) {
      loadingIndex.value = null;
      NetworkHelper.showNoInternetDialog(context);
      return;
    }
    final amount = double.tryParse(plan["price"].replaceAll("₹", "")) ?? 0;
    final userId = await db.getUId();

    /// Fetch user details
    final userMap = (await (await db.getDB()).query(
      DbHelper.USER_TABLE,
      where: "${DbHelper.COLUMN_USER_ID}=?",
      whereArgs: [userId],
    )).first;

    final user = UserModel.fromMap(userMap);

    payment.initListeners(
      onSuccess: () => onPaymentSuccess(context),
      onError: (msg) {
        loadingIndex.value = null;
        showError(context, "Payment failed: $msg");
      },
    );

    payment.openCheckout(
      amount: amount,
      planName: plan["name"],
      days: plan["days"],
      userId: userId,
      email: user.uEmail ?? "test@gmail.com",
      phoneNumber: user.uPhoneNum ?? "9999999999",
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: TitleContainer(
          title: "Subscription",
          onTap: () => Navigator.pop(context),
          icon: const SizedBox(),
        ),
        leadingWidth: double.infinity,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Free Usage Limit", style: mText16(mColors: Colors.lightBlue)),
            Text("Get Full Access", style: mText18()),
            Text(
              "Unlock all features like Quotation, Invoice, Purchase Order, Proforma, Delivery Note, and Receipt.",
              style: mText13(),
            ),

            SizedBox(height: 15.h),
            Text("Available Plans", style: mText18()),

            /// List of Plans
            ValueListenableBuilder(
              valueListenable: loadingIndex,
              builder: (context, loading, _) {
                return ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: AppConstance.plans.length,
                  itemBuilder: (context, index) {
                    final p = AppConstance.plans[index];

                    return Card(
                      color:Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(12.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 200.w,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(p["name"], style: mText16()),
                                  Text(p["description"], style: mText13(mColors: Colors.grey)),
                                ],
                              ),
                            ),

                            Column(
                              children: [
                                Text(p["price"], style: mText16(mColors: Colors.green)),
                                Text("${p["Year"]} Year", style: mText13(mColors: Colors.grey)),
                                TextButton(
                                  onPressed: loading == index
                                      ? null
                                      : () => buyPlan(context, p, index),
                                  style: TextButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    foregroundColor: Colors.white,
                                  ),
                                  child: loading == index
                                      ? CustomCircularIndigation(colors: Colors.white)
                                      : const Text("Buy"),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),

            SizedBox(height: 20.h),
            Text(
              "Note: Once your plan ends, it will expire automatically.",
              style: mText13(mColors: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }


}






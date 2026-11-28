import 'package:razorpay_flutter/razorpay_flutter.dart';
class PaymentService {
  final Razorpay _razorpay = Razorpay();

  void initListeners({
    required Function() onSuccess,
    required Function(String) onError,
  }) {
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS,
            (PaymentSuccessResponse _) async => onSuccess());
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR,
            (PaymentFailureResponse response) => onError(response.message ?? "Payment failed"));
  }

  void openCheckout({
    required double amount,
    required String planName,
    required int days,
    required String phoneNumber,
    required String email,
    required int userId,
  }){
    var options = {
      'key': 'rzp_test_RdvkG7QN8Ps5in',
      'amount': (amount * 100).toInt(),
      'name': 'Billing',
      'description': planName,
      'prefill': {'contact':phoneNumber,'email':email},
      'method': {'upi':true},
      'external': {'wallets': ['paytm'],
      },
    };
    _razorpay.open(options);
  }
  void dispose() {
    _razorpay.clear();
  }
}










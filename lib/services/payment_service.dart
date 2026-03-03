import 'package:razorpay_flutter/razorpay_flutter.dart';

class PaymentService {
  late Razorpay _razorpay;

  void initPayment(Function success) {
    _razorpay = Razorpay();

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS,
        (response) {
      success();
    });

    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR,
        (response) {
      print("Payment Failed");
    });
  }

  void openCheckout(double amount) {
    var options = {
      'key': 'YOUR_RAZORPAY_KEY',
      'amount': (amount * 100).toInt(),
      'name': 'E-Commerce App',
      'currency': 'INR',
    };
    _razorpay.open(options);
  }
}
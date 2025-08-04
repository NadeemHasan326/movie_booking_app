import "dart:convert";

import "package:flutter_stripe/flutter_stripe.dart";
import "package:http/http.dart" as http;
import "package:movie_booking_app/constant/stripe_constant.dart";

class StripePaymentService {
  static Future<void> makePayment({
    required double amount,
    required String currency,
  }) async {
    String responseFromStripe = await _createPaymentIntend(
      amount: amount,
      currency: currency,
    );
    if (responseFromStripe.isNotEmpty) {
      Map<String, dynamic> convertedResponse = jsonDecode(responseFromStripe);
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          customFlow: true,
          merchantDisplayName: "Test stripe payment",
          paymentIntentClientSecret: convertedResponse['client_secret'],
          googlePay: PaymentSheetGooglePay(
            merchantCountryCode: "INR",
            currencyCode: "+91",
            testEnv: true,
          ),
        ),
      );
      await _displayPaymentSheet();
    }
  }

  static Future<String> _createPaymentIntend({
    required double amount,
    required String currency,
  }) async {
    Map<String, dynamic> body = {
      "amount": "${int.parse(amount.toString()) * 100}",
      "currency": currency,
      "payment_methods_type[]": "card",
    };

    var response = await http.post(
      Uri.parse("https/api.stripe.com/v1/payment-intends"),
      body: body,
      headers: {
        "Authorization": "Bearer ${StripeConstant.stripeAccessKey}",
        "Content-type": "application/x-www.form-urlencoded",
      },
    );
    if (response.statusCode == 200) {
      return response.body;
    }
    return "";
  }

  static Future<void> _displayPaymentSheet() async {
    await Stripe.instance.presentPaymentSheet().then((value) {
      Stripe.instance.confirmPaymentSheetPayment();
    });
  }
}

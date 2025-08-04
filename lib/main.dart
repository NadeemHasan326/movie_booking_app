import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:movie_booking_app/constant/color_constant.dart';
import 'package:movie_booking_app/constant/stripe_constant.dart';
import 'package:movie_booking_app/screens/bottom_navigationbar_widget.dart';
import 'package:movie_booking_app/screens/login_screen.dart';
import 'package:movie_booking_app/screens/sign_up_screen.dart';
import 'package:movie_booking_app/services/shared_prefrences_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey = StripeConstant.stripePublishKey;
  await Stripe.instance.applySettings();
  await Firebase.initializeApp();
  final userId = await SharedPrefrencesService().getUserId();
  runApp(MyApp(userId: userId));
}

class MyApp extends StatefulWidget {
  final String? userId;
  const MyApp({super.key, required this.userId});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    log("UserId:: ${widget.userId}");
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Movie Booking App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: ColorConstant.lightYellow),
      ),
      home: LoginScreen(),
          // (widget.userId?.isNotEmpty ?? false)
          //     ? BottomNavigationBarWidget()
          //     : SinUpScreen(),
    );
  }
}

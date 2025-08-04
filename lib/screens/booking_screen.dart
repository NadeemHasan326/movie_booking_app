import 'package:flutter/material.dart';
import 'package:movie_booking_app/constant/color_constant.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  @override
  Widget build(BuildContext context) {

    final deviceHeight = MediaQuery.of(context).size.height;
    final deviceWidht = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: ColorConstant.blackColor,
      body: Center(
        child: Text(
          "Booking screen",
          style: TextStyle(color: ColorConstant.whiteColor, fontSize: 20),
        ),
      ),
    );
  }
}

import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:movie_booking_app/constant/color_constant.dart';
import 'package:movie_booking_app/screens/booking_screen.dart';
import 'package:movie_booking_app/screens/home_screen.dart';
import 'package:movie_booking_app/screens/profile_screen.dart';

class BottomNavigationBarWidget extends StatefulWidget {
  const BottomNavigationBarWidget({super.key});

  @override
  State<BottomNavigationBarWidget> createState() =>
      _BottomNavigationBarWidgetState();
}

class _BottomNavigationBarWidgetState extends State<BottomNavigationBarWidget> {
  int screenIndex = 0;
  List<Widget> screenList = [HomeScreen(), BookingScreen(), ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.blackColor,
      bottomNavigationBar: CurvedNavigationBar(
        color: ColorConstant.lightYellow,
        backgroundColor: ColorConstant.blackColor,
        animationDuration: Duration(milliseconds: 500),
        onTap: (int index) {
          screenIndex = index;
          setState(() {});
        },
        items: [Icon(Icons.home), Icon(Icons.book), Icon(Icons.person)],
      ),
      body: screenList[screenIndex],
    );
  }
}

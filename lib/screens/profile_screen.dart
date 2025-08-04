import 'package:flutter/material.dart';
import 'package:movie_booking_app/constant/color_constant.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  
  @override
  Widget build(BuildContext context) {

    final deviceHeight = MediaQuery.of(context).size.height;
    final deviceWidht = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: ColorConstant.blackColor,
      body: Center(
        child: Text(
          "Profile screen",
          style: TextStyle(color: ColorConstant.whiteColor, fontSize: 20),
        ),
      ),
    );
  }
}

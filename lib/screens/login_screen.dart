import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_booking_app/blocs/login_bloc/login_bloc.dart';
import 'package:movie_booking_app/blocs/login_bloc/login_event.dart';
import 'package:movie_booking_app/blocs/login_bloc/login_state.dart';
import 'package:movie_booking_app/constant/color_constant.dart';
import 'package:movie_booking_app/screens/sign_up_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LoginBloc _bloc = LoginBloc();

  @override
  void initState() {
    _bloc.add(InitEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _bloc,
      child: Scaffold(
        backgroundColor: ColorConstant.blackColor,
        body: Center(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Login for booking",
                  style: TextStyle(
                    fontSize: 35,
                    color: ColorConstant.yellowOrange,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorConstant.whiteColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TextFormField(
                    controller: _bloc.emailController,
                    style: TextStyle(
                      fontSize: 18,
                      color: ColorConstant.whiteColor,
                    ),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.only(left: 20, right: 20),
                      hintText: "Enter your email",
                      hintStyle: TextStyle(
                        fontSize: 18,
                        color: ColorConstant.whiteColor,
                      ),
                      border: InputBorder.none,
                      errorBorder: InputBorder.none,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorConstant.whiteColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TextFormField(
                    controller: _bloc.passwordController,
                    style: TextStyle(
                      fontSize: 18,
                      color: ColorConstant.whiteColor,
                    ),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.only(left: 20, right: 20),
                      hintText: "Enter your password",
                      hintStyle: TextStyle(
                        fontSize: 18,
                        color: ColorConstant.whiteColor,
                      ),
                      border: InputBorder.none,
                      errorBorder: InputBorder.none,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    _bloc.add(LoginButtonClick(context: context));
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
                    decoration: BoxDecoration(
                      color: ColorConstant.yellowOrange,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: BlocBuilder<LoginBloc, LoginState>(
                      builder: (context, state) {
                        if (state is LoadingState) {
                          return CircularProgressIndicator(
                            color: ColorConstant.blackColor,
                          );
                        }
                        return Text(
                          "Login",
                          style: TextStyle(
                            color: ColorConstant.blackColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 26,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                SizedBox(height: 15),
                InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => SinUpScreen()),
                    );
                  },
                  child: Text(
                    "Sign up",
                    style: TextStyle(
                      fontSize: 25,
                      color: ColorConstant.whiteColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

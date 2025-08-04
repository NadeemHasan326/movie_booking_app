import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_booking_app/blocs/sign_up_bloc/sign_up_event.dart';
import 'package:movie_booking_app/blocs/sign_up_bloc/sign_up_state.dart';
import 'package:movie_booking_app/screens/bottom_navigationbar_widget.dart';
import 'package:movie_booking_app/screens/home_screen.dart';
import 'package:movie_booking_app/services/firebase_auth_services.dart';
import 'package:movie_booking_app/services/firebase_storage_services.dart';
import 'package:movie_booking_app/services/shared_prefrences_service.dart';
import 'package:uuid/uuid.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  SignUpBloc() : super(InitState()) {
    on<InitEvent>((event, emit) {
      log("init event from sign up bloc");
    });

    on<SignUpButtonEvent>((event, emit) async {
      await _signUpButtonHandler(event, emit);
    });
  }

  Future<void> _signUpButtonHandler(
    SignUpButtonEvent event,
    Emitter<SignUpState> emit,
  ) async {
    emit(LoadingState());
    try {
      await FirebaseAuthServices().signUp(
        email: emailController.text,
        password: passwordController.text,
      );

      var uuid = Uuid();
      String userId = uuid.v4();
      await SharedPrefrencesService().setUserId(userId: userId);
      await SharedPrefrencesService().setUserEmail(
        userEmail: emailController.text,
      );
      await SharedPrefrencesService().setUserName(
        userName: nameController.text,
      );
      await SharedPrefrencesService().setUserPassword(
        userPassword: passwordController.text,
      );

      Map<String, dynamic> userInfo = {};
      userInfo["UserId"] = userId;
      userInfo["UserEmail"] = emailController.text;
      userInfo["UserName"] = nameController.text;
      userInfo["UserPassword"] = passwordController.text;
      userInfo["RecordId"] = uuid.v4();

      await FirebaseStorageServices().storeUserInfoToFirebase(
        userInfo: userInfo,
      );

      emit(SuccessFullState());

      Navigator.of(event.context).pushReplacement(
        MaterialPageRoute(builder: (context) => BottomNavigationBarWidget()),
      );
    } catch (e) {
      log("Error from SignUp bloc: ${e.toString()}");
    }
    emit(UIUpdateState());
  }
}

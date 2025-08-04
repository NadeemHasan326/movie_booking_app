import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_booking_app/blocs/login_bloc/login_event.dart';
import 'package:movie_booking_app/blocs/login_bloc/login_state.dart';
import 'package:movie_booking_app/screens/bottom_navigationbar_widget.dart';
import 'package:movie_booking_app/services/firebase_auth_services.dart';
import 'package:movie_booking_app/services/firebase_storage_services.dart';
import 'package:movie_booking_app/services/shared_prefrences_service.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  LoginBloc() : super(InitState()) {
    on<InitEvent>((event, emit) {
      log("event from login bloc");
    });
    on<LoginButtonClick>((event, emit) async {
      await _loinButtonHandler(event, emit);
    });
  }

  Future<void> _loinButtonHandler(
    LoginButtonClick event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoadingState());
    try {
      await FirebaseAuthServices().login(
        email: emailController.text,
        password: passwordController.text,
      );

      final querySnapshot = await FirebaseStorageServices().getUserByEmail(
        email: emailController.text,
      );
      String userName = querySnapshot.docs[0].get("UserName");
      String userEmail = querySnapshot.docs[0].get("UserEmail");
      String userId = querySnapshot.docs[0].get("UserId");
      String userPassword = querySnapshot.docs[0].get("UserPassword");

      await SharedPrefrencesService().setUserId(userId: userId);
      await SharedPrefrencesService().setUserName(userName: userName);
      await SharedPrefrencesService().setUserEmail(userEmail: userEmail);
      await SharedPrefrencesService().setUserPassword(
        userPassword: userPassword,
      );

      Navigator.of(event.context).pushReplacement(
        MaterialPageRoute(builder: (context) => BottomNavigationBarWidget()),
      );

      emit(SuccessFullState());
    } catch (e) {
      log("Error while login user from LoinBloc: ${e.toString()}");
    }
    emit(UIUpdateState());
  }
}

import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthServices {
  Future<void> signUp({required String email, required String password}) async {
    try {
      FirebaseAuth instance = FirebaseAuth.instance;
      await instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      log(
        "Error while creating new user from class: FirebaseAuthServices =====> Error: ${e.toString()}",
      );
    }
  }

  Future<void> login({required String email, required String password}) async {
    try {
      FirebaseAuth instance = FirebaseAuth.instance;
      await instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      log(
        "Error while login user from class: FirebaseAuthServices =====> Error: ${e.toString()}",
      );
    }
  }
}

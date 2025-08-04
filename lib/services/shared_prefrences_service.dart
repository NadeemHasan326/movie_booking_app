import 'dart:developer';

import 'package:movie_booking_app/constant/shared_preference_constant.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefrencesService {
  Future<void> setUserId({required String userId}) async {
    SharedPreferences instance = await SharedPreferences.getInstance();
    await instance.setString(SharedPreferenceConstant.userId, userId);
  }

  Future<String?> getUserId() async {
    SharedPreferences instance = await SharedPreferences.getInstance();
    return instance.getString(SharedPreferenceConstant.userId);
  }

  Future<void> setUserName({required String userName}) async {
    SharedPreferences instance = await SharedPreferences.getInstance();
    await instance.setString(SharedPreferenceConstant.userName, userName);
  }

  Future<void> setUserEmail({required String userEmail}) async {
    SharedPreferences instance = await SharedPreferences.getInstance();
    await instance.setString(SharedPreferenceConstant.userEmail, userEmail);
  }

  Future<void> setUserPassword({required String userPassword}) async {
    SharedPreferences instance = await SharedPreferences.getInstance();
    await instance.setString(
      SharedPreferenceConstant.userPassword,
      userPassword,
    );
  }
}

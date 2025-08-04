import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

class FirebaseStorageServices {
  Future<void> storeUserInfoToFirebase({
    required Map<String, dynamic> userInfo,
  }) async {
    try {
      var uuid = Uuid();
      FirebaseFirestore instance = FirebaseFirestore.instance;
      await instance.collection("User").doc(uuid.v4()).set(userInfo);
    } catch (e) {
      log("Error while storing info to firebase : ${e.toString()}");
    }
  }

  Future<QuerySnapshot> getUserByEmail({required String email}) async {
    FirebaseFirestore instance = FirebaseFirestore.instance;
    return await instance
        .collection("User")
        .where("UserEmail", isEqualTo: email)
        .get();
  }
}

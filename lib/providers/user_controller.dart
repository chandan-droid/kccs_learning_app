import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import 'package:get/get.dart';

import '../models/user_model.dart';

class UserController extends GetxController {
  var userData = Rxn<AppUser>();

  Future<void> fetchUser(String uid) async {
    try {
      final doc = await FirebaseFirestore.instance.collection('user').doc(uid).get();
      if (doc.exists) {
        userData.value = AppUser.fromJson(doc.data()!, uid);
        if (kDebugMode) {
          print("User fetched successfully.: ${userData.value}");
        }
      } else {
        if (kDebugMode) {
          print("User document not found.");
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching user: $e");
      }
    }
  }



  Future<void> updateUser(AppUser updatedProfile) async {
    try {
      await FirebaseFirestore.instance
          .collection('user')
          .doc(updatedProfile.userId)
          .update(updatedProfile.toJson());

      userData.value = updatedProfile;
      userData.refresh();

      if (kDebugMode) {
        print("User updated successfully.");
      }
    } catch (e) {
      if (kDebugMode) {
        print("Failed to update user: $e");
      }
    }
  }

  void clearUser() {
    userData.value = null;
  }
}

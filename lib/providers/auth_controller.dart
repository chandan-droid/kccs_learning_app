import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kccs_learning_app/providers/user_controller.dart';
import 'package:kccs_learning_app/screens/tab_pages/home_tab.dart';
import 'package:kccs_learning_app/tab_layout.dart';

import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../commons/constants.dart';

class AuthController extends GetxController {
  final AuthService authService = AuthService();

  Rxn<AppUser> firebaseUser = Rxn<AppUser>();
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  final signupData = SignupData();

  @override
  void onInit() {
    super.onInit();

    firebaseUser.bindStream(
      authService.userChanges.map((user) {
        if (user != null) {
          final userModel = AppUser(
            userId: user.uid,
            name: '', // TEMP - to be updated from Firestore
            email: user.email ?? '',
            phone: user.phoneNumber ?? '',
            profilePicUrl: '',
            createdAt: DateTime.now(),
            isSubscribed: false,
            isActive: true,
            qualification: '',
          );

          // 🔥 Fetch full user data from Firestore
          Future.microtask(() {
            final userController = Get.find<UserController>();
            userController.fetchUser(user.uid);
          });

          return userModel;
        }
        // 🔄 Also clear userController userData on logout
        final userController = Get.find<UserController>();
        userController.clearUser();
        return null;
      }),
    );
  }


  Future<void> signup(SignupData signupData) async {
    try {
      isLoading.value = true;

      final userCredential = await authService.signUp(signupData.email, signupData.password);
      final firebaseUser = userCredential.user;

      if (firebaseUser != null) {
        signupData.id = firebaseUser.uid;

        await authService.createUserInFirestore(signupData, firebaseUser.uid);

        Get.snackbar(
          'Success',
          'Account created successfully',
          colorText: Colors.white,
          backgroundColor: Colors.green,
        );

         Get.offAll(HomeTabPage());
      }
    } on FirebaseAuthException catch (e) {
      errorMessage.value = e.message ?? 'Signup failed';
      Get.snackbar('Error', errorMessage.value, colorText: Colors.white, backgroundColor: Colors.red);
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred';
      Get.snackbar('Error', errorMessage.value, colorText: Colors.white, backgroundColor: Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login(String email, String pw) async {
    try {
      isLoading.value = true;
      await authService.login(email.trim(), pw.trim());

      Get.snackbar('Success', 'Logged in successfully',
          backgroundColor: Colors.green, colorText: Colors.white);

      update();
      Get.offAll(HomeTabPage());
    } on FirebaseAuthException catch (e) {
      errorMessage.value = 'Login failed';
      Get.snackbar('Error', e.message ?? 'Log in failed.',
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await authService.logout();

    Get.snackbar('Logged out', 'You have been signed out.',
        backgroundColor: Colors.blue, colorText: Colors.white);

    update();
  }

  bool get isLoggedIn => firebaseUser.value != null;
}

class SignupData {
  String id = '';
  String name = '';
  String email = '';
  String phoneNumber = '';
  String password = '';
  String confirmPassword = '';
  String qualification = '';

  // Optional extended info
  // String whatsappNumber = '';
  // String country = '';
  // String state = '';
  // String district = '';
  // String block = '';
  // String gpWard = '';
  // String villageAddress = '';
}

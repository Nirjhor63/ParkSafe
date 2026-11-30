import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parksafe/data/repositories.authentication/User_repository.dart';
import 'package:parksafe/data/repositories.authentication/authentication_repository.dart';
import 'package:parksafe/features/authentication/controllers/signup/usermodel.dart';
import 'package:parksafe/screens/login/verify_email.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  /// Variables
  final email = TextEditingController(); // Controller for email input
  final lastName = TextEditingController(); // Controller for last name input
  final username = TextEditingController(); // Controller for username input
  final password = TextEditingController(); // Controller for password input
  final firstName = TextEditingController(); // Controller for first name input
  final phoneNumber = TextEditingController(); // Controller for phone number input
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>(); // Form key for form validation
  
  /// -- SIGNUP
  void signup() async {
  try {
    // Start Loading
    Get.dialog(
      const Scaffold(
        backgroundColor: Color.fromARGB(255, 54, 244, 181),
        body: Center(
          child: CircularProgressIndicator(color: Colors.black),
        ),
      ),
      barrierDismissible: false,
    );

    // Check Internet Connectivity
    final connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      Get.back(); // Stop Loader
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }

    // Form Validation
    if (!signupFormKey.currentState!.validate()) {
      Get.back(); // Stop Loader
      return;
    }

    // Firebase Registration
    final userCredential =
        await AuthenticationRepository.instance
            .registerWithEmailAndPassword(
                email.text.trim(),
                password.text.trim());

    // Create User Model
    final newUser = UserModel(
      id: userCredential.user!.uid,
      firstName: firstName.text.trim(),
      lastName: lastName.text.trim(),
      username: username.text.trim(),
      email: email.text.trim(),
      phoneNumber: phoneNumber.text.trim(),
      profilePicture: '',
    );

    final userRepository = Get.put(UserRepository());
    await userRepository.saveUserRecord(newUser);

    Get.back();

    // Navigate
    Get.to(() => VerifyEmailScreen(email: email.text.trim()));

  } catch (e) {
    // Stop Loader if error happens
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }

    Get.snackbar("Error", e.toString());
  }
}
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parksafe/data/repositories.authentication/authentication_repository.dart';
import 'package:parksafe/screens/login/resetPass.dart';

class ForgetPasswordController extends GetxController {
  static ForgetPasswordController get instance => Get.find();

  final email = TextEditingController();
  final GlobalKey<FormState> forgetPasswordFormKey =
      GlobalKey<FormState>();

  /// Send Reset Password Email
  Future<void> sendPasswordResetEmail() async {
  try {
    if (!forgetPasswordFormKey.currentState!.validate()) {
      return;
    }

    // Show Loader
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    await AuthenticationRepository.instance
        .sendPasswordResetEmail(email.text.trim());

    Get.back(); // close loader

    //Show Bottom Success Snackbar
    Get.snackbar(
      "Sent",
      "Reset email sent successfully!",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white.withOpacity(0.15), 
      colorText: Colors.black,
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
      snackStyle: SnackStyle.FLOATING, //
      duration: const Duration(seconds: 2),
    );

    // Wait 2 seconds then redirect
    await Future.delayed(const Duration(seconds: 2));

    Get.to(() => ResetPassword(
          email: email.text.trim(),
        ));

  } catch (e) {
    Get.back();
    Get.snackbar(
      "Error",
      e.toString(),
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}

  /// Resend Reset Email
  Future<void> resendPasswordResetEmail(String userEmail) async {
    try {
      await AuthenticationRepository.instance
          .sendPasswordResetEmail(userEmail);

      Get.snackbar(
        "Sent",
        "Reset email sent again!",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
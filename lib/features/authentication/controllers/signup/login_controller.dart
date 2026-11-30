import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:parksafe/data/repositories.authentication/authentication_repository.dart';
import 'package:parksafe/screens/home_screen.dart';
import 'package:parksafe/screens/login/verify_email.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class LoginController extends GetxController {

  /// Variables
  final rememberMe = false.obs;
  final hidePassword = true.obs;
  final localStorage = GetStorage();
  final email = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    email.text = localStorage.read('REMEMBER_ME_EMAIL') ?? '';
    password.text = localStorage.read('REMEMBER_ME_PASSWORD') ?? '';
    super.onInit();
  }

  /// -- Email and Password SignIn
Future<void> emailAndPasswordSignIn() async {
  try {
    // Show simple loading dialog
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    //chwck internet
    final connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      Get.back();
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }

    // Form validation
    if (!loginFormKey.currentState!.validate()) {
      Get.back(); // close loader
      return;
    }

    // Save Data if Remember Me is selected
    if (rememberMe.value) {
      localStorage.write('REMEMBER_ME_EMAIL', email.text.trim());
      localStorage.write('REMEMBER_ME_PASSWORD', password.text.trim());
    }

    // Login user using email and pass authentication
    final userCredentials = await AuthenticationRepository.instance.loginWithEmailAndPassword(
              email.text.trim(),
              password.text.trim(),
            );

    // Close loader
    Get.back();

    // Redirect
    AuthenticationRepository.instance.screenRedirect();

  } catch (e) {
    Get.back(); // close loader
    Get.snackbar(
      "Login Failed",
      e.toString(),
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}

}
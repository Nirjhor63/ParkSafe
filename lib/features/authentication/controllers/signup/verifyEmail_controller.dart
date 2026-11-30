import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:parksafe/data/repositories.authentication/authentication_repository.dart';
import 'package:parksafe/screens/login/success.dart';


class VerifyEmailController extends GetxController {
  static VerifyEmailController get instance => Get.find();

  /// Send Email Whenever Verify Screen appears & Set Timer for auto redirect.
  @override
  void onInit() {
    sendEmailVerification();
    setTimerForAutoRedirect();
    super.onInit();
  }

  /// Send Email Verification link
  sendEmailVerification() async {
  try {
    await AuthenticationRepository.instance.sendEmailVerification();

    Get.snackbar(
      "Email Sent",
      "Please check your inbox and verify your email.",
    );

  } catch (e) {
    Get.snackbar(
      "Oh Snap!",
      e.toString(),
    );
  }
}

  /// Timer to automatically redirect on Email Verification
  setTimerForAutoRedirect() {
  Timer.periodic(
    const Duration(seconds: 1),
    (timer) async {
      await FirebaseAuth.instance.currentUser?.reload();
      final user = FirebaseAuth.instance.currentUser;

      if (user?.emailVerified ?? false) {
        timer.cancel();
        Get.off(() => const SuccessScreen());
      }
    },
  );
}

  /// Manually Check if Email Verified
  checkEmailVerificationStatus() async {
  final currentUser = FirebaseAuth.instance.currentUser;

  if (currentUser != null && currentUser.emailVerified) {
    Get.off(() => const SuccessScreen());
  }
}
}
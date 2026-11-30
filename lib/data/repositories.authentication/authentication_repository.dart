import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:parksafe/screens/home_screen.dart';
import 'package:parksafe/screens/login/login.dart';
import 'package:parksafe/screens/login/verify_email.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  /// Variables
  final deviceStorage = GetStorage();
  final _auth = FirebaseAuth.instance;

  /// Called from main.dart on app launch
  @override
  void onReady() {
    FlutterNativeSplash.remove();
    screenRedirect();
  }

  /// Function to Show Relevant Screen
  screenRedirect() async {
    final user = _auth.currentUser;
  if (user != null) {
    if (user.emailVerified) {
      Get.offAll(() => const HomeScreen());
    } else {
      Get.offAll(() => VerifyEmailScreen(email: _auth.currentUser?.email));
    }
  } else {
    // Local Storage
    deviceStorage.writeIfNull('IsFirstTime', true);

    // Check if it's the first time launching the app
    deviceStorage.read('IsFirstTime') != true
        ? Get.offAll(() => const LoginScreen()) // Redirect to Login Screen if not the first time
        : Get.offAll(const LoginScreen()); // Redirect to OnBoarding Screen if it's the first time
  }
}



/// [EmailAuthentication] - SignIn
Future<UserCredential> loginWithEmailAndPassword(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      print("FirebaseAuth Error Code: ${e.code}");
      print("FirebaseAuth Error Message: ${e.message}");
      throw e.message ?? "Login failed";
    } catch (e) {
      print("Unexpected Error: $e");
      throw "Something went wrong. Please try again";
    }
  }

/// [EmailAuthentication] - REGISTER
Future<UserCredential> registerWithEmailAndPassword(String email, String password) async{
    try {
      return await _auth.createUserWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Authentication failed';
    } on FirebaseException catch (e) {
      throw e.message ?? 'Firebase error occurred';
    } on FormatException {
      throw 'Invalid format';
    } on PlatformException catch (e) {
      throw e.message ?? 'Platform error';
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

/// [EmailVerification] - MAIL VERIFICATION
Future<void> sendEmailVerification() async {
  try {
    await _auth.currentUser?.sendEmailVerification();
  } on FirebaseAuthException catch (e) {
    throw e.message ?? "Authentication error";
  } on FirebaseException catch (e) {
    throw e.message ?? "Firebase error";
  } on PlatformException catch (e) {
    throw e.message ?? "Platform error";
  } catch (e) {
    throw "Something went wrong. Please try again";
  }
}



/// [EmailAuthentication] - FORGET PASSWORD
Future<void> sendPasswordResetEmail(String email) async {
  try {
    await _auth.sendPasswordResetEmail(email: email);
  } on FirebaseAuthException catch (e) {
    throw e.message ?? "Authentication error";
  } on FirebaseException catch (e) {
    throw e.message ?? "Firebase error";
  } on PlatformException catch (e) {
    throw e.message ?? "Platform error";
  } catch (e) {
    throw "Something went wrong. Please try again";
  }
}



/// [LogoutUser] - Valid for any authentication.
Future<void> logout() async {
  try {
    await FirebaseAuth.instance.signOut();
    Get.offAll(() => const LoginScreen());
  } catch (e) {
    Get.snackbar(
      "Logout Failed",
      e.toString(),
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}

}
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parksafe/features/authentication/controllers/signup/forget_password_controller.dart';
import 'package:parksafe/screens/login/login.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key, required this.email});
  final String email;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 54, 244, 181),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 54, 244, 181),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: () => Get.back(), icon: const Icon(CupertinoIcons.clear)) 
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            children: [
              // Image
              Image.asset(
                'assets/images/verify.png',
                height: 150,
              ),
              const SizedBox(height: 32),

              // Title, subtitle
              Text('Password Reset Email Sent!',
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text('We Have Sent You a Secure Link to Safely Change Your Password and Keep Your Account Protected.',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.bold
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Buttons
              SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => Get.offAll(() => const LoginScreen()), child: const Text('Done'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 10, 176, 82),
                  foregroundColor: Colors.white,
                ),
              ),),
              const SizedBox(height: 16),
              SizedBox(width: double.infinity, child: TextButton(onPressed: () => ForgetPasswordController.instance.resendPasswordResetEmail(email), child: Text('Resend Email'))),
            ],
          ),
        ),
      ),
    );
  }
}
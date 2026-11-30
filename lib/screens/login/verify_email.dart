import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parksafe/data/repositories.authentication/authentication_repository.dart';
import 'package:parksafe/features/authentication/controllers/signup/verifyEmail_controller.dart';
import 'package:parksafe/screens/login/login.dart';
import 'package:parksafe/screens/login/success.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key, this.email});

  final String? email;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VerifyEmailController());

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 54, 244, 181),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 54, 244, 181),
        automaticallyImplyLeading: false,
        actions: [
         IconButton(onPressed: () => AuthenticationRepository.instance.logout(), icon: const Icon(CupertinoIcons.clear)) 
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Image
              Image.asset(
                'assets/images/verify.png',
                height: 150,
              ),
              const SizedBox(height: 32),

              // Title, subtitle
              Text('Verify Your Email Address!',
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(email ?? '',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text('Congratulations! Your Account Awaits; Verify Your Email to Start!',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.bold
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Buttons
              SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => controller.checkEmailVerificationStatus(), child: const Text('Continue'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),),
              const SizedBox(height: 16),

              SizedBox(width: double.infinity, child: TextButton(onPressed: () => controller.sendEmailVerification(), child: Text('Resend Email'))),
            ],
          ),
        ),
      ),
    );
  }
}
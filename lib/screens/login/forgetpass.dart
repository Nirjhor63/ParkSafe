import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parksafe/features/authentication/controllers/signup/forget_password_controller.dart';
import 'package:parksafe/features/authentication/controllers/signup/validation.dart';
import 'package:parksafe/screens/login/resetPass.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgetPasswordController());

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 54, 244, 181),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 54, 244, 181),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //headings
            Text('Forget Password',
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold
                ),
              ),
            const SizedBox(height: 16),
            Text('Please Enter Your Email to Reset The Password:',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold
                ),
              ),
              const SizedBox(height: 32),

            //Textfield
            Form(
              key: controller.forgetPasswordFormKey,
              child: TextFormField(
                controller: controller.email,
                validator: TValidator.validateEmail,
                decoration: InputDecoration(
                  labelText: 'Enter Email',
                ),
              ),
            ),
            const SizedBox(height: 32),

            //Submit button
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => controller.sendPasswordResetEmail(), child: const Text('Submit'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 10, 176, 82),
                  foregroundColor: Colors.white,
                ),
              ),),
              const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
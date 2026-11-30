import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parksafe/features/authentication/controllers/signup/signup_controller.dart';
import 'package:parksafe/features/authentication/controllers/signup/validation.dart';
import 'package:parksafe/screens/login/verify_email.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(SignupController());

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 54, 244, 181),
      appBar: AppBar(backgroundColor: const Color.fromARGB(255, 54, 244, 181),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text('Create Your Acount',style: TextStyle(fontWeight: FontWeight.bold),),
              const SizedBox(height: 32,),

              // Form
              Form(
                key: controller.signupFormKey,
                child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: controller.firstName,
                          validator: (value) => TValidator.validateEmptyText('First Name', value),
                          expands: false,
                          decoration: const InputDecoration(
                            labelText: 'First Name',
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: controller.lastName,
                          validator: (value) => TValidator.validateEmptyText('Last Name', value),
                          expands: false,
                          decoration: const InputDecoration(
                            labelText: 'Last Name',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  //username
                  TextFormField(
                    controller: controller.username,
                    validator: (value) => TValidator.validateEmptyText('Username', value),
                    expands: false,
                    decoration: const InputDecoration(
                      labelText: 'Username',
                    ),
                  ),
                  const SizedBox(height: 16),

                  //Email
                  TextFormField(
                    controller: controller.email,
                    validator: (value) => TValidator.validateEmail(value),
                    expands: false,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Phone num
                  TextFormField(
                    controller: controller.phoneNumber,
                    validator: (value) => TValidator.validatePhoneNumber(value),
                    expands: false,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Password
                  TextFormField(
                    controller: controller.password,
                    validator: (value) => TValidator.validatePassword(value),
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                    ),
                  ),
                  const SizedBox(height: 36),

                  //Signup Button
                  SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => controller.signup(), child: const Text('Create Account'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 10, 176, 82),
                    foregroundColor: Colors.white,
                  ),
                  ),)
                ],
              )),
              const SizedBox(height: 20),

              // Divider
              // Social Buttons
            ],
          ),
        ),
      ),
    );
  }
}
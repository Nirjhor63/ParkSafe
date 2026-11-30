import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parksafe/features/authentication/controllers/signup/login_controller.dart';
import 'package:parksafe/features/authentication/controllers/signup/validation.dart';
import 'package:parksafe/screens/login/forgetpass.dart';
import 'package:parksafe/screens/login/signup.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscurePassword = true;
  @override

  Widget build(BuildContext context) {

    final controller = Get.put(LoginController());

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 54, 244, 181),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 56,
            left: 24,
            bottom: 24,
            right: 24,
          ),
          child: Column(
            children: [
              // logo, title and subtitle
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/images/parksafe.png',
                    height: 190,
                  ),
                  const SizedBox(height: 20),
                ],
              ),

              // Form
              Form(
                key: controller.loginFormKey,
                child: Column(
                children: [
                  // Email
                  TextFormField(
                    controller: controller.email,
                    validator: (value) => TValidator.validateEmail(value),
                    decoration: const InputDecoration(
                      labelText: 'Email',
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Password
                  TextFormField(
                    controller: controller.password,
                    validator: (value) =>
                        TValidator.validateEmptyText('Password', value),
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Remember me and forget pass
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Remember me
                      Row(
                        children: [
                          Obx(() => Checkbox(value: controller.rememberMe.value, onChanged: (value) => controller.rememberMe.value = !controller.rememberMe.value)),
                          const Text('Remember Me')
                        ],
                      ),

                      //Forget pass
                      TextButton(onPressed: () => Get.to(() => const ForgetPassword()), child: Text('Forget Password?'))
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Sign in button
                  SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => controller.emailAndPasswordSignIn(), child: Text('Sign in'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 10, 176, 82),
                    foregroundColor: Colors.white,
                  ),
                  )),

                  // create acc button
                  SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () => Get.to(() => const SignupScreen()), child: Text('Create Account'))),
                ],
              )),
              const SizedBox(height: 20),

              //Divider

              // footer
            ],
          ),
        ),
      ),
    );
  }
}
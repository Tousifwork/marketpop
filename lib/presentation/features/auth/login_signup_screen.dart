import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marketpop/presentation/navigation/app_routes.dart';

class LoginSignupScreen extends StatelessWidget {
  const LoginSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        // Set up the gradient background
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
               // Top color
              Color(0xFFF5E5A9),
              Color(0xFFFBEA),// Bottom color
              Colors.white,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        // Center the content
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Your logo image
              Image.asset(
                'assets/images/splash_screen/bee_logo_splash.png',
                width: 200,
              ),
              const SizedBox(height: 20),
              // "MP" text
              // const Text(
              //   'MP',
              //   style: TextStyle(
              //     fontSize: 32,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
              const SizedBox(height: 60),
              // Login Button with a gradient background
              GestureDetector(
                onTap: () {
                  // Use GetX to navigate to the login screen
                  Get.toNamed(AppRoutes.login);
                },
                child: Container(
                  width: 335,
                  height: 48,
                  decoration: ShapeDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment(0.00, 0.50),
                      end: Alignment(1.00, 0.50),
                      colors: [Color(0xFFFFA167), Color(0xFFFFDF6F)],
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'Log In',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF3F3F3F),
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Sign Up Button with a dark color
              GestureDetector(
                onTap: () {
                  // Use GetX to navigate to the signup screen
                  Get.toNamed(AppRoutes.signup);
                },
                child: Container(
                  width: 335,
                  height: 48,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF3F3F3F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'Sign Up',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../../navigation/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Use a delay to simulate a loading period before navigating
    Timer(const Duration(seconds: 3), () {
      Get.offNamed(AppRoutes.secondSplash);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Set up the gradient background based on the image provided
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 255, 255, 255), // Top color
              Color.fromARGB(255, 201, 198, 112), // Bottom color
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
                width: 150,
              ),
              const SizedBox(height: 20), // Spacing between logo and text
              // Your app name text
              const Text(
                'MarketPop',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Serif',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

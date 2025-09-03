import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marketpop/presentation/navigation/app_routes.dart';

class SecondSplashScreen extends StatefulWidget {
  const SecondSplashScreen({super.key});

  @override
  State<SecondSplashScreen> createState() => _SecondSplashScreenState();
}

class _SecondSplashScreenState extends State<SecondSplashScreen> {
  @override
  void initState() {
    super.initState();
    // Use a delay to simulate a loading period before navigating
    Timer(const Duration(seconds: 3), () {
      Get.offNamed(AppRoutes.loginSignup);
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
              // The bee image
              Image.asset(
                'assets/images/splash_screen/second_splash.png',
                width: 200,
              ),
              const SizedBox(height: 20),
              // "Good morning" text
              // const Text(
              //   'Good morning',
              //   style: TextStyle(
              //     fontSize: 32,
              //     fontWeight: FontWeight.bold,
              //     fontFamily: 'Serif',
              //   ),
              // ),
              // // "Crafty by Gigi" text
              // const Text(
              //   'Crafty by Gigi',
              //   style: TextStyle(
              //     fontSize: 24,
              //     fontStyle: FontStyle.italic,
              //     fontFamily: 'Cursive',
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

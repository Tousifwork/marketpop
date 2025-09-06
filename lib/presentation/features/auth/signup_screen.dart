import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marketpop/presentation/navigation/app_routes.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        // Set up the gradient background
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF5E5A9),// Top color
              Color(0xFFFBEA),
              Colors.white,
              // Bottom color
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back button
                SizedBox(height: MediaQuery.of(context).padding.top + 0),
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: () {
                    Get.back();
                  },
                ),
                // "Sign Up" text
                const Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Sign Up',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 30),
                // Logo
                Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                    'assets/images/login/bee_logo.png',
                    width: 100,
                  ),
                ),
                const SizedBox(height: 20),
                // "Create Account" text
                const Text(
                  'Create Account',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 20),
                // Name Field
                _buildTextField(
                  hintText: 'Enter Name',
                  prefixIcon: Icons.person_outline,
                ),
                const SizedBox(height: 15),
                // Phone Number Field
                _buildTextField(
                  hintText: 'Enter Phone Number',
                  prefixIcon: Icons.phone_outlined,
                ),
                const SizedBox(height: 15),
                // Email Field
                _buildTextField(
                  hintText: 'Enter Email Address',
                  prefixIcon: Icons.email_outlined,
                ),
                const SizedBox(height: 15),
                // Password Field
                _buildTextField(
                  hintText: 'Enter Password',
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                ),
                const SizedBox(height: 15),
                // Remember me checkbox
                Row(
                  children: [
                    Checkbox(
                      value: false,
                      onChanged: (value) {},
                      activeColor: const Color(0xFF3F3F3F),
                    ),
                    const Text('Remember me', style: TextStyle(fontSize: 16)),
                  ],
                ),
                const SizedBox(height: 20),
                // Sign Up Button with the gradient color
                SizedBox(
                  width: double.infinity,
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
                        'Sign Up',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF1A1A1A),
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // "Or Continue With" text
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Or Continue With',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ),
                const SizedBox(height: 0),

                GestureDetector(
                  onTap: () {
                    // Handle Google sign-in
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/login/google_Icon.png',
                          height: 24,
                        ),
                        const SizedBox(width: 5),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 0),
                // "Have an account? Log In" text
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Have an account?'),
                    const SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(AppRoutes.login);
                      },
                      child: const Text(
                        'Log In',
                        style: TextStyle(
                          color: Color(0xFFFFA167),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // A helper method for building a text field with a consistent style
  Widget _buildTextField({
    required String hintText,
    required IconData prefixIcon,
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3C7),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color(0xFF1A1A1A), // Text color
            fontSize: 15,
            fontFamily: 'Roboto', // Use Roboto font
            fontWeight: FontWeight.w400, // Font weight
          ),
          prefixIcon: Icon(prefixIcon, color: const Color(0xFFFFA167)),
          suffixIcon: isPassword
              ? const Icon(
                  Icons.remove_red_eye_outlined,
                  color: Color(0xFFFFA167),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
        ),
      ),
    );
  }
}

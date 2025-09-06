import 'package:get/get.dart';
import 'package:marketpop/presentation/features/auth/forget_password_screen.dart';
import 'package:marketpop/presentation/features/auth/login_signup_screen.dart';
import 'package:marketpop/presentation/features/auth/otp_screen.dart';
import 'package:marketpop/presentation/features/home/feedback_screen.dart';
import 'package:marketpop/presentation/features/home/home_screen.dart';
import 'package:marketpop/presentation/features/home/location.dart';
import 'package:marketpop/presentation/features/onboarding/splash_screen.dart';
import 'package:marketpop/presentation/features/onboarding/second_splash_screen.dart';
import 'package:marketpop/presentation/features/auth/login_screen.dart';
import 'package:marketpop/presentation/features/auth/signup_screen.dart';

import '../features/auth/reset_password_screen.dart';
import '../features/home/reminders_and_notifications_screen.dart';

// A class to hold all our named routes for easy access
abstract class AppRoutes {
  static const initial = '/';
  static const secondSplash = '/second_splash';
  static const loginSignup = '/login_signup';
  static const login = '/login';
  static const signup = '/signup';
  static const  forgotPassword = '/forgot_password_screen';
  static const  otp = '/otp_screen';
  static const  resetPassword = '/reset_password_screen';
  static const String home = '/home_screen';
  static const String feedback = '/feedback_screen';
  static const String reminders = '/reminders_and_notifications_screen';
  static const String location = '/location_screen'; // Added location route

  static final routes = [
    // The first splash screen is the initial route
    GetPage(
      name: initial,
      page: () => const SplashScreen(),
    ),
    // The second splash screen
    GetPage(
      name: secondSplash,
      page: () => const SecondSplashScreen(),
    ),
    // The main login/signup screen
    GetPage(
      name: loginSignup,
      page: () =>  LoginSignupScreen(),
    ),
    // The individual login screen
    GetPage(
      name: login,
      page: () =>  LoginScreen(),
    ),
    // The individual signup screen
    GetPage(
      name: signup,
      page: () =>  SignupScreen(),
    ),
    GetPage(
        name: forgotPassword,
        page: () => const ForgotPasswordScreen()
    ),
    GetPage(name: otp, page: () => const OtpScreen()),
    GetPage(name: resetPassword, page: () => const ResetPasswordScreen()),
    GetPage(name: home, page: () => const HomeScreen()),
    GetPage(name: feedback, page: () => const FeedbackScreen()),
    GetPage(name: reminders, page: () => const RemindersAndNotificationsScreen()),
    GetPage(name: location, page: () => const LocationScreen()),
  ];
}

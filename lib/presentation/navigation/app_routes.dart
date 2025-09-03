import 'package:get/get.dart';
import 'package:marketpop/presentation/features/auth/login_signup_screen.dart';
import 'package:marketpop/presentation/features/onboarding/splash_screen.dart';
import 'package:marketpop/presentation/features/onboarding/second_splash_screen.dart';
import 'package:marketpop/presentation/features/auth/login_screen.dart';
import 'package:marketpop/presentation/features/auth/signup_screen.dart';

// A class to hold all our named routes for easy access
abstract class AppRoutes {
  static const initial = '/';
  static const secondSplash = '/second_splash';
  static const loginSignup = '/login_signup';
  static const login = '/login';
  static const signup = '/signup';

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
  ];
}

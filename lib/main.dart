import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marketpop/presentation/navigation/app_routes.dart';


// The main entry point of the application
void main() {
  runApp(const MyApp());
}

// The root widget of the application, using GetMaterialApp for GetX features
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'MarketPop App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // This is where we define our initial route and all available routes
      initialRoute: AppRoutes.initial,
      getPages: AppRoutes.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}

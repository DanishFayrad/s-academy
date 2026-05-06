import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:s_academy/splash_screen.dart';


void main() {
  runApp(const SAcademyApp());
}

class SAcademyApp extends StatelessWidget {
  const SAcademyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'S-Academy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF1a1a1a),
      ),
      home:  SplashScreen()
    );
  }
}
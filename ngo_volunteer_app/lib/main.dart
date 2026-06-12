import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const VolunteerApp());
}

class VolunteerApp extends StatelessWidget {
  const VolunteerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NGO Volunteer Connect',
      debugShowCheckedModeBanner: false, // Removes the red debug banner
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SplashScreen(), // Sets Splash Screen as the initial route
    );
  }
}
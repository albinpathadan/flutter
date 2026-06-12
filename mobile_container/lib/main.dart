import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MobileContainerApp());
}

class MobileContainerApp extends StatelessWidget {
  const MobileContainerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mobile Container',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
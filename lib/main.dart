import 'package:flutter/material.dart';
import 'splash_screen.dart';

void main() {
  runApp(const CancerDiagnosticApp());
}

class CancerDiagnosticApp extends StatelessWidget {
  const CancerDiagnosticApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cancer-AI',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: SplashScreen(), // App now starts here
    );
  }
}
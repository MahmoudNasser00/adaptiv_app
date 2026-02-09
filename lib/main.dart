
import 'package:flutter/material.dart';
import 'features/home/home_screen.dart';

void main() {
  runApp(const SignSightApp());
}

class SignSightApp extends StatelessWidget {
  const SignSightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF2D2F6D),
        scaffoldBackgroundColor: const Color(0xFFF4F5FB),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

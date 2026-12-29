import '/HomePage.dart';
import 'package:flutter/material.dart';
import 'HomePage.dart';
import 'features/auth/login_screen.dart';

// import 'features/auth/login_screen.dart'; // Ensure this matches the exact filename

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:LoginScreen()
    );
  }
}
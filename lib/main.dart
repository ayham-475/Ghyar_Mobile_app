import 'package:first_app/learning/HomePage.dart';
import 'package:flutter/material.dart';
import 'HomePage.dart'; // Ensure this matches the exact filename

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Homepage()
    );
  }
}
import 'package:flutter/material.dart';
import 'package:mart_app/featues/auth/signup.dart';
import 'package:mart_app/featues/intro/splach_screen.dart';



void main() {
  runApp(const MartApp());
}

class MartApp extends StatelessWidget {
  const MartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Signup(),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:untitled1/screens/splash_screen.dart';

void main() {
  runApp(KidsLearningApp());
}

class KidsLearningApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Kids Learning",
      theme: ThemeData(
        fontFamily: "Arial",
      ),
      home: SplashScreen(),
    );
  }
}
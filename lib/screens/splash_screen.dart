import 'package:flutter/material.dart';
import 'start_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => StartScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🔹 الخلفية
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/splash_bg.jpeg'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🔹 اللودينج تحت شوية
          Align(
            alignment: Alignment(0, 0.4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TypingLoading(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 🔵 Loading بشكل typing (...)
class TypingLoading extends StatefulWidget {
  @override
  _TypingLoadingState createState() => _TypingLoadingState();
}

class _TypingLoadingState extends State<TypingLoading> {
  String dots = "";

  @override
  void initState() {
    super.initState();
    animateDots();
  }

  void animateDots() async {
    while (mounted) {
      await Future.delayed(Duration(milliseconds: 400));
      setState(() {
        if (dots.length >= 3) {
          dots = "";
        } else {
          dots += ".";
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      "Loading$dots",
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.blue.shade900,
        fontSize: 28,
      ),
    );
  }
}
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:share_prefss/screen/LoginScreen.dart';
import 'package:share_prefss/screen/ProfileScreen.dart';
import 'package:share_prefss/screen/SignupScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 5), () async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      bool isLoggedIn = prefs.getBool("isLogin") ?? false;
      String? email = prefs.getString("email");
      String? password = prefs.getString("password");

      var nextScreen;

      if (isLoggedIn) {
        nextScreen= ProfileScreen();
      } else if (email != null && password != null) {
        nextScreen = LoginScreen();
      } else {
        nextScreen = SignupScreen();
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => nextScreen),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Center(
              child: CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage("m/img.png"),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Column(
              children: [
                Text(
                  "Business Management",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2),
                ),
                SizedBox(height: 5),
                Text("V 1.0.0"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'Provider/Signup_provider.dart';
import 'SplashScreen.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Signup_provider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    ),
  );
}
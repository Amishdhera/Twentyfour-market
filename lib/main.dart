import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const Bazar24App());
}

class Bazar24App extends StatelessWidget {
  const Bazar24App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '24 Bazar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.redAccent,
        //fontFamily: 'Poppins',
      ),
      home: const SplashScreen(),
    );
  }
}

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:instagram_ui/Screens/loginScreen/login.dart';
import 'package:instagram_ui/widgets/uihelper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: ((context) => const LoginScreen())));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          UiHelper.imageWidget(imageUrl: 'logo.png'),
          const SizedBox(
            height: 10,
          ),
          UiHelper.imageWidget(imageUrl: 'text.png'),
        ],
      ),
    );
  }
}

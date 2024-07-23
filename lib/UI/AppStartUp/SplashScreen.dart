import 'dart:async';
import 'package:flutter/material.dart';
import 'package:turbo_credit/UI/AppStartUp/welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(Duration(seconds: 3), () {
      setState(() {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
          return WelcomeScreen();
        }));
      });
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bg_pic.jpg",)
          )
        ),
        child: Image.asset("assets/turbo_credit.png"),
      )
    );
  }
}

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:turbo_credit/UI/AppStartUp/AppOnBoardingScreen.dart';
import 'package:turbo_credit/Utils/Constant/AssetContants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 2000), () {
      Navigator.of(context).pushNamedAndRemoveUntil(
          RouteConstant.appOnBoardingUI, (route) => false);
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: Container(
          width: double.infinity,
          height: size.height,
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(
                    AssetConstant.splashBG,
                  ))),
          child: Image.asset(AssetConstant.turboCreditLogo),
        ));
  }
}

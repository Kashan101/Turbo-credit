import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:turbo_credit/UI/AppStartUp/SplashScreen.dart';
import 'package:turbo_credit/UI/AppStartUp/AppOnBoardingScreen.dart';
import 'package:turbo_credit/UI/Auth/Login/Login.dart';
import 'package:turbo_credit/UI/Auth/Signup/SignUp.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    const animationDuration = Duration(microseconds: 300);
    final routeArgs = settings.arguments;
    switch (settings.name) {
      case RouteConstant.initialRoute:
        return PageTransition(
            child: const SplashScreen(),
            type: PageTransitionType.fade,
            duration: animationDuration);
      case RouteConstant.appOnBoardingUI:
        return PageTransition(
            child: const AppOnBoardingScreen(),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.loginUI:
        return PageTransition(
            child:  LoginScreen(),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.signupUI:
        return PageTransition(
            child:  SignupScreen(),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(builder: (_) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Error"),
        ),
        body: const Center(
          child: Text("Error"),
        ),
      );
    });
  }
}

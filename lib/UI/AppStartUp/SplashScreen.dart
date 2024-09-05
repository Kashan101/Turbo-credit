import 'dart:async';
import 'package:flutter/material.dart';
import 'package:turbo_credit/Services/AppLinkService/AppLinkService.dart';
import 'package:turbo_credit/Services/NotificationService/PushNotificationService.dart';
import 'package:turbo_credit/Services/SharePreferencesService/SharePreferenceService.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/KeysConstant.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';
import 'package:turbo_credit/Utils/Globals.dart' as globals;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  checkAppStatus() async {
    PushNotificationService().callPushNotificationService(context);
    bool isOnBoardingScreenComplete =
        await SharedPreferencesService().checkKey(KeysConstant.onBoardingScreenComplete);
    String? isUserIdAvailable = await SharedPreferencesService().getString(KeysConstant.userId);
    globals.isUserEnableThePin = await SharedPreferencesService().checkKey(KeysConstant.isUserEnableThePin);
    Future.delayed(Duration(milliseconds: 2000), () {
      if (isOnBoardingScreenComplete) {
        if (isUserIdAvailable != null && isUserIdAvailable != "" && isUserIdAvailable.isNotEmpty) {
          globals.userId = int.parse(isUserIdAvailable);
          Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.appHomeScreenUI, (route) => false);
        } else {
          Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.loginUI, (route) => false,
              arguments: {"comeFromPinCode": false, "showMessage": false, "message": ""});
        }
      } else {
        Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.welcomeToFinancialUI, (route) => false);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    checkAppStatus();
    WidgetsBinding.instance.addPostFrameCallback((_) => AppLinkService.init(context));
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
                    AssetsImages.splashBG,
                  ))),
          child: Image.asset(AssetsImages.financiaLogo),
        ));
  }
}

import 'package:flutter/services.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class HelperFunction {
  setStatusBarSetting() {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: ColorConstants.whiteColor, // Transparent status bar
      statusBarBrightness: Brightness.dark, // Dark text for status bar
      statusBarIconBrightness: Brightness.dark, // Dark text for status bar
    ));
  }
}

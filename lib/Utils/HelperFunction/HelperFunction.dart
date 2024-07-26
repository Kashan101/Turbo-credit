import 'package:flutter/services.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class HelperFunction {
  setStatusBarSetting({Brightness? brightness}) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: ColorConstants.transparent, // Transparent status bar
      statusBarBrightness: brightness ?? Brightness.dark, // Dark text for status bar
      statusBarIconBrightness: brightness ?? Brightness.dark, // Dark text for status bar
    ));
  }
}

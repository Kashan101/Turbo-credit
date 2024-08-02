import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:intl/intl.dart';

class HelperFunction {
  setStatusBarSetting({Brightness? brightness}) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: ColorConstants.transparent, // Transparent status bar
      statusBarBrightness: brightness ?? Brightness.dark, // Dark text for status bar
      statusBarIconBrightness: brightness ?? Brightness.dark, // Dark text for status bar
    ));
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  changeDateTimeFormat(String? format, String? value, {bool convertToTimeOfDay = false}) {
    DateTime? dateTime;
    if (convertToTimeOfDay) {
      final timeOfDay = TimeOfDay.fromDateTime(DateTime.parse("0000-00-00 $value"));
      dateTime = DateTime.now().copyWith(hour: timeOfDay.hour, minute: timeOfDay.minute);
    } else {
      dateTime = DateTime.parse(value!);
    }

    return DateFormat(format ?? 'EEEE, d MMM, yyyy').format(dateTime);
  }
}

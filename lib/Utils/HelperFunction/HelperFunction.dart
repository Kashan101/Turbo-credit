import 'dart:io';
import 'dart:math';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart' as rootServices;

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

  String formatHHMMSS(int? seconds) {
    if (seconds != null && seconds != 0) {
      int hours = (seconds / 3600).truncate();
      seconds = (seconds % 3600).truncate();
      int minutes = (seconds / 60).truncate();

      String hoursStr = (hours).toString().padLeft(2, '0');
      String minutesStr = (minutes).toString().padLeft(2, '0');
      String secondsStr = (seconds % 60).toString().padLeft(2, '0');

      if (hours == 0) {
        return "$minutesStr:$secondsStr";
      }
      return "$hoursStr:$minutesStr:$secondsStr";
    } else {
      return "";
    }
  }

  getFileSize(String filepath, int decimals) async {
    var file = File(filepath);
    int bytes = await file.length();
    if (bytes <= 0) return "0 B";
    const suffixes = ["B", "KB", "MB", "GB", "TB", "PB", "EB", "ZB", "YB"];

    var i = (log(bytes) / log(1024)).floor();
    debugPrint("File Size: ${((bytes / pow(1024, i)).toStringAsFixed(decimals)) + ' ' + suffixes[i]}");
    return ((bytes / pow(1024, i)).toStringAsFixed(decimals)) + ' ' + suffixes[i];
  }

  Future<File> getImageFileFromAssets(String path) async {
    final byteData = await rootBundle.load('assets/$path');

    final file = File('${(await getTemporaryDirectory()).path}/$path');
    await file.create(recursive: true);
    await file.writeAsBytes(byteData.buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes));

    return file;
  }
}

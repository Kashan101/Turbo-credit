import 'dart:io';
import 'dart:math';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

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

  bool checkDateDurationDifferent({int? selectPlanMonth, DateTime? startDate, DateTime? endDate}) {
    Duration? difference = endDate?.difference(startDate!);
    if (difference!.inDays >= 30) {
      int months = (difference.inDays / 30).floor();

      return months == selectPlanMonth;
    } else {
      return false;
    }
  }

  String checkTimeDurationDifferent(BuildContext context, DateTime providedDateTime) {
    DateTime now = DateTime.now();

    // Calculate the difference
    Duration difference = now.difference(providedDateTime);

    // Convert the difference to a human-readable string
    if (difference.inDays >= 365) {
      int years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? "year" : "years"}';
    } else if (difference.inDays >= 30) {
      int months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? "month" : "months"}';
    } else if (difference.inDays >= 1) {
      return '${difference.inDays} ${difference.inDays == 1 ? "day" : "days"}';
    } else if (difference.inHours >= 1) {
      return '${difference.inHours} ${difference.inHours == 1 ? "hr" : "hrs"}';
    } else if (difference.inMinutes >= 1) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? "min" : "mins"}';
    } else {
      return "Just now";
    }
  }

  void copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ShowToast().showFlushBar(context, message: 'Copied to clipboard');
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

  Future<File> urlToFile(context, String imageUrl) async {
    // Get the temporary directory of the device
    final tempDir = await getTemporaryDirectory();

    // Create a filename based on the URL
    final fileName = path.basename(imageUrl);

    // Path to store the image
    final filePath = path.join(tempDir.path, fileName);

    // Download the image as bytes from the URL
    final response = await http.get(Uri.parse(ApiUrl.apiBaseUrl + imageUrl));
    print("ImageResponse: $response");
    if (response.statusCode == 200) {
      // Save the image as a file
      final file = File(filePath);
      return await file.writeAsBytes(response.bodyBytes);
    } else {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
      throw Exception("Failed to download image");
    }
  }

  urlToFile2(context, String imageUrl) async {
    // Get the temporary directory of the device
    final tempDir = await getTemporaryDirectory();

    // Create a filename based on the URL
    final fileName = path.basename(imageUrl);

    // Path to store the image
    final filePath = path.join(tempDir.path, fileName);

    // Download the image as bytes from the URL
    final response = await http.Client().send(http.Request('GET', Uri.parse(ApiUrl.apiBaseUrl + imageUrl)));
    print("ImageResponse: $response");
    final file = File(filePath);
    final sink = file.openWrite();
    response.stream.listen(
      (data) {
        print(data);
        sink.add(data);

        // Update the progress
      },
      onDone: () async {
        await sink.flush();
        await sink.close();
      },
      onError: (error) {
        // Handle error
        print('Error downloading image: $error');
      },
    );
  }

  Widget Function(
    BuildContext context,
    int index,
    Animation<double> animation,
  ) animationItemBuilder(
    Widget Function(int index) child, {
    EdgeInsets padding = EdgeInsets.zero,
  }) =>
      (
        BuildContext context,
        int index,
        Animation<double> animation,
      ) =>
          FadeTransition(
            opacity: Tween<double>(
              begin: 0,
              end: 1,
            ).animate(animation),
            child: SlideTransition(
              position: Tween<Offset>(
                begin: Offset(0, -0.1),
                end: Offset.zero,
              ).animate(animation),
              child: Padding(
                padding: padding,
                child: child(index),
              ),
            ),
          );
}

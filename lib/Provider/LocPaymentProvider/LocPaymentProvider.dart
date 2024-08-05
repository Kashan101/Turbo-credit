import 'dart:io';

import 'package:flutter/material.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';

class LocPaymentProvider extends ChangeNotifier {
  List<File> documentList = [];
  List<String?> paymentPlanDurationList = [
    "3 Month",
    "4 Month",
    "5 Month",
    "6 Month",
    "7 Month",
    "8 Month",
    "9 Month",
    "10 Month",
    "11 Month",
    "12 Month",
  ];

  setDocumentFiles(context, File file) {
    bool checkFileExist = documentList.where((element) => element.path == file.path).isEmpty;

    if (documentList.contains(file)) {
      print("Already Exist");
      ShowToast().showFlushBar(context, message: "File already exist", error: true);
    } else {
      documentList.add(file);
    }
    print(documentList);
    notifyListeners();
  }
}

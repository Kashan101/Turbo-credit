import 'dart:io';

import 'package:flutter/material.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Models/UserLocInstallment/UserLocInstallmentResponseModel.dart';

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
  UserLocInstallmentResponseModel? userLocInstallmentResponseModel;
  int? paymentPlanDuration;
  int? paymentType;
  int? installmentType = 0;
  DateTime? startDate;
  DateTime? endDate;
  TextEditingController amount = TextEditingController();

  setUserLocInstallmentResponse(UserLocInstallmentResponseModel response) {
    userLocInstallmentResponseModel = response;
    notifyListeners();
  }

  setStartAndEndDate(DateTime dateTime, {bool isStartDate = true}) {
    if (isStartDate) {
      startDate = dateTime;
    } else {
      endDate = dateTime;
    }

    notifyListeners();
  }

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

  reset() {
    amount.clear();
    paymentPlanDuration = null;
    paymentType = null;
    startDate = null;
    endDate = null;
  }
}

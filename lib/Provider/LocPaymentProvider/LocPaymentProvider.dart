import 'dart:io';

import 'package:flutter/material.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Models/UserLocInstallment/GetUserLocResponseModel.dart';
import 'package:turbo_credit/Models/UserLocInstallment/UserLocInstallmentResponseModel.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class LocPaymentProvider extends ChangeNotifier {
  List<File> documentList = [];
  List<String> documentFileSizeList = [];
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
  List<String?> paymentTypePlan = [
    "Bi Weekly",
    "Bi Monthly",
  ];
  DateTime currentDate = DateTime.now();
  bool isLocExpire = false;
  GetUserLocResponseModel? userLocResponse;
  UserLocInstallmentResponseModel? userLocInstallmentResponseModel;
  int? paymentPlanDuration;
  int? paymentType;
  int? locInstallmentType = 0;
  DateTime? startDate;
  DateTime? endDate;
  TextEditingController amount = TextEditingController();

  setUserLocInstallmentResponse(UserLocInstallmentResponseModel response) {
    userLocInstallmentResponseModel = response;
    notifyListeners();
  }

  setUserLocResponse(GetUserLocResponseModel response) {
    userLocResponse = response;
    if (userLocResponse != null &&
        userLocResponse!.data != null &&
        userLocResponse!.data != [] &&
        userLocResponse!.data!.isNotEmpty) {
      checkLocExpiry();
    }
    notifyListeners();
  }

  checkLocExpiry() {
    isLocExpire = userLocResponse!.data!.any((element) {
      DateTime? endDateOnly = DateTime.tryParse(element.endDate!)?.copyWith(hour: 0, minute: 0, second: 0);
      DateTime? currentDateOnly = DateTime(currentDate.year, currentDate.month, currentDate.day);
      print(endDateOnly);
      print(currentDateOnly);
      return currentDateOnly.isAfter(endDateOnly!);
    });
    debugPrint("isLocExpire: $isLocExpire");
    notifyListeners();
  }

  setStartAndEndDate(DateTime? dateTime, {bool isStartDate = true}) {
    if (isStartDate) {
      startDate = dateTime;
    } else {
      endDate = dateTime;
    }

    notifyListeners();
  }

  setDocumentFiles(context, File? file, {List<File>? multiFiles}) {
    if (multiFiles != null) {
      for (var fileData in multiFiles) {
        bool checkFileExist = documentList.where((element) => element.path == fileData.path).isEmpty;
        if (checkFileExist) {
          getDocumentFileSize(fileData).then((value) {
            documentFileSizeList.add(value);
            documentList.add(fileData);
          });
        } else {
          ShowToast().showFlushBar(context, message: "File already exist", error: true);
        }
      }
    } else {
      bool checkFileExist = documentList.any((element) {
        return element.absolute.path == file!.absolute.path;
      });
      if (checkFileExist) {
        ShowToast().showFlushBar(context, message: "File already exist", error: true);
      } else {
        getDocumentFileSize(file!).then((value) {
          documentFileSizeList.add(value);
          documentList.add(file);
        });
      }
    }

    print(documentList);
    notifyListeners();
  }

  Future<String> getDocumentFileSize(File file) async {
    String fileSize = await HelperFunction().getFileSize(file.path, 1);

    return fileSize;
  }

  removeDocumentFromList(int index) {
    documentList.removeAt(index);
    documentFileSizeList.removeAt(index);
    notifyListeners();
  }

  reset() {
    amount.clear();
    documentFileSizeList.clear();
    documentList.clear();
    paymentPlanDuration = null;
    paymentType = null;
    startDate = null;
    endDate = null;
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Models/UploadFileModel/DocumentFileModel.dart';
import 'package:turbo_credit/Models/UserLocInstallment/GetUserLocResponseModel.dart';
import 'package:turbo_credit/Models/UserLocInstallment/UserLocInstallmentResponseModel.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class LocPaymentProvider extends ChangeNotifier {
  List<DocumentFileModel> documentList = [];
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
  UserLocData? userLocData;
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
    try {
      userLocData = userLocResponse!.data!.where((element) {
        DateTime? endDateOnly = DateTime.tryParse(element.endDate!)?.copyWith(hour: 0, minute: 0, second: 0);
        DateTime? currentDateOnly = DateTime(currentDate.year, currentDate.month, currentDate.day);
        print(endDateOnly);
        print(currentDateOnly);
        return currentDateOnly.isBefore(endDateOnly!) || currentDateOnly.isAtSameMomentAs(endDateOnly);
      }).first;
      if (userLocData != null) {
        addRejectDocuments();
      }
    } catch (e) {
      print("No matching object found.");
      userLocData = null;
    }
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

  addRejectDocuments() async {
    documentFileSizeList.clear();
    documentList.clear();
    if (userLocData != null && userLocData!.isApproved == 3) {
      if (userLocData != null &&
          userLocData!.userLocInstallmentDocs != [] &&
          userLocData!.userLocInstallmentDocs!.isNotEmpty) {
        for (var locData in userLocData!.userLocInstallmentDocs!) {
          if (locData.isApproved == 3) {
            try {
              String imageUrl = ApiUrl.apiBaseUrl + locData.url!;
              File imageFile = await HelperFunction().urlToFile(imageUrl);
              print('Image downloaded to: ${imageFile.path}');
              getDocumentFileSize(imageFile).then((value) {
                documentFileSizeList.add(value);
                documentList.add(DocumentFileModel(
                    file: imageFile, id: locData.id, isApproved: locData.isApproved, message: locData.message));
              });
            } catch (e) {
              print('Error: $e');
            }
          }
        }
      }
    }
    notifyListeners();
  }

  setDocumentFiles(context, File? file, {List<File>? multiFiles}) {
    if (multiFiles != null) {
      for (var fileData in multiFiles) {
        bool checkFileExist = documentList.where((element) => element.file!.path == fileData.path).isEmpty;
        if (checkFileExist) {
          getDocumentFileSize(fileData).then((value) {
            documentFileSizeList.add(value);
            documentList.add(DocumentFileModel(file: fileData));
          });
        } else {
          ShowToast().showFlushBar(context, message: "File already exist", error: true);
        }
      }
    } else {
      bool checkFileExist = documentList.any((element) {
        return element.file!.absolute.path == file!.absolute.path;
      });
      if (checkFileExist) {
        ShowToast().showFlushBar(context, message: "File already exist", error: true);
      } else {
        getDocumentFileSize(file!).then((value) {
          documentFileSizeList.add(value);
          documentList.add(DocumentFileModel(file: file));
        });
      }
    }

    print(documentList);
    notifyListeners();
  }

  setReUploadDocumentFiles(context, File? file, {int? index, int? id}) {
    getDocumentFileSize(file!).then((value) {
      documentFileSizeList[index!] = value;
      documentList.firstWhere((element) => element.id == id).file = file;
      documentList.firstWhere((element) => element.id == id).isApproved = 0;
    });

    print(documentList.first.file);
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

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Models/UploadFileModel/DocumentFileModel.dart';
import 'package:turbo_credit/Models/UserLocInstallment/GetUserLocResponseModel.dart';
import 'package:turbo_credit/Models/UserLocInstallment/UserLocInstallmentResponseModel.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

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
  List<UserLocData>? userLocData;
  GetUserLocResponseModel? userLocResponse;
  UserLocInstallmentResponseModel? userLocInstallmentResponseModel;
  int? paymentPlanDuration;
  int? paymentType;
  int? locInstallmentType = 0;
  DateTime? startDate;
  DateTime? endDate;
  TextEditingController amount = TextEditingController();
  bool isLoading = false;
  String? numberOfRejectedFile;
  double downloadFileProgress = 0.0;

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
    userLocData != null;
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
      }).toList();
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

  addRejectDocuments(context) async {
    documentFileSizeList.clear();
    documentList.clear();
    if (userLocData != null && userLocData!.first.isApproved == 3) {
      if (userLocData != null &&
          userLocData!.first.userLocInstallmentDocs != [] &&
          userLocData!.first.userLocInstallmentDocs!.isNotEmpty) {
        List<UserLocInstallmentDocs>? userRejectedLoc =
            userLocData!.first.userLocInstallmentDocs!.where((element) => element.isApproved == 3).toList();
        for (int i = 0; i < userRejectedLoc.length; i++) {
          var locData = userRejectedLoc[i];
          numberOfRejectedFile = "${i + 1}/${userRejectedLoc.length}";
          downloadFileProgress = 0.0;
          if (locData.isApproved == 3) {
            try {
              isLoading = true;
              final tempDir = await getTemporaryDirectory();
              final fileName = path.basename(ApiUrl.apiBaseUrl + locData.url!);
              final filePath = path.join(tempDir.path, fileName);
              var response = await http.Client().send(http.Request('GET', Uri.parse(ApiUrl.apiBaseUrl + locData.url!)));
              final totalBytes = response.contentLength ?? 0;
              var receivedBytes = 0;
              final imageFile = File(filePath);
              final sink = imageFile.openWrite();
              await for (var data in response.stream) {
                receivedBytes += data.length;
                sink.add(data);
                setDownloadFileProgress(receivedBytes / totalBytes);
              }
              await sink.flush();
              await sink.close();
              final fileSize = await getDocumentFileSize(imageFile);
              documentFileSizeList.add(fileSize);
              documentList.add(DocumentFileModel(
                file: imageFile,
                id: locData.id,
                isApproved: locData.isApproved,
                message: locData.message,
              ));
              downloadFileProgress = 1.0;
              if (i == userRejectedLoc.length - 1) {
                Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
                isLoading = false;
              }
            } catch (e) {
              Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
              print('Error: $e');
            }
          }
        }
      }
    }
    notifyListeners();
  }

  setDownloadFileProgress(double value) {
    downloadFileProgress = value;
    print(downloadFileProgress);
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

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:turbo_credit/Models/FaqsModel/FaqsResponseModel.dart';
import 'package:turbo_credit/Models/NotificationModel/NotificationResponseModel.dart';

class AppProvider extends ChangeNotifier {
  FaqsResponseModel? faqsResponse;
  NotificationResponseModel? notificationResponse;

  final GlobalKey<SfPdfViewerState> pdfViewerKey = GlobalKey();
  PdfViewerController pdfViewerController = PdfViewerController();

  setFaqResponse(FaqsResponseModel response) {
    faqsResponse = response;

    notifyListeners();
  }

  setNotificationResponse(NotificationResponseModel response) {
    notificationResponse = response;

    notifyListeners();
  }

  setToNextPage() {
    pdfViewerController.nextPage();
    notifyListeners();
  }

  setToPreviousPage() {
    pdfViewerController.previousPage();
    notifyListeners();
  }
}

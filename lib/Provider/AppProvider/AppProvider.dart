import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:turbo_credit/Models/FaqsModel/FaqsResponseModel.dart';

class AppProvider extends ChangeNotifier {
  FaqsResponseModel? faqsResponse;

  final GlobalKey<SfPdfViewerState> pdfViewerKey = GlobalKey();
  PdfViewerController pdfViewerController = PdfViewerController();

  setFaqResponse(FaqsResponseModel response) {
    faqsResponse = response;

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

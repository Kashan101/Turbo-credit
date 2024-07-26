import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class AppPolicyAndSettingProvider extends ChangeNotifier {
  final GlobalKey<SfPdfViewerState> pdfViewerKey = GlobalKey();
  PdfViewerController pdfViewerController = PdfViewerController();

  setToNextPage() {
    pdfViewerController.nextPage();
    notifyListeners();
  }

  setToPreviousPage() {
    pdfViewerController.previousPage();
    notifyListeners();
  }
}

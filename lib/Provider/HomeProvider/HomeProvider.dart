import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  int currentSelectPage = 0;

  setPageNumber(int pageNumber) {
    currentSelectPage = pageNumber;
    notifyListeners();
  }
}

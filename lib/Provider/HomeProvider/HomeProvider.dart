import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  int currentSelectPage = 0;
  List<String> displayedMonthsOnCreditScore = [];
  int? currentMonthIndex;

  setPageNumber(int pageNumber) {
    currentSelectPage = pageNumber;
    notifyListeners();
  }

  selectMonthForCreditScore({String? selectMonth}) {
    displayedMonthsOnCreditScore.clear();
    DateTime now = DateTime.now();
    if (selectMonth != null) {
      currentMonthIndex = months.indexWhere((element) => element.toLowerCase() == selectMonth.toLowerCase());
    } else {
      currentMonthIndex = now.month - 1;
    }

    int startIndex = (currentMonthIndex! - 2 + 12) % 12;
    for (int i = 0; i < 5; i++) {
      displayedMonthsOnCreditScore.add(months[(startIndex + i) % 12]);
    }

    notifyListeners();
  }

  List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];
}

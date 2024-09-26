import 'package:flutter/material.dart';
import 'package:turbo_credit/Models/PaymentHistoryModel/PaymentHistoryResponseModel.dart';

class HistoryProvider extends ChangeNotifier {
  PaymentHistoryResponseModel? paymentHistoryResponse;
  int selectTab = 0;

  setPaymentHistoryResponse(PaymentHistoryResponseModel response) {
    paymentHistoryResponse = response;
    notifyListeners();
  }

  setSelectedTab(int value) {
    selectTab = value;
    notifyListeners();
  }
}

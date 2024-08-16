import 'package:flutter/material.dart';
import 'package:turbo_credit/Models/BankCardModel/UserBankCardsResponseModel.dart';

class BankCardsProvider extends ChangeNotifier {
  UserBankCardsResponseModel? userBankCardsResponse;

  TextEditingController nameController = TextEditingController();
  TextEditingController cardNumberController = TextEditingController();
  TextEditingController expDateController = TextEditingController();
  TextEditingController cvvController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();

  setUserBankCardsResponse(UserBankCardsResponseModel response) {
    userBankCardsResponse = response;
    notifyListeners();
  }

  reset() {
    nameController.clear();
    cardNumberController.clear();
    expDateController.clear();
    cvvController.clear();
    zipCodeController.clear();
  }
}

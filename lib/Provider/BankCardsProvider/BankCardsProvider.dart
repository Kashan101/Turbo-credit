import 'package:flutter/material.dart';
import 'package:plaid_flutter/plaid_flutter.dart';
import 'package:turbo_credit/Models/BankCardModel/PlaidLinkResponseModel.dart';
import 'package:turbo_credit/Models/BankCardModel/UserBankCardsResponseModel.dart';

class BankCardsProvider extends ChangeNotifier {
  UserBankCardsResponseModel? userBankCardsResponse;
  PlaidLinkResponseModel? plaidLinkResponse;

  TextEditingController nameController = TextEditingController();
  TextEditingController cardNumberController = TextEditingController();
  TextEditingController expDateController = TextEditingController();
  TextEditingController cvvController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();

  setUserBankCardsResponse(UserBankCardsResponseModel response) {
    userBankCardsResponse = response;
    notifyListeners();
  }

  setPlaidLinkResponse(PlaidLinkResponseModel response) {
    plaidLinkResponse = response;
    notifyListeners();
  }

  callPlaidPayment() {
    LinkConfiguration configuration = LinkTokenConfiguration(
      // token: plaidLinkResponse!.linkToken!,
      token: "link-sandbox-7c9419b1-d1b1-4037-83ff-7d6f206d00b7",
    );
    PlaidLink.open(configuration: configuration);
    PlaidLink.onSuccess.listen((data) {
      print("Link: $data");
      print("Link: ${data.toJson()}");
      print("Link: ${data.metadata.linkSessionId}");
      print("Link: ${data.metadata.accounts}");
      print("Link: ${data.metadata.institution}");
    });
  }

  reset() {
    nameController.clear();
    cardNumberController.clear();
    expDateController.clear();
    cvvController.clear();
    zipCodeController.clear();
  }
}

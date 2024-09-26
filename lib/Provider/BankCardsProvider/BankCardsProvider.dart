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
      token: "link-sandbox-4b195963-7cc3-4630-a00a-37a0751ea25a",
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

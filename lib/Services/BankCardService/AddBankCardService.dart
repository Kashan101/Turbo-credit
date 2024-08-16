import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Models/AuthModel/LoginModel/LoginRequestModel.dart';
import 'package:turbo_credit/Models/AuthModel/LoginModel/LoginResponseModel.dart';
import 'package:turbo_credit/Models/BankCardModel/AddBankCardRequestModel.dart';
import 'package:turbo_credit/Models/BankCardModel/AddBankCardResponseModel.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Provider/BankCardsProvider/BankCardsProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Services/BankCardService/UserBankCardsService.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';

class AddBankCardService {
  Future<ApiCallResponse<AddBankCardResponseModel>> callAddBankCardService(
    BuildContext context,
  ) async {
    try {
      var bankCardsProvider = Provider.of<BankCardsProvider>(context, listen: false);
      String expDate = bankCardsProvider.expDateController.text;
      List<String> parts = expDate.split('/');
      int mm = int.parse(parts[0]);
      int yy = int.parse(parts[1]);
      AddBankCardRequestModel requestModel = AddBankCardRequestModel(
        cardTitle: bankCardsProvider.nameController.text,
        cardNumber: bankCardsProvider.cardNumberController.text,
        cardExpiry: "${2000 + yy}-$mm",
        cardCvc: int.parse(bankCardsProvider.cvvController.text),
      );
      debugPrint("AddBankCardRequestModel: ${requestModel.toJson()}");
      var response = await Api().postRequest(ApiUrl.userBankCard, requestModel.toJson(), sendToken: true);
      debugPrint("AddBankCardResponse: $response");
      AddBankCardResponseModel responseModel = AddBankCardResponseModel.fromJson(response);
      debugPrint("AddBankCardResponseModel: ${responseModel.toJson()}");
      await UserBankCardsService().callUserBankCardsService(context);
      return ApiCallResponse.completed(responseModel);
    } on BadRequestException {
      return ApiCallResponse.error('Bad Request Exception');
    } on UnauthorisedException {
      return ApiCallResponse.error('The User is Un-authorized');
    } on RequestNotFoundException {
      return ApiCallResponse.error('Request Not Found');
    } on UnAuthorizationException {
      return ApiCallResponse.error('The User is Un-authorized');
    } on InternalServerException {
      return ApiCallResponse.error('Internal Server Error');
    } on ServerNotFoundException {
      return ApiCallResponse.error('Server Not Available');
    } on FetchDataException {
      return ApiCallResponse.error('An Error occurred while Fetching the Data');
    } catch (e) {
      return ApiCallResponse.error(e.toString());
    }
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Models/BankCardModel/UserBankCardsResponseModel.dart';
import 'package:turbo_credit/Provider/BankCardsProvider/BankCardsProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';

class UserBankCardsService {
  Future<ApiCallResponse<UserBankCardsResponseModel>> callUserBankCardsService(BuildContext context) async {
    try {
      var bankCardsProvider = Provider.of<BankCardsProvider>(context, listen: false);
      var response = await Api().getRequest(context, ApiUrl.userBankCards, sendToken: true);
      debugPrint("UserBankCardsResponse: $response");
      UserBankCardsResponseModel responseModel = UserBankCardsResponseModel.fromJson(response);
      debugPrint("UserBankCardsResponseModel: ${responseModel.toJson()}");
      bankCardsProvider.setUserBankCardsResponse(responseModel);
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

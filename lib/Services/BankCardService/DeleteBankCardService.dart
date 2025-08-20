import 'package:flutter/material.dart';
import 'package:turbo_credit/Models/BankCardModel/DeleteBankCardResponseModel.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';
import 'package:turbo_credit/Utils/Globals.dart' as globals;

class DeleteBankCardsService {
  Future<ApiCallResponse<DeleteBankCardResponseModel>> callDeleteBankCardsService(BuildContext context) async {
    try {
      var response = await Api().deleteRequest(context, ApiUrl.userBankCard + "${globals.userId}", sendToken: true);
      debugPrint("DeleteBankCardResponse: $response");
      DeleteBankCardResponseModel responseModel = DeleteBankCardResponseModel.fromJson(response);
      debugPrint("DeleteBankCardResponseModel: ${responseModel.toJson()}");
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

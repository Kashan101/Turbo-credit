import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Models/UserLocInstallment/GetUserLocResponseModel.dart';
import 'package:turbo_credit/Provider/LocPaymentProvider/LocPaymentProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';

class GetUserLocService {
  Future<ApiCallResponse<GetUserLocResponseModel>> callGetUserLocService(BuildContext context,
      {bool checkAuthToken = false}) async {
    try {
      var uocPaymentProvider = Provider.of<LocPaymentProvider>(context, listen: false);
      var response =
          await Api().getRequest(context, ApiUrl.userLocInstallment, sendToken: true, checkAuthToken: checkAuthToken);
      debugPrint("GetUserLocResponse: $response");
      GetUserLocResponseModel responseModel = GetUserLocResponseModel.fromJson(response);
      debugPrint("GetUserLocResponseModel: ${responseModel.toJson()}");
      uocPaymentProvider.setUserLocResponse(responseModel);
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

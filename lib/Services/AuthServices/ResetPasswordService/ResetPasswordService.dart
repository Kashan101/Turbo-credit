import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Models/AuthModel/ResetPasswordModel/ResetPasswordRequestModel.dart';
import 'package:turbo_credit/Models/AuthModel/ResetPasswordModel/ResetPasswordResponseModel.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';

class ResetPasswordService {
  Future<ApiCallResponse<ResetPasswordResponseModel>> callResetPasswordService(
    BuildContext context,
  ) async {
    try {
      var authProvider = Provider.of<AuthProvider>(context, listen: false);
      ResetPasswordRequestModel requestModel =
          ResetPasswordRequestModel(password: authProvider.confirmPasswordController.text);
      debugPrint("ResetPasswordRequestModel: ${requestModel.toJson()}");
      var response =
          await Api().postRequest(ApiUrl.resetPassword, requestModel.toJson(), context, sendToken: true);
      debugPrint("ResetPasswordResponse: $response");
      ResetPasswordResponseModel responseModel = ResetPasswordResponseModel.fromJson(response);
      debugPrint("ResetPasswordResponseModel: ${responseModel.toJson()}");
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

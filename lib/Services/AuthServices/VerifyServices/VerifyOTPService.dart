import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Models/AuthModel/VerifyModel/VerifyOTPRequestModel.dart';
import 'package:turbo_credit/Models/AuthModel/VerifyModel/VerifyOTPResponseModel.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';

class VerifyOTPServices {
  Future<ApiCallResponse<VerifyOTPResponseModel>> callVerifyOTPServices(BuildContext context,
      {bool comeFromChangePassword = false}) async {
    try {
      var authProvider = Provider.of<AuthProvider>(context, listen: false);
      var userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);
      VerifyOTPRequestModel requestModel = VerifyOTPRequestModel(
        email: comeFromChangePassword
            ? userProfileProvider.emailController.text.toLowerCase()
            : authProvider.emailController.text.toLowerCase(),
        otp: int.parse(authProvider.otpController.text),
      );
      debugPrint("VerifyOTPRequestModel: ${requestModel.toJson()}");
      var response = await Api().postRequest(context, ApiUrl.verifyOtp, requestModel.toJson());
      debugPrint("VerifyOTPResponse: $response");
      VerifyOTPResponseModel responseModel = VerifyOTPResponseModel.fromJson(response);
      debugPrint("VerifyOTPResponseModel: ${responseModel.toJson()}");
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

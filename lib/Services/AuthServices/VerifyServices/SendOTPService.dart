import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Models/AuthModel/VerifyModel/SendOTPRequestModel.dart';
import 'package:turbo_credit/Models/AuthModel/VerifyModel/SendOTPResponseModel.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';

class SendOTPService {
  Future<ApiCallResponse<SendOTPResponseModel>> callSendOTPService(BuildContext context,
      {String? email}) async {
    try {
      var authProvider = Provider.of<AuthProvider>(context, listen: false);
      SendOTPRequestModel requestModel = SendOTPRequestModel(
        email: email ?? authProvider.emailController.text.toLowerCase(),
      );
      debugPrint("SendOTPRequestModel: ${requestModel.toJson()}");
      var response = await Api().postRequest(context, ApiUrl.sendOtp, requestModel.toJson());
      debugPrint("SendOTPResponse: $response");
      SendOTPResponseModel responseModel = SendOTPResponseModel.fromJson(response);
      debugPrint("SendOTPResponseModel: ${responseModel.toJson()}");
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

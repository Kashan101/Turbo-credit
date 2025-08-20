import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Models/AuthModel/LoginModel/LoginRequestModel.dart';
import 'package:turbo_credit/Models/AuthModel/LoginModel/LoginResponseModel.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';
import 'package:turbo_credit/Utils/Globals.dart' as globals;

class LoginService {
  Future<ApiCallResponse<LoginResponseModel>> callLoginService(
    BuildContext context,
  ) async {
    try {
      var authProvider = Provider.of<AuthProvider>(context, listen: false);
      LoginRequestModel requestModel = LoginRequestModel(
          email: authProvider.emailController.text.isNotEmpty && authProvider.passwordController.text.isNotEmpty
              ? authProvider.emailController.text.toLowerCase()
              : null,
          password: authProvider.emailController.text.isNotEmpty && authProvider.passwordController.text.isNotEmpty
              ? authProvider.passwordController.text
              : null,
          deviceToken: globals.fcmToken,
          pinCode: authProvider.emailController.text.isNotEmpty && authProvider.passwordController.text.isNotEmpty
              ? null
              : int.parse(authProvider.confirmPinCodeController.text));
      debugPrint("LoginRequestModel: ${requestModel.toJson()}");
      var response = await Api().postRequest(context, ApiUrl.login, requestModel.toJson());
      debugPrint("LoginResponse: $response");
      LoginResponseModel responseModel = LoginResponseModel.fromJson(response);
      debugPrint("LoginResponseModel: ${responseModel.toJson()}");
      authProvider.setLoginResponse(responseModel);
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

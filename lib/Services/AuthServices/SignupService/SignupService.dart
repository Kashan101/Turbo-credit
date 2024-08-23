import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Models/AuthModel/SignModel/SignupRequestModel.dart';
import 'package:turbo_credit/Models/AuthModel/SignModel/SignupResponseModel.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';
import 'package:turbo_credit/Utils/Globals.dart' as globals;

class SignupService {
  Future<ApiCallResponse<SignupResponseModel>> callSignupService(
    BuildContext context,
  ) async {
    try {
      var authProvider = Provider.of<AuthProvider>(context, listen: false);
      SignupRequestModel requestModel = SignupRequestModel(
          name: authProvider.nameController.text,
          email: authProvider.emailController.text.toLowerCase(),
          password: authProvider.passwordController.text,
          phone: authProvider.phoneNumberController.text,
          sSN: authProvider.ssnController.text,
          dob: authProvider.dobController.text,
          deviceToken: globals.fcmToken,
          address: Address(
            streetAddress: authProvider.streetController.text,
            houseNumber: authProvider.houseNoController.text,
            state: authProvider.stateController.text,
            city: authProvider.cityController.text,
            zipCode: authProvider.zipCodeController.text,
          ));
      debugPrint("SignupRequestModel: ${requestModel.toJson()}");
      var response = await Api().postRequest(context, ApiUrl.userRegister, requestModel.toJson());
      debugPrint("SignupResponse: $response");
      SignupResponseModel responseModel = SignupResponseModel.fromJson(response);
      debugPrint("SignupResponseModel: ${responseModel.toJson()}");
      authProvider.setSignupResponse(responseModel);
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

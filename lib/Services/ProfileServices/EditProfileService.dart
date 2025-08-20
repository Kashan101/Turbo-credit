import 'package:flutter/material.dart';
import 'package:turbo_credit/Models/ProfileModel/EditProfileResponseModel.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';

class EditProfileService {
  Future<ApiCallResponse<EditProfileResponseModel>> callEditProfileService(
      BuildContext context, dynamic requestData) async {
    try {
      debugPrint("EditProfileRequest: $requestData");
      var response = await Api().patchRequest(context, ApiUrl.editProfile, requestData, sendToken: true);
      debugPrint("EditProfileResponse: $response");
      EditProfileResponseModel responseModel = EditProfileResponseModel.fromJson(response);
      debugPrint("EditProfileResponseModel: ${responseModel.toJson()}");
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

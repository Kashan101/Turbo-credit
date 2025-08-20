import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Models/ProfileModel/UserProfileResponseModel.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Services/SharePreferencesService/SharePreferenceService.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';
import 'package:turbo_credit/Utils/Constant/KeysConstant.dart';
import 'package:turbo_credit/Utils/Globals.dart' as globals;

class GetProfileService {
  Future<ApiCallResponse<UserProfileResponseModel>> callGetProfileService(BuildContext context,
      {bool checkAuthToken = false}) async {
    try {
      var userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);
      var response = await Api().getRequest(context, ApiUrl.getProfile + "/${globals.userId}",
          sendToken: true, checkAuthToken: checkAuthToken);
      debugPrint("GetProfileResponse: $response");
      UserProfileResponseModel responseModel = UserProfileResponseModel.fromJson(response);
      debugPrint("GetProfileResponseModel: ${responseModel.toJson()}");
      userProfileProvider.setProfileResponse(responseModel);
      if (responseModel.data!.pinCode != null) {
        SharedPreferencesService().setString(KeysConstant.isUserEnableThePin, "true");
      }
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

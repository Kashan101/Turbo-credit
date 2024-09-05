import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Models/NotificationModel/NotificationResponseModel.dart';
import 'package:turbo_credit/Provider/AppProvider/AppProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';

class GetNotificationService {
  Future<ApiCallResponse<NotificationResponseModel>> callGetNotificationService(BuildContext context) async {
    try {
      var appProvider = Provider.of<AppProvider>(context, listen: false);
      var response = await Api().getRequest(
        context,
        ApiUrl.notifications,
        sendToken: true,
      );
      debugPrint("NotificationResponse: $response");
      NotificationResponseModel responseModel = NotificationResponseModel.fromJson(response);
      debugPrint("NotificationResponseModel: ${responseModel.toJson()}");
      appProvider.setNotificationResponse(responseModel);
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

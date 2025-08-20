import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Models/UserLocInstallment/UserLocInstallmentRequestModel.dart';
import 'package:turbo_credit/Models/UserLocInstallment/UserLocInstallmentResponseModel.dart';
import 'package:turbo_credit/Provider/LocPaymentProvider/LocPaymentProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';

class CreateLocInstallmentService {
  Future<ApiCallResponse<UserLocInstallmentResponseModel>> callCreateLocInstallmentService(
    BuildContext context,
  ) async {
    try {
      var locPaymentProvider = Provider.of<LocPaymentProvider>(context, listen: false);
      UserLocInstallmentRequestModel requestModel = UserLocInstallmentRequestModel(
          locType: locPaymentProvider.locInstallmentType,
          planDuration: locPaymentProvider.paymentPlanDuration,
          startDate: locPaymentProvider.startDate,
          endDate: locPaymentProvider.endDate,
          installmentType: locPaymentProvider.paymentType,
          installmentAmount: double.parse(locPaymentProvider.amount.text.replaceAll("\$", "")));
      debugPrint("UserLocInstallmentRequestModel: ${requestModel.toJson()}");
      var response =
          await Api().postRequest(context, ApiUrl.userLocInstallment, requestModel.toJson(), sendToken: true);
      debugPrint("UserLocInstallmentResponse: $response");
      UserLocInstallmentResponseModel responseModel = UserLocInstallmentResponseModel.fromJson(response);
      debugPrint("UserLocInstallmentResponseModel: ${responseModel.toJson()}");
      locPaymentProvider.setUserLocInstallmentResponse(responseModel);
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

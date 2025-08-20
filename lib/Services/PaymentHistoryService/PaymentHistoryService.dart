import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Models/PaymentHistoryModel/PaymentHistoryResponseModel.dart';
import 'package:turbo_credit/Provider/HistoryProvider/HistoryProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';

class PaymentHistoryService {
  Future<ApiCallResponse<PaymentHistoryResponseModel>> callPaymentHistoryService(BuildContext context) async {
    try {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(true);
      var historyProvider = Provider.of<HistoryProvider>(context, listen: false);
      var response = await Api().getRequest(context, ApiUrl.paymentHistory, sendToken: true);
      debugPrint("PaymentHistoryResponse: $response");
      PaymentHistoryResponseModel responseModel = PaymentHistoryResponseModel.fromJson(response);
      debugPrint("PaymentHistoryResponseModel: ${responseModel.toJson()}");
      historyProvider.setPaymentHistoryResponse(responseModel);
      Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
      return ApiCallResponse.completed(responseModel);
    } on BadRequestException {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
      return ApiCallResponse.error('Bad Request Exception');
    } on UnauthorisedException {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
      return ApiCallResponse.error('The User is Un-authorized');
    } on RequestNotFoundException {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
      return ApiCallResponse.error('Request Not Found');
    } on UnAuthorizationException {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
      return ApiCallResponse.error('The User is Un-authorized');
    } on InternalServerException {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
      return ApiCallResponse.error('Internal Server Error');
    } on ServerNotFoundException {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
      return ApiCallResponse.error('Server Not Available');
    } on FetchDataException {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
      return ApiCallResponse.error('An Error occurred while Fetching the Data');
    } catch (e) {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
      return ApiCallResponse.error(e.toString());
    }
  }
}

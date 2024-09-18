import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Models/UploadFileModel/UploadInstallmentSingleFileResponseModel.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';

class UpdateFileService {
  Future<ApiCallResponse<UploadInstallmentSingleFileResponseModel>> callUpdateFileService(BuildContext context,
      {File? file, int? id}) async {
    try {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(true);
      FormData formData = FormData();
      if (file != null) {
        formData = FormData.fromMap({
          'file': await MultipartFile.fromFile(file.path),
        });
      } else {
        ShowToast().showFlushBar(context, message: "You can't pass the correct data", error: true);
      }

      debugPrint("UploadFileRequestModel: ${formData}");
      var response = await Api().patchRequest(context, ApiUrl.updateSingleInstallmentFile + "/$id", formData,
          sendToken: true, uploadDocument: true);
      debugPrint("UploadInstallmentSingleFileResponse: $response");
      UploadInstallmentSingleFileResponseModel responseModel =
          UploadInstallmentSingleFileResponseModel.fromJson(response);
      debugPrint("UploadInstallmentSingleFileResponseModel: ${responseModel.toJson()}");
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

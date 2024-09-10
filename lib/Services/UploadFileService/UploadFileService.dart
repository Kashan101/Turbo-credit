import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Models/UploadFileModel/UploadFileResponseModel.dart';
import 'package:turbo_credit/Models/UploadFileModel/UploadInstallmentSingleFileResponseModel.dart';
import 'package:turbo_credit/Models/UploadFileModel/UploadMultiFilesResponseModel.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallExceptions.dart';
import 'package:turbo_credit/Services/Api/ApiCallFunctions.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';

class UploadFileService {
  Future<ApiCallResponse<UploadFileResponseModel>> callUploadFileService(BuildContext context, File? file) async {
    try {
      FormData formData = FormData();
      if (file != null) {
        formData = FormData.fromMap({
          'file': await MultipartFile.fromFile(file.path),
        });
      } else {
        ShowToast().showFlushBar(context, message: "You can't pass the correct data", error: true);
      }

      debugPrint("UploadFileRequestModel: ${formData}");
      var response =
          await Api().postRequest(context, ApiUrl.uploadFile, formData, sendToken: true, uploadDocument: true);
      debugPrint("UploadFileResponse: $response");
      UploadFileResponseModel responseModel = UploadFileResponseModel.fromJson(response);
      debugPrint("UploadFileResponseModel: ${responseModel.toJson()}");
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

  Future<ApiCallResponse<UploadInstallmentSingleFileResponseModel>> callUploadInstallmentSingleFileService(
      BuildContext context,
      {File? file,
      int? id}) async {
    try {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(true);
      FormData formData = FormData();
      if (file != null) {
        formData = FormData.fromMap({"file": await MultipartFile.fromFile(file.path), "user_loc_installment_id": id});
      } else {
        ShowToast().showFlushBar(context, message: "You can't pass the correct data", error: true);
      }

      debugPrint("UploadFileRequestModel: ${formData}");
      var response = await Api()
          .postRequest(context, ApiUrl.uploadSingleInstallmentFiles, formData, sendToken: true, uploadDocument: true);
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

  Future<ApiCallResponse<UploadMultiFilesResponseModel>> callUploadMultiFilesService(BuildContext context,
      {List<File>? files, int? id}) async {
    try {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(true);
      FormData formData = FormData();
      if (files != null && id != null) {
        formData.fields.add(MapEntry('user_loc_installment_id', "$id"));
        for (File fileData in files) {
          formData.files.add(
            MapEntry(
              'files',
              await MultipartFile.fromFile(
                fileData.path,
              ),
            ),
          );
        }
      } else {
        ShowToast().showFlushBar(context, message: "You can't pass the correct data", error: true);
      }

      debugPrint("UploadFileRequestModel: ${formData}");
      var response =
          await Api().postRequest(context, ApiUrl.uploadMultiFiles, formData, sendToken: true, uploadDocument: true);
      debugPrint("UploadMultiFilesResponse: $response");
      UploadMultiFilesResponseModel responseModel = UploadMultiFilesResponseModel.fromJson(response);
      debugPrint("UploadMultiFilesResponseModel: ${responseModel.toJson()}");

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

import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Models/AuthModel/LoginModel/LoginResponseModel.dart';
import 'package:turbo_credit/Models/AuthModel/SignModel/SignupResponseModel.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/ProfileServices/EditProfileService.dart';
import 'package:turbo_credit/Services/UploadFileService/UploadFileService.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';
import 'package:turbo_credit/Utils/Constant/DocumentStatus.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class AuthProvider extends ChangeNotifier {
  LoginResponseModel? loginResponse;
  SignupResponseModel? signupResponse;
  int signupCurrentStep = 0;
  int pinCurrentStep = 0;
  bool isObscure = true;
  bool checkTermCondition = false;

  CameraController? cameraController;
  Future<void>? initializeControllerFuture;

  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController streetController = TextEditingController();
  TextEditingController houseNoController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();
  TextEditingController dobController = TextEditingController();
  TextEditingController ssnController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController confirmPinCodeController = TextEditingController();
  final globalKeySignupStep1 = GlobalKey<FormState>();
  final globalKeySignupStep2 = GlobalKey<FormState>();
  final globalKeySignupStep3 = GlobalKey<FormState>();
  FocusNode otpFocusNode = FocusNode();

  File? idCardFrontSideImage;
  File? idCardBackSideImage;
  File? userImage;

  setIsObscure() {
    isObscure = !isObscure;
    notifyListeners();
  }

  setCheckTermCondition() {
    checkTermCondition = !checkTermCondition;
    notifyListeners();
  }

  setSignupStep(int stepNumber) {
    signupCurrentStep = stepNumber;
    notifyListeners();
  }

  setPinStep(int stepNumber) {
    pinCurrentStep = stepNumber;
    notifyListeners();
  }

  setLoginResponse(LoginResponseModel response) {
    loginResponse = response;
    notifyListeners();
  }

  changeCameraPosition({bool changeToFrontCamera = false}) async {
    // Get available cameras
    final cameras = await availableCameras();

    // Filter cameras by the desired lens direction
    CameraDescription? selectedCamera;
    if (changeToFrontCamera) {
      selectedCamera = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );
    } else {
      selectedCamera = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );
    }

    // Initialize the camera controller with the selected camera
    cameraController = CameraController(
      selectedCamera,
      ResolutionPreset.high,
    );

    initializeControllerFuture = cameraController?.initialize();

    notifyListeners();
  }

  setSignupResponse(SignupResponseModel response) {
    signupResponse = response;
    notifyListeners();
  }

  setDob(DateTime dateTime) {
    // dobController.text = HelperFunction().changeDateTimeFormat("dd/MM/yyyy", "$dateTime");
    dobController.text = "$dateTime";
    notifyListeners();
  }

  setUserDocumentImage(context, File? file, String dataType) {
    if (dataType == "id_front") {
      idCardFrontSideImage = file;
      ShowToast().showFlushBar(context, message: "Now take card back side image", durationSecond: 5);
    } else if (dataType == "id_back") {
      idCardBackSideImage = file;
      ShowToast().showFlushBar(context, message: "Now take selfie", durationSecond: 5);
      changeCameraPosition(changeToFrontCamera: true);
    } else if (dataType == "user_image") {
      userImage = file;
      uploadDocument(context);
    } else {}
    notifyListeners();
  }

  uploadDocument(context) async {
    Provider.of<LoadingProvider>(context, listen: false).setLoading(true);
    var idCardFront = await UploadFileService().callUploadFileService(context, idCardFrontSideImage);
    var idCardBack = await UploadFileService().callUploadFileService(context, idCardBackSideImage);
    var user = await UploadFileService().callUploadFileService(context, userImage);
    if (idCardFront.responseData != null &&
        idCardFront.responseData!.filename != null &&
        idCardBack.responseData != null &&
        idCardBack.responseData!.filename != null &&
        user.responseData != null &&
        user.responseData!.filename != null) {
      EditProfileService().callEditProfileService(context, {
        "id_front_pic": "${ApiUrl.apiBaseUrl}${idCardFront.responseData!.filename}",
        "id_back_pic": "${ApiUrl.apiBaseUrl}${idCardBack.responseData!.filename}",
        "user_image": "${ApiUrl.apiBaseUrl}${user.responseData!.filename}",
        "is_docs_verified": documentStatus.uploaded.index,
      }).then((response) {
        Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
        ShowToast().showFlushBar(context, message: "File uploaded successfully");
        Future.delayed(Duration(seconds: 2), () {
          Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.appHomeScreenUI, (route) => false);
        });
      });
    } else {
      Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
      ShowToast().showFlushBar(context, message: "File can't uploaded successfully", error: true);
    }
  }

  reset() {
    emailController.clear();
    phoneNumberController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    nameController.clear();
    streetController.clear();
    cityController.clear();
    houseNoController.clear();
    stateController.clear();
    zipCodeController.clear();
    ssnController.clear();
    otpController.clear();
    pinCodeController.clear();
    confirmPinCodeController.clear();
    cameraController = null;
    notifyListeners();
  }
}

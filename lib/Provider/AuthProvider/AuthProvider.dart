import 'package:flutter/material.dart';
import 'package:turbo_credit/Models/AuthModel/LoginModel/LoginResponseModel.dart';
import 'package:turbo_credit/Models/AuthModel/SignModel/SignupResponseModel.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class AuthProvider extends ChangeNotifier {
  LoginResponseModel? loginResponse;
  SignupResponseModel? signupResponse;
  int signupCurrentStep = 0;
  int pinCurrentStep = 0;
  bool isObscure = true;
  bool checkTermCondition = false;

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

  setSignupResponse(SignupResponseModel response) {
    signupResponse = response;
    notifyListeners();
  }
  setDob(DateTime dateTime) {
    dobController.text = HelperFunction().changeDateTimeFormat("dd/MM/yyyy", "$dateTime");
    notifyListeners();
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
    notifyListeners();
  }
}

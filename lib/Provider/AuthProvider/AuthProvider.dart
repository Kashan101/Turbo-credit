import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  int signupCurrentStep = 0;
  int pinCurrentStep = 0;

  setSignupStep(int stepNumber) {
    signupCurrentStep = stepNumber;
    notifyListeners();
  }

  setPinStep(int stepNumber) {
    pinCurrentStep = stepNumber;
    notifyListeners();
  }
}

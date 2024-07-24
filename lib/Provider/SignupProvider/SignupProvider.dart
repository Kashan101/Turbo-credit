import 'package:flutter/material.dart';

class SignupProvider extends ChangeNotifier {
  int currentStep = 0;

  setStep(int stepNumber) {
    currentStep = stepNumber;
    notifyListeners();
  }
}

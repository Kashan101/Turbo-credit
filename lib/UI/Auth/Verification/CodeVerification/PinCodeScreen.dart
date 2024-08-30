import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomPinPutBox.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/ProfileServices/EditProfileService.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class PinCodeScreen extends StatefulWidget {
  var data;

  PinCodeScreen({this.data});

  @override
  State<PinCodeScreen> createState() => _PinCodeScreenState();
}

class _PinCodeScreenState extends State<PinCodeScreen> {
  final _formKey = GlobalKey<FormState>();
  FocusNode pinFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Consumer2<AuthProvider, LoadingProvider>(builder: (context, authProvider, loadingProvider, _) {
        return ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Form(
            key: _formKey,
            child: Padding(
              padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: CustomCircleIconButton(
                          userCard: true,
                          icon: AppIcons.keyboardArrowBack,
                          onTap: () {
                            if (authProvider.pinCurrentStep != 0) {
                              authProvider.setPinStep(authProvider.pinCurrentStep - 1);
                            } else {
                              Navigator.of(context).pop();
                            }
                          },
                        ),
                      ),
                      Align(
                        alignment: Alignment.topRight,
                        child: CustomCircleIconButton(
                          userCard: true,
                          icon: AppIcons.questionMark,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      authProvider.pinCurrentStep == 0 ? "Pin code" : "Confirm pin code",
                      style: AppTextStyle().boldText(),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.sp),
                    child: CustomPinPutBox(
                      circleBox: true,
                      node: pinFocusNode,
                      isObscure: true,
                      autofocus: authProvider.pinCurrentStep == 0 ? true : true,
                      obscuringWidget: SizedBox(),
                      controller: authProvider.pinCurrentStep == 0
                          ? authProvider.pinCodeController
                          : authProvider.confirmPinCodeController,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 15.sp),
                    child: CustomFilledButton(
                      disableButton: false,
                      title: "Continue",
                      onPressed: () {
                        if (authProvider.pinCurrentStep == 1) {
                          if (_formKey.currentState!.validate()) {
                            if (authProvider.pinCodeController.text ==
                                authProvider.confirmPinCodeController.text) {
                              loadingProvider.setLoading(true);
                              EditProfileService().callEditProfileService(context,
                                  {"pin_code": authProvider.confirmPinCodeController.text}).then((response) {
                                loadingProvider.setLoading(false);
                                if (response.responseData!.statusCode == 200 ||
                                    response.responseData!.statusCode == 201) {
                                  ShowToast().showFlushBar(context, message: response.responseData!.message!);
                                  Future.delayed(Duration(seconds: 2), () {
                                    if (widget.data['comeFromChangePin']) {
                                      Navigator.of(context)
                                        ..pop()
                                        ..pop();
                                    } else {
                                      Navigator.of(context).pushNamedAndRemoveUntil(
                                          RouteConstant.loginUI, (route) => false, arguments: {
                                        "comeFromPinCode": true,
                                        "showMessage": false,
                                        "message": ""
                                      });
                                    }
                                  });
                                } else {
                                  ShowToast().showFlushBar(context,
                                      message: response.responseData!.message!, error: true);
                                }
                              });
                            } else {
                              ShowToast()
                                  .showFlushBar(context, message: "Pin code will not match", error: true);
                            }
                          }
                        } else {
                          authProvider.setPinStep(authProvider.pinCurrentStep + 1);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}

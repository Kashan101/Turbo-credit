import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomPinPutBox.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class PinCodeScreen extends StatefulWidget {
  @override
  State<PinCodeScreen> createState() => _PinCodeScreenState();
}

class _PinCodeScreenState extends State<PinCodeScreen> {
  final _formKey = GlobalKey<FormState>();
  FocusNode pinFocusNode = FocusNode();
  TextEditingController _pinController = TextEditingController();
  TextEditingController _confirmPinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AuthProvider>(builder: (context, authProvider, _) {
        return SafeArea(
          child: Form(
            key: _formKey,
            child: Padding(
              padding: EdgeInsets.all(15.sp),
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
                  Padding(
                    padding: EdgeInsets.only(top: 12.sp, bottom: 20.sp),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        authProvider.pinCurrentStep == 0 ? "Pin code" : "Confirm pin code",
                        style: AppTextStyle().boldText(),
                      ),
                    ),
                  ),
                  CustomPinPutBox(
                    circleBox: true,
                    node: pinFocusNode,
                    controller: authProvider.pinCurrentStep == 0 ? _pinController : _confirmPinController,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.sp),
                    child: CustomFilledButton(
                      disableButton: false,
                      title: "Continue",
                      onPressed: () {
                        if (authProvider.pinCurrentStep == 1) {
                          Navigator.of(context)
                              .pushNamedAndRemoveUntil(RouteConstant.loginUI, (route) => false,arguments: {
                                "comeFromPinCode":true
                          });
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

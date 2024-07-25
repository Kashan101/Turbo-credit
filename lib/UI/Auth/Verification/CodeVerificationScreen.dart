import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomPinPutBox.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class CodeVerificationScreen extends StatefulWidget {
  var data;

  CodeVerificationScreen({this.data});

  @override
  State<CodeVerificationScreen> createState() => _CodeVerificationScreenState();
}

class _CodeVerificationScreenState extends State<CodeVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  FocusNode pinFocusNode = FocusNode();
  final TextEditingController _pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.all(15.sp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                          Navigator.of(context).pop();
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
                  child: Text(
                    "Verification code",
                    style: AppTextStyle().boldText(),
                  ),
                ),
                CustomPinPutBox(
                  boxLength: 6,
                  node: pinFocusNode,
                  controller: _pinController,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.sp),
                  child: CustomFilledButton(
                    disableButton: false,
                    title: "Verify",
                    onPressed: () {
                      if (widget.data['comeFromForgetPassword']) {
                        Navigator.of(context)
                            .pushReplacementNamed(RouteConstant.passwordResetUI);
                      } else {
                        Navigator.of(context)
                            .pushNamed(RouteConstant.pinCodeUI);
                      }
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.center,
                  child: RichText(
                    text: TextSpan(
                        text: 'Check your Phone Number Or Email\n',
                        style: AppTextStyle().regularText().copyWith(
                            color: ColorConstants.greyColor,
                            fontSize: 13.sp,
                            height: 1.5),
                        children: <TextSpan>[
                          TextSpan(
                            text: 'Resending',
                            recognizer: TapGestureRecognizer()..onTap = () {},
                            style: AppTextStyle()
                                .mediumText()
                                .copyWith(fontSize: 13.sp),
                          ),
                          TextSpan(
                            text: ' code in 10 mint resend me or call me',
                            style: AppTextStyle().regularText().copyWith(
                                color: ColorConstants.greyColor,
                                fontSize: 13.sp),
                          ),
                        ]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

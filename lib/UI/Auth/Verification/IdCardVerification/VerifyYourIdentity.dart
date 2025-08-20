import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class VerifyYourIdentityScreen extends StatefulWidget {
  var data;

  VerifyYourIdentityScreen({this.data});

  @override
  State<VerifyYourIdentityScreen> createState() => _VerifyYourIdentityScreenState();
}

class _VerifyYourIdentityScreenState extends State<VerifyYourIdentityScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.data['showMessage']) {
        ShowToast().showFlushBar(context,
            message: widget.data['message'] != null && widget.data['message'] != ""
                ? "Rejection Reason: ${widget.data['message']}"
                : "Rejection Reason: Document rejected by admin please upload again",
            error: true,
            durationSecond: 10);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Padding(
        padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
        child: Column(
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
            Expanded(
                child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text(
                      'Lets Verify your identity',
                      style: AppTextStyle().mediumText().copyWith(color: ColorConstants.appPrimaryColor),
                    ),
                    SizedBox(
                      height: 5.sp,
                    ),
                    Text(
                      'To Ensure the security and integrity of our platform we need following identity verification, this process is aligned with KYC regulation. Your information will be strictly used for identity verification purpose only.',
                      textAlign: TextAlign.center,
                      style: AppTextStyle().mediumText().copyWith(
                          color: ColorConstants.fieldColor, fontSize: 12.sp, fontWeight: FontWeight.normal),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        CustomCircleIconButton(
                          height: 32.sp,
                          width: 32.sp,
                          boxColor: ColorConstants.appPrimaryColor,
                          iconImage: Text(
                            "1",
                            style: AppTextStyle().regularText().copyWith(color: ColorConstants.whiteColor),
                          ),
                        ),
                        SizedBox(
                          height: 40.sp,
                          child: VerticalDivider(
                            thickness: 2,
                          ),
                        ),
                        CustomCircleIconButton(
                          height: 32.sp,
                          width: 32.sp,
                          boxColor: ColorConstants.appPrimaryColor,
                          iconImage: Text(
                            "2",
                            style: AppTextStyle().regularText().copyWith(color: ColorConstants.whiteColor),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 10.sp,
                    ),
                    SizedBox(
                      width: 160.sp,
                      child: Column(
                        children: [
                          Text(
                            'Take a picture of your Passport, Driving license or State issue ID',
                            textAlign: TextAlign.start,
                            style: AppTextStyle()
                                .mediumText()
                                .copyWith(fontSize: 12.sp, fontWeight: FontWeight.normal),
                          ),
                          SizedBox(
                            height: 40.sp,
                          ),
                          Text(
                            'Take a picture of yourself',
                            textAlign: TextAlign.start,
                            style: AppTextStyle()
                                .mediumText()
                                .copyWith(fontSize: 12.sp, fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                CustomFilledButton(
                  disableButton: false,
                  width: 150.sp,
                  title: "Let’s Continue",
                  onPressed: () {
                    Navigator.of(context).pushNamed(RouteConstant.takeDocumentPictureUI);
                  },
                )
              ],
            ))
          ],
        ),
      ),
    );
  }
}

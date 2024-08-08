import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/UI/UserProfile/UserAccount/Widgets/EditUserProfileHeader.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

import 'Widgets/ChooseAvatar.dart';

class UserEditNameAndEmailScreen extends StatelessWidget {
  const UserEditNameAndEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Column(
        children: [
          EditUserProfileHeader(),
          Expanded(
              child: Container(
            padding: EdgeInsets.only(top: 7),
            decoration: BoxDecoration(
                color: ColorConstants.whiteColor,
                borderRadius:
                    BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
                gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    stops: [0.95, 5.0],
                    colors: [Colors.white, ColorConstants.fieldColor.withOpacity(0.8)])),
            child: Container(
              padding: EdgeInsets.all(15.sp),
              decoration: BoxDecoration(
                color: ColorConstants.whiteColor,
                borderRadius:
                    BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
              ),
              child: Column(
                children: [
                  Expanded(
                      child: SingleChildScrollView(
                    child: Column(
                      children: [
                        ChooseAvatarScreen(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'User Name',
                              style: AppTextStyle().mediumText(),
                            ),
                            SizedBox(
                              height: 5.sp,
                            ),
                            CustomTextFormField(
                              // controller: authProvider.emailController,
                              hintText: "user name",
                              validator: (value) =>
                                  EmailValidator.validate(value!) ? null : "Please user name",
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomFilledButton(
                                  height: 25.sp,
                                  width: 70.sp,
                                  disableButton: false,
                                  fontSize: 9.sp,
                                  title: "Save",
                                ),
                                Row(
                                  children: [
                                    CustomFilledButton(
                                      height: 25.sp,
                                      width: 80.sp,
                                      disableButton: true,
                                      btnColor: ColorConstants.whiteColor,
                                      textColor: ColorConstants.blackColor,
                                      borderColor: ColorConstants.fieldColor,
                                      fontSize: 9.sp,
                                      title: "Cancel",
                                      onPressed: () {},
                                    ),
                                    SizedBox(
                                      width: 8.sp,
                                    ),
                                    CustomFilledButton(
                                      height: 25.sp,
                                      width: 70.sp,
                                      disableButton: false,
                                      buttonGradients: LinearGradient(colors: [
                                        ColorConstants.appPrimaryColor,
                                        ColorConstants.appPrimaryColor
                                      ]),
                                      fontSize: 9.sp,
                                      title: "Edit",
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 12.sp,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Email',
                              style: AppTextStyle().mediumText(),
                            ),
                            SizedBox(
                              height: 5.sp,
                            ),
                            CustomTextFormField(
                              // controller: authProvider.emailController,
                              hintText: "Enter your email",
                              validator: (value) =>
                                  EmailValidator.validate(value!) ? null : "Please your email",
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomFilledButton(
                                  height: 25.sp,
                                  width: 70.sp,
                                  disableButton: false,
                                  fontSize: 9.sp,
                                  title: "Save",
                                ),
                                Row(
                                  children: [
                                    CustomFilledButton(
                                      height: 25.sp,
                                      width: 80.sp,
                                      disableButton: true,
                                      btnColor: ColorConstants.whiteColor,
                                      textColor: ColorConstants.blackColor,
                                      borderColor: ColorConstants.fieldColor,
                                      fontSize: 9.sp,
                                      title: "Cancel",
                                      onPressed: () {},
                                    ),
                                    SizedBox(
                                      width: 8.sp,
                                    ),
                                    CustomFilledButton(
                                      height: 25.sp,
                                      width: 70.sp,
                                      disableButton: false,
                                      buttonGradients: LinearGradient(colors: [
                                        ColorConstants.appPrimaryColor,
                                        ColorConstants.appPrimaryColor
                                      ]),
                                      fontSize: 9.sp,
                                      title: "Edit",
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  )),
                  CustomCircleIconButton(
                    userCard: true,
                    icon: AppIcons.keyboardArrowForward,
                    boxColor: ColorConstants.fieldColor,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ))
        ],
      ),
    );
  }
}

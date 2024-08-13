import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class AddBankCard extends StatelessWidget {
  const AddBankCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
        decoration: appBackgroundDecorationSetting(),
        child: Column(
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
            Container(
              decoration: BoxDecoration(
                color: ColorConstants.whiteColor,
                borderRadius: BorderRadius.all(Radius.circular(12.sp)),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                      color: ColorConstants.blackColor.withOpacity(0.6),
                      spreadRadius: 0.5,
                      blurRadius: 4.0,
                      offset: Offset(0.0, 0.8))
                ],
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                          horizontal: 15.sp,
                        ) +
                        EdgeInsets.only(top: 15.sp),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Cardholder Name",
                          style: AppTextStyle()
                              .mediumText()
                              .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 12.sp),
                        ),
                        CustomTextFormField(
                          hintText: 'Name',
                        ),
                        SizedBox(
                          height: 8.sp,
                        ),
                        Text(
                          "CardNumber",
                          style: AppTextStyle()
                              .mediumText()
                              .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 12.sp),
                        ),
                        CustomTextFormField(
                          hintText: 'Card number',
                        ),
                        SizedBox(
                          height: 8.sp,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Exp",
                                    style: AppTextStyle()
                                        .mediumText()
                                        .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 12.sp),
                                  ),
                                  CustomTextFormField(
                                    hintText: 'Exp',
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 8.sp,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Cvv",
                                    style: AppTextStyle()
                                        .mediumText()
                                        .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 12.sp),
                                  ),
                                  CustomTextFormField(
                                    hintText: 'CVV',
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 8.sp,
                        ),
                        Text(
                          "Zip code",
                          style: AppTextStyle()
                              .mediumText()
                              .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 12.sp),
                        ),
                        CustomTextFormField(
                          hintText: 'Zip Code',
                        ),
                        SizedBox(
                          height: 16.sp,
                        ),
                      ],
                    ),
                  ),
                  CustomFilledButton(
                    disableButton: false,
                    title: "Add Card",
                    borderRadius:
                        BorderRadius.only(bottomLeft: Radius.circular(12.sp), bottomRight: Radius.circular(12.sp)),
                  )
                ],
              ),
            ),
            SizedBox()
          ],
        ),
      ),
    );
  }
}

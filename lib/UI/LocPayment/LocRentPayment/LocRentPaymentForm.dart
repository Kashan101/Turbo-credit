import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Calender/SelectDate.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Components/TextField/SearchDropdownTextField.dart';
import 'package:turbo_credit/Provider/LocPaymentProvider/LocPaymentProvider.dart';
import 'package:turbo_credit/UI/LocPayment/LocRentPayment/Widgets/LocRentPaymentHeader.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class LocRentPaymentFormScreen extends StatelessWidget {
  const LocRentPaymentFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<LocPaymentProvider>(builder: (context, locPaymentProvider, _) {
        return Stack(
          children: [
            LocRentPaymentHeader(),
            Container(
              height: double.infinity,
              width: double.infinity,
              decoration: appBackgroundDecorationSetting(
                  borderRadius:
                      BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp))),
              margin: EdgeInsets.only(top: 200.sp),
              child: ClipRRect(
                borderRadius:
                    BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        height: 55.sp,
                        width: double.infinity,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: ColorConstants.whiteColor,
                          borderRadius: BorderRadius.all(Radius.circular(30.sp)),
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                                color: ColorConstants.blackColor.withOpacity(0.6),
                                spreadRadius: 0.5,
                                blurRadius: 4.0,
                                offset: Offset(0.0, 0.8))
                          ],
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: RichText(
                            text: TextSpan(
                                text: 'Minimum',
                                style: AppTextStyle()
                                    .regularText()
                                    .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 13.sp),
                                children: <TextSpan>[
                                  TextSpan(
                                    text: ' 3 Month Plan ',
                                    style: AppTextStyle()
                                        .mediumText()
                                        .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 13.sp),
                                  ),
                                  TextSpan(
                                    text: 'Required',
                                    style: AppTextStyle()
                                        .regularText()
                                        .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 13.sp),
                                  ),
                                ]),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(15.sp),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Payment Plan Duration',
                              style: AppTextStyle().mediumText().copyWith(
                                    fontSize: 12.sp,
                                  ),
                            ),
                            SizedBox(
                              height: 3.sp,
                            ),
                            SearchDropDown(
                              hintText: "Choose",
                              dropDownButton: Icon(
                                AppIcons.arrowDown,
                                size: 20.sp,
                                color: ColorConstants.greyColor,
                              ),
                              items: locPaymentProvider.paymentPlanDurationList,
                            ),
                            SizedBox(
                              height: 25.sp,
                            ),
                            Text(
                              'Rental Agreement',
                              style: AppTextStyle().mediumText().copyWith(
                                    fontSize: 12.sp,
                                  ),
                            ),
                            SizedBox(
                              height: 3.sp,
                            ),
                            CustomTextFormField(
                              hintText: "Start date on your rental agreement",
                              readOnly: true,
                              onTap: () {
                                SelectDateCalender().selectDateCalender(context, (value) {
                                  print("${HelperFunction().changeDateTimeFormat("d MMMM, yyyy", "$value")}");
                                });
                              },
                              prefixWidget: Container(
                                width: 22.sp,
                                margin: EdgeInsets.symmetric(horizontal: 6.sp),
                                alignment: Alignment.centerRight,
                                child: Image.asset(
                                  AssetsImages.calenderIcon,
                                  height: 22.sp,
                                  width: 22.sp,
                                ),
                              ),
                              suffixWidget: Icon(
                                AppIcons.arrowDown,
                                color: ColorConstants.greyColor,
                              ),
                            ),
                            Text(
                              'Rental Agreement',
                              style: AppTextStyle().mediumText().copyWith(
                                    fontSize: 12.sp,
                                  ),
                            ),
                            SizedBox(
                              height: 3.sp,
                            ),
                            CustomTextFormField(
                              hintText: "End date on your rental agreement",
                              readOnly: true,
                              onTap: () {
                                SelectDateCalender().selectDateCalender(context, (value) {
                                  print("${HelperFunction().changeDateTimeFormat("d MMMM, yyyy", "$value")}");
                                });
                              },
                              prefixWidget: Container(
                                width: 22.sp,
                                margin: EdgeInsets.symmetric(horizontal: 6.sp),
                                alignment: Alignment.centerRight,
                                child: Image.asset(
                                  AssetsImages.calenderIcon,
                                  height: 22.sp,
                                  width: 22.sp,
                                ),
                              ),
                              suffixWidget: Icon(
                                AppIcons.arrowDown,
                                color: ColorConstants.greyColor,
                              ),
                            ),
                            SizedBox(
                              height: 25.sp,
                            ),
                            Text(
                              'Monthly Rent',
                              style: AppTextStyle().mediumText().copyWith(
                                    fontSize: 12.sp,
                                  ),
                            ),
                            SizedBox(
                              height: 3.sp,
                            ),
                            CustomTextFormField(
                              hintText: "Type your Monthly rent amount",
                            ),
                            SizedBox(
                              height: 40.sp,
                            ),
                            CustomFilledButton(
                              disableButton: false,
                              title: "Next",
                              onPressed: () {
                                Navigator.of(context)
                                    .pushNamed(RouteConstant.locRentPaymentUploadDocumentScreenUI);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        );
      }),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class LocPaymentStepCard extends StatelessWidget {
  String? title;
  String? description;
  String? image;
  int? stepNumber;

  LocPaymentStepCard({this.description, this.image, this.stepNumber, this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.sp),
      child: SizedBox(
        height: 170.sp,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 137.sp,
                decoration: BoxDecoration(
                    color: ColorConstants.fieldColor, borderRadius: BorderRadius.all(Radius.circular(12.sp))),
                child: Row(
                  children: [
                    Expanded(
                        child: Padding(
                      padding: EdgeInsets.all(15.sp),
                      child: Image.asset(image!),
                    )),
                    Padding(
                      padding: EdgeInsets.only(bottom: 5.sp, top: 40.sp),
                      child: VerticalDivider(),
                    ),
                    Expanded(
                        child: Padding(
                      padding: EdgeInsets.all(10.sp),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 20.sp,
                          ),
                          Expanded(
                            child: Text(
                              title!,
                              textAlign: TextAlign.justify,
                              style: AppTextStyle()
                                  .mediumText()
                                  .copyWith(fontSize: 10.sp, color: ColorConstants.blackColor),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: EdgeInsets.only(top: 5.sp),
                              child: SingleChildScrollView(
                                child: Text(
                                  description!,
                                  textAlign: TextAlign.justify,
                                  style: AppTextStyle().regularText().copyWith(fontSize: 9.sp),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ),
            CustomCircleIconButton(
              height: 64.sp,
              width: 64.sp,
              iconImage: Text(
                "Step $stepNumber",
                style: AppTextStyle().boldText().copyWith(fontSize: 13.sp),
              ),
              boxBorder: Border.all(color: ColorConstants.fieldColor),
            ),
          ],
        ),
      ),
    );
  }
}

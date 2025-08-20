import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class ApprovedLocBodyScreen extends StatelessWidget {
  const ApprovedLocBodyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.sp),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed(RouteConstant.subscriptionScreenUI);
                  },
                  child: SizedBox(
                    height: 148.sp,
                    child: Card(
                      elevation: 8,
                      color: ColorConstants.appPrimaryColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.sp),
                          side: BorderSide(color: ColorConstants.whiteColor, width: 1.2)),
                      child: Column(
                        children: [
                          Expanded(
                              child: Center(
                                  child: Image.asset(
                            AssetsImages.subscriptionImage,
                            height: 90.sp,
                          ))),
                          SizedBox(
                            height: 48.sp,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Your Loc",
                                  style:
                                      AppTextStyle().boldText().copyWith(color: ColorConstants.whiteColor, height: 1),
                                ),
                                Text(
                                  "Subscription",
                                  style: AppTextStyle()
                                      .regularText()
                                      .copyWith(color: ColorConstants.whiteColor, fontSize: 13.sp),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed(RouteConstant.historyScreenUI);
                  },
                  child: SizedBox(
                    height: 148.sp,
                    child: Card(
                      elevation: 8,
                      color: ColorConstants.whiteColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.sp),
                          side: BorderSide(color: ColorConstants.whiteColor, width: 1.2)),
                      child: Column(
                        children: [
                          Expanded(
                              child: Center(
                            child: Image.asset(
                              AssetsImages.historyImage,
                              height: 90.sp,
                            ),
                          )),
                          SizedBox(
                            height: 48.sp,
                            child: Text(
                              "History",
                              style: AppTextStyle().boldText().copyWith(color: ColorConstants.appPrimaryColor),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SizedBox(
                  height: 148.sp,
                  child: Card(
                    elevation: 8,
                    color: ColorConstants.whiteColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.sp),
                        side: BorderSide(color: ColorConstants.whiteColor, width: 1.2)),
                    child: Column(
                      children: [
                        Expanded(
                            child: Image.asset(
                          AssetsImages.pointImage,
                          height: 90.sp,
                        )),
                        SizedBox(
                          height: 48.sp,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Points",
                                style: AppTextStyle()
                                    .boldText()
                                    .copyWith(color: ColorConstants.appPrimaryColor, height: 1),
                              ),
                              Text(
                                "Earn",
                                style: AppTextStyle()
                                    .regularText()
                                    .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 11.sp),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed(RouteConstant.helpAndSupportScreenUI);
                  },
                  child: SizedBox(
                    height: 148.sp,
                    child: Card(
                      elevation: 8,
                      color: ColorConstants.appPrimaryColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.sp),
                          side: BorderSide(color: ColorConstants.whiteColor, width: 1.2)),
                      child: Column(
                        children: [
                          Expanded(
                              child: Center(
                                  child: Image.asset(
                            AssetsImages.contactUsImage,
                            height: 75.sp,
                          ))),
                          SizedBox(
                            height: 53.sp,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Live Chat Support",
                                  style: AppTextStyle()
                                      .regularText()
                                      .copyWith(color: ColorConstants.whiteColor, fontSize: 11.sp),
                                ),
                                Text(
                                  "Contact Us",
                                  style:
                                      AppTextStyle().boldText().copyWith(color: ColorConstants.whiteColor, height: 1),
                                ),
                                Text(
                                  "24/7 FAQ",
                                  style: AppTextStyle()
                                      .regularText()
                                      .copyWith(color: ColorConstants.whiteColor, fontSize: 11.sp),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

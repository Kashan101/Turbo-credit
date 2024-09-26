import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class HistoryCard extends StatelessWidget {
  final String title;
  final String amount;
  final String points;
  final String image;
  final String date;
  final int paymentStatus;
  void Function()? onTap;

  HistoryCard(
      {required this.paymentStatus,
      required this.title,
      required this.amount,
      required this.points,
      required this.image,
      required this.date,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8.sp, horizontal: 15.sp),
        padding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 8.sp).copyWith(right: 3.sp),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 5,
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              flex: 55,
              child: Row(
                children: [
                  Container(
                    height: 55.sp,
                    width: 55.sp,
                    decoration: BoxDecoration(
                      color: ColorConstants.whiteColor,
                      borderRadius: BorderRadius.all(Radius.circular(8.sp)),
                    ),
                    child: Image.asset(image),
                  ),
                  SizedBox(
                    width: 5.sp,
                  ),
                  Expanded(
                    child: Text(
                      title,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: AppTextStyle().mediumText().copyWith(fontSize: 13.sp),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 45,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        amount,
                        style: AppTextStyle().boldText().copyWith(fontSize: 18.sp),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 1.sp, horizontal: 4.sp),
                        decoration: BoxDecoration(
                            color: ColorConstants.appPrimaryColor,
                            borderRadius: BorderRadius.all(Radius.circular(3.sp))),
                        child: Text(
                          paymentStatus == 1 ? "Successfully" : "Rejected",
                          style:
                              AppTextStyle().regularText().copyWith(fontSize: 9.sp, color: ColorConstants.whiteColor),
                        ),
                      ),
                      Card(
                        elevation: 8,
                        margin: EdgeInsets.symmetric(vertical: 2.sp),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(18)),
                            side: BorderSide(width: 2, color: ColorConstants.fieldColor)),
                        color: ColorConstants.whiteColor,
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 2.sp, horizontal: 6.sp),
                          child: Row(
                            children: [
                              Image.asset(
                                AssetsImages.coinImage,
                                height: 16,
                                width: 16,
                              ),
                              Text(
                                "$points points",
                                style: AppTextStyle().mediumText().copyWith(fontSize: 9.sp),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Text(
                        date,
                        style: AppTextStyle().regularText().copyWith(fontSize: 9.sp),
                      ),
                    ],
                  ),
                  Icon(AppIcons.arrowForward, color: ColorConstants.greyColor, size: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

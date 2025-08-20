import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class WelcomeToFinancialScreen extends StatelessWidget {
  const WelcomeToFinancialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
        decoration:
            BoxDecoration(image: DecorationImage(fit: BoxFit.cover, image: AssetImage(AssetsImages.onBoardingBG))),
        child: Column(
          children: [
            Text(
              "Welcome",
              textAlign: TextAlign.center,
              style: AppTextStyle().boldText().copyWith(fontSize: 32.sp, color: ColorConstants.whiteColor),
            ),
            Text(
              "to Financial",
              textAlign: TextAlign.center,
              style: AppTextStyle().regularText().copyWith(fontSize: 18.sp, color: ColorConstants.whiteColor),
            ),
            Text(
              "All In One Financial App",
              textAlign: TextAlign.center,
              style: AppTextStyle().regularText().copyWith(fontSize: 12.sp, color: ColorConstants.whiteColor),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset(
                    AssetsImages.personHiImage,
                    width: double.infinity,
                    fit: BoxFit.fitHeight,
                    height: MediaQuery.of(context).size.height * 0.7,
                  ),
                  CustomFilledButton(
                    height: 56.sp,
                    disableButton: false,
                    imageButtonIcon: SvgPicture.asset(AssetsImages.arrowIcon),
                    title: "Do it all in one app",
                    onPressed: () {
                      Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.appOnBoardingUI, (route) => false);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class StartingReferFriendScreen extends StatelessWidget {
  const StartingReferFriendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Container(
        padding: EdgeInsets.all(15.sp),
        height: double.infinity,
        width: double.infinity,
        decoration: appBackgroundDecorationSetting(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 28.sp),
              child: InkWell(
                  onTap: () {
                    Navigator.of(context)
                        .pushNamedAndRemoveUntil(RouteConstant.appHomeScreenUI, (route) => false);
                  },
                  child: Icon(AppIcons.close)),
            ),
            Expanded(
                child: Column(
              children: [
                Image.asset(AssetsImages.onBoardingImage1),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.sp),
                            child: Text(
                              "Unlimited time offer",
                              textAlign: TextAlign.center,
                              style: AppTextStyle()
                                  .regularText()
                                  .copyWith(color: ColorConstants.blackColor.withOpacity(0.6)),
                            ),
                          ),
                          Text(
                            "Get \$25 when you refer a friend",
                            textAlign: TextAlign.center,
                            style: AppTextStyle().boldText().copyWith(fontSize: 18.sp),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          CustomFilledButton(
                            disableButton: false,
                            title: "Refer Unlimited Friend",
                            onPressed: () {
                              Navigator.of(context).pushNamed(RouteConstant.referFriendInviteLinkUI);
                            },
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.sp),
                            child: InkWell(
                              onTap: () {
                                Navigator.of(context).pushNamed(RouteConstant.termsPrivacyPolicyUI,
                                    arguments: {"comeFromUserAccount": false});
                              },
                              child: Text(
                                "Term & Policy",
                                textAlign: TextAlign.center,
                                style: AppTextStyle().regularText(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ))
          ],
        ),
      ),
    );
  }
}

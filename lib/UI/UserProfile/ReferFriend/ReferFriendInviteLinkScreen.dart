import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/KeysConstant.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';
import 'package:turbo_credit/Utils/Globals.dart' as globals;

class ReferFriendInviteLinkScreen extends StatefulWidget {
  const ReferFriendInviteLinkScreen({super.key});

  @override
  State<ReferFriendInviteLinkScreen> createState() => _ReferFriendInviteLinkScreenState();
}

class _ReferFriendInviteLinkScreenState extends State<ReferFriendInviteLinkScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    HelperFunction().setStatusBarSetting(brightness: Brightness.light);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProfileProvider>(builder: (context, userProfileProvider, _) {
      var userProfileResponse = userProfileProvider.userProfileResponse;
      return Scaffold(
        body: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: appBackgroundDecorationSetting(),
          child: Column(
            children: [
              Expanded(
                  child: Container(
                height: double.infinity,
                width: double.infinity,
                margin: EdgeInsets.only(bottom: 8.sp),
                padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
                decoration: appHeaderDecorationSetting(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: CustomCircleIconButton(
                        icon: AppIcons.keyboardArrowBack,
                        onTap: () => Navigator.of(context).pop(),
                      ),
                    ),
                    Image.asset(AssetsImages.moreCoinsImage)
                  ],
                ),
              )),
              Expanded(
                  child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.sp) + EdgeInsets.only(bottom: 15.sp),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.sp),
                      child: Column(
                        children: [
                          Text(
                            'Invite To earn',
                            style: AppTextStyle()
                                .boldText()
                                .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 33.sp),
                          ),
                          Text(
                            '25 \$',
                            style: AppTextStyle()
                                .boldText()
                                .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 50.sp),
                          ),
                        ],
                      ),
                    ),
                    CustomTextFormField(
                      fillColor: ColorConstants.transparent,
                      borderWidth: 3,
                      readOnly: true,
                      initialValue: "https://haiderdevs.online/${userProfileResponse!.data!.myReferelCode}",
                      borderRadius: 18.sp,
                      borderColor: ColorConstants.appPrimaryColor,
                      suffixWidget: InkWell(
                        onTap: () {
                          HelperFunction().copyToClipboard(context,
                              "https://haiderdevs.online/?package_name=${KeysConstant.appPackageName}&userId=${globals.userId}&by_referral_code=${userProfileResponse.data!.myReferelCode}");
                        },
                        child: Icon(
                          AppIcons.copy,
                          size: 24.sp,
                          color: ColorConstants.blueColor1,
                        ),
                      ),
                    ),
                    SizedBox(),
                    CustomFilledButton(
                      disableButton: false,
                      title: "Continue",
                      onPressed: () => Navigator.of(context).pushNamed(RouteConstant.inviteFriendStatusUI),
                    )
                  ],
                ),
              )),
            ],
          ),
        ),
      );
    });
  }
}

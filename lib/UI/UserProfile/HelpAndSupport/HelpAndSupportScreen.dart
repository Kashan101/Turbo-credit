import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomNeumorphicButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Services/AppService/FaqService.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class HelpAndSupportScreen extends StatelessWidget {
  const HelpAndSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<UserProfileProvider, LoadingProvider>(
        builder: (context, userProfileProvider, loadingProvider, _) {
      return Scaffold(
        backgroundColor: ColorConstants.appPrimaryColor,
        body: Column(
          children: [
            Container(
              height: 150.sp,
              padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp, bottom: -5.sp),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomCircleIconButton(
                    userCard: true,
                    icon: AppIcons.keyboardArrowBack,
                    boxColor: ColorConstants.whiteColor,
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  Text(
                    "Message",
                    style: AppTextStyle().boldText().copyWith(color: ColorConstants.whiteColor),
                  ),
                  SizedBox(
                    width: 44.sp,
                  )
                ],
              ),
            ),
            Expanded(
                child: Container(
              padding: EdgeInsets.only(top: 7),
              width: double.infinity,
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
                padding: EdgeInsets.all(15.sp) + EdgeInsets.symmetric(horizontal: 20.sp),
                decoration: BoxDecoration(
                  color: ColorConstants.whiteColor,
                  borderRadius:
                      BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Hi There 👋",
                      style: AppTextStyle().boldText(),
                    ),
                    Text(
                      textAlign: TextAlign.center,
                      "Need Assistance?  Our Dedicated Support Team  is Ready to Help Your  Financial Journey.",
                      style:
                          AppTextStyle().regularText().copyWith(fontWeight: FontWeight.w400, fontSize: 11.sp),
                    ),
                    SizedBox(
                      height: 30.sp,
                    ),
                    CustomNeumorphicButton(
                      disableButton: false,
                      title: "Send Message For Live Support",
                      textColor: ColorConstants.blackColor,
                      onPressed: () {},
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 15.sp),
                      child: CustomNeumorphicButton(
                        disableButton: false,
                        title: "Contact Us 24/7",
                        textColor: ColorConstants.blackColor,
                        onPressed: () {},
                      ),
                    ),
                    CustomNeumorphicButton(
                      disableButton: false,
                      title: "FAQ",
                      textColor: ColorConstants.blackColor,
                      onPressed: () {
                        loadingProvider.setLoading(true);
                        Navigator.of(context).pushNamed(RouteConstant.faqScreenUI);
                        FaqService().callFaqService(context).then((response) {
                          loadingProvider.setLoading(false);
                        });
                      },
                    )
                  ],
                ),
              ),
            ))
          ],
        ),
      );
    });
  }
}

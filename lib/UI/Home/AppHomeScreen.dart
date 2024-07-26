import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/AppHomeModel/HomeBottomButtonModel.dart';
import 'package:turbo_credit/Provider/HomeProvider/HomeProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class AppHomeScreen extends StatefulWidget {
  const AppHomeScreen({super.key});

  @override
  State<AppHomeScreen> createState() => _AppHomeScreenState();
}

class _AppHomeScreenState extends State<AppHomeScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Consumer<HomeProvider>(builder: (context, homeProvider, _) {
        return Stack(
          children: [
            Container(
              decoration: appHeaderDecorationSetting(radius: 0),
            ),
            Container(
              decoration: appBackgroundDecorationSetting(
                  borderRadius:
                      BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp))),
              margin: EdgeInsets.only(top: 220.sp),
              child: Column(children: [
                Expanded(child: SizedBox()),
                Container(
                  height: 70.sp,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(vertical: 8.sp, horizontal: 60.sp),
                  padding: EdgeInsets.all(8.sp),
                  decoration: appHeaderDecorationSetting(
                      borderRadius: BorderRadius.all(Radius.circular(50.sp)),
                      gradientColors: [
                        ColorConstants.gradientFirstColor,
                        ColorConstants.gradientSecondColor,
                      ]),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(homeBottomButtonData.length, (index) {
                      var data = homeBottomButtonData[index];
                      return InkWell(
                        onTap: () {
                          homeProvider.setPageNumber(index);
                        },
                        child: Container(
                          height: homeProvider.currentSelectPage == index ? 50.sp : null,
                          width: homeProvider.currentSelectPage == index ? 50.sp : null,
                          decoration: homeProvider.currentSelectPage == index
                              ? BoxDecoration(color: ColorConstants.whiteColor, shape: BoxShape.circle)
                              : BoxDecoration(),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                data.iconData,
                                color: homeProvider.currentSelectPage == index
                                    ? ColorConstants.appPrimaryColor
                                    : ColorConstants.whiteColor,
                                size: 24.sp,
                              ),
                              homeProvider.currentSelectPage != index
                                  ? Text(
                                      data.title!,
                                      style: AppTextStyle()
                                          .regularText()
                                          .copyWith(color: ColorConstants.whiteColor, fontSize: 12.sp),
                                    )
                                  : SizedBox(),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ]),
            ),
          ],
        );
      }),
    );
  }
}

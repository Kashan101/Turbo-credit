import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gauge_indicator/gauge_indicator.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/HomeProvider/HomeProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class HomeCreditScore extends StatelessWidget {
  const HomeCreditScore({super.key});

  @override
  Widget build(BuildContext context) {
    return ExpansionWidget(
        initiallyExpanded: false,
        titleBuilder: (double animationValue, _, bool isExpaned, toogleFunction) {
          return SizedBox(
            height: isExpaned ? 378.sp : 70.sp,
            width: double.infinity,
            child: Stack(
              children: [
                Container(
                  height: isExpaned ? 363.sp : 55.sp,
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
                  child: isExpaned
                      ? ExpandedCreditScore()
                      : Text('Credit Score',
                          style: AppTextStyle().mediumText().copyWith(fontWeight: FontWeight.bold)),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: CustomCircleIconButton(
                    height: 34.sp,
                    width: 34.sp,
                    boxColor: isExpaned ? ColorConstants.fieldColor : ColorConstants.appPrimaryColor,
                    icon: isExpaned ? AppIcons.arrowUp : AppIcons.arrowDown,
                    iconColor: isExpaned ? ColorConstants.appPrimaryColor : ColorConstants.whiteColor,
                    onTap: () => toogleFunction(animated: true),
                  ),
                ),
              ],
            ),
          );
        },
        content: SizedBox());
  }
}

class ExpandedCreditScore extends StatefulWidget {
  ExpandedCreditScore({super.key});

  @override
  State<ExpandedCreditScore> createState() => _ExpandedCreditScoreState();
}

class _ExpandedCreditScoreState extends State<ExpandedCreditScore> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => Provider.of<HomeProvider>(context, listen: false).selectMonthForCreditScore());
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(builder: (context, homeProvider, _) {
      return Padding(
        padding: EdgeInsets.all(15.sp),
        child: Column(
          children: [
            Align(
                alignment: Alignment.topLeft,
                child: Text('Credit Score',
                    style: AppTextStyle().mediumText().copyWith(fontWeight: FontWeight.bold))),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        AnimatedRadialGauge(
                          duration: const Duration(milliseconds: 1500),
                          curve: Curves.elasticOut,
                          radius: 150.sp,
                          value: 77,
                          axis: GaugeAxis(
                            min: 0,
                            max: 100,
                            degrees: 180,
                            style: GaugeAxisStyle(
                                thickness: 20,
                                background: ColorConstants.whiteColor,
                                segmentSpacing: 8,
                                cornerRadius: Radius.circular(80)),
                            pointer: GaugePointer.circle(
                                radius: 10,
                                color: ColorConstants.whiteColor,
                                border: GaugePointerBorder(color: ColorConstants.cyanColor, width: 8)),
                            // pointer: GaugePointer.needle(
                            //   size: Size(16, 100),
                            //   borderRadius: 16,
                            //   backgroundColor: Color(0xFF193663), width: null, height: null, color: null,
                            // ),
                            progressBar: GaugeProgressBar.rounded(
                              color: ColorConstants.transparent,
                            ),
                            segments: [
                              GaugeSegment(
                                from: 0,
                                to: 45,
                                color: ColorConstants.fieldColor,
                                cornerRadius: Radius.circular(16),
                              ),
                              GaugeSegment(
                                from: 45,
                                to: 70,
                                color: ColorConstants.appPrimaryColor,
                                cornerRadius: Radius.circular(16),
                              ),
                              GaugeSegment(
                                from: 70,
                                to: 85,
                                color: ColorConstants.cyanColor,
                                cornerRadius: Radius.circular(16),
                              ),
                              GaugeSegment(
                                from: 85,
                                to: 100,
                                color: ColorConstants.appPrimaryColor,
                                cornerRadius: Radius.circular(16),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: double.infinity,
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(horizontal: 45.sp) + EdgeInsets.only(top: 30.sp),
                          padding: EdgeInsets.symmetric(horizontal: 20.sp) + EdgeInsets.only(top: 10.sp),
                          decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage(AssetsImages.dotHalfCircleImage))),
                          // child: Padding(
                          //   padding: EdgeInsets.symmetric(horizontal: 0.sp),
                          child: Image.asset(
                            AssetsImages.deepHalfCircleImage,
                            height: double.infinity,
                            width: double.infinity,
                          ),
                          // ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 75.sp),
                          child: Center(
                            child: Text('660',
                                style: AppTextStyle()
                                    .boldText()
                                    .copyWith(fontWeight: FontWeight.bold, fontSize: 45.sp, shadows: <Shadow>[
                                  Shadow(
                                    offset: Offset(0, 4),
                                    blurRadius: 3.0,
                                    color: ColorConstants.blackColor.withOpacity(0.6),
                                  ),
                                ])),
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                      height: 130.sp,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children:
                                List.generate(homeProvider.displayedMonthsOnCreditScore.length, (index) {
                              var month = homeProvider.displayedMonthsOnCreditScore[index];
                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15.sp),
                                child: InkWell(
                                  onTap: () {
                                    homeProvider.selectMonthForCreditScore(selectMonth: month);
                                  },
                                  child: Text(
                                    month.substring(0, 3).toUpperCase(),
                                    style: AppTextStyle().mediumText().copyWith(
                                        fontSize: 12.sp,
                                        color: month == homeProvider.months[homeProvider.currentMonthIndex!]
                                            ? ColorConstants.blackColor
                                            : ColorConstants.fieldColor,
                                        fontWeight:
                                            month == homeProvider.months[homeProvider.currentMonthIndex!]
                                                ? FontWeight.bold
                                                : null),
                                  ),
                                ),
                              );
                            }),
                            mainAxisAlignment: MainAxisAlignment.center,
                          ),
                          Column(
                            children: [
                              Text('Your Credit Score is average', style: AppTextStyle().mediumText()),
                              Container(
                                  padding: EdgeInsets.symmetric(vertical: 5.sp, horizontal: 8.sp),
                                  margin: EdgeInsets.symmetric(vertical: 10.sp),
                                  decoration: BoxDecoration(
                                    color: ColorConstants.fieldColor,
                                    borderRadius: BorderRadius.all(Radius.circular(12.sp)),
                                  ),
                                  child: Text('What these stats mean?',
                                      style: AppTextStyle().mediumText().copyWith(
                                          color: ColorConstants.greyColor, fontWeight: FontWeight.w500))),
                            ],
                          )
                        ],
                      )),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}

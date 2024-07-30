import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomSwitchButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/AppHomeModel/HomeModel.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class HomeHeader extends StatelessWidget {
  HomeHeader({super.key});

  final PageController _pageController = PageController();
  String imageUrl =
      "https://t3.ftcdn.net/jpg/02/43/12/34/360_F_243123463_zTooub557xEWABDLk0jJklDyLSGl2jrr.jpg";

  bool showSlider = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
      decoration: appHeaderDecorationSetting(radius: 0, gradientColors: [
        ColorConstants.blueColor1,
        ColorConstants.pinkColor,
      ]),
      height: 260.sp,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ClipOval(
                child: SizedBox.fromSize(
                  size: Size.fromRadius(24.sp),
                  child: appNetworkImage(
                    imageUrl,
                    double.infinity,
                    double.infinity,
                    BoxFit.cover,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  _pageController.previousPage(duration: Duration(milliseconds: 300), curve: Curves.easeIn);
                },
                child: Icon(
                  AppIcons.arrowBack,
                  color: ColorConstants.whiteColor,
                ),
              ),
              SizedBox()
            ],
          ),
          showSlider
              ? Expanded(
                  child: HomeHeaderSlider(
                  pageController: _pageController,
                ))
              : Align(
                  alignment: Alignment.bottomCenter,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        'Hi Zain',
                        style: AppTextStyle()
                            .boldText()
                            .copyWith(color: ColorConstants.whiteColor, fontSize: 30.sp),
                      ),
                      Image.asset(
                        AssetsImages.personVectorImage,
                        width: 200.sp,
                      )
                    ],
                  ),
                ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomSwitchButton(
                value: false,
                onChange: (value) {},
              ),
              InkWell(
                onTap: () {
                  _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeIn);
                },
                child: Icon(
                  AppIcons.arrowForward,
                  color: ColorConstants.whiteColor,
                ),
              ),
              SizedBox()
            ],
          )
        ],
      ),
    );
  }
}

class HomeHeaderSlider extends StatefulWidget {
  PageController? pageController;

  HomeHeaderSlider({this.pageController});

  @override
  State<HomeHeaderSlider> createState() => _HomeHeaderSliderState();
}

class _HomeHeaderSliderState extends State<HomeHeaderSlider> {
  int _currentIndex = 0;

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView(
              controller: widget.pageController,
              physics: NeverScrollableScrollPhysics(),
              onPageChanged: _onPageChanged,
              children: List.generate(homeHeaderData.length, (index) {
                var data = homeHeaderData[_currentIndex];
                return Row(
                  children: [
                    _currentIndex == 0
                        ? Padding(
                            padding: EdgeInsets.only(top: 15.sp, left: 5.sp),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Hi Zain',
                                style: AppTextStyle().mediumText().copyWith(color: ColorConstants.whiteColor),
                              ),
                            ),
                          )
                        : SizedBox(),
                    Expanded(
                      child: Column(
                        children: [
                          Expanded(
                            child: Image.asset(
                              data.image!,
                              fit: BoxFit.contain,
                              height: 120.sp,
                            ),
                          ),
                          Text(
                            data.description!,
                            style: AppTextStyle().mediumText().copyWith(color: ColorConstants.whiteColor),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              })),
        ),
        Padding(
          padding: EdgeInsets.only(bottom: 30.sp),
          child: DotsIndicator(
            dotsCount: homeHeaderData.length,
            position: _currentIndex,
            decorator: DotsDecorator(
              color: ColorConstants.fieldColor, // Inactive color
              activeColor: ColorConstants.appPrimaryColor,
            ),
          ),
        ),
      ],
    );
  }
}

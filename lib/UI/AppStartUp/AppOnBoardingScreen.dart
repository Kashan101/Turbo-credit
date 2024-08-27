import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/AppOnBoardingModel/AppOnBoardingModel.dart';
import 'package:turbo_credit/Services/SharePreferencesService/SharePreferenceService.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/KeysConstant.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class AppOnBoardingScreen extends StatefulWidget {
  const AppOnBoardingScreen({Key? key}) : super(key: key);

  @override
  _AppOnBoardingScreenState createState() => _AppOnBoardingScreenState();
}

class _AppOnBoardingScreenState extends State<AppOnBoardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            decoration:
                BoxDecoration(image: DecorationImage(fit: BoxFit.cover, image: AssetImage(AssetsImages.onBoardingBG))),
          ),
          Padding(
            padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 30.sp),
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: appOnBoardingData.length,
                    onPageChanged: _onPageChanged,
                    itemBuilder: (_, i) {
                      var data = appOnBoardingData[_currentIndex];
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              data.title!,
                              textAlign: TextAlign.center,
                              style:
                                  AppTextStyle().boldText().copyWith(fontSize: 22.sp, color: ColorConstants.whiteColor),
                            ),
                            Image.asset(data.image!, fit: BoxFit.cover),
                            Column(
                              children: [
                                DotsIndicator(
                                  dotsCount: appOnBoardingData.length,
                                  position: _currentIndex,
                                  decorator: DotsDecorator(
                                    color: ColorConstants.whiteColor, // Inactive color
                                    activeColor: ColorConstants.appPrimaryColor,
                                    size: Size.square(10.0),
                                    activeSize: Size.square(10.0),
                                  ),
                                ),
                                SizedBox(height: 30.sp),
                                Text(
                                  data.description!,
                                  textAlign: TextAlign.center,
                                  style: AppTextStyle().regularText().copyWith(color: ColorConstants.blackColor),
                                ),
                                SizedBox(height: 50.sp),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                CustomFilledButton(
                  height: 56.sp,
                  disableButton: false,
                  imageButtonIcon: SvgPicture.asset(AssetsImages.arrowIcon),
                  title: _currentIndex + 1 != appOnBoardingData.length ? "Next" : "Get started",
                  onPressed: () {
                    if (_currentIndex + 1 != appOnBoardingData.length) {
                      _pageController.nextPage(duration: Duration(milliseconds: 500), curve: Curves.ease);
                    } else {
                      SharedPreferencesService().setString(KeysConstant.onBoardingScreenComplete, "true");
                      Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.loginUI, (route) => false,
                          arguments: {"comeFromPinCode": false, "showMessage": false, "message": ""});
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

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
            decoration: BoxDecoration(
                image: DecorationImage(fit: BoxFit.cover, image: AssetImage(AssetsImages.onBoardingBG))),
          ),
          PageView(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              children: List.generate(appOnBoardingData.length, (index) {
                var data = appOnBoardingData[_currentIndex];
                return _buildPage(title: data.title!, description: data.description!, imagePath: data.image!);
              })),
        ],
      ),
    );
  }

  Widget _buildPage({
    required String imagePath,
    required String title,
    required String description,
  }) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 30.sp),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyle().boldText().copyWith(fontSize: 22.sp, color: ColorConstants.whiteColor),
            ),
            Image.asset(imagePath, fit: BoxFit.cover),
            Column(
              children: [
                DotsIndicator(
                  dotsCount: appOnBoardingData.length,
                  position: _currentIndex,
                  decorator: DotsDecorator(
                    color: ColorConstants.whiteColor, // Inactive color
                    activeColor: ColorConstants.appPrimaryColor,
                    size: Size.square(16.0),
                    activeSize: Size.square(16.0),
                  ),
                ),
                SizedBox(height: 30.sp),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: AppTextStyle()
                      .regularText().copyWith(color: ColorConstants.blackColor),
                ),
                SizedBox(height: 50.sp),
                CustomFilledButton(
                  height: 56.sp,
                  disableButton: false,
                  imageButtonIcon: SvgPicture.asset(AssetsImages.arrowIcon),
                  title: _currentIndex + 1 != appOnBoardingData.length ? "Next" : "Get started",
                  onPressed: () {
                    if (_currentIndex + 1 != appOnBoardingData.length) {
                      _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeIn);
                    } else {
                      SharedPreferencesService().setString(KeysConstant.onBoardingScreenComplete, "true");
                      Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.loginUI, (route) => false,
                          arguments: {"comeFromPinCode": false});
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
// Row(
//   mainAxisAlignment: MainAxisAlignment.center,
//   children: List.generate(appOnBoardingData.length, (index) {
//     return Flexible(
//       child: Container(
//         margin: EdgeInsets.symmetric(horizontal: 6.sp),
//         width: double.infinity,
//         height: 2,
//         decoration: BoxDecoration(
//             color: _currentIndex == index
//                 ? ColorConstants.whiteColor
//                 : ColorConstants.whiteColor.withOpacity(0.5),
//             borderRadius: BorderRadius.all(Radius.circular(4.sp))),
//       ),
//     );
//   }),
// ),
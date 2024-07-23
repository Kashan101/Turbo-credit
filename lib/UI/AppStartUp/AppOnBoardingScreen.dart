import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:turbo_credit/Models/AppOnBoardingModel/AppOnBoardingModel.dart';
import 'package:turbo_credit/UI/Auth/Signup/SignUp.dart';
import 'package:turbo_credit/Utils/Constant/AssetContants.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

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
                image: DecorationImage(
                    image: AssetImage(AssetConstant.onBoardingBG))),
          ),
          Column(
            children: [
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(appOnBoardingData.length, (index) {
                  return Flexible(
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 6.sp),
                      width: double.infinity,
                      height: 2,
                      decoration: BoxDecoration(
                          color: _currentIndex == index
                              ? ColorConstants.whiteColor
                              : ColorConstants.whiteColor.withOpacity(0.5),
                          borderRadius:
                              BorderRadius.all(Radius.circular(4.sp))),
                    ),
                  );
                }),
              ),
              Expanded(
                child: PageView(
                    controller: _pageController,
                    onPageChanged: _onPageChanged,
                    children: List.generate(appOnBoardingData.length, (index) {
                      var data = appOnBoardingData[_currentIndex];
                      return _buildPage(
                          title: data.title!,
                          description: data.description!,
                          imagePath: data.image!);
                    })),
              ),
            ],
          ),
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
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
            Column(
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 5),
                SizedBox(
                  width: MediaQuery.of(context).size.width * .6,
                  child: Text(
                    description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * .06),
                InkWell(
                  onTap: () {
                    if (_currentIndex + 1 != appOnBoardingData.length) {
                      _pageController.nextPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeIn);
                    } else {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SignupForm()));
                    }
                  },
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      gradient: LinearGradient(
                        colors: [
                          ColorConstants.gradientFirstColor,
                          ColorConstants.gradientSecondColor
                        ],
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _currentIndex + 1 != appOnBoardingData.length
                              ? "Next"
                              : "Get started",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700),
                        ),
                        SvgPicture.asset("assets/arrow_icon.svg")
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

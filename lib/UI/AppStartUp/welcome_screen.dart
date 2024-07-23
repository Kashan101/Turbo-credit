
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:turbo_credit/UI/Auth/Signup/SignUp.dart';
import 'package:turbo_credit/Utils/ColorConstants.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  bool _isExpanded = false;

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _toggleExpand() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
   double screenHeight= MediaQuery.of(context).size.height;
   double screenWidth= MediaQuery.of(context).size.width;
    return Scaffold(

      body: Stack(
        children: [
          Container(
           width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.red,

            ),
            child: Image.asset('assets/bg.jpg',fit: BoxFit.cover,),
          ),
          Column(
            children: [
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Flexible(
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 4.0),
                      width: 120,
                      height: 2,
                      color: _currentIndex == index ? Colors.white : Colors.white54,
                    ),
                  );
                }),
              ),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  children: [
                    _buildPage(
                      imagePath: 'assets/welcome_pic1.png',
                      title: 'Welcome to turbo credit',
                      description: 'Welcome to turbo credit. It’s an financial app that will help you',
                      buttonLabel: 'Next',
                    ),
                    _buildPage(
                      imagePath: 'assets/welcome_pic2.png',
                      title: 'Do it all in one app',
                      description: 'Pay your electricity bill, home rent bill, airline ticket bill, etc.',
                      buttonLabel: 'Next',
                    ),
                    _buildPage(
                      imagePath: 'assets/welcome_pic3.png',
                      title: 'your security is our priority',
                      description: 'Welcome to turbo credit. It’s an financial app that will help you',
                      buttonLabel: 'Get started',
                    ),
                  ],
                ),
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
    required String buttonLabel,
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
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700,),
                ),
                SizedBox(height: 5),
                SizedBox(
                  width: MediaQuery.of(context).size.width*.6,
                  child: Text(
                    description,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14,),
                  ),
                ),

                SizedBox(height:MediaQuery.of(context).size.height*.06 ),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>SignupForm()));
                  },
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      gradient: LinearGradient(
                        colors: [ColorConstants.gradientFirstColor, ColorConstants.gradientSecondColor],
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          buttonLabel,
                          style: TextStyle(color: Colors.white, fontSize: 16,fontWeight: FontWeight.w700),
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
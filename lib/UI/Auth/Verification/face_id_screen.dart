
import 'package:flutter/material.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class FaceIdScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
         mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0).copyWith(top: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildBackButton(Icon(Icons.arrow_back_sharp)),
                _buildBackButton(Icon(Icons.question_mark)),
              ],
            ),
          ),

          SizedBox(
            height: MediaQuery.of(context).size.height*.7,
            child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
            
                children: [
            
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Great, You’re Almost There',
                        style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500,color: ColorConstants.gradientFirstColor),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width*.8,
                        child: Text(
                          "To complete your registration process, you will need to",
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400,color: ColorConstants.hintColor),
                        ),
                      ),
                    ],
                  ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 15,
                                backgroundColor: ColorConstants.gradientFirstColor,
                                child: Text(
                                  '1',
                                  style: TextStyle(color: Colors.white, fontSize: 20),
                                ),
                              ),
                              Container(
                                width: 1,
                                height: 50, // Height of the line
                                color: ColorConstants.gradientFirstColor,
                              ),
                              CircleAvatar(
                                radius: 15,
                                backgroundColor: ColorConstants.gradientFirstColor,
                                child: Text(
                                  '2',
                                  style: TextStyle(color: Colors.white, fontSize: 20),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 5,),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment:CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width*.4,
                                child: const Text(
                                  "Take a picture of your Passport, Driving license or State issue ID",
                                  maxLines: 3,
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,color: Color(0xff363636)),
                                ),
                              ),
                              const SizedBox(height:25,),
                              const Text(
                                "Take a  picture of yourself",
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,color: Color(0xff363636)),
                              ),
                            ],
                          )
                        ],
                      ),
                    ],
                  ),
                  _buildSubmitButton(),

                ],
              ),
          ),
          SizedBox(height: 20,)


        ],
        ),
      ),
    );
  }
  Widget _buildSubmitButton() {
    return GestureDetector(
      onTap: () {

      },
      child: Container(
        height: 44,
        width: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            colors: [ColorConstants.gradientFirstColor, ColorConstants.gradientSecondColor],
          ),
        ),
        child: Center(
          child: Text(
            "Let’s Continue",
            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }


  Widget _buildBackButton(Icon icon) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 40,
        width: 40,
        child: icon,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Color(0xffF5F5F5),
          boxShadow: [
            BoxShadow(
              spreadRadius: 0,
              color: Colors.black45,
              blurRadius: 2,
              offset: Offset(0, 4),
            ),
          ],
        ),
      ),
    );
  }


}


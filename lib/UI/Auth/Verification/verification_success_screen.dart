
import 'package:flutter/material.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';


class VerificationSuccessScreen extends StatelessWidget {
  const VerificationSuccessScreen({super.key});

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Align(
                  alignment: Alignment.topLeft,
                  child: _buildBackButton(Icon(Icons.arrow_back_sharp))),
            ),
            Column(
              children: [
                Text(
                  'Verification Successful',
                  style:
                      TextStyle(fontSize: 25, color: ColorConstants.gradientFirstColor,fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 50,),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    height: 45,
                    width: 45,
                    child: Icon(Icons.arrow_forward,color: Colors.white,),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: ColorConstants.gradientFirstColor,

                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20,)
          ],
        ),
      ),
    );
  }
}

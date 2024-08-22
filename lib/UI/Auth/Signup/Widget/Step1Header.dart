import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class Step1Header extends StatelessWidget {
  const Step1Header({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: CustomClipShape(),
      child: Container(
        width: double.infinity,
        height: 240.sp,
        color: ColorConstants.appPrimaryColor,
        child: Padding(
          padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: CustomCircleIconButton(
                      userCard: true,
                      boxColor: ColorConstants.whiteColor,
                      icon: AppIcons.keyboardArrowBack,
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: CustomCircleIconButton(
                      userCard: true,
                      boxColor: ColorConstants.whiteColor,
                      icon: AppIcons.questionMark,
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.only(top: 12.sp, bottom: 20.sp),
                  child: Text(
                    'Signup',
                    style: AppTextStyle().boldText().copyWith(color: ColorConstants.whiteColor, fontSize: 40.sp),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomClipShape extends CustomClipper<Path> {
  @override
  getClip(Size size) {
    double height = size.height;
    double width = size.width;
    var path = Path();
    path.lineTo(0, height - 100.sp);
    path.quadraticBezierTo(width / 2, height, width, height - 100.sp);
    path.lineTo(width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper oldClipper) {
    return true;
  }
}

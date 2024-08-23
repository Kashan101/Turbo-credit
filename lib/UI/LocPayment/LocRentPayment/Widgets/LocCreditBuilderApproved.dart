import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class LocCreditBuilderApprovedScreen extends StatefulWidget {
  const LocCreditBuilderApprovedScreen({super.key});

  @override
  State<LocCreditBuilderApprovedScreen> createState() => _LocCreditBuilderApprovedScreenState();
}

class _LocCreditBuilderApprovedScreenState extends State<LocCreditBuilderApprovedScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => Future.delayed(Duration(seconds: 3), () {
          Navigator.of(context).pushReplacementNamed(RouteConstant.userBankCardsScreenUI);
        }));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              ColorConstants.pinkColor.withOpacity(0.3),
              ColorConstants.blueColor1.withOpacity(0.3),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AssetsImages.approvedImage,
              height: 250.sp,
              fit: BoxFit.fitHeight,
            ),
            Text(
              "Awesome",
              style: AppTextStyle().boldText().copyWith(color: ColorConstants.appPrimaryColor, fontSize: 30.sp),
            ),
            Text(
              "You have been approved \$600 Loc",
              style: AppTextStyle().regularText().copyWith(color: ColorConstants.appPrimaryColor, fontSize: 14.sp),
            ),
          ],
        ),
      ),
    );
  }
}

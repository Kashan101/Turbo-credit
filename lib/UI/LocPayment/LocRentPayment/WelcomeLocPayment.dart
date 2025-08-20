import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/LocPaymentProvider/LocPaymentProvider.dart';
import 'package:turbo_credit/UI/LocPayment/LocRentPayment/Widgets/WelcomeLocPaymentBody.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class WelcomeLocPaymentScreen extends StatefulWidget {
  var data;

  WelcomeLocPaymentScreen({this.data});

  @override
  State<WelcomeLocPaymentScreen> createState() => _WelcomeLocPaymentScreenState();
}

class _WelcomeLocPaymentScreenState extends State<WelcomeLocPaymentScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance
        .addPostFrameCallback((_) => Provider.of<LocPaymentProvider>(context, listen: false).reset());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Column(
        children: [
          Container(
            height: 100.sp,
            width: double.infinity,
            padding: EdgeInsets.only(bottom: 15.sp) + EdgeInsets.symmetric(horizontal: 15.sp),
            decoration: BoxDecoration(
              color: ColorConstants.whiteColor,
              boxShadow: <BoxShadow>[
                BoxShadow(color: ColorConstants.fieldColor, blurRadius: 1.0, offset: Offset(0.0, 0.1))
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                CustomCircleIconButton(
                  userCard: true,
                  icon: AppIcons.keyboardArrowBack,
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      widget.data['locTitle'],
                      style: AppTextStyle().boldText(),
                    ),
                    Text(
                      widget.data['locDescription'],
                      style: AppTextStyle().mediumText().copyWith(fontSize: 14.sp),
                    ),
                  ],
                ),
                SizedBox(
                  height: 44.sp,
                  width: 44.sp,
                ),
              ],
            ),
          ),
          Expanded(
              child: WelcomeLocPaymentBody(
            data: widget.data,
          )),
          Container(
            height: 60.sp,
            width: double.infinity,
            alignment: Alignment.center,
            color: ColorConstants.whiteColor,
            child: CustomCircleIconButton(
              userCard: true,
              icon: AppIcons.keyboardArrowForward,
              onTap: () {
                widget.data['locId'] == 4
                    ? Navigator.of(context)
                        .pushNamed(RouteConstant.locCreditBuilderFormScreenUI, arguments: widget.data)
                    : Navigator.of(context).pushNamed(RouteConstant.locPaymentFormScreenUI, arguments: widget.data);
              },
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class InviteFriendStatusStep1 extends StatelessWidget {
  TabController? tabController;

  InviteFriendStatusStep1({this.tabController});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(AppIcons.person, color: ColorConstants.appPrimaryColor),
            Text(
              '17',
              style: AppTextStyle().boldText().copyWith(color: ColorConstants.appPrimaryColor),
            ),
          ],
        ),
        CustomCircleIconButton(
          icon: AppIcons.keyboardArrowForward,
          onTap: () {
            tabController?.animateTo(1);
          },
        ),
      ],
    );
  }
}

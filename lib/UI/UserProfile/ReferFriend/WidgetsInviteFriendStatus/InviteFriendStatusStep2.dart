import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/ProfileModel/UserProfileResponseModel.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class InviteFriendStatusStep2 extends StatelessWidget {
  TabController? tabController;
  UserProfileResponseModel? userProfileResponse;

  InviteFriendStatusStep2({this.tabController, this.userProfileResponse});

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
              "${userProfileResponse!.data!.myReferelsCount ?? 0}",
              style: AppTextStyle().boldText().copyWith(color: ColorConstants.appPrimaryColor),
            ),
          ],
        ),
        CustomCircleIconButton(
          icon: AppIcons.keyboardArrowBack,
          onTap: () {
            tabController?.animateTo(0);
          },
        ),
      ],
    );
  }
}

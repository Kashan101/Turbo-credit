import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/HomeProvider/HomeProvider.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class ChooseAvatarScreen extends StatelessWidget {
  const ChooseAvatarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ExpansionWidget(
        initiallyExpanded: false,
        titleBuilder: (double animationValue, _, bool isExpaned, toogleFunction) {
          return SizedBox(
            height: isExpaned ? 230.sp : 70.sp,
            width: double.infinity,
            child: Container(
              height: isExpaned ? 216.sp : 55.sp,
              width: double.infinity,
              alignment: Alignment.center,
              child: isExpaned
                  ? ExpandedChooseAvatar(
                      toogleFunction: toogleFunction,
                    )
                  : InkWell(
                      onTap: () => toogleFunction(animated: true),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Choose Avatar',
                              style: AppTextStyle().mediumText().copyWith(fontWeight: FontWeight.bold)),
                          Icon(
                            AppIcons.arrowDown,
                            color: ColorConstants.appPrimaryColor,
                            size: 30.sp,
                          )
                        ],
                      ),
                    ),
            ),
          );
        },
        content: SizedBox());
  }
}

class ExpandedChooseAvatar extends StatefulWidget {
  dynamic Function({bool animated}) toogleFunction;

  ExpandedChooseAvatar({required this.toogleFunction});

  @override
  State<ExpandedChooseAvatar> createState() => _ExpandedChooseAvatarState();
}

class _ExpandedChooseAvatarState extends State<ExpandedChooseAvatar> {
  @override
  Widget build(BuildContext context) {
    return Consumer<UserProfileProvider>(builder: (context, userProfileProvider, _) {
      return Column(
        children: [
          InkWell(
            onTap: () => widget.toogleFunction(animated: true),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Choose Avatar',
                    style: AppTextStyle().mediumText().copyWith(fontWeight: FontWeight.bold)),
                Icon(
                  AppIcons.arrowUp,
                  color: ColorConstants.appPrimaryColor,
                  size: 30.sp,
                )
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              itemCount: chooseAvatarList.length,
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5, crossAxisSpacing: 3, mainAxisSpacing: 3),
              itemBuilder: (_, index) => InkWell(
                onTap: () => userProfileProvider.setSelectUserAvatar(context, chooseAvatarList[index]),
                child: Stack(
                  children: [
                    Image.asset(
                      chooseAvatarList[index],
                      fit: BoxFit.cover,
                      height: 58.sp,
                      width: 58.sp,
                    ),
                    userProfileProvider.selectUserAvatar != null &&
                            userProfileProvider.selectUserAvatar == chooseAvatarList[index]
                        ? Container(
                            height: 10.sp,
                            width: 10.sp,
                            margin: EdgeInsets.all(3.sp),
                            decoration: BoxDecoration(
                                color: ColorConstants.whiteColor,
                                borderRadius: BorderRadius.all(Radius.circular(3.sp))),
                            child: Icon(
                              AppIcons.check,
                              size: 9.sp,
                            ),
                          )
                        : SizedBox(),
                  ],
                ),
              ),
            ),
          )
        ],
      );
    });
  }

  List chooseAvatarList = [
    AssetsImages.profileAvatar1Image,
    AssetsImages.profileAvatar2Image,
    AssetsImages.profileAvatar3Image,
    AssetsImages.profileAvatar4Image,
    AssetsImages.profileAvatar5Image,
    AssetsImages.profileAvatar6Image,
    AssetsImages.profileAvatar7Image,
    AssetsImages.profileAvatar8Image,
    AssetsImages.profileAvatar9Image,
    AssetsImages.profileAvatar10Image,
    AssetsImages.profileAvatar11Image,
  ];
}

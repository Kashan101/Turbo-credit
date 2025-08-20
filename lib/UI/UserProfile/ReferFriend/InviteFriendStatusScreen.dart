import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

import 'WidgetsInviteFriendStatus/InviteFriendStatusStep1.dart';
import 'WidgetsInviteFriendStatus/InviteFriendStatusStep2.dart';

class InviteFriendStatusScreen extends StatefulWidget {
  const InviteFriendStatusScreen({super.key});

  @override
  State<InviteFriendStatusScreen> createState() => _InviteFriendStatusScreenState();
}

class _InviteFriendStatusScreenState extends State<InviteFriendStatusScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  int? tabIndex = 0;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    _tabController!.addListener(() {
      setState(() {
        tabIndex = _tabController!.index;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _tabController?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<UserProfileProvider>(builder: (context, userProfileProvider, _) {
        var userProfileResponse = userProfileProvider.userProfileResponse;
        return Container(
          height: double.infinity,
          width: double.infinity,
          decoration: appBackgroundDecorationSetting(),
          child: Column(
            children: [
              Expanded(
                  child: Stack(
                children: [
                  Container(
                    height: double.infinity,
                    width: double.infinity,
                    margin: EdgeInsets.only(bottom: 8.sp),
                    padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
                    decoration: appHeaderDecorationSetting(),
                    child: Column(
                      mainAxisAlignment:
                          tabIndex == 0 ? MainAxisAlignment.spaceBetween : MainAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.topLeft,
                          child: CustomCircleIconButton(
                            icon: AppIcons.keyboardArrowBack,
                            onTap: () => Navigator.of(context).pop(),
                          ),
                        ),
                        tabIndex == 1
                            ? Column(
                                children: [
                                  Text(
                                    'Total Earned',
                                    style: AppTextStyle()
                                        .regularText()
                                        .copyWith(color: ColorConstants.whiteColor, fontSize: 12.sp),
                                  ),
                                  Text(
                                    '\$ 100.99',
                                    style: AppTextStyle()
                                        .boldText()
                                        .copyWith(color: ColorConstants.whiteColor, fontSize: 30.sp),
                                  ),
                                ],
                              )
                            : SizedBox(),
                        tabIndex == 0 ? Image.asset(AssetsImages.coinImage) : SizedBox()
                      ],
                    ),
                  ),
                  tabIndex == 1
                      ? Align(
                          alignment: Alignment.bottomCenter,
                          child: Image.asset(
                            AssetsImages.moneyBagImage,
                            height: 220.sp,
                            width: double.infinity,
                          ))
                      : SizedBox()
                ],
              )),
              Expanded(
                  child: Padding(
                padding: EdgeInsets.all(15.sp),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: 44.sp,
                      decoration: BoxDecoration(
                        color: ColorConstants.greyColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(
                          30.sp,
                        ),
                      ),
                      child: TabBar(
                        indicatorWeight: 0,
                        dividerColor: Colors.transparent,
                        controller: _tabController,
                        padding: EdgeInsets.all(3.sp),
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicator: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              30.sp,
                            ),
                            gradient: ColorConstants.buttonGradient),
                        labelColor: ColorConstants.whiteColor,
                        labelStyle: AppTextStyle().mediumText(),
                        unselectedLabelColor: ColorConstants.blackColor.withOpacity(0.6),
                        tabs: [
                          Tab(
                            text: 'Invite',
                          ),
                          Tab(
                            text: 'Sign up',
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          InviteFriendStatusStep1(
                            tabController: _tabController,
                          ),
                          InviteFriendStatusStep2(
                            tabController: _tabController,
                            userProfileResponse: userProfileResponse,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              )),
            ],
          ),
        );
      }),
    );
  }
}

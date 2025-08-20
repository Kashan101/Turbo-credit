import 'package:auto_animated/auto_animated.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/AppProvider/AppProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<AppProvider, LoadingProvider>(builder: (context, appProvider, loadingProvider, _) {
      var faqsResponse = appProvider.faqsResponse;
      return Scaffold(
        backgroundColor: ColorConstants.appPrimaryColor,
        body: ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Column(
            children: [
              Container(
                height: 150.sp,
                padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp, bottom: -5.sp),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomCircleIconButton(
                      userCard: true,
                      icon: AppIcons.keyboardArrowBack,
                      boxColor: ColorConstants.whiteColor,
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                    ),
                    Text(
                      "FAQ",
                      style: AppTextStyle().boldText().copyWith(color: ColorConstants.whiteColor),
                    ),
                    SizedBox(
                      width: 44.sp,
                    )
                  ],
                ),
              ),
              Expanded(
                  child: Container(
                padding: EdgeInsets.only(top: 7),
                width: double.infinity,
                decoration: BoxDecoration(
                    color: ColorConstants.whiteColor,
                    borderRadius:
                        BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
                    gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        stops: [0.95, 5.0],
                        colors: [Colors.white, ColorConstants.fieldColor.withOpacity(0.8)])),
                child: Container(
                  padding: EdgeInsets.all(15.sp) + EdgeInsets.symmetric(horizontal: 20.sp),
                  decoration: BoxDecoration(
                    color: ColorConstants.whiteColor,
                    borderRadius:
                        BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
                  ),
                  child: faqsResponse != null && faqsResponse.data != [] && faqsResponse.data!.isNotEmpty
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Frequently Asked Questions",
                              style: AppTextStyle().boldText().copyWith(fontSize: 16.sp),
                            ),
                            Expanded(
                                child: Padding(
                              padding: EdgeInsets.only(top: 15.sp),
                              child: Theme(
                                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                                child: LiveList(
                                  padding: EdgeInsets.zero,
                                  showItemInterval: Duration(milliseconds: 100),
                                  showItemDuration: Duration(milliseconds: 350),
                                  physics: BouncingScrollPhysics(),
                                  itemCount: faqsResponse.data!.length,
                                  itemBuilder: HelperFunction().animationItemBuilder((index) {
                                    var faqData = faqsResponse.data![index];
                                    return ExpansionTile(
                                      showTrailingIcon: false,
                                      minTileHeight: 10,
                                      tilePadding: EdgeInsets.zero,
                                      title: Text(
                                        faqData.question!,
                                        style: AppTextStyle().regularText().copyWith(
                                            fontSize: 14.sp,
                                            decoration: TextDecoration.underline,
                                            decorationColor: ColorConstants.blackColor),
                                      ),
                                      children: [
                                        Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.all(6.sp),
                                          decoration: BoxDecoration(
                                              color: ColorConstants.fieldColor,
                                              borderRadius: BorderRadius.all(Radius.circular(12.sp)),
                                              border: Border.all(color: ColorConstants.greyColor)),
                                          child: Text(
                                            faqData.answer!,
                                            style: AppTextStyle()
                                                .regularText()
                                                .copyWith(color: ColorConstants.greyColor, fontSize: 13.sp),
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                                ),
                              ),
                            ))
                          ],
                        )
                      : Center(
                          child: Text(
                            textAlign: TextAlign.center,
                            "There is no any Frequently Asked Questions available",
                            style: AppTextStyle().boldText().copyWith(fontSize: 16.sp),
                          ),
                        ),
                ),
              ))
            ],
          ),
        ),
      );
    });
  }
}

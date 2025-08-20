import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomDropDownButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class ChartAnalyzeScreen extends StatelessWidget {
  const ChartAnalyzeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Container(
        padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
        decoration: appBackgroundDecorationSetting(),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomCircleIconButton(
                  userCard: true,
                  icon: AppIcons.keyboardArrowBack,
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                ),
                Column(
                  children: [
                    Text(
                      "Analyze",
                      style: AppTextStyle().boldText().copyWith(color: ColorConstants.appPrimaryColor),
                    ),
                    Text(
                      "Build Credit The One Direction",
                      style: AppTextStyle().regularText().copyWith(fontSize: 14.sp),
                    ),
                  ],
                ),
                SizedBox(),
                SizedBox()
              ],
            ),
            Expanded(
                child: Column(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Align(
                        child: Container(
                          width: 100.sp,
                          child: CustomDropDownButton(
                            itemsList: [
                              'October',
                              'November',
                              'December',
                              'January',
                            ],
                            selectedText: "December",
                            onChanged: (String? value) {},
                          ),
                        ),
                        alignment: Alignment.topRight,
                      ),
                      Expanded(
                        child: LineChart(LineChartData(
                          gridData: FlGridData(
                            show: true,
                            drawVerticalLine: true,
                            horizontalInterval: 1,
                            verticalInterval: 1,
                            getDrawingHorizontalLine: (value) {
                              return const FlLine(
                                color: Colors.transparent,
                                strokeWidth: 1,
                              );
                            },
                            getDrawingVerticalLine: (value) {
                              return const FlLine(
                                color: Colors.transparent,
                                strokeWidth: 1,
                              );
                            },
                          ),
                          titlesData: FlTitlesData(
                            show: true,
                            rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            topTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 30,
                                interval: 1,
                                getTitlesWidget: bottomTitleWidgets,
                              ),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: false,
                                interval: 1,
                                reservedSize: 42,
                              ),
                            ),
                          ),
                          borderData: FlBorderData(
                            show: false,
                            border: Border.all(color: Colors.green),
                          ),
                          minX: 0,
                          // maxX: 10,
                          minY: 0,
                          maxY: 6,
                          lineBarsData: [
                            LineChartBarData(
                              spots: const [
                                FlSpot(0, 2),
                                FlSpot(1, 3),
                                FlSpot(2, 2.5),
                                FlSpot(3, 4),
                                FlSpot(4, 3.5),
                              ],
                              isCurved: true,
                              // preventCurveOverShooting: true,
                              gradient: LinearGradient(
                                colors: [
                                  ColorConstants.blueColor1,
                                  ColorConstants.pinkColor,
                                ].map((color) => color.withOpacity(0.8)).toList(),
                              ),
                              barWidth: 0,
                              // isStrokeCapRound: true,
                              dotData: const FlDotData(
                                show: true,
                              ),
                              belowBarData: BarAreaData(
                                show: true,
                                gradient: LinearGradient(
                                  colors: [
                                    ColorConstants.blueColor1,
                                    ColorConstants.pinkColor,
                                  ].map((color) => color.withOpacity(0.55)).toList(),
                                ),
                              ),
                            ),
                          ],
                        )),
                      ),
                    ],
                  ),
                ),
                Expanded(
                    child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      AssetsImages.sadImage,
                      height: 80.sp,
                      width: 80.sp,
                    ),
                    Text(
                      "Fair",
                      style: AppTextStyle().boldText().copyWith(color: ColorConstants.appPrimaryColor),
                    ),
                  ],
                ))
              ],
            ))
          ],
        ),
      ),
    );
  }
}

Widget bottomTitleWidgets(double value, TitleMeta meta) {
  const style = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 16,
  );
  Widget text;
  switch (value.toInt()) {
    case 0:
      text = const Text('Mar', style: style);
      break;
    case 1:
      text = const Text('Apr', style: style);
      break;
    case 2:
      text = const Text('May', style: style);
      break;
    case 3:
      text = const Text('JUN', style: style);
      break;
    case 4:
      text = const Text('SEP', style: style);
      break;
    default:
      text = const Text('', style: style);
      break;
  }

  return SideTitleWidget(
    axisSide: meta.axisSide,
    child: text,
  );
}

import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/SingleInbox/single_inbox_controller.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildInboxAnalyticsWidget extends GetView<SingleInboxController> {
  const BuildInboxAnalyticsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            animationConfig(
              widget: _buildReviewWidget(),
              index: 2,
              isVertical: true,
            ),
            SizedBox(height: 12.0),
            SizedBox(
              height: Get.height * .15,
              width: Get.width,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.start,
                  maxY: 7,
                  minY: 0,
                  gridData: FlGridData(show: false),
                  barTouchData: BarTouchData(enabled: false),
                  borderData: FlBorderData(
                    show: true,
                    border: const Border(
                      left: BorderSide(color: Colors.blue, width: 2),
                      bottom: BorderSide(color: Colors.blue, width: 2),
                    ),
                  ),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: const TextStyle(color: Colors.blue),
                          );

                        },
                      ),
                    ),
                  ),
                  barGroups: [
                    BarChartGroupData(
                      x: 0,
                      barRods: [
                        BarChartRodData(
                          toY: 4,
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(8),
                          width: 20,
                          rodStackItems: [],
                        ),
                      ],
                    ),
                    BarChartGroupData(
                      x: 1,
                      barRods: [
                        BarChartRodData(
                          toY: 5,
                          color: Colors.pink.shade100,
                          borderRadius: BorderRadius.circular(8),
                          width: 20,
                          rodStackItems: [],
                        ),
                      ],
                    ),
                  ],
                  // این کلیدشه 👇
                  // محور X و Y جاشون عوض میشه → نمودار افقی میشه
                  // swapAnimationDuration: const Duration(milliseconds: 300),
                  // swapAnimationCurve: Curves.easeInOut,
                  // ویژگی اصلی
                  // barTouchDataAdditions: const BarTouchDataAdditions(
                  //   swapAxes: true,
                  // ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewWidget() {
    return SizedBox(
      width: Get.width,
      height: Get.height * .14,
      child: Row(
        children: [
          _buildReviewItem(title: 'answeredYet'.tr, value: '9'),
          SizedBox(width: Get.width * .05),
          _buildReviewItem(title: 'overallCorrectAnswers'.tr, value: '44%'),
        ],
      ),
    );
  }

  Widget _buildReviewItem({required String title, required String value}) {
    return Flexible(
      flex: 1,
      child: Container(
        height: double.maxFinite,
        width: double.maxFinite,
        padding: paddingAll6,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: radiusAll12,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AutoSizeText(
              value,
              maxLines: 1,
              maxFontSize: 40.0,
              minFontSize: 10.0,
              style: TextStyle(fontSize: 36.0, fontFamily: 'sfBold'),
            ),
            SizedBox(height: Get.height * .01),
            AutoSizeText(
              title,
              maxLines: 1,
              maxFontSize: 20.0,
              minFontSize: 10.0,
              style: TextStyle(
                color: accentColor,
                fontSize: 16.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:mental_h_app/utils/app_images.dart';
import '../../utils/app_styles.dart';

class EmojiBarChart extends StatelessWidget {
  final RxList<dynamic> percentages;
  final List<String> emojis = [
    kDepressedEmoji,
    kSadEmoji,
    kOkayEmoji,
    kHappyEmoji,
    kGreatEmoji
  ];

  EmojiBarChart({super.key, required this.percentages});

  @override
  Widget build(BuildContext context) {
    // Replace null values in percentages with 0.00
    final List<dynamic> resolvedPercentages = percentages
        .map((percentage) => (percentage == null ? 0.00 : percentage.toDouble()))
        .toList();

    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        width: 324.w,
        height: 245.h,
        decoration: AppStyles.chartBoxDecoration(),
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: 100,
            barTouchData: BarTouchData(enabled: false),
            titlesData: FlTitlesData(
              leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, _) {
                    final index = value.toInt();
                    if (index >= 0 && index < resolvedPercentages.length) {
                      final formattedPercentage =
                          resolvedPercentages[index].toStringAsFixed(0);
                      return Text(
                        '$formattedPercentage%',
                        style: AppStyles.statsTitleTextStyle(),
                      );
                    }
                    return Container();
                  },
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 48,
                  getTitlesWidget: (value, _) {
                    final index = value.toInt();
                    if (index >= 0 && index < emojis.length) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Image.asset(
                          emojis[index],
                          width: 48.w,
                          height: 46.91.h,
                        ),
                      );
                    }
                    return Container();
                  },
                ),
              ),
            ),
            gridData: const FlGridData(show: false),
            borderData: FlBorderData(show: false),
            barGroups: _buildBarGroups(resolvedPercentages),
          ),
        ),
      ),
    );
  }

  List<BarChartGroupData> _buildBarGroups(List<dynamic> resolvedPercentages) {
    return List.generate(resolvedPercentages.length, (index) {
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: resolvedPercentages[index],
            color: kSecondaryColor,
            width: 27.w,
            borderRadius: BorderRadius.circular(16.r),
            backDrawRodData: BackgroundBarChartRodData(
              show: true,
              toY: 100,
              color: Colors.white.withOpacity(0.6),
            ),
          ),
        ],
      );
    });
  }
}

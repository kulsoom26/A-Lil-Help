import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:mental_h_app/utils/app_images.dart';
import 'package:mental_h_app/utils/app_styles.dart';
import 'package:mental_h_app/views/custom_widgets/bar_chart.dart';
import 'package:mental_h_app/views/custom_widgets/calendar.dart';
import 'package:mental_h_app/views/screens/statistics/controller/statistics_controller.dart';

class StatisticsScreen extends GetView<StatisticsController> {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchMonthlyAnalytics();
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: Column(
        children: [
          SizedBox(height: 26.h),
          Center(
            child: Container(
              width: 267.w,
              height: 38.h,
              decoration: BoxDecoration(
                border: Border.all(color: kPeachColor, width: 2),
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      controller.tabText.value = "Monthly";
                    },
                    child: Obx(
                      () => Container(
                        width: 107.w,
                        height: 38.h,
                        decoration: controller.tabText.value == 'Monthly'
                            ? BoxDecoration(
                                gradient: const LinearGradient(colors: [
                                  Color(0xFFA4DDC3),
                                  Color(0xFF83B8A0)
                                ]),
                                borderRadius: BorderRadius.circular(100.r),
                              )
                            : null,
                        child: Center(
                          child: Text(
                            'Monthly',
                            style: controller.tabText.value == 'Monthly'
                                ? AppStyles.tabBarActiveTextStyle()
                                : AppStyles.tabBarInactiveTextStyle(),
                          ),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      controller.tabText.value = "Annual";
                    },
                    child: Obx(
                      () => Container(
                        width: 107.w,
                        height: 38.h,
                        decoration: controller.tabText.value == 'Annual'
                            ? BoxDecoration(
                                gradient: const LinearGradient(colors: [
                                  Color(0xFFA4DDC3),
                                  Color(0xFF83B8A0)
                                ]),
                                borderRadius: BorderRadius.circular(100.r),
                              )
                            : null,
                        child: Center(
                          child: Text(
                            'Annual',
                            style: controller.tabText.value == 'Annual'
                                ? AppStyles.tabBarActiveTextStyle()
                                : AppStyles.tabBarInactiveTextStyle(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Expanded(
            child: Obx(() {
              if (controller.tabText.value == "Monthly") {
                return Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FutureBuilder(
                          future: controller.fetchMonthlyAnalytics(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.done) {
                              return Column(
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(
                                        width: 10.w,
                                      ),
                                      Column(
                                        children: [
                                          for (int i = 0;
                                              i < controller.emojiPaths1.length;
                                              i++) ...[
                                            Image.asset(
                                              controller.emojiPaths1[i],
                                              width: 40.w,
                                            ),
                                            if (i < controller.emojiPaths1.length)
                                              SizedBox(
                                                height: 15.h,
                                              )
                                          ]
                                        ],
                                      ),
                                      CustomPaint(
                                        size: Size(330.w, 351.h),
                                        painter: LineChartPainter(
                                          monthlyData: controller.monthlyAnalytics,
                                          emojiImages: controller.emojiImages,
                                        ),
                                      ),
                                    ],
                                  ),
                                  EmojiBarChart(percentages: controller.percentages,),
                        SizedBox(
                          height: 39.h,
                        ),
                                ],
                              );
                            } else {
                              return const CircularProgressIndicator();
                            }
                          },
                        ),
                       
                      ],
                    ),
                  ),
                );
              } else {
                return Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const EmojiCalendar(),
                        FutureBuilder(
                          future: controller.fetchAnnuallyAnalytics(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.done) {
                              return Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  Column(
                                    children: [
                                      for (int i = 0;
                                          i < controller.emojiPaths1.length;
                                          i++) ...[
                                        Image.asset(
                                          controller.emojiPaths1[i],
                                          width: 40.w,
                                        ),
                                        if (i < controller.emojiPaths1.length)
                                          SizedBox(
                                            height: 15.h,
                                          )
                                      ]
                                    ],
                                  ),
                                  CustomPaint(
                                    size: Size(330.w, 351.h),
                                    painter: LineChartPainter2(
                                      monthlyData: controller.annualAnalytics.toList(),
                                      emojiImages: controller.emojiImages,
                                    ),
                                  ),
                                ],
                              );
                            } else {
                              return const CircularProgressIndicator();
                            }
                          },
                        ),
                        SizedBox(
                          height: 30.h,
                        )
                      ],
                    ),
                  ),
                );
              }
            }),
          ),
        ],
      ),
    );
  }

  Future<List<ui.Image>> _loadEmojiImages() async {
    List<String> emojiPaths = [
      kDepressedEmoji,
      kSadEmoji,
      kOkayEmoji,
      kHappyEmoji,
      kGreatEmoji
    ];
    List<ui.Image> images = [];
    for (String path in emojiPaths) {
      final ByteData data = await rootBundle.load(path);
      final ui.Codec codec =
          await ui.instantiateImageCodec(data.buffer.asUint8List());
      final ui.FrameInfo frameInfo = await codec.getNextFrame();
      images.add(frameInfo.image);
    }
    return images;
  }
}

class LineChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> monthlyData;
  final List<ui.Image> emojiImages;

  LineChartPainter({
    required this.monthlyData,
    required this.emojiImages,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Background color
    final bgPaint = Paint()..color = kPrimaryColor;
    canvas.drawRect(Offset.zero & size, bgPaint);
    final pointPaint = Paint()..color = kSecondaryColor;
    // Axis Paints
    final axisPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 3.w;

    final linePaint = Paint()
      ..color = kBlackColor
      ..strokeWidth = 3.w
      ..style = PaintingStyle.stroke;

    // Padding and dimensions
    double padding = 20.0;
    double xAxisY = size.height - 50;
    double yAxisX = 30;

    canvas.drawLine(Offset(yAxisX, xAxisY),
        Offset(size.width - padding, xAxisY), axisPaint);
    canvas.drawLine(Offset(yAxisX, xAxisY), Offset(yAxisX, padding), axisPaint);

    if (emojiImages.isNotEmpty) {
      double emojiSpacing = (size.height - 100) / (emojiImages.length - 1);
      for (int i = 0; i < emojiImages.length; i++) {
        canvas.drawImageRect(
          emojiImages[i],
          Rect.fromLTWH(0, 0, emojiImages[i].width.toDouble(),
              emojiImages[i].height.toDouble()),
          Rect.fromLTWH(10, size.height - 80 - (i * emojiSpacing), 48.w, 46.h),
          Paint(),
        );
      }
    } else {
      debugPrint("No emoji images loaded.");
    }

    // Calculate spacing
    double xSpacing = (size.width - 50) / 31;
    double ySpacing = (size.height - 40) / 5;

    Path path = Path();

    // Draw line chart
    if (monthlyData.isNotEmpty) {
      for (int i = 0; i < monthlyData.length; i++) {
        int day = monthlyData[i]['day'];
        int dayStatus = monthlyData[i]['dayStatus'];

        double xPosition = yAxisX + (day * xSpacing);
        double yPosition = xAxisY - (dayStatus * ySpacing);

        canvas.drawCircle(Offset(xPosition, yPosition), 5.0, pointPaint);

        if (i == 0) {
          path.moveTo(xPosition, yPosition);
        } else {
          path.lineTo(xPosition, yPosition);
        }
      }

      canvas.drawPath(path, linePaint);
    } else {
      debugPrint("No monthly data available.");
    }

    // Draw X-axis labels
    final textPainter = TextPainter(
        textAlign: TextAlign.center, textDirection: TextDirection.ltr);

    for (int i = 1; i <= 31; i++) {
      if (i % 5 == 0 || i == 1) {
        textPainter.text = TextSpan(
          text: '$i',
          style: AppStyles.statsTitleTextStyle(),
        );
        textPainter.layout();
        textPainter.paint(
            canvas, Offset(yAxisX + (i * xSpacing) - 6, xAxisY + 10));
      }
      canvas.drawLine(
        Offset(yAxisX + (i * xSpacing), xAxisY),
        Offset(yAxisX + (i * xSpacing), xAxisY - 8),
        axisPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class LineChartPainter2 extends CustomPainter {
  final List<Map<String, dynamic>> monthlyData;
  final List<ui.Image> emojiImages;

  LineChartPainter2({
    required this.monthlyData,
    required this.emojiImages,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = kPrimaryColor;
    canvas.drawRect(Offset.zero & size, bgPaint);

    final axisPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 3.w;

    final linePaint = Paint()
      ..color = kBlackColor
      ..strokeWidth = 3.w
      ..style = PaintingStyle.stroke;

    double padding = 20.0;
    double xAxisY = size.height - 50;
    double yAxisX = 30.0;  // Ensure this is a double
    canvas.drawLine(Offset(yAxisX, xAxisY),
        Offset(size.width - padding, xAxisY), axisPaint);
    canvas.drawLine(Offset(yAxisX, xAxisY), Offset(yAxisX, padding), axisPaint);

    if (emojiImages.isNotEmpty) {
      double emojiSpacing = (size.height - 100) / (emojiImages.length - 1);
      for (int i = 0; i < emojiImages.length; i++) {
        canvas.drawImageRect(
          emojiImages[i],
          Rect.fromLTWH(0, 0, emojiImages[i].width.toDouble(),
              emojiImages[i].height.toDouble()),
          Rect.fromLTWH(10, size.height - 80 - (i * emojiSpacing), 48.w, 46.h),
          Paint(),
        );
      }
    } else {
      debugPrint("No emoji images loaded.");
    }

    double xSpacing = (size.width - 50) / 12.0;
    double ySpacing = (size.height - 40) / 5.0; 
    Path path = Path();

    if (monthlyData.isNotEmpty) {
      for (int i = 0; i < monthlyData.length; i++) {
        int month = monthlyData[i]['month'];
        double meanDayStatus = monthlyData[i]['meanDayStatus'].toDouble(); 

        double xPosition = yAxisX + (month * xSpacing);
        double yPosition = xAxisY - (meanDayStatus * ySpacing);

        canvas.drawCircle(Offset(xPosition, yPosition), 5.0, Paint()..color = kSecondaryColor);

        if (i == 0) {
          path.moveTo(xPosition, yPosition);
        } else {
          path.lineTo(xPosition, yPosition);
        }
      }

      canvas.drawPath(path, linePaint);
    } else {
      debugPrint("No monthly data available.");
    }

    final textPainter = TextPainter(
      textAlign: TextAlign.center, 
      textDirection: TextDirection.ltr
    );

    List<String> monthLabels = ['J', 'F', 'M', 'A', 'M', 'J',
                            'J', 'A', 'S', 'O', 'N', 'D'];

for (int i = 0; i < 12; i++) {
  textPainter.text = TextSpan(
    text: monthLabels[i],
    style: AppStyles.statsTitleTextStyle(),
  );
  textPainter.layout();
  textPainter.paint(
    canvas,
    Offset(yAxisX + ((i + 1) * xSpacing) - textPainter.width / 2, xAxisY + 10),
  );

  canvas.drawLine(
    Offset(yAxisX + ((i + 1) * xSpacing), xAxisY),
    Offset(yAxisX + ((i + 1) * xSpacing), xAxisY - 8),
    axisPaint,
  );

    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

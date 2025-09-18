import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:mental_h_app/utils/app_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDatePicker extends StatefulWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  const CustomDatePicker({super.key, 
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  _CustomDatePickerState createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  late DateTime displayDate;

  @override
  void initState() {
    super.initState();
    displayDate = widget.selectedDate;
  }

  void _navigateToPreviousMonth() {
    setState(() {
      displayDate = DateTime(displayDate.year, displayDate.month - 1, 1);
    });
  }

  void _navigateToNextMonth() {
    setState(() {
      displayDate = DateTime(displayDate.year, displayDate.month + 1, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final DateTime firstDayOfMonth =
        DateTime(displayDate.year, displayDate.month, 1);
    final DateTime lastDayOfMonth =
        DateTime(displayDate.year, displayDate.month + 1, 0);
    final int daysInMonth = lastDayOfMonth.day;
    final int firstWeekday = firstDayOfMonth.weekday;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
            child: Row(
              children: [
                Text(
                  DateFormat.yMMMM().format(displayDate),
                  style: AppStyles.normalTextStyle().copyWith(fontSize: 17.sp, color: kBlackColor),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: _navigateToPreviousMonth,
                  child: const Icon(Icons.keyboard_arrow_left, color: kSecondaryColor,),
                ),
                GestureDetector(
                  onTap: _navigateToNextMonth,
                  child: const Icon(Icons.keyboard_arrow_right, color: kSecondaryColor,),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:
                  ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"].map((day) {
                return Expanded(
                  child: Text(
                    day,
                    textAlign: TextAlign.center,
                    style: AppStyles.normalTextStyle().copyWith(fontSize: 13.sp, color: const Color(0xff3c3c434d).withOpacity(0.3)),
                  ),
                );
              }).toList(),
            ),
          ),
          Container(
            height: 300.h,  
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                childAspectRatio: 0.9,
              ),
              itemCount: daysInMonth + firstWeekday,
              itemBuilder: (context, index) {
                if (index < firstWeekday) {
                  return const SizedBox.shrink(); 
                }

                final day = index - firstWeekday + 1;
                final currentDate =
                    DateTime(displayDate.year, displayDate.month, day);

                bool isToday = currentDate == DateTime.now();
                bool isSelected = currentDate.day == widget.selectedDate.day &&
                    currentDate.month == widget.selectedDate.month &&
                    currentDate.year == widget.selectedDate.year;

                return GestureDetector(
                  onTap: () => widget.onDateSelected(currentDate),
                  child: Container(
                    alignment: Alignment.center,
                    
                    child: Text(
                      day.toString(),
                      style: AppStyles.normalTextStyle().copyWith(
                        color: isToday? kSecondaryColor: isSelected? kSecondaryColor: kBlackColor,
                        fontWeight: isSelected ? FontWeight.bold: FontWeight.normal),
                      ),
                  ),
                );
              },
            ),
          ),
          // const SizedBox(height: 16.h),
        ],
      ),
    );
  }
}

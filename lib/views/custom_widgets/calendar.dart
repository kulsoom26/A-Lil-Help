import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mental_h_app/services/day_services.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:mental_h_app/utils/app_images.dart';
import 'package:mental_h_app/utils/app_styles.dart';
import 'package:table_calendar/table_calendar.dart';

class EmojiCalendar extends StatefulWidget {
  const EmojiCalendar({super.key});

  @override
  _EmojiCalendarState createState() => _EmojiCalendarState();
}

class _EmojiCalendarState extends State<EmojiCalendar> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  final Map<String, String> _moodData = {};

  final List<String> emojiPaths = [
    kHappyEmoji,
    kOkayEmoji,
    kDepressedEmoji,
    kGreatEmoji,
    kSadEmoji,
  ];

//   @override
//   void initState() {
//     super.initState();
//     _fetchMonthlyData();
//   }
  @override
  void initState() {
    super.initState();
    _fetchMonthlyData(_focusedDay.year, _focusedDay.month);
  }

  // Future<void> _fetchMonthlyData() async {
  //   final service = DayService();
  //   final response = await service.getMonthlyAnalytics();

  //   if (response != null) {
  //     Map<String, dynamic> data = response;
  //     for (var record in data['days']) {
  //       DateTime dateTime = DateTime.parse(record['date']).toLocal();
  //       String formattedDate =
  //           "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}";
  //       _moodData[formattedDate] = record['mood'];
  //     }
  //     setState(() {});
  //   }
  // }
  Future<void> _fetchMonthlyData(int year, int month) async {
    final service = DayService();
    final response =
        await service.getMonthlyAnalytics(year: year, month: month);

    if (response != null) {
      _moodData.clear();
      Map<String, dynamic> data = response;
      for (var record in data['days']) {
        DateTime dateTime = DateTime.parse(record['date']).toLocal();
        String formattedDate =
            "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}";
        _moodData[formattedDate] = record['mood'];
      }
      setState(() {});
    }
  }

  String _getEmojiForDate(DateTime day) {
    DateTime normalizedDay = DateTime(day.year, day.month, day.day);

    String formattedDate =
        "${normalizedDay.year}-${normalizedDay.month.toString().padLeft(2, '0')}-${normalizedDay.day.toString().padLeft(2, '0')}";

    String mood = _moodData[formattedDate] ?? '';

    switch (mood) {
      case 'Great':
        return kGreatEmoji;
      case 'Good':
        return kHappyEmoji;
      case 'Meh':
        return kOkayEmoji;
      case 'Sad':
        return kSadEmoji;
      case 'Very Sad':
        return kDepressedEmoji;
      default:
        return '';
    }
  }

  String getMonthName(int month) {
    const monthNames = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return monthNames[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                // onTap: () {
                //   setState(() {
                //     if (_focusedDay.month == 1) {
                //       _focusedDay =
                //           DateTime(_focusedDay.year - 1, 12, _focusedDay.day);
                //     } else {
                //       _focusedDay = DateTime(_focusedDay.year,
                //           _focusedDay.month - 1, _focusedDay.day);
                //     }
                //   });
                // },
                onTap: () {
                  setState(() {
                    if (_focusedDay.month == 1) {
                      _focusedDay =
                          DateTime(_focusedDay.year - 1, 12, _focusedDay.day);
                    } else {
                      _focusedDay = DateTime(_focusedDay.year,
                          _focusedDay.month - 1, _focusedDay.day);
                    }
                  });
                  _fetchMonthlyData(_focusedDay.year, _focusedDay.month);
                },
                child: Container(
                  width: 25.w,
                  height: 25.h,
                  decoration: const BoxDecoration(
                    color: kSecondaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.chevron_left,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Text(
                "${getMonthName(_focusedDay.month)} ${_focusedDay.year}",
                style: AppStyles.calendarTitleTextStyle(),
              ),
              SizedBox(width: 16.w),
              InkWell(
                // onTap: () {
                //   setState(() {
                //     if (_focusedDay.month == 12) {
                //       _focusedDay =
                //           DateTime(_focusedDay.year + 1, 1, _focusedDay.day);
                //     } else {
                //       _focusedDay = DateTime(_focusedDay.year,
                //           _focusedDay.month + 1, _focusedDay.day);
                //     }
                //   });
                // },
                onTap: () {
                  setState(() {
                    if (_focusedDay.month == 12) {
                      _focusedDay =
                          DateTime(_focusedDay.year + 1, 1, _focusedDay.day);
                    } else {
                      _focusedDay = DateTime(_focusedDay.year,
                          _focusedDay.month + 1, _focusedDay.day);
                    }
                  });
                  _fetchMonthlyData(_focusedDay.year, _focusedDay.month);
                },
                child: Container(
                  width: 25.w,
                  height: 25.h,
                  decoration: const BoxDecoration(
                    color: kSecondaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.chevron_right,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Container(
            decoration: AppStyles.calendarShadowBoxDecoration(),
            padding: const EdgeInsets.all(5),
            child: TableCalendar(
              firstDay: DateTime.utc(2022, 1, 1),
              lastDay: DateTime.utc(2050, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              calendarFormat: _calendarFormat,
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
              onFormatChanged: (format) {
                if (_calendarFormat != format) {
                  setState(() {
                    _calendarFormat = format;
                  });
                }
              },
              // onPageChanged: (focusedDay) {
              //   _focusedDay = focusedDay;
              // },
              onPageChanged: (focusedDay) {
                _focusedDay = focusedDay;
                _fetchMonthlyData(
                    focusedDay.year, focusedDay.month);
              },
              headerVisible: false,
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: AppStyles.statsTitleTextStyle(),
                weekendStyle: AppStyles.statsTitleTextStyle(),
              ),
              calendarBuilders: CalendarBuilders(
                defaultBuilder: (context, day, focusedDay) {
                  String emojiPath = _getEmojiForDate(day);
                  bool isToday = isSameDay(day, DateTime.now());

                  if (emojiPath.isNotEmpty) {
                    return Container(
                      alignment: Alignment.center,
                      decoration: isToday
                          ? BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.blue.withOpacity(0.3),
                            )
                          : null,
                      child: Image.asset(emojiPath, width: 30, height: 30),
                    );
                  } else {
                    return Container(
                      alignment: Alignment.center,
                      decoration: isToday
                          ? BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.blue.withOpacity(0.3),
                            )
                          : null,
                      child: Text(
                        '${day.day}',
                        style: AppStyles.blackTextStyle(),
                      ),
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

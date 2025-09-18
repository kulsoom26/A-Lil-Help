import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppStyles {
  static TextStyle appBarDateTextStyle() => TextStyle(
      fontSize: 32.sp,
      fontWeight: FontWeight.w700,
      color: kHeadingTextColor,
      fontFamily: 'caveat regular');
  static TextStyle appbarTextStyle() => TextStyle(
      fontSize: 40.sp,
      fontWeight: FontWeight.w700,
      color: kBlackColor,
      fontFamily: 'caveat regular');
  static TextStyle quoteHeadingTextStyle() => GoogleFonts.epilogue(
      fontSize: 22.sp, fontWeight: FontWeight.w800, color: kHeadingTextColor);
  static TextStyle quoteTextStyle() => GoogleFonts.roboto(
      fontSize: 17.sp, fontWeight: FontWeight.w600, color: kDarkGreyQuoteColor);
  static TextStyle titleTextStyle() => GoogleFonts.epilogue(
      fontSize: 22.sp, fontWeight: FontWeight.w800, color: kDarkGreyColor);
  static TextStyle normalTextStyle() => GoogleFonts.inter(
      fontSize: 16.sp, fontWeight: FontWeight.w600, color: kHeadingTextColor);
  static TextStyle lightPurpleTextStyle() => GoogleFonts.epilogue(
      fontSize: 16.sp,
      fontWeight: FontWeight.w700,
      color: kSecondaryAccentColor);
  static TextStyle blackTextStyle() => GoogleFonts.inter(
      fontSize: 16.sp, fontWeight: FontWeight.w700, color: kBlackColor);
  static TextStyle buttonTextStyle() => GoogleFonts.epilogue(
      fontSize: 22.sp, fontWeight: FontWeight.w600, color: kBlackColor);
  static TextStyle captionTextStyle() => GoogleFonts.epilogue(
      fontSize: 12.sp, fontWeight: FontWeight.w800, color: kBlackColor);
  static TextStyle hintTextStyle() => GoogleFonts.epilogue(
      fontSize: 13.sp, fontWeight: FontWeight.w500, color: kBlackColor);
  static TextStyle drawerTextStyle() => GoogleFonts.epilogue(
      fontSize: 22.sp, fontWeight: FontWeight.w800, color: kBlackColor);
  static TextStyle tabBarActiveTextStyle() => GoogleFonts.epilogue(
      fontSize: 14.sp, fontWeight: FontWeight.w700, color: kWhiteColor);
  static TextStyle tabBarInactiveTextStyle() => GoogleFonts.epilogue(
      fontSize: 14.sp, fontWeight: FontWeight.w700, color: kLightGreyColor);
  static TextStyle statsTitleTextStyle() => GoogleFonts.epilogue(
      fontSize: 14.sp, fontWeight: FontWeight.w700, color: kBlackColor);
  static TextStyle calendarTitleTextStyle() => GoogleFonts.epilogue(
      fontSize: 18.sp, fontWeight: FontWeight.w700, color: kDarkGreyColor);
  static TextStyle settingsTextStyle() => GoogleFonts.inter(
      fontSize: 17.sp, fontWeight: FontWeight.w600, color: kBlackColor);
  static TextStyle reviewModalTitleTextStyle() => GoogleFonts.epilogue(
      fontSize: 20.sp, fontWeight: FontWeight.w700, color: kHeadingTextColor);
  static TextStyle reviewModalLabelTextStyle() => GoogleFonts.urbanist(
      fontSize: 14.sp, fontWeight: FontWeight.w600, color: kHeadingTextColor);
  static TextStyle reviewModalInputTextStyle() => GoogleFonts.urbanist(
      fontSize: 14.sp,
      fontWeight: FontWeight.w600,
      color: kHeadingTextColor,
      letterSpacing: 0.5);
  static TextStyle reviewModalButtonTextStyle() => GoogleFonts.roboto(
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
      color: kHeadingTextColor,
      letterSpacing: 0.5);
  static TextStyle characterNameTextStyle() => TextStyle(
      fontSize: 13.sp,
      fontWeight: FontWeight.w700,
      color: kBlackColor,
      fontFamily: 'caveat regular');
  static TextStyle textfieldsErrorTextStyle() =>
      GoogleFonts.inter(color: kRedColor, fontSize: 12.sp);

  static BoxDecoration goalsCheckboxBoxDecoration() => BoxDecoration(
        color: kPrimaryAccentColor,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: kBlackColor.withOpacity(0.25), width: 1),
      );

  static BoxDecoration goalsShadowBoxDecoration() => BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: kBlackColor.withOpacity(0.25), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            offset: const Offset(0, 4),
            blurRadius: 4,
            spreadRadius: 0,
          ),
        ],
      );

  static BoxDecoration goalsBoxDecoration() => BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: kBlackColor.withOpacity(0.25), width: 1),
      );

  static BoxDecoration emotionsBoxDecoration() => BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: kBlackColor, width: 2),
      );

  static BoxDecoration diaryGoalsBoxDecoration() => BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: kBlackColor.withOpacity(0.15), width: 1),
      );

  static BoxDecoration checkboxBoxDecorations() => BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(color: kBlackColor, width: 2),
      );

  static BoxDecoration notesTextfieldBoxDecoration() => BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: kBlackColor, width: 2),
      );

  static BoxDecoration buttonBoxDecoration() => BoxDecoration(
        color: kSecondaryColor,
        borderRadius: BorderRadius.circular(67.r),
      );

  static BoxDecoration chartBoxDecoration() => BoxDecoration(
        color: kPrimaryAccentColor,
        borderRadius: BorderRadius.circular(31.r),
      );

  static BoxDecoration calendarShadowBoxDecoration() => BoxDecoration(
        color: kPrimaryColor,
        borderRadius: BorderRadius.circular(30.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            offset: const Offset(0, 4),
            blurRadius: 4,
            spreadRadius: 0,
          ),
        ],
      );
}

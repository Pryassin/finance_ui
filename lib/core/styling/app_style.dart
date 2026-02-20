import 'package:finance_ui/core/styling/app_colors.dart';
import 'package:finance_ui/core/styling/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppStyle {
  static TextStyle primaryHeadLineStyle = TextStyle(
    fontFamily: AppFont.mainFontName,
    fontSize: 30.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryColor,
  );
  static TextStyle subtitleStyle = TextStyle(
    fontFamily: AppFont.mainFontName,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.secondaryColor,
  );
   static TextStyle black16w500Style = TextStyle(
    fontFamily: AppFont.mainFontName,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.blackColor,
  );
   static TextStyle grey12MediumStyle = TextStyle(
    fontFamily: AppFont.mainFontName,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.greyColor,
  );
     static TextStyle defaultBlack15BoldStyle = TextStyle(
    fontFamily: AppFont.mainFontName,
    fontSize: 15.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.blackColor,
  );
}

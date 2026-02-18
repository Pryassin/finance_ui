import 'package:finance_ui/core/styling/app_colors.dart';
import 'package:finance_ui/core/styling/app_fonts.dart';
import 'package:finance_ui/core/styling/app_style.dart';
import 'package:flutter/material.dart';

class AppThemes{
  static final lightTheme =ThemeData(
    primaryColor: AppColors.primaryColor,
   scaffoldBackgroundColor: AppColors.whiteColor,
   fontFamily: AppFont.mainFontName,
    textTheme: TextTheme(
      titleLarge: AppStyle.primaryHeadLineStyle,
      titleMedium: AppStyle.subtitleStyle
    ),
    buttonTheme: ButtonThemeData(
     buttonColor:  AppColors.primaryColor,
     disabledColor: AppColors.secondaryColor,
    )
  );
}
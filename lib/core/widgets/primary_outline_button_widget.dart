import 'package:finance_ui/core/styling/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class primary_outline_button_widget extends StatelessWidget {
  final String? buttonText;
  final Color? buttonColor;
  final Color? borderColor;
  final double? width;
  final double? heigh;
  final double? fontSize;
  final double? borderRadius;
  final Color? textColor;
  final VoidCallback? onPressed;
   primary_outline_button_widget({
    super.key,
    this.buttonText,
    this.buttonColor,
    this.borderColor,
    this.width,
    this.heigh,
    this.fontSize,
    this.borderRadius,
    this.textColor,
    this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: borderColor ?? AppColors.primaryColor,
          width: 1,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
        ),
        fixedSize: Size(width ?? 331.w, heigh ?? 56.h),
      ),
      onPressed: onPressed,
      child: Text(
        buttonText ?? "",
        style: TextStyle(
          color: textColor ?? AppColors.primaryColor,
          fontSize: fontSize ?? 16.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

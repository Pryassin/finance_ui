import 'package:finance_ui/core/styling/app_assets.dart';
import 'package:finance_ui/core/styling/app_colors.dart';
import 'package:finance_ui/core/styling/app_style.dart';
import 'package:finance_ui/core/widgets/custom_text_field.dart';
import 'package:finance_ui/core/widgets/height_widget.dart';
import 'package:finance_ui/core/widgets/primary_button_widget.dart';
import 'package:finance_ui/core/widgets/widh_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              const HeightSpace(height: 12),
              Align(
                alignment: .centerLeft,
                child: Container(
                  width: 41.w,
                  height: 41.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: Color(0xffE8ECF4), width: 1),
                  ),
                  child: Center(
                    child: InkWell(
                      child: Icon(
                        Icons.arrow_back,
                        color: AppColors.primaryColor,
                      ),
                      onTap: () {
                        GoRouter.of(context).pop();
                      },
                    ),
                  ),
                ),
              ),
              const HeightSpace(height: 28),
              SizedBox(
                width: 280.w,
                child: Text(
                  "Welcome back! Again!",
                  style: AppStyle.primaryHeadLineStyle,
                ),
              ),
              const HeightSpace(height: 32),
              CustomTextField(hintText: "Enter Your Email"),
              const HeightSpace(height: 15),
              CustomTextField(
                hintText: "Enter Your Passsword",
                suffixIcon: Icon(
                  Icons.remove_red_eye,
                  color: Colors.grey,
                  size: 20.sp,
                ),
              ),
              HeightSpace(height: 15),
              Align(
                alignment: .centerRight,
                child: Text(
                  "Forget Password?",
                  style: AppStyle.defaultBlack15BoldStyle.copyWith(
                    color: Color(0xff6A707C),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const HeightSpace(height: 10),

              PrimaryButtonWidget(buttonText: "Login", onPressed: () {}),
              HeightSpace(height: 25),
              Row(
                children: [
                  SizedBox(
                    width: 100.w,
                    child: const Divider(color: Color(0xffE8ECF4)),
                  ),
                  WidhSpace(width: 12),
                  Text(
                    "Or Login with",
                    style: AppStyle.black16w500Style.copyWith(
                      color: Color(0xff6A707C),
                    ),
                  ),
                  WidhSpace(width: 12),
                  SizedBox(
                    width: 100.w,
                    child: const Divider(color: Color(0xffE8ECF4)),
                  ),
                ],
              ),
              HeightSpace(height: 20),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  InkWell(
                    onTap: () {},
                    child: Container(
                      width: 105.w,
                      height: 56.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: Color(0xffE8ECF4), width: 1),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppAssets.facebookSVGicone,
                          width: 12,
                          height: 24,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      width: 105.w,
                      height: 56.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: Color(0xffE8ECF4), width: 1),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppAssets.googleSVGicone,
                          width: 12,
                          height: 24,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      width: 105.w,
                      height: 56.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: Color(0xffE8ECF4), width: 1),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppAssets.appleSVGicone,
                          width: 12,
                          height: 24,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Center(
                child: RichText(
                  text: TextSpan(
                    text: "Don't have an account? ",
                    style: AppStyle.black16w500Style.copyWith(
                      color: const Color(0xff6A707C),
                    ),
                    children: [
                      TextSpan(
                        text: "Register Now",
                        style: AppStyle.black16w500Style.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const HeightSpace(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

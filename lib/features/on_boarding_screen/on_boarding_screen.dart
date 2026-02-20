import 'package:finance_ui/core/routing/app_route.dart';
import 'package:finance_ui/core/styling/app_assets.dart';
import 'package:finance_ui/core/styling/app_style.dart';
import 'package:finance_ui/core/widgets/height_widget.dart';
import 'package:finance_ui/core/widgets/primary_button_widget.dart';
import 'package:finance_ui/core/widgets/primary_outline_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Image.asset(
              AppAssets.onBoard,
              width: double.infinity,
              fit: BoxFit.fitWidth,
            ),
          ),
          HeightSpace(height: 21),
          PrimaryButtonWidget(buttonText: "Login",width: 331.w,heigh: 56.h,onPressed: () {
            GoRouter.of(context).pushNamed(AppRoute.logingScreen);
          },),
          HeightSpace(height: 15),
          primary_outline_button_widget(buttonText:"Registor",width: 331.w,heigh: 56.h,),
          HeightSpace(height: 46),
          Text("Continue as a guess",style: AppStyle.defaultBlack15BoldStyle.copyWith(
            color: const Color(0xff202955),
            decoration: TextDecoration.underline,)
          ),
        ],
      ),
    );
  }

}
import 'package:finance_ui/core/styling/theme_data.dart';
import 'package:finance_ui/core/widgets/primary_button_widget.dart';
import 'package:finance_ui/core/widgets/primary_outline_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 690),
      builder: (context,child)
      {
        return MaterialApp(
        title: 'Flutter Demo',
        theme:AppThemes.lightTheme,
        home: child,
        );
      },
      child: const MyHomePage(title: 'Flutter Demo Home Page'),
      );
    
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
      
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            PrimaryButtonWidget(buttonText: "Login",fontSize: 15.sp,width: 330.w,heigh: 56.h),
            const SizedBox(height: 20,),
            primary_outline_button_widget(buttonText: "login",fontSize: 15.sp,width: 330.w,heigh: 56.h)
          ],
        ),
      ),
    );
  }
}

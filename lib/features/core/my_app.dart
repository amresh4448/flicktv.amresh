import 'package:amresh_kumar/features/core/utils/app_text_style.dart';
import 'package:amresh_kumar/features/splash_screen.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Amresh Kumar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF6C700),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: AppTextStyle.fontFamily,
      ),
      home: const SplashScreen(),
    );
  }
}

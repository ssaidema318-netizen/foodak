import 'package:flutter/material.dart';
import 'package:food_delivery/core/theme/app_theme.dart';
import 'package:food_delivery/widgets/bottom_navbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme:AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      title: "Foodak-food delivery",
      home: BottomNavbarPage(),
    );
  }
}

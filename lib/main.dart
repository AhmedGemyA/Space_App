import 'package:flutter/material.dart';
import 'package:space/core/planetList.dart';
import 'package:space/core/theme/themeManager.dart';
import 'package:space/explorarPageView/explorarPageView.dart';
import 'package:space/planetDitalesView/planetDitalesView.dart';
import 'package:space/splash/splashView.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "SpaceApp",
      theme: ThemeManager.theme,
      debugShowCheckedModeBanner: false,
      initialRoute: Splashview.routName,
      routes: {
        Splashview.routName:(context)=>Splashview(),
        Explorarpageview.routeName:(context)=>Explorarpageview(),
      },
    );
  }
}

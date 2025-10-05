import 'package:flutter/material.dart';
import 'package:fh_1/route/route.dart';
import 'package:fh_1/views/splash_page/splash_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Comerce',
      initialRoute: SplashPage.routeName,
      routes: route, // your full routes map imported from route.dart
      debugShowCheckedModeBanner: false, // optional: hides debug banner
    );
  }
}

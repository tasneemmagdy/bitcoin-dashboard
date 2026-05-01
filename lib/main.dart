// main.dart
import 'package:flutter/material.dart';
import 'package:time_series_dashboard/home_screen.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'features/forecast/forecast_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bitcoin Dashboard',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}


import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Exam',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF4e5ae8),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
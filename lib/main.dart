import 'package:flutter/material.dart';
import 'package:flutter_ui/features/purchase_breakup/screens/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Purchase Breakup',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF606AB8)),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

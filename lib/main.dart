import 'package:flutter/material.dart';
import 'screens/home/home_screen.dart';

void main() {
  runApp(CeresApp());
}
class CeresApp extends StatelessWidget {
  const CeresApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ceres',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomeScreen(),
    );
  }
}
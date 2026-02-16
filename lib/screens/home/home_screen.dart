import 'package:flutter/material.dart';
import '../livestock/livestock_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ceres Dashboard'),
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('View Livestock'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => LivestockListScreen()),
            );
          },
        ),
      ),
    );
  }
}

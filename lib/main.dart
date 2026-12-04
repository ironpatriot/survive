import 'package:flutter/material.dart';
import 'package:survive/screens/skill_list_screen.dart';

void main() {
  runApp(const SurviveApp());
}

class SurviveApp extends StatelessWidget {
  const SurviveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Survive',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const SkillListScreen(),
    );
  }
}

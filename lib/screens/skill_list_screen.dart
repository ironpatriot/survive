import 'package:flutter/material.dart';
import 'package:survive/data/sample_skills.dart';
import 'package:survive/models/skill.dart';
import 'package:survive/screens/skill_detail_screen.dart';

class SkillListScreen extends StatelessWidget {
  const SkillListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Survive'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: sampleSkills.length,
        itemBuilder: (context, index) {
          final skill = sampleSkills[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(skill.thumbnailUrl),
              ),
              title: Text(skill.title),
              subtitle: Text(skill.description),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SkillDetailScreen(skill: skill),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

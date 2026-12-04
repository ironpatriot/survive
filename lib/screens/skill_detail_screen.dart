import 'package:flutter/material.dart';
import 'package:survive/models/skill.dart';

class SkillDetailScreen extends StatelessWidget {
  final SurvivalSkill skill;

  const SkillDetailScreen({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(skill.title)),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: skill.steps.length,
        itemBuilder: (context, index) {
          final step = skill.steps[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Step ${index + 1}: ${step.title}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Image.network(
                    step.imageUrl,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 8),
                  Text(step.description),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

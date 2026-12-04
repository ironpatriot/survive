import 'package:flutter/material.dart';
import 'package:survive/models/skill.dart';

class SkillDetailScreen extends StatelessWidget {
  final SurvivalSkill skill;

  const SkillDetailScreen({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(skill.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(skill.longDescription, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 24),
            Text('Materials Needed', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            ...skill.materials.map((m) => ListTile(
                  leading: const Icon(Icons.inventory_2_outlined),
                  title: Text(m.name),
                  subtitle: Text(m.description),
                )),
            const SizedBox(height: 24),
            Text('Steps', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            ...skill.steps.map((step) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Step ${step.order}: ${step.title}', style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 8),
                        if (step.imageUrl != null)
                          Image.network(step.imageUrl!, height: 180, width: double.infinity, fit: BoxFit.cover),
                        const SizedBox(height: 8),
                        Text(step.description),
                        if (step.tip != null) ...[
                          const SizedBox(height: 8),
                          Text('Tip: ${step.tip}', style: TextStyle(fontStyle: FontStyle.italic, color: Colors.green[700])),
                        ],
                        if (step.warnings.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          ...step.warnings.map((w) => Text('Warning: $w', style: const TextStyle(color: Colors.red))),
                        ],
                      ],
                    ),
                  ),
                )),
            if (skill.safetyNotes.isNotEmpty) ...[
              const SizedBox(height: 24),
              Text('Safety Notes', style: Theme.of(context).textTheme.headlineSmall),
              ...skill.safetyNotes.map((n) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text('• $n'),
                  )),
            ],
          ],
        ),
      ),
    );
  }
}

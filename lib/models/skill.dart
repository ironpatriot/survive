class SkillStep {
  final String title;
  final String description;
  final String imageUrl;

  SkillStep({
    required this.title,
    required this.description,
    required this.imageUrl,
  });
}

class SurvivalSkill {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final List<SkillStep> steps;

  SurvivalSkill({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.steps,
  });
}

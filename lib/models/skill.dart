class Material {
  final String name;
  final String description;
  final String? imageUrl;

  Material({
    required this.name,
    required this.description,
    this.imageUrl,
  });
}

class SkillStep {
  final int order;
  final String title;
  final String description;
  final String? imageUrl;
  final String? tip;
  final List<String> warnings;

  SkillStep({
    required this.order,
    required this.title,
    required this.description,
    this.imageUrl,
    this.tip,
    this.warnings = const [],
  });
}

class SurvivalSkill {
  final String id;
  final String title;
  final String shortDescription;
  final String longDescription;
  final String thumbnailUrl;
  final List<Material> materials;
  final List<SkillStep> steps;
  final List<String> safetyNotes;
  final List<String> tips;

  SurvivalSkill({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.longDescription,
    required this.thumbnailUrl,
    required this.materials,
    required this.steps,
    this.safetyNotes = const [],
    this.tips = const [],
  });
}

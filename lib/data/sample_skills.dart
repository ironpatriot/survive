import 'package:survive/models/skill.dart';

final List<SurvivalSkill> sampleSkills = [
  SurvivalSkill(
    id: 'shelter',
    title: 'Build a Shelter',
    description: 'Learn how to construct a basic emergency shelter.',
    thumbnailUrl: 'https://picsum.photos/seed/shelter/200',
    steps: [
      SkillStep(
        title: 'Choose location',
        description: 'Find a flat, dry spot protected from wind and water.',
        imageUrl: 'https://picsum.photos/seed/shelter1/600/400',
      ),
      SkillStep(
        title: 'Gather materials',
        description: 'Collect branches, leaves, or a tarp for the structure.',
        imageUrl: 'https://picsum.photos/seed/shelter2/600/400',
      ),
    ],
  ),
  SurvivalSkill(
    id: 'fire',
    title: 'Start a Fire',
    description: 'Master the basics of building and maintaining a fire.',
    thumbnailUrl: 'https://picsum.photos/seed/fire/200',
    steps: [
      SkillStep(
        title: 'Prepare tinder',
        description: 'Gather dry grass, bark, or paper as tinder.',
        imageUrl: 'https://picsum.photos/seed/fire1/600/400',
      ),
    ],
  ),
];

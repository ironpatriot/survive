import 'package:survive/models/skill.dart';

final List<SurvivalSkill> sampleSkills = [
  SurvivalSkill(
    id: 'fire',
    title: 'Start a Fire',
    shortDescription: 'Build and light a reliable campfire with basic materials.',
    longDescription: 'Learn how to prepare a fire lay, gather the right materials, and light a fire safely in outdoor conditions.',
    thumbnailUrl: 'https://picsum.photos/seed/fire/400/300',
    materials: [
      Material(name: 'Tinder', description: 'Dry, fluffy material that catches a spark easily (dry grass, birch bark, cotton, char cloth).'),
      Material(name: 'Kindling', description: 'Small sticks (pencil to finger thickness) that burn easily once lit by tinder.'),
      Material(name: 'Fuel wood', description: 'Larger sticks and logs that sustain the fire.'),
      Material(name: 'Ignition source', description: 'Matches, lighter, ferro rod, or flint and steel.'),
    ],
    steps: [
      SkillStep(
        order: 1,
        title: 'Choose a safe location',
        description: 'Pick a clear, level spot away from overhanging branches, dry grass, and roots. Scrape a circle down to bare earth or use a fire pit.',
        imageUrl: 'https://picsum.photos/seed/firestep1/800/600',
        tip: 'Always have water or dirt nearby to extinguish the fire.',
        warnings: ['Never leave a fire unattended.'],
      ),
      SkillStep(
        order: 2,
        title: 'Gather and prepare materials',
        description: 'Collect tinder, kindling, and fuel wood. Sort them by size. Keep tinder dry.',
        imageUrl: 'https://picsum.photos/seed/firestep2/800/600',
      ),
      SkillStep(
        order: 3,
        title: 'Build the fire lay',
        description: 'Place a small pile of tinder in the center. Lean kindling over it in a teepee or lean-to structure so air can flow. Leave an opening to light the tinder.',
        imageUrl: 'https://picsum.photos/seed/firestep3/800/600',
        tip: 'A teepee shape works well for beginners.',
      ),
      SkillStep(
        order: 4,
        title: 'Light the fire',
        description: 'Ignite the tinder from the opening. Blow gently if needed to encourage the flame to catch the kindling. Add larger fuel once the kindling is burning well.',
        imageUrl: 'https://picsum.photos/seed/firestep4/800/600',
        warnings: ['Keep hair and clothing away from the flame.'],
      ),
      SkillStep(
        order: 5,
        title: 'Maintain and extinguish',
        description: 'Add fuel as needed. When finished, spread the coals, pour water, and stir until cold. Check with the back of your hand.',
        imageUrl: 'https://picsum.photos/seed/firestep5/800/600',
        tip: 'A fire is fully out only when you can hold your hand near the ashes without heat.',
      ),
    ],
    safetyNotes: [
      'Check local fire regulations and burn bans before starting a fire.',
      'Keep a clear path of escape and water nearby.',
      'Never build a fire under low branches or in windy conditions.',
    ],
    tips: [
      'Practice at home with safe materials before relying on it in the field.',
      'Carry multiple ignition sources.',
    ],
  ),
];

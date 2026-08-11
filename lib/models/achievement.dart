class Achievement {
  final String id;
  final String name;
  final String description;
  final String icon;
  final int xpReward;
  final String category;
  final String requirementType;
  final int requirementValue;

  Achievement({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.xpReward,
    required this.category,
    required this.requirementType,
    required this.requirementValue,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'icon': icon,
      'xpReward': xpReward,
      'category': category,
      'requirementType': requirementType,
      'requirementValue': requirementValue,
    };
  }

  factory Achievement.fromMap(Map<String, dynamic> map) {
    return Achievement(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      icon: map['icon'] ?? '',
      xpReward: map['xpReward'] ?? 0,
      category: map['category'] ?? '',
      requirementType: map['requirementType'] ?? '',
      requirementValue: map['requirementValue'] ?? 0,
    );
  }

  static List<Achievement> allAchievements = [
    Achievement(
      id: 'first_workout',
      name: 'First Steps',
      description: 'Complete your first workout',
      icon: '🎯',
      xpReward: 100,
      category: 'milestone',
      requirementType: 'total_workouts',
      requirementValue: 1,
    ),
    Achievement(
      id: 'workouts_10',
      name: 'Getting Serious',
      description: 'Complete 10 workouts',
      icon: '💪',
      xpReward: 200,
      category: 'milestone',
      requirementType: 'total_workouts',
      requirementValue: 10,
    ),
    Achievement(
      id: 'workouts_50',
      name: 'Iron Will',
      description: 'Complete 50 workouts',
      icon: '🔥',
      xpReward: 500,
      category: 'milestone',
      requirementType: 'total_workouts',
      requirementValue: 50,
    ),
    Achievement(
      id: 'workouts_100',
      name: 'Centurion',
      description: 'Complete 100 workouts',
      icon: '🏆',
      xpReward: 1000,
      category: 'milestone',
      requirementType: 'total_workouts',
      requirementValue: 100,
    ),
    Achievement(
      id: 'sets_500',
      name: 'Set Crusher',
      description: 'Complete 500 sets',
      icon: '⚡',
      xpReward: 300,
      category: 'volume',
      requirementType: 'total_sets',
      requirementValue: 500,
    ),
    Achievement(
      id: 'sets_1000',
      name: 'Set Master',
      description: 'Complete 1000 sets',
      icon: '🌟',
      xpReward: 500,
      category: 'volume',
      requirementType: 'total_sets',
      requirementValue: 1000,
    ),
    Achievement(
      id: 'streak_7',
      name: 'Week Warrior',
      description: '7-day workout streak',
      icon: '🔥',
      xpReward: 250,
      category: 'streak',
      requirementType: 'streak',
      requirementValue: 7,
    ),
    Achievement(
      id: 'streak_30',
      name: 'Monthly Machine',
      description: '30-day workout streak',
      icon: '💎',
      xpReward: 750,
      category: 'streak',
      requirementType: 'streak',
      requirementValue: 30,
    ),
    Achievement(
      id: 'streak_100',
      name: 'Unstoppable',
      description: '100-day workout streak',
      icon: '👑',
      xpReward: 2000,
      category: 'streak',
      requirementType: 'streak',
      requirementValue: 100,
    ),
    Achievement(
      id: 'early_bird',
      name: 'Early Bird',
      description: 'Complete a workout before 6 AM',
      icon: '🌅',
      xpReward: 100,
      category: 'special',
      requirementType: 'early_workout',
      requirementValue: 6,
    ),
  ];
}

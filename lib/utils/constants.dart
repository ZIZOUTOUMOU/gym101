class AppConstants {
  static const String appName = 'Gym101';
  static const String appVersion = '1.0.0';

  static const List<Map<String, dynamic>> fitnessGoals = [
    {'id': 'build_muscle', 'label': 'Build Muscle', 'icon': '💪'},
    {'id': 'lose_fat', 'label': 'Lose Fat', 'icon': '🔥'},
    {'id': 'strength', 'label': 'Strength', 'icon': '🏋️'},
    {'id': 'endurance', 'label': 'Endurance', 'icon': '🏃'},
  ];

  static const List<Map<String, dynamic>> experienceLevels = [
    {'id': 'beginner', 'label': 'Beginner', 'description': 'New to working out'},
    {'id': 'intermediate', 'label': 'Intermediate', 'description': '6-24 months experience'},
    {'id': 'advanced', 'label': 'Advanced', 'description': '2+ years experience'},
  ];

  static const Map<int, int> levelThresholds = {
    1: 0,
    2: 250,
    3: 600,
    4: 1000,
    5: 1500,
    6: 2100,
    7: 2800,
    8: 3600,
    9: 4500,
    10: 5500,
    11: 6600,
    12: 7800,
    13: 9100,
    14: 10500,
    15: 12000,
    16: 13600,
    17: 15300,
    18: 17100,
    19: 19000,
    20: 21000,
  };

  static const Map<String, int> xpRewards = {
    'workout_completed': 100,
    'new_pr': 50,
    'streak_bonus': 25,
    'planned_workout': 40,
    'new_muscle': 20,
    'weekly_challenge': 150,
    'daily_challenge': 50,
  };
}

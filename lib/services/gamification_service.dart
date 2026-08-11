import 'package:gym101/models/achievement.dart';
import 'package:gym101/utils/constants.dart';

class GamificationService {
  int calculateWorkoutXP({
    required bool completedPlanned,
    required bool newPR,
    required int streak,
    required bool newMuscle,
  }) {
    int xp = AppConstants.xpRewards['workout_completed']!;
    if (completedPlanned) xp += AppConstants.xpRewards['planned_workout']!;
    if (newPR) xp += AppConstants.xpRewards['new_pr']!;
    if (streak > 0) xp += AppConstants.xpRewards['streak_bonus']!;
    if (newMuscle) xp += AppConstants.xpRewards['new_muscle']!;
    return xp;
  }

  int calculateLevel(int xp) {
    int level = 1;
    for (final entry in AppConstants.levelThresholds.entries) {
      if (xp >= entry.value) {
        level = entry.key;
      }
    }
    return level;
  }

  int xpForNextLevel(int currentLevel) {
    final nextLevel = currentLevel + 1;
    return AppConstants.levelThresholds[nextLevel] ?? 999999;
  }

  int xpProgress(int xp, int currentLevel) {
    final currentThreshold =
        AppConstants.levelThresholds[currentLevel] ?? 0;
    return xp - currentThreshold;
  }

  List<Achievement> checkAchievements({
    required int totalWorkouts,
    required int totalSets,
    required int streak,
    required DateTime? lastWorkoutTime,
  }) {
    final List<Achievement> unlocked = [];

    for (final achievement in Achievement.allAchievements) {
      switch (achievement.requirementType) {
        case 'total_workouts':
          if (totalWorkouts >= achievement.requirementValue) {
            unlocked.add(achievement);
          }
          break;
        case 'total_sets':
          if (totalSets >= achievement.requirementValue) {
            unlocked.add(achievement);
          }
          break;
        case 'streak':
          if (streak >= achievement.requirementValue) {
            unlocked.add(achievement);
          }
          break;
        case 'early_workout':
          if (lastWorkoutTime != null && lastWorkoutTime.hour < 6) {
            unlocked.add(achievement);
          }
          break;
      }
    }
    return unlocked;
  }

  int calculateStreak(DateTime? lastWorkoutAt, int currentStreak) {
    if (lastWorkoutAt == null) return 1;
    final now = DateTime.now();
    final lastDate = DateTime(
        lastWorkoutAt.year, lastWorkoutAt.month, lastWorkoutAt.day);
    final today = DateTime(now.year, now.month, now.day);
    final difference = today.difference(lastDate).inDays;

    if (difference == 0) return currentStreak;
    if (difference == 1) return currentStreak + 1;
    return 1;
  }
}

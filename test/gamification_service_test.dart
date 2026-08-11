import 'package:flutter_test/flutter_test.dart';
import 'package:gym101/services/gamification_service.dart';
import 'package:gym101/utils/constants.dart';

void main() {
  final service = GamificationService();

  group('calculateLevel', () {
    test('starts at level 1 with no XP', () {
      expect(service.calculateLevel(0), 1);
    });

    test('stays at level 1 just below the level 2 threshold', () {
      expect(service.calculateLevel(249), 1);
    });

    test('advances exactly on the threshold', () {
      expect(service.calculateLevel(250), 2);
      expect(service.calculateLevel(600), 3);
      expect(service.calculateLevel(1000), 4);
    });

    test('holds the lower level between thresholds', () {
      expect(service.calculateLevel(599), 2);
    });

    // The implementation iterates levelThresholds and keeps the last entry it
    // matches, which is only correct if the map yields keys in ascending order.
    // Dart preserves insertion order for map literals, so this passes today -
    // it will break loudly if the constant is ever reordered.
    test('reaches the level cap and does not exceed it', () {
      expect(service.calculateLevel(21000), 20);
      expect(service.calculateLevel(999999), 20);
    });

    test('treats negative XP as level 1', () {
      expect(service.calculateLevel(-50), 1);
    });
  });

  group('xpForNextLevel', () {
    test('returns the next threshold', () {
      expect(service.xpForNextLevel(1), AppConstants.levelThresholds[2]);
      expect(service.xpForNextLevel(19), AppConstants.levelThresholds[20]);
    });

    test('returns the sentinel past the level cap', () {
      expect(service.xpForNextLevel(20), 999999);
    });
  });

  group('xpProgress', () {
    test('is zero at the start of a level', () {
      expect(service.xpProgress(250, 2), 0);
    });

    test('measures XP earned into the current level', () {
      expect(service.xpProgress(300, 2), 50);
    });
  });

  group('calculateWorkoutXP', () {
    int xp({
      bool planned = false,
      bool pr = false,
      int streak = 0,
      bool muscle = false,
    }) =>
        service.calculateWorkoutXP(
          completedPlanned: planned,
          newPR: pr,
          streak: streak,
          newMuscle: muscle,
        );

    test('awards the base reward with no bonuses', () {
      expect(xp(), AppConstants.xpRewards['workout_completed']);
    });

    test('adds each bonus independently', () {
      final base = AppConstants.xpRewards['workout_completed']!;
      expect(xp(planned: true) - base, AppConstants.xpRewards['planned_workout']);
      expect(xp(pr: true) - base, AppConstants.xpRewards['new_pr']);
      expect(xp(streak: 1) - base, AppConstants.xpRewards['streak_bonus']);
      expect(xp(muscle: true) - base, AppConstants.xpRewards['new_muscle']);
    });

    test('a zero streak earns no streak bonus', () {
      expect(xp(streak: 0), AppConstants.xpRewards['workout_completed']);
    });

    test('stacks every bonus', () {
      final expected = AppConstants.xpRewards['workout_completed']! +
          AppConstants.xpRewards['planned_workout']! +
          AppConstants.xpRewards['new_pr']! +
          AppConstants.xpRewards['streak_bonus']! +
          AppConstants.xpRewards['new_muscle']!;
      expect(xp(planned: true, pr: true, streak: 5, muscle: true), expected);
    });
  });

  group('calculateStreak', () {
    final now = DateTime.now();

    test('a first ever workout starts the streak at 1', () {
      expect(service.calculateStreak(null, 0), 1);
    });

    test('a second workout the same day does not extend the streak', () {
      expect(service.calculateStreak(now, 4), 4);
    });

    test('a workout the next day extends the streak', () {
      final yesterday = now.subtract(const Duration(days: 1));
      expect(service.calculateStreak(yesterday, 4), 5);
    });

    test('skipping a day resets the streak to 1', () {
      final twoDaysAgo = now.subtract(const Duration(days: 2));
      expect(service.calculateStreak(twoDaysAgo, 30), 1);
    });

    test('a long absence resets the streak to 1', () {
      final lastMonth = now.subtract(const Duration(days: 45));
      expect(service.calculateStreak(lastMonth, 100), 1);
    });

    test('compares calendar days, not elapsed hours', () {
      // 23:30 yesterday to now is under 24 hours but is still the previous
      // calendar day, so it must count as extending the streak.
      final lateYesterday = DateTime(now.year, now.month, now.day, 23, 30)
          .subtract(const Duration(days: 1));
      expect(service.calculateStreak(lateYesterday, 2), 3);
    });
  });

  group('checkAchievements', () {
    List<String> idsFor({
      int workouts = 0,
      int sets = 0,
      int streak = 0,
      DateTime? last,
    }) =>
        service
            .checkAchievements(
              totalWorkouts: workouts,
              totalSets: sets,
              streak: streak,
              lastWorkoutTime: last,
            )
            .map((a) => a.id)
            .toList();

    test('unlocks nothing for a brand new user', () {
      expect(idsFor(), isEmpty);
    });

    test('unlocks the first workout milestone', () {
      expect(idsFor(workouts: 1), contains('first_workout'));
    });

    test('unlocks every milestone at or below the current count', () {
      final ids = idsFor(workouts: 50);
      expect(ids, containsAll(['first_workout', 'workouts_10', 'workouts_50']));
      expect(ids, isNot(contains('workouts_100')));
    });

    test('unlocks set volume milestones', () {
      expect(idsFor(sets: 500), contains('sets_500'));
      expect(idsFor(sets: 499), isNot(contains('sets_500')));
    });

    test('unlocks streak milestones', () {
      expect(idsFor(streak: 7), contains('streak_7'));
      expect(idsFor(streak: 6), isNot(contains('streak_7')));
    });

    test('unlocks the early bird for a pre-dawn workout', () {
      final dawn = DateTime(2026, 1, 1, 5, 30);
      expect(idsFor(last: dawn), contains('early_bird'));
    });

    test('does not unlock the early bird later in the day', () {
      final midMorning = DateTime(2026, 1, 1, 9, 0);
      expect(idsFor(last: midMorning), isNot(contains('early_bird')));
    });

    test('does not unlock the early bird without a recorded workout time', () {
      expect(idsFor(last: null), isNot(contains('early_bird')));
    });
  });
}

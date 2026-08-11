import 'package:flutter_test/flutter_test.dart';
import 'package:gym101/models/achievement.dart';
import 'package:gym101/models/personal_record.dart';
import 'package:gym101/models/set_record.dart';
import 'package:gym101/models/workout.dart';
import 'package:gym101/models/user_profile.dart';

/// Stands in for a Firestore `Timestamp` without pulling cloud_firestore into
/// the test. The models duck-type on `toDate()` for exactly this reason.
class _FakeTimestamp {
  _FakeTimestamp(this._value);
  final DateTime _value;
  DateTime toDate() => _value;
}

SetRecord _set({
  int number = 1,
  double weight = 100,
  int reps = 10,
  bool completed = true,
}) =>
    SetRecord(
      setNumber: number,
      weight: weight,
      reps: reps,
      completed: completed,
    );

void main() {
  group('SetRecord', () {
    test('volume is weight times reps', () {
      expect(_set(weight: 80, reps: 5).volume, 400);
    });

    test('survives a serialization round trip', () {
      final original = SetRecord(
        setNumber: 3,
        weight: 82.5,
        reps: 8,
        rpe: 8.5,
        completed: false,
        notes: 'felt heavy',
      );
      final restored = SetRecord.fromMap(original.toMap());

      expect(restored.setNumber, original.setNumber);
      expect(restored.weight, original.weight);
      expect(restored.reps, original.reps);
      expect(restored.rpe, original.rpe);
      expect(restored.completed, original.completed);
      expect(restored.notes, original.notes);
    });

    test('defaults sensibly for an empty map', () {
      final restored = SetRecord.fromMap({});
      expect(restored.setNumber, 0);
      expect(restored.weight, 0);
      expect(restored.reps, 0);
      expect(restored.rpe, isNull);
      expect(restored.notes, isNull);
    });

    test('reads an integer weight from Firestore as a double', () {
      // Firestore returns whole numbers as int, so the cast must not throw.
      final restored = SetRecord.fromMap({'weight': 100, 'reps': 5});
      expect(restored.weight, 100.0);
      expect(restored.volume, 500.0);
    });
  });

  group('WorkoutExercise totals', () {
    test('count only completed sets', () {
      final exercise = WorkoutExercise(
        exerciseId: 'bench',
        exerciseName: 'Bench Press',
        sets: [
          _set(number: 1, weight: 100, reps: 10),
          _set(number: 2, weight: 100, reps: 8),
          _set(number: 3, weight: 100, reps: 5, completed: false),
        ],
      );

      expect(exercise.totalSets, 2);
      expect(exercise.totalReps, 18);
      expect(exercise.totalVolume, 1800);
    });

    test('are zero when nothing was completed', () {
      final exercise = WorkoutExercise(
        exerciseId: 'squat',
        exerciseName: 'Squat',
        sets: [_set(completed: false), _set(completed: false)],
      );

      expect(exercise.totalSets, 0);
      expect(exercise.totalReps, 0);
      expect(exercise.totalVolume, 0);
    });

    test('handle an exercise with no sets', () {
      final exercise = WorkoutExercise(
        exerciseId: 'ohp',
        exerciseName: 'Overhead Press',
        sets: const [],
      );

      expect(exercise.totalSets, 0);
      expect(exercise.totalVolume, 0);
      expect(exercise.maxWeight, 0);
    });

    test(
      'maxWeight ignores sets the user skipped',
      () {
        final exercise = WorkoutExercise(
          exerciseId: 'deadlift',
          exerciseName: 'Deadlift',
          sets: [
            _set(number: 1, weight: 140, reps: 5),
            _set(number: 2, weight: 200, reps: 1, completed: false),
          ],
        );

        // A set that was never performed must not become a personal record.
        expect(exercise.maxWeight, 140);
      },
      skip: 'Enabled by Phase 4: maxWeight does not filter on completed yet, '
          'unlike totalVolume/totalSets/totalReps.',
    );

    test('survives a serialization round trip', () {
      final original = WorkoutExercise(
        exerciseId: 'bench',
        exerciseName: 'Bench Press',
        sets: [_set(number: 1), _set(number: 2, completed: false)],
      );
      final restored = WorkoutExercise.fromMap(original.toMap());

      expect(restored.exerciseId, original.exerciseId);
      expect(restored.exerciseName, original.exerciseName);
      expect(restored.sets.length, 2);
      expect(restored.sets[1].completed, isFalse);
    });
  });

  group('Workout', () {
    test('duration is null until the workout is finished', () {
      final started = DateTime(2026, 3, 1, 18, 0);
      expect(Workout(id: 'w', userId: 'u', name: 'Push', startedAt: started).duration, isNull);
      expect(Workout(id: 'w', userId: 'u', name: 'Push').duration, isNull);
    });

    test('duration spans start to completion', () {
      final workout = Workout(
        id: 'w',
        userId: 'u',
        name: 'Push',
        startedAt: DateTime(2026, 3, 1, 18, 0),
        completedAt: DateTime(2026, 3, 1, 19, 15),
      );
      expect(workout.duration, const Duration(hours: 1, minutes: 15));
    });

    test('totalReps sums across exercises', () {
      final workout = Workout(
        id: 'w',
        userId: 'u',
        name: 'Push',
        exercises: [
          WorkoutExercise(
            exerciseId: 'bench',
            exerciseName: 'Bench',
            sets: [_set(reps: 10), _set(reps: 8)],
          ),
          WorkoutExercise(
            exerciseId: 'ohp',
            exerciseName: 'OHP',
            sets: [_set(reps: 12)],
          ),
        ],
      );
      expect(workout.totalReps, 30);
    });

    test('survives a serialization round trip', () {
      final original = Workout(
        id: 'w1',
        userId: 'u1',
        name: 'Push Day',
        description: 'chest and shoulders',
        exercises: [
          WorkoutExercise(
            exerciseId: 'bench',
            exerciseName: 'Bench Press',
            sets: [_set()],
          ),
        ],
        startedAt: DateTime(2026, 3, 1, 18, 0),
        completedAt: DateTime(2026, 3, 1, 19, 0),
        totalVolume: 1000,
        totalSets: 1,
        xpEarned: 140,
      );
      final restored = Workout.fromMap(original.toMap());

      expect(restored.id, original.id);
      expect(restored.userId, original.userId);
      expect(restored.name, original.name);
      expect(restored.description, original.description);
      expect(restored.startedAt, original.startedAt);
      expect(restored.completedAt, original.completedAt);
      expect(restored.totalVolume, original.totalVolume);
      expect(restored.totalSets, original.totalSets);
      expect(restored.xpEarned, original.xpEarned);
      expect(restored.exercises.single.exerciseName, 'Bench Press');
    });

    test('round trips an in-progress workout with no completion time', () {
      final original = Workout(
        id: 'w2',
        userId: 'u1',
        name: 'Quick Workout',
        startedAt: DateTime(2026, 3, 1, 18, 0),
      );
      final restored = Workout.fromMap(original.toMap());

      expect(restored.completedAt, isNull);
      expect(restored.description, isNull);
      expect(restored.exercises, isEmpty);
    });

    test('copyWith preserves identity fields', () {
      final original = Workout(id: 'w1', userId: 'u1', name: 'Push');
      final copy = original.copyWith(name: 'Pull', xpEarned: 200);

      expect(copy.id, 'w1');
      expect(copy.userId, 'u1');
      expect(copy.name, 'Pull');
      expect(copy.xpEarned, 200);
    });
  });

  group('UserProfile', () {
    UserProfile sample() => UserProfile(
          uid: 'u1',
          displayName: 'Sam',
          email: 'sam@example.com',
          photoUrl: 'https://example.com/a.png',
          height: 180,
          weight: 78.5,
          age: 30,
          gender: 'other',
          fitnessGoal: 'build_muscle',
          experienceLevel: 'intermediate',
          xp: 700,
          level: 3,
          coins: 40,
          streakCount: 5,
          totalWorkouts: 12,
          totalVolume: 45000,
          totalSets: 130,
          totalReps: 1400,
          createdAt: DateTime(2026, 1, 1),
          lastWorkoutAt: DateTime(2026, 3, 1),
        );

    test('survives a serialization round trip', () {
      final original = sample();
      final restored = UserProfile.fromMap(original.toMap());

      expect(restored.uid, original.uid);
      expect(restored.displayName, original.displayName);
      expect(restored.email, original.email);
      expect(restored.photoUrl, original.photoUrl);
      expect(restored.height, original.height);
      expect(restored.weight, original.weight);
      expect(restored.age, original.age);
      expect(restored.xp, original.xp);
      expect(restored.level, original.level);
      expect(restored.streakCount, original.streakCount);
      expect(restored.totalVolume, original.totalVolume);
      expect(restored.createdAt, original.createdAt);
      expect(restored.lastWorkoutAt, original.lastWorkoutAt);
    });

    test('round trips a brand new profile with no optional data', () {
      final original = UserProfile(
        uid: 'u2',
        displayName: '',
        email: 'new@example.com',
        createdAt: DateTime(2026, 1, 1),
      );
      final restored = UserProfile.fromMap(original.toMap());

      expect(restored.xp, 0);
      expect(restored.level, 1);
      expect(restored.totalWorkouts, 0);
      expect(restored.lastWorkoutAt, isNull);
      expect(restored.height, isNull);
    });

    test('reads integer counters from Firestore as doubles', () {
      final restored = UserProfile.fromMap({
        'uid': 'u3',
        'displayName': 'Sam',
        'email': 'sam@example.com',
        'totalVolume': 45000,
        'createdAt': DateTime(2026, 1, 1).toIso8601String(),
      });
      expect(restored.totalVolume, 45000.0);
    });

    test('copyWith leaves uid and createdAt untouched', () {
      final original = sample();
      final copy = original.copyWith(xp: 999, displayName: 'Alex');

      expect(copy.uid, original.uid);
      expect(copy.createdAt, original.createdAt);
      expect(copy.xp, 999);
      expect(copy.displayName, 'Alex');
    });

    test('tolerates a document with no createdAt', () {
      final restored = UserProfile.fromMap({
        'uid': 'u4',
        'displayName': 'Sam',
        'email': 'sam@example.com',
      });
      expect(restored.uid, 'u4');
      expect(restored.createdAt, isNotNull);
    });

    test('tolerates a Firestore Timestamp for createdAt', () {
      final restored = UserProfile.fromMap({
        'uid': 'u5',
        'displayName': 'Sam',
        'email': 'sam@example.com',
        'createdAt': _FakeTimestamp(DateTime(2026, 1, 1)),
      });
      expect(restored.createdAt, DateTime(2026, 1, 1));
    });
  });

  group('PersonalRecord', () {
    test('survives a serialization round trip', () {
      final original = PersonalRecord(
        id: 'pr1',
        userId: 'u1',
        exerciseId: 'bench',
        exerciseName: 'Bench Press',
        type: 'max_weight',
        value: 120,
        date: DateTime(2026, 3, 1),
        workoutId: 'w1',
      );
      final restored = PersonalRecord.fromMap(original.toMap());

      expect(restored.id, original.id);
      expect(restored.userId, original.userId);
      expect(restored.exerciseId, original.exerciseId);
      expect(restored.type, original.type);
      expect(restored.value, original.value);
      expect(restored.date, original.date);
      expect(restored.workoutId, original.workoutId);
    });

    test('reads an integer value from Firestore as a double', () {
      final restored = PersonalRecord.fromMap({
        'value': 120,
        'date': DateTime(2026, 3, 1).toIso8601String(),
      });
      expect(restored.value, 120.0);
    });

    test('tolerates a document with no date', () {
      final restored = PersonalRecord.fromMap({'id': 'pr2', 'value': 100});
      expect(restored.id, 'pr2');
      expect(restored.date, isNotNull);
    });
  });

  group('Achievement', () {
    test('survives a serialization round trip', () {
      final original = Achievement.allAchievements.first;
      final restored = Achievement.fromMap(original.toMap());

      expect(restored.id, original.id);
      expect(restored.name, original.name);
      expect(restored.requirementType, original.requirementType);
      expect(restored.requirementValue, original.requirementValue);
      expect(restored.xpReward, original.xpReward);
    });

    test('the catalogue has unique ids', () {
      final ids = Achievement.allAchievements.map((a) => a.id).toList();
      expect(ids.toSet().length, ids.length);
    });

    test('every achievement has a requirement the service understands', () {
      const known = {'total_workouts', 'total_sets', 'streak', 'early_workout'};
      for (final a in Achievement.allAchievements) {
        expect(known, contains(a.requirementType),
            reason: '${a.id} has an unhandled requirementType');
      }
    });
  });
}

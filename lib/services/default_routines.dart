import 'package:uuid/uuid.dart';
import 'package:gym101/models/routine.dart';

class DefaultRoutines {
  static final _uuid = const Uuid();

  static List<Routine> get all => [
        pushDay,
        pullDay,
        legsDay,
        fullBody,
        upperBody,
        lowerBody,
        pplPush,
        pplPull,
        pplLegs,
      ];

  static Map<String, List<Routine>> get groupedByCategory => {
        'Push / Pull / Legs': [pushDay, pullDay, legsDay],
        'Upper / Lower': [upperBody, lowerBody],
        'Full Body': [fullBody],
        'PPL Advanced': [pplPush, pplPull, pplLegs],
      };

  static Routine pushDay = Routine(
    id: _uuid.v4(),
    name: 'Push Day',
    description:
        'Chest, shoulders, and triceps. Great for building upper body pushing strength.',
    isDefault: true,
    category: 'Push / Pull / Legs',
    difficulty: 'Beginner',
    createdAt: DateTime(2025, 1, 1),
    exercises: [
      RoutineExercise(
        exerciseId: 'bench_press',
        exerciseName: 'Bench Press',
        sets: 3,
        reps: 10,
        restTimeMinutes: 1.5,
      ),
      RoutineExercise(
        exerciseId: 'dumbbell_shoulder_press',
        exerciseName: 'Dumbbell Shoulder Press',
        sets: 3,
        reps: 10,
        restTimeMinutes: 1.5,
      ),
      RoutineExercise(
        exerciseId: 'incline_dumbbell_press',
        exerciseName: 'Incline Dumbbell Press',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'lateral_raise',
        exerciseName: 'Lateral Raise',
        sets: 3,
        reps: 15,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'tricep_pushdown',
        exerciseName: 'Tricep Pushdown',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'cable_fly',
        exerciseName: 'Cable Fly',
        sets: 3,
        reps: 15,
        restTimeMinutes: 1.0,
      ),
    ],
  );

  static Routine pullDay = Routine(
    id: _uuid.v4(),
    name: 'Pull Day',
    description:
        'Back and biceps. Focus on pulling strength and thickness.',
    isDefault: true,
    category: 'Push / Pull / Legs',
    difficulty: 'Beginner',
    createdAt: DateTime(2025, 1, 1),
    exercises: [
      RoutineExercise(
        exerciseId: 'deadlift',
        exerciseName: 'Deadlift',
        sets: 3,
        reps: 8,
        restTimeMinutes: 2.0,
      ),
      RoutineExercise(
        exerciseId: 'barbell_row',
        exerciseName: 'Barbell Row',
        sets: 3,
        reps: 10,
        restTimeMinutes: 1.5,
      ),
      RoutineExercise(
        exerciseId: 'lat_pulldown',
        exerciseName: 'Lat Pulldown',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'seated_cable_row',
        exerciseName: 'Seated Cable Row',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'dumbbell_curl',
        exerciseName: 'Dumbbell Curl',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'hammer_curl',
        exerciseName: 'Hammer Curl',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.0,
      ),
    ],
  );

  static Routine legsDay = Routine(
    id: _uuid.v4(),
    name: 'Legs Day',
    description: 'Quads, hamstrings, glutes, and calves. Build lower body strength and stability.',
    isDefault: true,
    category: 'Push / Pull / Legs',
    difficulty: 'Beginner',
    createdAt: DateTime(2025, 1, 1),
    exercises: [
      RoutineExercise(
        exerciseId: 'barbell_squat',
        exerciseName: 'Barbell Squat',
        sets: 3,
        reps: 10,
        restTimeMinutes: 2.0,
      ),
      RoutineExercise(
        exerciseId: 'romanian_deadlift',
        exerciseName: 'Romanian Deadlift',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.5,
      ),
      RoutineExercise(
        exerciseId: 'leg_press',
        exerciseName: 'Leg Press',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.5,
      ),
      RoutineExercise(
        exerciseId: 'leg_extension',
        exerciseName: 'Leg Extension',
        sets: 3,
        reps: 15,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'lying_leg_curl',
        exerciseName: 'Lying Leg Curl',
        sets: 3,
        reps: 15,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'standing_calf_raise',
        exerciseName: 'Standing Calf Raise',
        sets: 4,
        reps: 15,
        restTimeMinutes: 1.0,
      ),
    ],
  );

  static Routine fullBody = Routine(
    id: _uuid.v4(),
    name: 'Full Body',
    description:
        'Hit every major muscle group in one session. Perfect for beginners or busy schedules.',
    isDefault: true,
    category: 'Full Body',
    difficulty: 'Beginner',
    createdAt: DateTime(2025, 1, 1),
    exercises: [
      RoutineExercise(
        exerciseId: 'barbell_squat',
        exerciseName: 'Barbell Squat',
        sets: 3,
        reps: 10,
        restTimeMinutes: 1.5,
      ),
      RoutineExercise(
        exerciseId: 'bench_press',
        exerciseName: 'Bench Press',
        sets: 3,
        reps: 10,
        restTimeMinutes: 1.5,
      ),
      RoutineExercise(
        exerciseId: 'barbell_row',
        exerciseName: 'Barbell Row',
        sets: 3,
        reps: 10,
        restTimeMinutes: 1.5,
      ),
      RoutineExercise(
        exerciseId: 'dumbbell_shoulder_press',
        exerciseName: 'Dumbbell Shoulder Press',
        sets: 3,
        reps: 10,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'dumbbell_curl',
        exerciseName: 'Dumbbell Curl',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.0,
      ),
    ],
  );

  static Routine upperBody = Routine(
    id: _uuid.v4(),
    name: 'Upper Body',
    description:
        'Chest, back, shoulders, and arms. A comprehensive upper body workout.',
    isDefault: true,
    category: 'Upper / Lower',
    difficulty: 'Beginner',
    createdAt: DateTime(2025, 1, 1),
    exercises: [
      RoutineExercise(
        exerciseId: 'bench_press',
        exerciseName: 'Bench Press',
        sets: 3,
        reps: 10,
        restTimeMinutes: 1.5,
      ),
      RoutineExercise(
        exerciseId: 'barbell_row',
        exerciseName: 'Barbell Row',
        sets: 3,
        reps: 10,
        restTimeMinutes: 1.5,
      ),
      RoutineExercise(
        exerciseId: 'overhead_press',
        exerciseName: 'Overhead Press',
        sets: 3,
        reps: 10,
        restTimeMinutes: 1.5,
      ),
      RoutineExercise(
        exerciseId: 'lat_pulldown',
        exerciseName: 'Lat Pulldown',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'dumbbell_curl',
        exerciseName: 'Dumbbell Curl',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'tricep_pushdown',
        exerciseName: 'Tricep Pushdown',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.0,
      ),
    ],
  );

  static Routine lowerBody = Routine(
    id: _uuid.v4(),
    name: 'Lower Body',
    description:
        'Legs and core. Build lower body strength and stability.',
    isDefault: true,
    category: 'Upper / Lower',
    difficulty: 'Beginner',
    createdAt: DateTime(2025, 1, 1),
    exercises: [
      RoutineExercise(
        exerciseId: 'barbell_squat',
        exerciseName: 'Barbell Squat',
        sets: 3,
        reps: 10,
        restTimeMinutes: 2.0,
      ),
      RoutineExercise(
        exerciseId: 'romanian_deadlift',
        exerciseName: 'Romanian Deadlift',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.5,
      ),
      RoutineExercise(
        exerciseId: 'walking_lunges',
        exerciseName: 'Walking Lunges',
        sets: 3,
        reps: 12,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'leg_extension',
        exerciseName: 'Leg Extension',
        sets: 3,
        reps: 15,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'standing_calf_raise',
        exerciseName: 'Standing Calf Raise',
        sets: 4,
        reps: 15,
        restTimeMinutes: 1.0,
      ),
      RoutineExercise(
        exerciseId: 'plank',
        exerciseName: 'Plank',
        sets: 3,
        reps: 30,
        restTimeMinutes: 0.5,
      ),
    ],
  );

  static Routine pplPush = Routine(
    id: _uuid.v4(),
    name: 'PPL - Push (A)',
    description: 'Advanced push day variation with more volume.',
    isDefault: true,
    category: 'PPL Advanced',
    difficulty: 'Intermediate',
    createdAt: DateTime(2025, 1, 1),
    exercises: [
      RoutineExercise(
          exerciseId: 'incline_bench_press',
          exerciseName: 'Incline Bench Press',
          sets: 4,
          reps: 8),
      RoutineExercise(
          exerciseId: 'bench_press',
          exerciseName: 'Bench Press',
          sets: 4,
          reps: 8),
      RoutineExercise(
          exerciseId: 'overhead_press',
          exerciseName: 'Overhead Press',
          sets: 3,
          reps: 10),
      RoutineExercise(
          exerciseId: 'lateral_raise',
          exerciseName: 'Lateral Raise',
          sets: 4,
          reps: 15),
      RoutineExercise(
          exerciseId: 'tricep_pushdown',
          exerciseName: 'Tricep Pushdown',
          sets: 3,
          reps: 12),
      RoutineExercise(
          exerciseId: 'chest_dip',
          exerciseName: 'Chest Dip',
          sets: 3,
          reps: 10),
    ],
  );

  static Routine pplPull = Routine(
    id: _uuid.v4(),
    name: 'PPL - Pull (A)',
    description: 'Advanced pull day variation with more volume.',
    isDefault: true,
    category: 'PPL Advanced',
    difficulty: 'Intermediate',
    createdAt: DateTime(2025, 1, 1),
    exercises: [
      RoutineExercise(
          exerciseId: 'deadlift',
          exerciseName: 'Deadlift',
          sets: 3,
          reps: 5),
      RoutineExercise(
          exerciseId: 'pull_ups',
          exerciseName: 'Pull-ups',
          sets: 4,
          reps: 8),
      RoutineExercise(
          exerciseId: 'barbell_row',
          exerciseName: 'Barbell Row',
          sets: 4,
          reps: 10),
      RoutineExercise(
          exerciseId: 'face_pull',
          exerciseName: 'Face Pull',
          sets: 3,
          reps: 15),
      RoutineExercise(
          exerciseId: 'barbell_curl',
          exerciseName: 'Barbell Curl',
          sets: 3,
          reps: 12),
      RoutineExercise(
          exerciseId: 'incline_dumbbell_curl',
          exerciseName: 'Incline Dumbbell Curl',
          sets: 3,
          reps: 12),
    ],
  );

  static Routine pplLegs = Routine(
    id: _uuid.v4(),
    name: 'PPL - Legs (A)',
    description: 'Advanced legs day variation with more volume.',
    isDefault: true,
    category: 'PPL Advanced',
    difficulty: 'Intermediate',
    createdAt: DateTime(2025, 1, 1),
    exercises: [
      RoutineExercise(
          exerciseId: 'barbell_squat',
          exerciseName: 'Barbell Squat',
          sets: 4,
          reps: 8),
      RoutineExercise(
          exerciseId: 'romanian_deadlift',
          exerciseName: 'Romanian Deadlift',
          sets: 4,
          reps: 10),
      RoutineExercise(
          exerciseId: 'leg_press',
          exerciseName: 'Leg Press',
          sets: 3,
          reps: 12),
      RoutineExercise(
          exerciseId: 'walking_lunges',
          exerciseName: 'Walking Lunges',
          sets: 3,
          reps: 12),
      RoutineExercise(
          exerciseId: 'standing_calf_raise',
          exerciseName: 'Standing Calf Raise',
          sets: 4,
          reps: 15),
    ],
  );
}

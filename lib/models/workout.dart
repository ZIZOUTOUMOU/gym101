import 'package:gym101/utils/date_parsing.dart';

import 'set_record.dart';

class WorkoutExercise {
  final String exerciseId;
  final String exerciseName;
  final List<SetRecord> sets;

  WorkoutExercise({
    required this.exerciseId,
    required this.exerciseName,
    required this.sets,
  });

  double get totalVolume =>
      sets.where((s) => s.completed).fold(0, (sum, s) => sum + s.volume);

  int get totalSets => sets.where((s) => s.completed).length;

  int get totalReps =>
      sets.where((s) => s.completed).fold(0, (sum, s) => sum + s.reps);

  /// Heaviest weight actually lifted. Filters on [SetRecord.completed] like
  /// the other totals do, so a set the user planned but skipped cannot become
  /// a personal record.
  double get maxWeight => sets
      .where((s) => s.completed)
      .fold<double>(0, (max, s) => s.weight > max ? s.weight : max);

  Map<String, dynamic> toMap() {
    return {
      'exerciseId': exerciseId,
      'exerciseName': exerciseName,
      'sets': sets.map((s) => s.toMap()).toList(),
    };
  }

  factory WorkoutExercise.fromMap(Map<String, dynamic> map) {
    return WorkoutExercise(
      exerciseId: map['exerciseId'] ?? '',
      exerciseName: map['exerciseName'] ?? '',
      sets: (map['sets'] as List?)
              ?.map((s) => SetRecord.fromMap(s))
              .toList() ??
          [],
    );
  }
}

class Workout {
  final String id;
  final String userId;
  final String name;
  final String? description;
  final List<WorkoutExercise> exercises;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final double totalVolume;
  final int totalSets;
  final int xpEarned;

  Workout({
    required this.id,
    required this.userId,
    required this.name,
    this.description,
    this.exercises = const [],
    this.startedAt,
    this.completedAt,
    this.totalVolume = 0,
    this.totalSets = 0,
    this.xpEarned = 0,
  });

  Duration? get duration {
    if (startedAt == null || completedAt == null) return null;
    return completedAt!.difference(startedAt!);
  }

  int get totalReps =>
      exercises.fold(0, (sum, e) => sum + e.totalReps);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'description': description,
      'exercises': exercises.map((e) => e.toMap()).toList(),
      'startedAt': startedAt?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'totalVolume': totalVolume,
      'totalSets': totalSets,
      'xpEarned': xpEarned,
    };
  }

  factory Workout.fromMap(Map<String, dynamic> map) {
    return Workout(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      description: map['description'],
      exercises: (map['exercises'] as List?)
              ?.map((e) => WorkoutExercise.fromMap(e))
              .toList() ??
          [],
      startedAt: tryParseDate(map['startedAt']),
      completedAt: tryParseDate(map['completedAt']),
      totalVolume: (map['totalVolume'] ?? 0).toDouble(),
      totalSets: map['totalSets'] ?? 0,
      xpEarned: map['xpEarned'] ?? 0,
    );
  }

  Workout copyWith({
    String? name,
    String? description,
    List<WorkoutExercise>? exercises,
    DateTime? startedAt,
    DateTime? completedAt,
    double? totalVolume,
    int? totalSets,
    int? xpEarned,
  }) {
    return Workout(
      id: id,
      userId: userId,
      name: name ?? this.name,
      description: description ?? this.description,
      exercises: exercises ?? this.exercises,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      totalVolume: totalVolume ?? this.totalVolume,
      totalSets: totalSets ?? this.totalSets,
      xpEarned: xpEarned ?? this.xpEarned,
    );
  }
}

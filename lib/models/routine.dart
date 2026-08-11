class RoutineExercise {
  final String exerciseId;
  String exerciseName;
  int sets;
  int reps;
  double? restTimeMinutes;

  RoutineExercise({
    required this.exerciseId,
    required this.exerciseName,
    this.sets = 3,
    this.reps = 10,
    this.restTimeMinutes,
  });

  Map<String, dynamic> toMap() => {
        'exerciseId': exerciseId,
        'exerciseName': exerciseName,
        'sets': sets,
        'reps': reps,
        'restTimeMinutes': restTimeMinutes,
      };

  factory RoutineExercise.fromMap(Map<String, dynamic> map) =>
      RoutineExercise(
        exerciseId: map['exerciseId'] ?? '',
        exerciseName: map['exerciseName'] ?? '',
        sets: map['sets'] ?? 3,
        reps: map['reps'] ?? 10,
        restTimeMinutes: map['restTimeMinutes']?.toDouble(),
      );
}

class Routine {
  final String id;
  String name;
  String? description;
  List<RoutineExercise> exercises;
  final bool isDefault;
  final String? category;
  final String? difficulty;
  final DateTime? createdAt;
  final DateTime? lastUsedAt;

  Routine({
    required this.id,
    required this.name,
    this.description,
    this.exercises = const [],
    this.isDefault = false,
    this.category,
    this.difficulty,
    this.createdAt,
    this.lastUsedAt,
  });

  int get totalVolume =>
      exercises.fold(0, (sum, e) => sum + e.sets * e.reps);

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'description': description,
        'exercises': exercises.map((e) => e.toMap()).toList(),
        'isDefault': isDefault,
        'category': category,
        'difficulty': difficulty,
        'createdAt': createdAt?.toIso8601String(),
        'lastUsedAt': lastUsedAt?.toIso8601String(),
      };

  factory Routine.fromMap(Map<String, dynamic> map) => Routine(
        id: map['id'] ?? '',
        name: map['name'] ?? '',
        description: map['description'],
        exercises: (map['exercises'] as List?)
                ?.map((e) => RoutineExercise.fromMap(e))
                .toList() ??
            [],
        isDefault: map['isDefault'] ?? false,
        category: map['category'],
        difficulty: map['difficulty'],
        createdAt: map['createdAt'] != null
            ? DateTime.parse(map['createdAt'])
            : null,
        lastUsedAt: map['lastUsedAt'] != null
            ? DateTime.parse(map['lastUsedAt'])
            : null,
      );

  Routine copyWith({
    String? name,
    String? description,
    List<RoutineExercise>? exercises,
    DateTime? lastUsedAt,
  }) =>
      Routine(
        id: id,
        name: name ?? this.name,
        description: description ?? this.description,
        exercises: exercises ?? this.exercises,
        isDefault: isDefault,
        category: category,
        difficulty: difficulty,
        createdAt: createdAt,
        lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      );
}

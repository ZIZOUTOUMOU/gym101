class Exercise {
  final String id;
  final String name;
  final String? alternativeNames;
  final String description;
  final String? instructions;
  final String difficulty;
  final String equipment;
  final String category;
  final List<String> primaryMuscles;
  final List<String> secondaryMuscles;
  final Map<String, double>? muscleActivation;
  final String? imageUrl;
  final String? videoUrl;
  final List<String>? commonMistakes;
  final List<String>? tips;
  final bool isCustom;
  final String? userId;

  Exercise({
    required this.id,
    required this.name,
    this.alternativeNames,
    required this.description,
    this.instructions,
    this.difficulty = 'Intermediate',
    this.equipment = 'Barbell',
    this.category = 'Compound',
    this.primaryMuscles = const [],
    this.secondaryMuscles = const [],
    this.muscleActivation,
    this.imageUrl,
    this.videoUrl,
    this.commonMistakes,
    this.tips,
    this.isCustom = false,
    this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'alternativeNames': alternativeNames,
      'description': description,
      'instructions': instructions,
      'difficulty': difficulty,
      'equipment': equipment,
      'category': category,
      'primaryMuscles': primaryMuscles,
      'secondaryMuscles': secondaryMuscles,
      'muscleActivation': muscleActivation,
      'imageUrl': imageUrl,
      'videoUrl': videoUrl,
      'commonMistakes': commonMistakes,
      'tips': tips,
      'isCustom': isCustom,
      'userId': userId,
    };
  }

  factory Exercise.fromMap(Map<String, dynamic> map) {
    return Exercise(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      alternativeNames: map['alternativeNames'],
      description: map['description'] ?? '',
      instructions: map['instructions'],
      difficulty: map['difficulty'] ?? 'Intermediate',
      equipment: map['equipment'] ?? 'Barbell',
      category: map['category'] ?? 'Compound',
      primaryMuscles: List<String>.from(map['primaryMuscles'] ?? []),
      secondaryMuscles: List<String>.from(map['secondaryMuscles'] ?? []),
      muscleActivation: map['muscleActivation'] != null
          ? Map<String, double>.from(map['muscleActivation'])
          : null,
      imageUrl: map['imageUrl'],
      videoUrl: map['videoUrl'],
      commonMistakes: map['commonMistakes'] != null
          ? List<String>.from(map['commonMistakes'])
          : null,
      tips: map['tips'] != null ? List<String>.from(map['tips']) : null,
      isCustom: map['isCustom'] ?? false,
      userId: map['userId'],
    );
  }
}

class MuscleImageService {
  static const String _baseUrl = 'https://api.anatome.dev';

  static const Map<String, String> _muscleColors = {
    'Chest': 'DC2626',
    'Upper Chest': 'DC2626',
    'Middle Chest': 'DC2626',
    'Lower Chest': 'DC2626',
    'Back': '2563EB',
    'Lats': '2563EB',
    'Upper Back': '3B82F6',
    'Lower Back': '1D4ED8',
    'Traps': '6366F1',
    'Shoulders': 'F59E0B',
    'Front Delts': 'F59E0B',
    'Side Delts': 'EAB308',
    'Rear Delts': 'D97706',
    'Biceps': '10B981',
    'Triceps': '14B8A6',
    'Forearms': '06B6D4',
    'Quadriceps': '8B5CF6',
    'Hamstrings': 'A855F7',
    'Glutes': 'D946EF',
    'Hip Flexors': 'EC4899',
    'Calves': 'F43F5E',
    'Abs': 'EF4444',
    'Obliques': 'F97316',
    'Core': 'EF4444',
    'Neck': '78716C',
  };

  static String getMuscleDiagramUrl({
    required List<String> primaryMuscles,
    required List<String> secondaryMuscles,
    String view = 'dual',
    String size = 'medium',
  }) {
    final layers = <String>[];

    for (final muscle in primaryMuscles) {
      final color = _muscleColors[muscle] ?? '6C63FF';
      final slug = _muscleToSlug(muscle);
      layers.add('$color:$slug');
    }

    for (final muscle in secondaryMuscles) {
      final color = _muscleColors[muscle] ?? 'FF6584';
      final slug = _muscleToSlug(muscle);
      layers.add('$color:$slug');
    }

    if (layers.isEmpty) {
      return '$_baseUrl/generateImage?view=front&output=raw';
    }

    final layersParam = layers.join(',');
    return '$_baseUrl/generateImage?layers=$layersParam&view=$view&output=raw';
  }

  static String getExerciseGifUrl(String exerciseName) {
    final id = exerciseName.replaceAll(' ', '_');
    return '$_baseUrl/exerciseGif?id=$id';
  }

  static String _muscleToSlug(String muscle) {
    const slugMap = {
      'Chest': 'chest',
      'Upper Chest': 'chest-upper',
      'Middle Chest': 'chest-mid',
      'Lower Chest': 'chest-lower',
      'Back': 'back',
      'Lats': 'back-lats',
      'Upper Back': 'back-upper',
      'Lower Back': 'back-lower',
      'Traps': 'traps',
      'Shoulders': 'shoulders',
      'Front Delts': 'shoulders-front',
      'Side Delts': 'shoulders-side',
      'Rear Delts': 'shoulders-rear',
      'Biceps': 'biceps',
      'Triceps': 'triceps',
      'Forearms': 'forearms',
      'Quadriceps': 'quads',
      'Hamstrings': 'hamstrings',
      'Glutes': 'glutes',
      'Hip Flexors': 'hip-flexors',
      'Calves': 'calves',
      'Abs': 'abs',
      'Obliques': 'obliques',
      'Core': 'abs',
      'Neck': 'neck',
    };
    return slugMap[muscle] ?? muscle.toLowerCase().replaceAll(' ', '-');
  }

  static String getMuscleGroupDiagramUrl(String muscleGroup) {
    final slug = _muscleToSlug(muscleGroup);
    final color = _muscleColors[muscleGroup] ?? '6C63FF';
    return '$_baseUrl/generateImage?layers=$color:$slug&view=front&output=raw';
  }
}

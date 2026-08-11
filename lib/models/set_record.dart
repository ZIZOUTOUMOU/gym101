class SetRecord {
  final int setNumber;
  final double weight;
  final int reps;
  final double? rpe;
  final bool completed;
  final String? notes;

  SetRecord({
    required this.setNumber,
    required this.weight,
    required this.reps,
    this.rpe,
    this.completed = true,
    this.notes,
  });

  double get volume => weight * reps;

  Map<String, dynamic> toMap() {
    return {
      'setNumber': setNumber,
      'weight': weight,
      'reps': reps,
      'rpe': rpe,
      'completed': completed,
      'notes': notes,
    };
  }

  factory SetRecord.fromMap(Map<String, dynamic> map) {
    return SetRecord(
      setNumber: map['setNumber'] ?? 0,
      weight: (map['weight'] ?? 0).toDouble(),
      reps: map['reps'] ?? 0,
      rpe: map['rpe']?.toDouble(),
      completed: map['completed'] ?? true,
      notes: map['notes'],
    );
  }

  SetRecord copyWith({
    int? setNumber,
    double? weight,
    int? reps,
    double? rpe,
    bool? completed,
    String? notes,
  }) {
    return SetRecord(
      setNumber: setNumber ?? this.setNumber,
      weight: weight ?? this.weight,
      reps: reps ?? this.reps,
      rpe: rpe ?? this.rpe,
      completed: completed ?? this.completed,
      notes: notes ?? this.notes,
    );
  }
}

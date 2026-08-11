import 'package:gym101/utils/date_parsing.dart';

class PersonalRecord {
  final String id;
  final String userId;
  final String exerciseId;
  final String exerciseName;
  final String type;
  final double value;
  final DateTime date;
  final String? workoutId;

  PersonalRecord({
    required this.id,
    required this.userId,
    required this.exerciseId,
    required this.exerciseName,
    required this.type,
    required this.value,
    required this.date,
    this.workoutId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'exerciseId': exerciseId,
      'exerciseName': exerciseName,
      'type': type,
      'value': value,
      'date': date.toIso8601String(),
      'workoutId': workoutId,
    };
  }

  factory PersonalRecord.fromMap(Map<String, dynamic> map) {
    return PersonalRecord(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      exerciseId: map['exerciseId'] ?? '',
      exerciseName: map['exerciseName'] ?? '',
      type: map['type'] ?? '',
      value: (map['value'] ?? 0).toDouble(),
      date: parseDate(map['date'], ifMissing: DateTime.now()),
      workoutId: map['workoutId'],
    );
  }
}

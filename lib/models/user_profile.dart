import 'package:gym101/utils/date_parsing.dart';

class UserProfile {
  final String uid;
  final String displayName;
  final String email;
  final String? photoUrl;
  final double? height;
  final double? weight;
  final int? age;
  final String? gender;
  final String? fitnessGoal;
  final String? experienceLevel;
  final int xp;
  final int level;
  final int coins;
  final int streakCount;
  final int totalWorkouts;
  final double totalVolume;
  final int totalSets;
  final int totalReps;
  final DateTime createdAt;
  final DateTime? lastWorkoutAt;

  UserProfile({
    required this.uid,
    required this.displayName,
    required this.email,
    this.photoUrl,
    this.height,
    this.weight,
    this.age,
    this.gender,
    this.fitnessGoal,
    this.experienceLevel,
    this.xp = 0,
    this.level = 1,
    this.coins = 0,
    this.streakCount = 0,
    this.totalWorkouts = 0,
    this.totalVolume = 0,
    this.totalSets = 0,
    this.totalReps = 0,
    required this.createdAt,
    this.lastWorkoutAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'displayName': displayName,
      'email': email,
      'photoUrl': photoUrl,
      'height': height,
      'weight': weight,
      'age': age,
      'gender': gender,
      'fitnessGoal': fitnessGoal,
      'experienceLevel': experienceLevel,
      'xp': xp,
      'level': level,
      'coins': coins,
      'streakCount': streakCount,
      'totalWorkouts': totalWorkouts,
      'totalVolume': totalVolume,
      'totalSets': totalSets,
      'totalReps': totalReps,
      'createdAt': createdAt.toIso8601String(),
      'lastWorkoutAt': lastWorkoutAt?.toIso8601String(),
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      uid: map['uid'] ?? '',
      displayName: map['displayName'] ?? '',
      email: map['email'] ?? '',
      photoUrl: map['photoUrl'],
      height: map['height']?.toDouble(),
      weight: map['weight']?.toDouble(),
      age: map['age'],
      gender: map['gender'],
      fitnessGoal: map['fitnessGoal'],
      experienceLevel: map['experienceLevel'],
      xp: map['xp'] ?? 0,
      level: map['level'] ?? 1,
      coins: map['coins'] ?? 0,
      streakCount: map['streakCount'] ?? 0,
      totalWorkouts: map['totalWorkouts'] ?? 0,
      totalVolume: (map['totalVolume'] ?? 0).toDouble(),
      totalSets: map['totalSets'] ?? 0,
      totalReps: map['totalReps'] ?? 0,
      // A profile with no readable createdAt is treated as created now rather
      // than throwing and taking down every screen that reads the profile.
      createdAt: parseDate(map['createdAt'], ifMissing: DateTime.now()),
      lastWorkoutAt: tryParseDate(map['lastWorkoutAt']),
    );
  }

  UserProfile copyWith({
    String? displayName,
    String? email,
    String? photoUrl,
    double? height,
    double? weight,
    int? age,
    String? gender,
    String? fitnessGoal,
    String? experienceLevel,
    int? xp,
    int? level,
    int? coins,
    int? streakCount,
    int? totalWorkouts,
    double? totalVolume,
    int? totalSets,
    int? totalReps,
    DateTime? lastWorkoutAt,
  }) {
    return UserProfile(
      uid: uid,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      xp: xp ?? this.xp,
      level: level ?? this.level,
      coins: coins ?? this.coins,
      streakCount: streakCount ?? this.streakCount,
      totalWorkouts: totalWorkouts ?? this.totalWorkouts,
      totalVolume: totalVolume ?? this.totalVolume,
      totalSets: totalSets ?? this.totalSets,
      totalReps: totalReps ?? this.totalReps,
      createdAt: createdAt,
      lastWorkoutAt: lastWorkoutAt ?? this.lastWorkoutAt,
    );
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym101/models/user_profile.dart';
import 'package:gym101/models/workout.dart';
import 'package:gym101/models/personal_record.dart';
import 'package:uuid/uuid.dart';

final firestoreServiceProvider =
    Provider<FirestoreService>((ref) => FirestoreService());

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final _uuid = const Uuid();

  // User Profile
  Future<void> createProfile(UserProfile profile) async {
    await _db.collection('users').doc(profile.uid).set(profile.toMap());
  }

  Future<UserProfile?> getProfile(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (!doc.exists || doc.data() == null) return null;
    return UserProfile.fromMap(doc.data()!);
  }

  Future<void> updateProfile(String uid, Map<String, dynamic> data) async {
    await _db.collection('users').doc(uid).update(data);
  }

  Stream<UserProfile?> profileStream(String uid) {
    return _db.collection('users').doc(uid).snapshots().map((doc) {
      if (!doc.exists || doc.data() == null) return null;
      return UserProfile.fromMap(doc.data()!);
    });
  }

  // Workouts
  Future<String> createWorkout(Workout workout) async {
    final id = workout.id.isEmpty ? _uuid.v4() : workout.id;
    final newWorkout = Workout(
      id: id,
      userId: workout.userId,
      name: workout.name,
      description: workout.description,
      exercises: workout.exercises,
      startedAt: workout.startedAt,
      completedAt: workout.completedAt,
      totalVolume: workout.totalVolume,
      totalSets: workout.totalSets,
      xpEarned: workout.xpEarned,
    );
    await _db
        .collection('workouts')
        .doc(id)
        .set(newWorkout.toMap());
    return id;
  }

  Stream<List<Workout>> workoutsStream(String userId) {
    return _db
        .collection('workouts')
        .where('userId', isEqualTo: userId)
        .orderBy('startedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Workout.fromMap(doc.data()))
            .toList());
  }

  Future<List<Workout>> getWorkouts(String userId,
      {int limit = 50}) async {
    final snapshot = await _db
        .collection('workouts')
        .where('userId', isEqualTo: userId)
        .orderBy('startedAt', descending: true)
        .limit(limit)
        .get();
    return snapshot.docs
        .map((doc) => Workout.fromMap(doc.data()))
        .toList();
  }

  // Personal Records
  Future<void> checkAndUpdatePR(PersonalRecord pr) async {
    final querySnapshot = await _db
        .collection('personalRecords')
        .where('userId', isEqualTo: pr.userId)
        .where('exerciseId', isEqualTo: pr.exerciseId)
        .where('type', isEqualTo: pr.type)
        .get();

    if (querySnapshot.docs.isEmpty) {
      await _db
          .collection('personalRecords')
          .doc(pr.id)
          .set(pr.toMap());
    } else {
      final existing = PersonalRecord.fromMap(querySnapshot.docs.first.data());
      if (pr.value > existing.value) {
        await _db
            .collection('personalRecords')
            .doc(querySnapshot.docs.first.id)
            .update(pr.toMap());
      }
    }
  }

  Stream<List<PersonalRecord>> personalRecordsStream(String userId) {
    return _db
        .collection('personalRecords')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => PersonalRecord.fromMap(doc.data()))
            .toList());
  }

  Future<List<PersonalRecord>> getExerciseRecords(
      String userId, String exerciseId) async {
    final snapshot = await _db
        .collection('personalRecords')
        .where('userId', isEqualTo: userId)
        .where('exerciseId', isEqualTo: exerciseId)
        .get();
    return snapshot.docs
        .map((doc) => PersonalRecord.fromMap(doc.data()))
        .toList();
  }

  // Stats
  Future<Map<String, dynamic>> getUserStats(String userId) async {
    final workouts = await getWorkouts(userId);
    final totalWorkouts = workouts.length;
    final totalVolume =
        workouts.fold<double>(0, (acc, w) => acc + w.totalVolume);
    final totalSets =
        workouts.fold<int>(0, (acc, w) => acc + w.totalSets);
    final totalReps =
        workouts.fold<int>(0, (acc, w) => acc + w.totalReps);

    return {
      'totalWorkouts': totalWorkouts,
      'totalVolume': totalVolume,
      'totalSets': totalSets,
      'totalReps': totalReps,
    };
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym101/models/user_profile.dart';
import 'package:gym101/models/workout.dart';
import 'package:gym101/models/personal_record.dart';
import 'package:gym101/services/gamification_service.dart';
import 'package:uuid/uuid.dart';

final firestoreServiceProvider =
    Provider<FirestoreService>((ref) => FirestoreService());

/// What finishing a workout earned, reported back so the UI can show it.
class WorkoutSaveResult {
  final int xpEarned;
  final int newXp;
  final int newLevel;
  final int newStreak;
  final bool leveledUp;

  const WorkoutSaveResult({
    required this.xpEarned,
    required this.newXp,
    required this.newLevel,
    required this.newStreak,
    required this.leveledUp,
  });
}

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final _uuid = const Uuid();

  // User Profile

  /// Returns the signed-in user's profile, creating it the first time.
  ///
  /// Safe to call on every sign-in and every app launch - an existing document
  /// is returned untouched, never reset. This is the only thing that puts a
  /// `users/{uid}` document in Firestore; without it the profile stream emits
  /// null forever and every XP, level, streak and total write is discarded.
  ///
  /// Runs in a transaction because registration races itself: Firebase reports
  /// the new user (and so triggers the profile stream) before
  /// `updateDisplayName` has run, so two creates can be in flight at once.
  /// [displayName] takes precedence over the Firebase user's own name and
  /// repairs a document that lost that race and was created without one.
  Future<UserProfile> ensureProfile(User user, {String? displayName}) async {
    final ref = _db.collection('users').doc(user.uid);
    final wanted = (displayName ?? user.displayName ?? '').trim();

    return _db.runTransaction<UserProfile>((tx) async {
      final snapshot = await tx.get(ref);
      final data = snapshot.data();

      if (snapshot.exists && data != null) {
        final existing = UserProfile.fromMap(data);
        if (wanted.isNotEmpty && existing.displayName.trim().isEmpty) {
          tx.update(ref, {'displayName': wanted});
          return existing.copyWith(displayName: wanted);
        }
        return existing;
      }

      final created = UserProfile(
        uid: user.uid,
        displayName: wanted,
        email: user.email ?? '',
        photoUrl: user.photoURL,
        createdAt: DateTime.now(),
      );
      tx.set(ref, created.toMap());
      return created;
    });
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

  /// Stores a finished workout and applies its rewards in one transaction.
  ///
  /// The workout document and the profile counters move together, so a failure
  /// leaves neither applied and the user is never charged a workout without
  /// the XP for it. Streak, XP and level are all derived from the profile read
  /// *inside* the transaction: computing them from a value fetched earlier
  /// loses updates whenever two sessions finish close together, and level in
  /// particular has to follow the transactional XP total to stay consistent.
  Future<WorkoutSaveResult> saveCompletedWorkout({
    required Workout workout,
    required bool completedPlanned,
    required bool newPR,
    required bool newMuscle,
  }) async {
    final workoutId = workout.id.isEmpty ? _uuid.v4() : workout.id;
    final workoutRef = _db.collection('workouts').doc(workoutId);
    final userRef = _db.collection('users').doc(workout.userId);
    final gamification = GamificationService();

    return _db.runTransaction<WorkoutSaveResult>((tx) async {
      // Every read must precede every write in a Firestore transaction.
      final snapshot = await tx.get(userRef);
      final data = snapshot.data();
      final profile = data != null ? UserProfile.fromMap(data) : null;

      final newStreak = gamification.calculateStreak(
        profile?.lastWorkoutAt,
        profile?.streakCount ?? 0,
      );
      final xpEarned = gamification.calculateWorkoutXP(
        completedPlanned: completedPlanned,
        newPR: newPR,
        streak: newStreak,
        newMuscle: newMuscle,
      );

      final previousLevel = profile?.level ?? 1;
      final newXp = (profile?.xp ?? 0) + xpEarned;
      final newLevel = gamification.calculateLevel(newXp);
      final completedAt = workout.completedAt ?? DateTime.now();

      final stored = Workout(
        id: workoutId,
        userId: workout.userId,
        name: workout.name,
        description: workout.description,
        exercises: workout.exercises,
        startedAt: workout.startedAt,
        completedAt: completedAt,
        totalVolume: workout.totalVolume,
        totalSets: workout.totalSets,
        xpEarned: xpEarned,
      );
      tx.set(workoutRef, stored.toMap());

      final profileUpdate = <String, dynamic>{
        'xp': newXp,
        'level': newLevel,
        'streakCount': newStreak,
        'totalWorkouts': (profile?.totalWorkouts ?? 0) + 1,
        'totalVolume': (profile?.totalVolume ?? 0) + workout.totalVolume,
        'totalSets': (profile?.totalSets ?? 0) + workout.totalSets,
        'totalReps': (profile?.totalReps ?? 0) + workout.totalReps,
        'lastWorkoutAt': completedAt.toIso8601String(),
      };

      if (snapshot.exists) {
        tx.update(userRef, profileUpdate);
      } else {
        // ensureProfile should have run already; merge rather than fail if not.
        tx.set(userRef, profileUpdate, SetOptions(merge: true));
      }

      return WorkoutSaveResult(
        xpEarned: xpEarned,
        newXp: newXp,
        newLevel: newLevel,
        newStreak: newStreak,
        leveledUp: newLevel > previousLevel,
      );
    });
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

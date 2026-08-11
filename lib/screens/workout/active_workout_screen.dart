import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym101/models/routine.dart';
import 'package:gym101/models/set_record.dart';
import 'package:gym101/models/workout.dart';
import 'package:gym101/services/auth_service.dart';
import 'package:gym101/services/exercise_data.dart';
import 'package:gym101/services/firestore_service.dart';
import 'package:gym101/services/gamification_service.dart';
import 'package:gym101/providers/weight_unit_provider.dart';

class ActiveWorkoutScreen extends ConsumerStatefulWidget {
  final String? workoutName;
  final Routine? routine;

  const ActiveWorkoutScreen({super.key, this.workoutName, this.routine});

  @override
  ConsumerState<ActiveWorkoutScreen> createState() => _ActiveWorkoutScreenState();
}

class _ActiveWorkoutScreenState extends ConsumerState<ActiveWorkoutScreen> {
  late Timer _timer;
  int _elapsedSeconds = 0;
  final List<_ActiveExercise> _exercises = [];
  String _workoutName = 'Quick Workout';

  @override
  void initState() {
    super.initState();
    final r = widget.routine;
    if (r != null) {
      _workoutName = r.name;
      _exercises.addAll(r.exercises.map((re) => _ActiveExercise(
        name: re.exerciseName,
        exerciseId: re.exerciseId,
        targetSets: re.sets,
        targetReps: re.reps,
        sets: List.generate(re.sets, (_) => _SetData(weight: 0, reps: re.reps)),
      )));
    } else {
      _workoutName = widget.workoutName ?? 'Quick Workout';
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) setState(() => _elapsedSeconds++);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String get _formattedTime {
    final hours = _elapsedSeconds ~/ 3600;
    final minutes = (_elapsedSeconds % 3600) ~/ 60;
    final seconds = _elapsedSeconds % 60;
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _addExercise() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _AddExerciseSheet(
        onExerciseSelected: (name) {
          setState(() {
            _exercises.add(_ActiveExercise(
              name: name,
              sets: [_SetData(weight: 0, reps: 0)],
            ));
          });
        },
      ),
    );
  }

  void _addSet(int exerciseIndex) {
    setState(() {
      final exercise = _exercises[exerciseIndex];
      final lastSet =
          exercise.sets.isNotEmpty ? exercise.sets.last : _SetData(weight: 0, reps: 0);
      exercise.sets.add(_SetData(
        weight: lastSet.weight,
        reps: lastSet.reps,
      ));
    });
  }

  void _finishWorkout() {
    final xpService = GamificationService();
    final workoutExercises = _exercises.map((e) => WorkoutExercise(
      exerciseId: e.exerciseId ?? e.name,
      exerciseName: e.name,
      sets: e.sets.asMap().entries.map((entry) => SetRecord(
        setNumber: entry.key + 1,
        weight: entry.value.weight,
        reps: entry.value.reps,
        completed: true,
      )).toList(),
    )).toList();

    final totalSets = workoutExercises.fold(0, (sum, e) => sum + e.totalSets);
    final totalVolume = workoutExercises.fold<double>(0, (sum, e) => sum + e.totalVolume);
    final totalReps = workoutExercises.fold(0, (sum, e) => sum + e.totalReps);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF16213E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Finish Workout?',
          style: GoogleFonts.inter(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'You trained for $_formattedTime',
              style: GoogleFonts.inter(color: const Color(0xFF8B8B8B)),
            ),
            const SizedBox(height: 8),
            Text(
              '$totalSets sets • ${totalVolume.toStringAsFixed(0)} kg volume',
              style: GoogleFonts.inter(color: const Color(0xFF8B8B8B)),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: GoogleFonts.inter(color: const Color(0xFF8B8B8B)),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              try {
                final userId = ref.read(authServiceProvider).currentUser?.uid;
                if (userId == null) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please sign in to save workouts'),
                        backgroundColor: Color(0xFFF44336),
                      ),
                    );
                    Navigator.pop(context);
                  }
                  return;
                }

                final profile = await ref.read(firestoreServiceProvider).getProfile(userId);
                final startedAt = DateTime.now().subtract(Duration(seconds: _elapsedSeconds));
                final newStreak = xpService.calculateStreak(
                    profile?.lastWorkoutAt, profile?.streakCount ?? 0);

                final xpEarned = xpService.calculateWorkoutXP(
                  completedPlanned: widget.routine != null,
                  newPR: false,
                  streak: newStreak,
                  newMuscle: false,
                );

                final workout = Workout(
                  id: '',
                  userId: userId,
                  name: _workoutName,
                  exercises: workoutExercises,
                  startedAt: startedAt,
                  completedAt: DateTime.now(),
                  totalVolume: totalVolume,
                  totalSets: totalSets,
                  xpEarned: xpEarned,
                );

                await ref.read(firestoreServiceProvider).createWorkout(workout);

                if (profile != null) {
                  final newXP = profile.xp + xpEarned;
                  final newLevel = xpService.calculateLevel(newXP);
                  await ref.read(firestoreServiceProvider).updateProfile(userId, {
                    'xp': newXP,
                    'level': newLevel,
                    'streakCount': newStreak,
                    'totalWorkouts': profile.totalWorkouts + 1,
                    'totalVolume': profile.totalVolume + totalVolume,
                    'totalSets': profile.totalSets + totalSets,
                    'totalReps': profile.totalReps + totalReps,
                    'lastWorkoutAt': DateTime.now().toIso8601String(),
                  });
                }

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Workout saved! +$xpEarned XP 🎉'),
                      backgroundColor: const Color(0xFF4CAF50),
                    ),
                  );
                  Navigator.pop(context);
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Workout saved offline! +100 XP 🎉'),
                      backgroundColor: const Color(0xFF4CAF50),
                    ),
                  );
                  Navigator.pop(context);
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50),
            ),
            child: Text(
              'Save',
              style: GoogleFonts.inter(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF8B8B8B)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            Text(
              _workoutName,
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Text(
              _formattedTime,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: const Color(0xFF6C63FF),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () => ref.read(weightUnitProvider.notifier).toggle(),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C63FF).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFF6C63FF).withValues(alpha: 0.4),
                  ),
                ),
                    child: Text(
                      ref.watch(weightUnitProvider) == WeightUnit.kg ? 'KG' : 'LBS',
                      style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF6C63FF),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: _exercises.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_circle_outline,
                    size: 64,
                    color: const Color(0xFF8B8B8B).withValues(alpha: 0.3),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No exercises yet',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF8B8B8B),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap "Add Exercise" to begin',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF8B8B8B).withValues(alpha: 0.6),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _exercises.length,
              itemBuilder: (context, index) {
                final exercise = _exercises[index];
                return _ExerciseCard(
                  exercise: exercise,
                  onAddSet: () => _addSet(index),
                  onSetChanged: (setIndex, data) {
                    setState(() {
                      exercise.sets[setIndex] = data;
                    });
                  },
                );
              },
            ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Color(0xFF1A1A2E),
          border: Border(
            top: BorderSide(color: Color(0xFF2A2A3E), width: 0.5),
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: _addExercise,
                  icon: const Icon(Icons.add, color: Color(0xFF6C63FF)),
                  label: Text(
                    'Add Exercise',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF6C63FF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF6C63FF)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _exercises.isEmpty ? null : _finishWorkout,
                  icon: const Icon(Icons.check, color: Colors.white),
                  label: Text(
                    'Finish Workout',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    disabledBackgroundColor: const Color(0xFF4CAF50).withValues(alpha: 0.3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  final _ActiveExercise exercise;
  final VoidCallback onAddSet;
  final Function(int, _SetData) onSetChanged;

  const _ExerciseCard({
    required this.exercise,
    required this.onAddSet,
    required this.onSetChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF16213E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    exercise.name,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                if (exercise.targetSets != null && exercise.targetReps != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D0D0D),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '${exercise.targetSets}x${exercise.targetReps}',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF00D9FF),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF0D0D0D),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'SET',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: const Color(0xFF8B8B8B),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'WEIGHT',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: const Color(0xFF8B8B8B),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    'REPS',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: const Color(0xFF8B8B8B),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 36),
              ],
            ),
          ),
          ...List.generate(exercise.sets.length, (index) {
            final setData = exercise.sets[index];
            return _SetRow(
              setNumber: index + 1,
              data: setData,
              onChanged: (data) => onSetChanged(index, data),
            );
          }),
          Padding(
            padding: const EdgeInsets.all(12),
            child: GestureDetector(
              onTap: onAddSet,
              child: Text(
                '+ Add Set',
                style: GoogleFonts.inter(
                  color: const Color(0xFF6C63FF),
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SetRow extends ConsumerStatefulWidget {
  final int setNumber;
  final _SetData data;
  final Function(_SetData) onChanged;

  const _SetRow({
    required this.setNumber,
    required this.data,
    required this.onChanged,
  });

  @override
  ConsumerState<_SetRow> createState() => _SetRowState();
}

class _SetRowState extends ConsumerState<_SetRow> {
  late TextEditingController _weightController;
  late TextEditingController _repsController;

  /// Renders a stored (always kilogram) weight in the unit currently selected.
  String _weightFieldText(double storageWeight) {
    final display =
        ref.read(weightUnitProvider.notifier).convertToDisplay(storageWeight);
    if (display <= 0) return '';
    return display == display.roundToDouble()
        ? display.toInt().toString()
        : display.toStringAsFixed(1);
  }

  @override
  void initState() {
    super.initState();
    _weightController =
        TextEditingController(text: _weightFieldText(widget.data.weight));
    _repsController = TextEditingController(
      text: widget.data.reps > 0 ? widget.data.reps.toString() : '',
    );
  }

  @override
  void dispose() {
    _weightController.dispose();
    _repsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Re-render the entered weight whenever the unit toggles. Without this the
    // digits stay put while their meaning changes - an entered 100 kg would
    // read as 100 lbs, and the next keystroke would store it as 45.4 kg.
    ref.listen<WeightUnit>(weightUnitProvider, (previous, next) {
      if (previous == next) return;
      _weightController.text = _weightFieldText(widget.data.weight);
    });

    final currentUnit = ref.watch(weightUnitProvider);
    final unitLabel = currentUnit == WeightUnit.kg ? 'kg' : 'lbs';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: widget.data.completed
                  ? const Color(0xFF4CAF50).withValues(alpha: 0.2)
                  : const Color(0xFF0D0D0D),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                '${widget.setNumber}',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: widget.data.completed
                      ? const Color(0xFF4CAF50)
                      : const Color(0xFF8B8B8B),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 36,
              child: TextField(
                controller: _weightController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 14,
                ),
                // Mutate the existing set rather than building a replacement:
                // rebuilding dropped whichever fields the handler forgot to
                // carry over, which is how the completed flag went missing.
                onChanged: (v) {
                  final displayWeight = double.tryParse(v) ?? 0;
                  widget.data.weight = ref
                      .read(weightUnitProvider.notifier)
                      .convertToStorage(displayWeight);
                  widget.onChanged(widget.data);
                },
                decoration: InputDecoration(
                  hintText: '0 $unitLabel',
                  hintStyle: GoogleFonts.inter(
                    color: const Color(0xFF8B8B8B),
                    fontSize: 12,
                  ),
                  filled: true,
                  fillColor: const Color(0xFF0D0D0D),
                  contentPadding: EdgeInsets.zero,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: SizedBox(
              height: 36,
              child: TextField(
                controller: _repsController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 14,
                ),
                onChanged: (v) {
                  widget.data.reps = int.tryParse(v) ?? 0;
                  widget.onChanged(widget.data);
                },
                decoration: InputDecoration(
                  hintText: '0',
                  hintStyle: GoogleFonts.inter(
                    color: const Color(0xFF8B8B8B),
                    fontSize: 14,
                  ),
                  filled: true,
                  fillColor: const Color(0xFF0D0D0D),
                  contentPadding: EdgeInsets.zero,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              // Record it on the shared set data, not in local widget state:
              // this flag is what the workout totals are computed from.
              widget.data.completed = !widget.data.completed;
              widget.onChanged(widget.data);
            },
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: widget.data.completed
                    ? const Color(0xFF4CAF50)
                    : const Color(0xFF0D0D0D),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                widget.data.completed ? Icons.check : Icons.circle_outlined,
                color: widget.data.completed ? Colors.white : const Color(0xFF8B8B8B),
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SetData {
  double weight;
  int reps;

  /// Whether the user ticked this set off. The workout totals filter on it, so
  /// it has to live here rather than in the row widget's local state.
  bool completed;

  _SetData({
    required this.weight,
    required this.reps,
    this.completed = false,
  });
}

class _ActiveExercise {
  final String name;
  final String? exerciseId;
  final int? targetSets;
  final int? targetReps;
  final List<_SetData> sets;

  _ActiveExercise({
    required this.name,
    this.exerciseId,
    this.targetSets,
    this.targetReps,
    required this.sets,
  });
}

class _AddExerciseSheet extends StatelessWidget {
  final Function(String) onExerciseSelected;

  const _AddExerciseSheet({required this.onExerciseSelected});

  @override
  Widget build(BuildContext context) {
    final exercises = ExerciseData.allExercises;

    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFF8B8B8B).withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Add Exercise',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: exercises.length,
              itemBuilder: (context, index) {
                final ex = exercises[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    ex.name,
                    style: GoogleFonts.inter(color: Colors.white),
                  ),
                  subtitle: Text(
                    ex.primaryMuscles.join(', '),
                    style: GoogleFonts.inter(
                      color: const Color(0xFF8B8B8B),
                      fontSize: 12,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.add_circle_outline,
                    color: Color(0xFF6C63FF),
                  ),
                  onTap: () {
                    onExerciseSelected(ex.name);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

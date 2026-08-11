import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym101/models/routine.dart';
import 'package:gym101/providers/routine_provider.dart';
import 'package:gym101/services/exercise_data.dart';

class CreateRoutineScreen extends ConsumerStatefulWidget {
  const CreateRoutineScreen({super.key});

  @override
  ConsumerState<CreateRoutineScreen> createState() =>
      _CreateRoutineScreenState();
}

class _CreateRoutineScreenState extends ConsumerState<CreateRoutineScreen> {
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _exercises = <RoutineExercise>[];
  String _selectedDifficulty = 'Beginner';

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _addExercise() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _ExercisePicker(
        onSelected: (exercise) {
          setState(() {
            _exercises.add(RoutineExercise(
              exerciseId: exercise.id,
              exerciseName: exercise.name,
              sets: 3,
              reps: 10,
              restTimeMinutes: 1.0,
            ));
          });
        },
      ),
    );
  }

  void _editExercise(int index) {
    final exercise = _exercises[index];
    showDialog(
      context: context,
      builder: (context) => _SetRepsDialog(
        exerciseName: exercise.exerciseName,
        initialSets: exercise.sets,
        initialReps: exercise.reps,
        // Mutate the instance instead of writing back to the captured index:
        // the row may have been dragged elsewhere while the dialog was open,
        // and reusing the same object keeps its ObjectKey stable.
        onSave: (sets, reps) {
          setState(() {
            exercise.sets = sets;
            exercise.reps = reps;
          });
        },
      ),
    );
  }

  void _saveRoutine() {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a routine name')),
      );
      return;
    }

    if (_exercises.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one exercise')),
      );
      return;
    }

    ref.read(routineProvider.notifier).createCustomRoutine(
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim().isNotEmpty
              ? _descriptionController.text.trim()
              : null,
          exercises: _exercises,
          difficulty: _selectedDifficulty,
        );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_nameController.text.trim()} created!'),
        backgroundColor: const Color(0xFF4CAF50),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Create Routine',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              style: GoogleFonts.inter(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Routine Name (e.g. Push Day)',
                hintStyle:
                    GoogleFonts.inter(color: const Color(0xFF8B8B8B)),
                filled: true,
                fillColor: const Color(0xFF1A1A2E),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descriptionController,
              maxLines: 2,
              style: GoogleFonts.inter(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Description (optional)',
                hintStyle:
                    GoogleFonts.inter(color: const Color(0xFF8B8B8B)),
                filled: true,
                fillColor: const Color(0xFF1A1A2E),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  'Difficulty:',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF8B8B8B),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(width: 12),
                _DiffChip(
                  label: 'Beginner',
                  selected: _selectedDifficulty == 'Beginner',
                  onTap: () =>
                      setState(() => _selectedDifficulty = 'Beginner'),
                ),
                const SizedBox(width: 6),
                _DiffChip(
                  label: 'Intermediate',
                  selected: _selectedDifficulty == 'Intermediate',
                  onTap: () => setState(
                      () => _selectedDifficulty = 'Intermediate'),
                ),
                const SizedBox(width: 6),
                _DiffChip(
                  label: 'Advanced',
                  selected: _selectedDifficulty == 'Advanced',
                  onTap: () =>
                      setState(() => _selectedDifficulty = 'Advanced'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Exercises (${_exercises.length})',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                GestureDetector(
                  onTap: _addExercise,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C63FF).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.add,
                            color: Color(0xFF6C63FF), size: 16),
                        const SizedBox(width: 4),
                        Text(
                          'Add Exercise',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: const Color(0xFF6C63FF),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_exercises.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: const Color(0xFF16213E),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Icon(Icons.add_circle_outline,
                        size: 36,
                        color: const Color(0xFF8B8B8B).withValues(alpha: 0.3)),
                    const SizedBox(height: 8),
                    Text(
                      'Tap "Add Exercise" to build your routine',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF8B8B8B),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              )
            else
              ReorderableListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _exercises.length,
                // onReorderItem reports a newIndex already adjusted for the
                // removed item, so this body needs no further correction. The
                // obsolete onReorder callback did not, and the adjustment was
                // missing here, which sent downward drags one slot too far.
                onReorderItem: (oldIndex, newIndex) {
                  setState(() {
                    final item = _exercises.removeAt(oldIndex);
                    _exercises.insert(newIndex, item);
                  });
                },
                itemBuilder: (context, index) {
                  final ex = _exercises[index];
                  return Container(
                    // Keyed on object identity rather than position: the same
                    // exercise may appear twice in one routine, and an
                    // index-based key changes the moment a row is dragged.
                    key: ObjectKey(ex),
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF16213E),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      leading: GestureDetector(
                        onTap: () => _editExercise(index),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: const Color(0xFF6C63FF)
                                .withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              '${ex.sets}x${ex.reps}',
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF6C63FF),
                              ),
                            ),
                          ),
                        ),
                      ),
                      title: Text(
                        ex.exerciseName,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      subtitle: Text(
                        '${ex.sets} sets \u00d7 ${ex.reps} reps',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: const Color(0xFF8B8B8B),
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.close,
                            color: Color(0xFF8B8B8B), size: 18),
                        onPressed: () {
                          setState(() => _exercises.removeAt(index));
                        },
                      ),
                    ),
                  );
                },
              ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _saveRoutine,
                icon: const Icon(Icons.save, color: Colors.white),
                label: Text(
                  'Save Routine',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _DiffChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _DiffChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF6C63FF)
              : const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            color:
                selected ? Colors.white : const Color(0xFF8B8B8B),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _ExercisePicker extends StatelessWidget {
  final Function(dynamic) onSelected;

  const _ExercisePicker({required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final exercises = ExerciseData.allExercises;

    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      padding: const EdgeInsets.all(24),
      child: Column(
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
            'Choose Exercise',
            style: GoogleFonts.inter(
              fontSize: 18,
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
                    onSelected(ex);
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

class _SetRepsDialog extends StatefulWidget {
  final String exerciseName;
  final int initialSets;
  final int initialReps;
  final Function(int sets, int reps) onSave;

  const _SetRepsDialog({
    required this.exerciseName,
    required this.initialSets,
    required this.initialReps,
    required this.onSave,
  });

  @override
  State<_SetRepsDialog> createState() => _SetRepsDialogState();
}

class _SetRepsDialogState extends State<_SetRepsDialog> {
  late TextEditingController _setsController;
  late TextEditingController _repsController;

  @override
  void initState() {
    super.initState();
    _setsController =
        TextEditingController(text: widget.initialSets.toString());
    _repsController =
        TextEditingController(text: widget.initialReps.toString());
  }

  @override
  void dispose() {
    _setsController.dispose();
    _repsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF16213E),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Text(
        widget.exerciseName,
        style: GoogleFonts.inter(
          color: Colors.white,
          fontSize: 16,
        ),
      ),
      content: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Sets',
                  style: GoogleFonts.inter(color: const Color(0xFF8B8B8B)),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _setsController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(color: Colors.white),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xFF0D0D0D),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Reps',
                  style: GoogleFonts.inter(color: const Color(0xFF8B8B8B)),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _repsController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(color: Colors.white),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xFF0D0D0D),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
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
          onPressed: () {
            final sets = int.tryParse(_setsController.text) ?? 3;
            final reps = int.tryParse(_repsController.text) ?? 10;
            widget.onSave(sets, reps);
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6C63FF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            'Save',
            style: GoogleFonts.inter(color: Colors.white),
          ),
        ),
      ],
    );
  }
}

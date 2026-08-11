import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym101/models/routine.dart';
import 'package:gym101/services/default_routines.dart';
import 'package:uuid/uuid.dart';

final routineProvider =
    StateNotifierProvider<RoutineNotifier, List<Routine>>((ref) {
  return RoutineNotifier();
});

class RoutineNotifier extends StateNotifier<List<Routine>> {
  static const _uuid = Uuid();

  RoutineNotifier() : super([]) {
    _loadDefaults();
  }

  void _loadDefaults() {
    final defaults = DefaultRoutines.all;
    state = [...defaults];
  }

  List<Routine> get defaults =>
      state.where((r) => r.isDefault).toList();

  List<Routine> get custom =>
      state.where((r) => !r.isDefault).toList();

  List<Routine> getByCategory(String category) =>
      state.where((r) => r.category == category).toList();

  Routine? getById(String id) {
    try {
      return state.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  void addRoutine(Routine routine) {
    state = [...state, routine];
  }

  void updateRoutine(String id, Routine updated) {
    state = state.map((r) => r.id == id ? updated : r).toList();
  }

  void deleteRoutine(String id) {
    state = state.where((r) => r.id != id).toList();
  }

  Routine createCustomRoutine({
    required String name,
    String? description,
    List<RoutineExercise> exercises = const [],
    String? category,
    String? difficulty,
  }) {
    final routine = Routine(
      id: _uuid.v4(),
      name: name,
      description: description,
      exercises: exercises,
      isDefault: false,
      category: category ?? 'Custom',
      difficulty: difficulty,
      createdAt: DateTime.now(),
      lastUsedAt: DateTime.now(),
    );
    addRoutine(routine);
    return routine;
  }

  void addExerciseToRoutine(String routineId, RoutineExercise exercise) {
    final routine = getById(routineId);
    if (routine != null) {
      final updated = routine.copyWith(
        exercises: [...routine.exercises, exercise],
      );
      updateRoutine(routineId, updated);
    }
  }

  void removeExerciseFromRoutine(String routineId, int index) {
    final routine = getById(routineId);
    if (routine != null) {
      final exercises = [...routine.exercises];
      exercises.removeAt(index);
      final updated = routine.copyWith(exercises: exercises);
      updateRoutine(routineId, updated);
    }
  }

  void markRoutineUsed(String routineId) {
    final routine = getById(routineId);
    if (routine != null) {
      final updated = routine.copyWith(lastUsedAt: DateTime.now());
      updateRoutine(routineId, updated);
    }
  }
}

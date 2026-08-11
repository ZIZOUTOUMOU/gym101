import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym101/models/routine.dart';
import 'package:gym101/providers/routine_provider.dart';
import 'package:gym101/screens/workout/active_workout_screen.dart';
import 'package:gym101/screens/workout/create_routine_screen.dart';

class WorkoutListScreen extends ConsumerWidget {
  const WorkoutListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final routines = ref.watch(routineProvider);
    final defaults = routines.where((r) => r.isDefault).toList();
    final custom = routines.where((r) => !r.isDefault).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Workout Splits',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              icon: const Icon(Icons.add_circle_outline,
                  color: Color(0xFF6C63FF)),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CreateRoutineScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: routines.isEmpty
          ? _EmptyState()
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (custom.isNotEmpty) ...[
                  Text(
                    'My Routines',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...custom.map((r) => _RoutineCard(routine: r)),
                  const SizedBox(height: 24),
                ],
                Text(
                  'Beginner Splits',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Pre-built routines to get you started',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF8B8B8B),
                  ),
                ),
                const SizedBox(height: 12),
                ...defaults.map((r) => _RoutineCard(routine: r)),
                const SizedBox(height: 32),
              ],
            ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.fitness_center,
              size: 64,
              color: const Color(0xFF8B8B8B).withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No Workouts Yet',
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Choose a beginner split or create\nyour own routine',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                color: const Color(0xFF8B8B8B),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CreateRoutineScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.add, color: Colors.white),
              label: Text(
                'Create Routine',
                style: GoogleFonts.inter(
                    color: Colors.white, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C63FF),
                padding: const EdgeInsets.symmetric(
                    horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoutineCard extends ConsumerWidget {
  final Routine routine;

  const _RoutineCard({required this.routine});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF16213E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF6C63FF).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _routineIcon(routine.name),
                    color: const Color(0xFF6C63FF),
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        routine.name,
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            '${routine.exercises.length} exercises',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: const Color(0xFF8B8B8B),
                            ),
                          ),
                          if (routine.difficulty != null) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 1),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0D0D0D),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                routine.difficulty!,
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  color: const Color(0xFF8B8B8B),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (routine.description != null && routine.description!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  routine.description!,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF8B8B8B),
                    height: 1.4,
                  ),
                ),
              ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  '${routine.totalVolume} total sets',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: const Color(0xFF8B8B8B),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  height: 36,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ref
                          .read(routineProvider.notifier)
                          .markRoutineUsed(routine.id);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ActiveWorkoutScreen(
                            routine: routine,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.play_arrow, size: 16),
                    label: Text(
                      'Start',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C63FF),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _routineIcon(String name) {
    final n = name.toLowerCase();
    if (n.contains('push')) return Icons.arrow_upward;
    if (n.contains('pull')) return Icons.arrow_downward;
    if (n.contains('leg')) return Icons.directions_walk;
    if (n.contains('upper')) return Icons.accessibility_new;
    if (n.contains('lower')) return Icons.south;
    if (n.contains('full')) return Icons.brightness_auto;
    if (n.contains('chest')) return Icons.fitness_center;
    if (n.contains('back')) return Icons.fitness_center;
    if (n.contains('arm')) return Icons.fitness_center;
    return Icons.fitness_center;
  }
}

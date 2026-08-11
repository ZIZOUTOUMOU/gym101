import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:gym101/models/exercise.dart';
import 'package:gym101/services/muscle_image_service.dart';
import 'package:gym101/providers/weight_unit_provider.dart';

class ExerciseDetailScreen extends ConsumerWidget {
  final Exercise exercise;

  const ExerciseDetailScreen({super.key, required this.exercise});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unitState = ref.watch(weightUnitProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          exercise.name,
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () => ref.read(weightUnitProvider.notifier).toggle(),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C63FF).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFF6C63FF).withValues(alpha: 0.4),
                  ),
                ),
                child: Text(
                  unitState == WeightUnit.kg ? 'KG' : 'LBS',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF6C63FF),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                color: const Color(0xFF16213E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: MuscleImageService.getMuscleDiagramUrl(
                    primaryMuscles: exercise.primaryMuscles,
                    secondaryMuscles: exercise.secondaryMuscles,
                    view: 'dual',
                    size: 'large',
                  ),
                  fit: BoxFit.contain,
                  placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF6C63FF),
                    ),
                  ),
                  errorWidget: (context, url, error) => const Center(
                    child: Icon(
                      Icons.fitness_center,
                      size: 48,
                      color: Color(0xFF8B8B8B),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: const Color(0xFF16213E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: MuscleImageService.getExerciseGifUrl(exercise.name),
                  fit: BoxFit.contain,
                  placeholder: (context, url) => const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          color: Color(0xFF6C63FF),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Loading exercise demo...',
                          style: TextStyle(color: Color(0xFF8B8B8B)),
                        ),
                      ],
                    ),
                  ),
                  errorWidget: (context, url, error) => const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.play_circle_outline,
                          size: 40,
                          color: Color(0xFF8B8B8B),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Demo not available',
                          style: TextStyle(
                            color: Color(0xFF8B8B8B),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _InfoChip(
                  label: exercise.equipment,
                  icon: Icons.fitness_center,
                ),
                const SizedBox(width: 8),
                _InfoChip(
                  label: exercise.difficulty,
                  icon: Icons.signal_cellular_alt,
                  color: _difficultyColor(exercise.difficulty),
                ),
                const SizedBox(width: 8),
                _InfoChip(
                  label: exercise.category,
                  icon: Icons.category_outlined,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'About',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              exercise.description,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: const Color(0xFFB0B0B0),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            if (exercise.instructions != null) ...[
              Text(
                'Instructions',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              _InstructionsBlock(instructions: exercise.instructions!),
              const SizedBox(height: 20),
            ],
            Text(
              'Muscles Worked',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            if (exercise.muscleActivation != null) ...[
              ...exercise.muscleActivation!.entries.map((e) {
                final isPrimary = exercise.primaryMuscles.contains(e.key);
                return _MuscleActivationBar(
                  name: e.key,
                  percentage: e.value,
                  isPrimary: isPrimary,
                );
              }),
            ] else ...[
              if (exercise.primaryMuscles.isNotEmpty) ...[
                Text(
                  'Primary',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6C63FF),
                  ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: exercise.primaryMuscles
                      .map((m) => _MuscleTag(name: m, isPrimary: true))
                      .toList(),
                ),
                const SizedBox(height: 12),
              ],
              if (exercise.secondaryMuscles.isNotEmpty) ...[
                Text(
                  'Secondary',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFFF6584),
                  ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: exercise.secondaryMuscles
                      .map((m) => _MuscleTag(name: m, isPrimary: false))
                      .toList(),
                ),
              ],
            ],
            if (exercise.commonMistakes != null &&
                exercise.commonMistakes!.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(
                'Common Mistakes',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFFF44336),
                ),
              ),
              const SizedBox(height: 8),
              ...exercise.commonMistakes!.map((mistake) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.cancel_outlined,
                            color: Color(0xFFF44336), size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            mistake,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: const Color(0xFFB0B0B0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
            ],
            if (exercise.tips != null && exercise.tips!.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(
                'Tips',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF4CAF50),
                ),
              ),
              const SizedBox(height: 8),
              ...exercise.tips!.map((tip) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check_circle_outline,
                            color: Color(0xFF4CAF50), size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            tip,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: const Color(0xFFB0B0B0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
            ],
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Color _difficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Beginner':
        return const Color(0xFF4CAF50);
      case 'Intermediate':
        return const Color(0xFFFF9800);
      case 'Advanced':
        return const Color(0xFFF44336);
      default:
        return const Color(0xFF8B8B8B);
    }
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color? color;

  const _InfoChip({
    required this.label,
    required this.icon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final chipColor = color ?? const Color(0xFF8B8B8B);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: chipColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: chipColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: chipColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _InstructionsBlock extends StatelessWidget {
  final String instructions;

  const _InstructionsBlock({required this.instructions});

  @override
  Widget build(BuildContext context) {
    final steps =
        instructions.split('\n').where((s) => s.trim().isNotEmpty).toList();
    return Column(
      children: List.generate(steps.length, (i) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: const Color(0xFF6C63FF).withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${i + 1}',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF6C63FF),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  steps[i].trim(),
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: const Color(0xFFB0B0B0),
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _MuscleActivationBar extends StatelessWidget {
  final String name;
  final double percentage;
  final bool isPrimary;

  const _MuscleActivationBar({
    required this.name,
    required this.percentage,
    required this.isPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: isPrimary
                          ? const Color(0xFF6C63FF)
                          : const Color(0xFFFF6584),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    name,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight:
                          isPrimary ? FontWeight.w600 : FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Text(
                '${percentage.toInt()}%',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isPrimary
                      ? const Color(0xFF6C63FF)
                      : const Color(0xFFFF6584),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: const Color(0xFF1A1A2E),
              valueColor: AlwaysStoppedAnimation(
                isPrimary
                    ? const Color(0xFF6C63FF)
                    : const Color(0xFFFF6584),
              ),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}

class _MuscleTag extends StatelessWidget {
  final String name;
  final bool isPrimary;

  const _MuscleTag({required this.name, required this.isPrimary});

  @override
  Widget build(BuildContext context) {
    final color =
        isPrimary ? const Color(0xFF6C63FF) : const Color(0xFFFF6584);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        name,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}

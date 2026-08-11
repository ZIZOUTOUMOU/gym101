import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:gym101/models/workout.dart';
import 'package:gym101/providers/user_profile_provider.dart';
import 'package:gym101/providers/weight_unit_provider.dart';
import 'package:gym101/services/auth_service.dart';
import 'package:gym101/services/firestore_service.dart';

class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key});

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends ConsumerState<ProgressScreen> {
  List<Workout> _workouts = [];

  @override
  void initState() {
    super.initState();
    _loadWorkouts();
  }

  Future<void> _loadWorkouts() async {
    final userId = ref.read(authServiceProvider).currentUser?.uid;
    if (userId == null) return;
    try {
      final workouts = await ref.read(firestoreServiceProvider).getWorkouts(userId);
      if (mounted) {
        setState(() => _workouts = workouts);
      }
    } catch (_) {
      // Firestore not available yet
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(userProfileProvider);
    final profile = profileAsync.valueOrNull;
    final unitNotifier = ref.watch(weightUnitProvider.notifier);

    final totalWorkouts = profile?.totalWorkouts ?? _workouts.length;
    final totalVolume = profile?.totalVolume ??
        _workouts.fold<double>(0, (sum, w) => sum + w.totalVolume);
    final totalSets = profile?.totalSets ??
        _workouts.fold<int>(0, (sum, w) => sum + w.totalSets);
    final totalReps = profile?.totalReps ??
        _workouts.fold<int>(0, (sum, w) => sum + w.totalReps);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Text(
              'Progress',
              style: GoogleFonts.inter(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                _SummaryCard(
                  title: 'Total Workouts',
                  value: '$totalWorkouts',
                  icon: Icons.fitness_center,
                  color: const Color(0xFF6C63FF),
                ),
                const SizedBox(width: 12),
                _SummaryCard(
                  title: 'Total Volume',
                  value: unitNotifier.formatWeight(totalVolume),
                  icon: Icons.monitor_weight_outlined,
                  color: const Color(0xFFFF6584),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _SummaryCard(
                  title: 'Total Sets',
                  value: '$totalSets',
                  icon: Icons.repeat,
                  color: const Color(0xFF00D9FF),
                ),
                const SizedBox(width: 12),
                _SummaryCard(
                  title: 'Total Reps',
                  value: '$totalReps',
                  icon: Icons.fitness_center,
                  color: const Color(0xFFFF9800),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _VolumeChart(workouts: _workouts),
            const SizedBox(height: 16),
            _FrequencyChart(workouts: _workouts),
            const SizedBox(height: 16),
            _PRList(workouts: _workouts),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF16213E),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 12),
            Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: const Color(0xFF8B8B8B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VolumeChart extends StatelessWidget {
  final List<Workout> workouts;
  const _VolumeChart({required this.workouts});

  @override
  Widget build(BuildContext context) {
    final dailyVolumes = <String, double>{};
    for (final w in workouts) {
      if (w.completedAt == null) continue;
      final key =
          '${w.completedAt!.year}-${w.completedAt!.month.toString().padLeft(2, '0')}-${w.completedAt!.day.toString().padLeft(2, '0')}';
      dailyVolumes[key] = (dailyVolumes[key] ?? 0) + w.totalVolume;
    }

    final sortedDays = dailyVolumes.keys.toList()..sort();
    final last7 = sortedDays.length > 7 ? sortedDays.sublist(sortedDays.length - 7) : sortedDays;

    final maxVol = last7.isEmpty ? 1.0 : last7.map((d) => dailyVolumes[d]!).reduce((a, b) => a > b ? a : b);

    final spots = last7.asMap().entries.map((e) =>
        FlSpot(e.key.toDouble(), dailyVolumes[e.value] ?? 0)).toList();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF16213E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Volume Over Time',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Last ${last7.length} workouts',
            style: GoogleFonts.inter(
              fontSize: 11,
              color: const Color(0xFF8B8B8B),
            ),
          ),
          const SizedBox(height: 16),
          if (spots.length < 2)
            SizedBox(
              height: 160,
              child: Center(
                child: Text(
                  'Complete more workouts to see your volume trend',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF8B8B8B).withValues(alpha: 0.5),
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            SizedBox(
              height: 160,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: maxVol / 4,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: const Color(0xFF2A2A3E),
                      strokeWidth: 1,
                    ),
                  ),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) => Text(
                          value >= 1000
                              ? '${(value / 1000).toStringAsFixed(0)}k'
                              : value.toInt().toString(),
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: const Color(0xFF8B8B8B),
                          ),
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 24,
                        getTitlesWidget: (value, meta) {
                          final idx = value.toInt();
                          if (idx < 0 || idx >= last7.length) {
                            return const SizedBox.shrink();
                          }
                          final parts = last7[idx].split('-');
                          final label = parts.length >= 3 ? '${parts[1]}/${parts[2]}' : '';
                          return Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              label,
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: const Color(0xFF8B8B8B),
                              ),
                            ),
                          );
                        },
                        interval: 1,
                      ),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  minX: 0,
                  maxX: last7.length > 1 ? (last7.length - 1).toDouble() : 1,
                  minY: 0,
                  maxY: maxVol * 1.15,
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      color: const Color(0xFF6C63FF),
                      barWidth: 2.5,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) =>
                            FlDotCirclePainter(
                          radius: 3,
                          color: const Color(0xFF6C63FF),
                          strokeWidth: 1.5,
                          strokeColor: const Color(0xFF0D0D0D),
                        ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        color: const Color(0xFF6C63FF).withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _FrequencyChart extends StatelessWidget {
  final List<Workout> workouts;
  const _FrequencyChart({required this.workouts});

  static const _dayLabels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    final weeklyCounts = List<int>.filled(7, 0);
    for (final w in workouts) {
      if (w.startedAt == null) continue;
      final day = w.startedAt!.weekday - 1;
      weeklyCounts[day]++;
    }

    final maxCount = weeklyCounts.reduce((a, b) => a > b ? a : b);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF16213E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Workout Frequency',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Workouts by day of week',
            style: GoogleFonts.inter(
              fontSize: 11,
              color: const Color(0xFF8B8B8B),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 160,
            child: BarChart(
              BarChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: maxCount > 0 ? (maxCount / 4).ceilToDouble().clamp(1, 999) : 1,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: const Color(0xFF2A2A3E),
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 24,
                      getTitlesWidget: (value, meta) => Text(
                        value.toInt().toString(),
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          color: const Color(0xFF8B8B8B),
                        ),
                      ),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 24,
                      getTitlesWidget: (value, meta) {
                        final idx = value.toInt();
                        if (idx < 0 || idx >= 7) {
                          return const SizedBox.shrink();
                        }
                        return Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            _dayLabels[idx],
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              color: const Color(0xFF8B8B8B),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minY: 0,
                maxY: maxCount > 0 ? maxCount * 1.25 : 4,
                barGroups: List.generate(7, (i) => BarChartGroupData(
                  x: i,
                  barRods: [
                    BarChartRodData(
                      toY: weeklyCounts[i].toDouble(),
                      color: const Color(0xFF00D9FF),
                      width: 18,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(4),
                        topRight: Radius.circular(4),
                      ),
                    ),
                  ],
                )),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PRList extends StatelessWidget {
  final List<Workout> workouts;
  const _PRList({required this.workouts});

  @override
  Widget build(BuildContext context) {
    final exerciseMaxWeight = <String, double>{};
    final exerciseMaxVolume = <String, double>{};

    for (final w in workouts) {
      for (final ex in w.exercises) {
        final currentMax = exerciseMaxWeight[ex.exerciseName] ?? 0;
        if (ex.maxWeight > currentMax) {
          exerciseMaxWeight[ex.exerciseName] = ex.maxWeight;
        }
        if (ex.totalVolume > (exerciseMaxVolume[ex.exerciseName] ?? 0)) {
          exerciseMaxVolume[ex.exerciseName] = ex.totalVolume;
        }
      }
    }

    final topPRs = exerciseMaxWeight.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    if (topPRs.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF16213E),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personal Records',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                'Complete workouts to see your PRs',
                style: GoogleFonts.inter(
                  color: const Color(0xFF8B8B8B).withValues(alpha: 0.5),
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF16213E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Personal Records',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          ...List.generate(topPRs.length > 5 ? 5 : topPRs.length, (i) {
            final entry = topPRs[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C63FF).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Icon(Icons.emoji_events,
                          color: Color(0xFF6C63FF), size: 18),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      entry.key,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Text(
                    '${entry.value.toStringAsFixed(0)} kg',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF00D9FF),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

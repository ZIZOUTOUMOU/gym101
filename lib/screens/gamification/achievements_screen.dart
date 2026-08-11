import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym101/models/achievement.dart';
import 'package:gym101/providers/user_profile_provider.dart';
import 'package:gym101/services/gamification_service.dart';

class AchievementsScreen extends ConsumerWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(userProfileProvider);
    final profile = profileAsync.valueOrNull;

    final xpService = GamificationService();
    final unlockedIds = profile != null
        ? xpService.checkAchievements(
            totalWorkouts: profile.totalWorkouts,
            totalSets: profile.totalSets,
            streak: profile.streakCount,
            lastWorkoutTime: profile.lastWorkoutAt,
          ).map((a) => a.id).toSet()
        : <String>{};

    final achievements = Achievement.allAchievements;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Achievements',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          if (profile != null)
            Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF16213E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C63FF).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        '${unlockedIds.length}/${achievements.length}',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF6C63FF),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${unlockedIds.length} / ${achievements.length} Unlocked',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: achievements.isEmpty
                                ? 0
                                : unlockedIds.length / achievements.length,
                            backgroundColor: const Color(0xFF0D0D0D),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFF6C63FF)),
                            minHeight: 6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: achievements.length,
              itemBuilder: (context, index) {
                final achievement = achievements[index];
                final unlocked = unlockedIds.contains(achievement.id);
                return _AchievementCard(
                  achievement: achievement,
                  unlocked: unlocked,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _AchievementCard extends StatelessWidget {
  final Achievement achievement;
  final bool unlocked;

  const _AchievementCard({
    required this.achievement,
    required this.unlocked,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: unlocked
            ? const Color(0xFF6C63FF).withValues(alpha: 0.1)
            : const Color(0xFF16213E),
        borderRadius: BorderRadius.circular(16),
        border: unlocked
            ? Border.all(color: const Color(0xFF6C63FF).withValues(alpha: 0.3))
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: unlocked
                  ? const Color(0xFF6C63FF).withValues(alpha: 0.2)
                  : const Color(0xFF0D0D0D),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                achievement.icon,
                style: TextStyle(
                  fontSize: 24,
                  color: unlocked ? null : Colors.grey,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  achievement.name,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  achievement.description,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF8B8B8B),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: unlocked
                  ? const Color(0xFF4CAF50).withValues(alpha: 0.15)
                  : const Color(0xFF0D0D0D),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '+${achievement.xpReward} XP',
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: unlocked
                    ? const Color(0xFF4CAF50)
                    : const Color(0xFF8B8B8B),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

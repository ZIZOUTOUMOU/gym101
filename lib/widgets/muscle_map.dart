import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MuscleMapWidget extends StatelessWidget {
  final List<String> primaryMuscles;
  final List<String> secondaryMuscles;
  final Map<String, double>? muscleActivation;
  final double height;

  const MuscleMapWidget({
    super.key,
    required this.primaryMuscles,
    required this.secondaryMuscles,
    this.muscleActivation,
    this.height = 300,
  });

  Color _muscleColor(String muscle) {
    final isPrimary = primaryMuscles.contains(muscle);
    final isSecondary = secondaryMuscles.contains(muscle);

    if (muscleActivation != null && muscleActivation!.containsKey(muscle)) {
      final pct = muscleActivation![muscle]!;
      if (pct >= 60) return const Color(0xFF6C63FF);
      if (pct >= 30) return const Color(0xFF9C96FF);
      return const Color(0xFFCDC8FF);
    }

    if (isPrimary) return const Color(0xFF6C63FF);
    if (isSecondary) return const Color(0xFFFF6584);
    return const Color(0xFF2A2A3E);
  }

  double _muscleOpacity(String muscle) {
    if (muscleActivation != null && muscleActivation!.containsKey(muscle)) {
      return (muscleActivation![muscle]! / 100).clamp(0.3, 1.0);
    }
    if (primaryMuscles.contains(muscle)) return 1.0;
    if (secondaryMuscles.contains(muscle)) return 0.6;
    return 0.15;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(180, height),
            painter: _BodyPainter(
              primaryMuscles: primaryMuscles,
              secondaryMuscles: secondaryMuscles,
              muscleActivation: muscleActivation,
              muscleColor: _muscleColor,
              muscleOpacity: _muscleOpacity,
            ),
          ),
          Positioned(
            bottom: 8,
            left: 0,
            right: 0,
            child: _Legend(
              primaryMuscles: primaryMuscles,
              secondaryMuscles: secondaryMuscles,
              muscleActivation: muscleActivation,
              muscleColor: _muscleColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final List<String> primaryMuscles;
  final List<String> secondaryMuscles;
  final Map<String, double>? muscleActivation;
  final Color Function(String) muscleColor;

  const _Legend({
    required this.primaryMuscles,
    required this.secondaryMuscles,
    required this.muscleActivation,
    required this.muscleColor,
  });

  @override
  Widget build(BuildContext context) {
    final allMuscles = [...primaryMuscles, ...secondaryMuscles];
    if (allMuscles.isEmpty) return const SizedBox();

    return Wrap(
      spacing: 8,
      runSpacing: 4,
      alignment: WrapAlignment.center,
      children: allMuscles.map((muscle) {
        final pct = muscleActivation?[muscle];
        final isPrimary = primaryMuscles.contains(muscle);
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: muscleColor(muscle).withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: muscleColor(muscle).withValues(alpha: 0.4),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: muscleColor(muscle),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '$muscle${pct != null ? ' ${pct.toInt()}%' : ''}',
                style: GoogleFonts.inter(
                  fontSize: 10,
                  color: Colors.white,
                  fontWeight: isPrimary ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _BodyPainter extends CustomPainter {
  final List<String> primaryMuscles;
  final List<String> secondaryMuscles;
  final Map<String, double>? muscleActivation;
  final Color Function(String) muscleColor;
  final double Function(String) muscleOpacity;

  _BodyPainter({
    required this.primaryMuscles,
    required this.secondaryMuscles,
    required this.muscleActivation,
    required this.muscleColor,
    required this.muscleOpacity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;

    final bodyPaint = Paint()
      ..color = const Color(0xFF1A1A2E)
      ..style = PaintingStyle.fill;

    final outlinePaint = Paint()
      ..color = const Color(0xFF2A2A3E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    _drawBodyOutline(canvas, w, h, cx, bodyPaint, outlinePaint);

    _drawMuscleGroups(canvas, w, h, cx);
  }

  void _drawBodyOutline(
      Canvas canvas, double w, double h, double cx, Paint bodyPaint, Paint outlinePaint) {
    final path = Path();

    final headR = w * 0.08;
    final headY = h * 0.06;

    path.addOval(Rect.fromCircle(center: Offset(cx, headY), radius: headR));

    final neckTop = headY + headR;
    final neckW = w * 0.05;
    path.moveTo(cx - neckW, neckTop);
    path.lineTo(cx - neckW, neckTop + h * 0.03);
    path.lineTo(cx - w * 0.22, neckTop + h * 0.05);
    path.lineTo(cx - w * 0.24, neckTop + h * 0.22);
    path.lineTo(cx - w * 0.18, neckTop + h * 0.23);
    path.lineTo(cx - w * 0.12, neckTop + h * 0.06);
    path.lineTo(cx - w * 0.08, neckTop + h * 0.15);
    path.lineTo(cx - w * 0.07, neckTop + h * 0.38);
    path.lineTo(cx - w * 0.10, neckTop + h * 0.52);
    path.lineTo(cx - w * 0.13, neckTop + h * 0.53);

    path.lineTo(cx - w * 0.12, neckTop + h * 0.60);
    path.lineTo(cx - w * 0.14, neckTop + h * 0.72);
    path.lineTo(cx - w * 0.12, neckTop + h * 0.73);
    path.lineTo(cx - w * 0.08, neckTop + h * 0.65);
    path.lineTo(cx - w * 0.02, neckTop + h * 0.60);
    path.lineTo(cx, neckTop + h * 0.60);

    path.lineTo(cx + w * 0.02, neckTop + h * 0.60);
    path.lineTo(cx + w * 0.08, neckTop + h * 0.65);
    path.lineTo(cx + w * 0.12, neckTop + h * 0.73);
    path.lineTo(cx + w * 0.14, neckTop + h * 0.72);
    path.lineTo(cx + w * 0.12, neckTop + h * 0.60);
    path.lineTo(cx + w * 0.13, neckTop + h * 0.53);
    path.lineTo(cx + w * 0.10, neckTop + h * 0.52);
    path.lineTo(cx + w * 0.07, neckTop + h * 0.38);
    path.lineTo(cx + w * 0.08, neckTop + h * 0.15);
    path.lineTo(cx + w * 0.12, neckTop + h * 0.06);
    path.lineTo(cx + w * 0.18, neckTop + h * 0.23);
    path.lineTo(cx + w * 0.24, neckTop + h * 0.22);
    path.lineTo(cx + w * 0.22, neckTop + h * 0.05);
    path.lineTo(cx + w * 0.05, neckTop + h * 0.03);
    path.lineTo(cx + w * 0.05, neckTop);
    path.close();

    canvas.drawPath(path, bodyPaint);
    canvas.drawPath(path, outlinePaint);
  }

  void _drawMuscleGroups(Canvas canvas, double w, double h, double cx) {
    final neckBase = h * 0.06 + w * 0.08 + h * 0.03;
    final shoulderY = neckBase + h * 0.05;

    final muscles = <String, List<Offset>>{};

    muscles['Chest'] = [
      Offset(cx - w * 0.14, shoulderY + h * 0.08),
      Offset(cx + w * 0.14, shoulderY + h * 0.08),
    ];
    muscles['Upper Chest'] = [
      Offset(cx - w * 0.10, shoulderY + h * 0.05),
      Offset(cx + w * 0.10, shoulderY + h * 0.05),
    ];
    muscles['Lower Chest'] = [
      Offset(cx - w * 0.12, shoulderY + h * 0.13),
      Offset(cx + w * 0.12, shoulderY + h * 0.13),
    ];

    muscles['Front Delts'] = [
      Offset(cx - w * 0.20, shoulderY + h * 0.02),
      Offset(cx + w * 0.20, shoulderY + h * 0.02),
    ];
    muscles['Side Delts'] = [
      Offset(cx - w * 0.24, shoulderY + h * 0.06),
      Offset(cx + w * 0.24, shoulderY + h * 0.06),
    ];
    muscles['Rear Delts'] = [
      Offset(cx - w * 0.22, shoulderY + h * 0.08),
      Offset(cx + w * 0.22, shoulderY + h * 0.08),
    ];

    muscles['Biceps'] = [
      Offset(cx - w * 0.21, shoulderY + h * 0.14),
      Offset(cx + w * 0.21, shoulderY + h * 0.14),
    ];
    muscles['Triceps'] = [
      Offset(cx - w * 0.23, shoulderY + h * 0.14),
      Offset(cx + w * 0.23, shoulderY + h * 0.14),
    ];
    muscles['Forearms'] = [
      Offset(cx - w * 0.20, shoulderY + h * 0.24),
      Offset(cx + w * 0.20, shoulderY + h * 0.24),
    ];

    muscles['Lats'] = [
      Offset(cx - w * 0.14, shoulderY + h * 0.16),
      Offset(cx + w * 0.14, shoulderY + h * 0.16),
    ];
    muscles['Upper Back'] = [
      Offset(cx - w * 0.10, shoulderY + h * 0.12),
      Offset(cx + w * 0.10, shoulderY + h * 0.12),
    ];
    muscles['Lower Back'] = [
      Offset(cx, shoulderY + h * 0.22),
    ];
    muscles['Traps'] = [
      Offset(cx - w * 0.06, shoulderY + h * 0.02),
      Offset(cx + w * 0.06, shoulderY + h * 0.02),
    ];

    muscles['Abs'] = [
      Offset(cx, shoulderY + h * 0.18),
    ];
    muscles['Obliques'] = [
      Offset(cx - w * 0.10, shoulderY + h * 0.20),
      Offset(cx + w * 0.10, shoulderY + h * 0.20),
    ];

    final hipY = shoulderY + h * 0.30;
    muscles['Hip Flexors'] = [
      Offset(cx - w * 0.06, hipY),
      Offset(cx + w * 0.06, hipY),
    ];

    final quadY = hipY + h * 0.06;
    muscles['Quadriceps'] = [
      Offset(cx - w * 0.08, quadY + h * 0.06),
      Offset(cx + w * 0.08, quadY + h * 0.06),
    ];
    muscles['Hamstrings'] = [
      Offset(cx - w * 0.10, quadY + h * 0.10),
      Offset(cx + w * 0.10, quadY + h * 0.10),
    ];
    muscles['Glutes'] = [
      Offset(cx - w * 0.08, hipY + h * 0.03),
      Offset(cx + w * 0.08, hipY + h * 0.03),
    ];

    final calfY = quadY + h * 0.18;
    muscles['Calves'] = [
      Offset(cx - w * 0.08, calfY),
      Offset(cx + w * 0.08, calfY),
    ];

    final allActive = [...primaryMuscles, ...secondaryMuscles];

    for (final entry in muscles.entries) {
      final muscleName = entry.key;
      final isActive = allActive.contains(muscleName);
      final color = muscleColor(muscleName);
      final opacity = muscleOpacity(muscleName);

      for (final pos in entry.value) {
        final paint = Paint()
          ..color = color.withValues(alpha: opacity)
          ..style = PaintingStyle.fill;

        canvas.drawOval(
          Rect.fromCenter(
            center: pos,
            width: w * 0.14,
            height: h * 0.04,
          ),
          paint,
        );

        if (isActive) {
          final glowPaint = Paint()
            ..color = color.withValues(alpha: opacity * 0.3)
            ..style = PaintingStyle.fill;
          canvas.drawOval(
            Rect.fromCenter(
              center: pos,
              width: w * 0.20,
              height: h * 0.06,
            ),
            glowPaint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

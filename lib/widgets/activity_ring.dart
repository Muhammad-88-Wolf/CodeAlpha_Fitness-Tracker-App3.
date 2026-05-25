import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ActivityRing extends StatelessWidget {
  final double progress;
  final double size;
  final double strokeWidth;
  final Color? color;
  final Color? backgroundColor;
  final Widget? child;
  final double gapAngle;

  const ActivityRing({
    super.key,
    required this.progress,
    this.size = 120,
    this.strokeWidth = 10,
    this.color,
    this.backgroundColor,
    this.child,
    this.gapAngle = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _RingPainter(
              progress: progress.clamp(0, 1),
              strokeWidth: strokeWidth,
              color: color ?? AppColors.neonGreen,
              backgroundColor:
                  backgroundColor ?? (isDark ? AppColors.darkCardAlt : AppColors.glassWhite),
              gapAngle: gapAngle,
            ),
          ),
          if (child != null) child!,
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color color;
  final Color backgroundColor;
  final double gapAngle;

  _RingPainter({
    required this.progress,
    required this.strokeWidth,
    required this.color,
    required this.backgroundColor,
    this.gapAngle = 0.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    if (progress > 0) {
      final sweepAngle = 2 * pi * progress - gapAngle;
      final startAngle = -pi / 2;

      final progressPaint = Paint()
        ..shader = LinearGradient(
          colors: [color, color.withValues(alpha: 0.7)],
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        rect,
        startAngle + gapAngle / 2,
        sweepAngle,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

class MultiActivityRing extends StatelessWidget {
  final List<RingData> rings;
  final double size;
  final double strokeWidth;

  const MultiActivityRing({
    super.key,
    required this.rings,
    this.size = 180,
    this.strokeWidth = 12,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        size: Size(size, size),
        painter: _MultiRingPainter(
          rings: rings,
          strokeWidth: strokeWidth,
          size: size,
        ),
      ),
    );
  }
}

class RingData {
  final double progress;
  final Color color;
  final String label;

  const RingData({
    required this.progress,
    required this.color,
    required this.label,
  });
}

class _MultiRingPainter extends CustomPainter {
  final List<RingData> rings;
  final double strokeWidth;
  final double size;

  _MultiRingPainter({
    required this.rings,
    required this.strokeWidth,
    required this.size,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final baseRadius = (size.width - strokeWidth) / 2 - strokeWidth;
    final ringSpacing = strokeWidth + 4;

    for (var i = 0; i < rings.length; i++) {
      final radius = baseRadius - (ringSpacing * (rings.length - 1 - i));
      final rect = Rect.fromCircle(center: center, radius: radius);

      final bgPaint = Paint()
        ..color = rings[i].color.withValues(alpha: 0.15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawCircle(center, radius, bgPaint);

      if (rings[i].progress > 0) {
        final progressPaint = Paint()
          ..color = rings[i].color
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round;

        canvas.drawArc(
          rect,
          -pi / 2,
          2 * pi * rings[i].progress.clamp(0, 1),
          false,
          progressPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _MultiRingPainter oldDelegate) => true;
}

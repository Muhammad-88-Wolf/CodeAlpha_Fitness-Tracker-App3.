import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AnimatedProgressBar extends StatefulWidget {
  final double value;
  final double height;
  final Color? color;
  final Color? backgroundColor;
  final bool animate;

  const AnimatedProgressBar({
    super.key,
    required this.value,
    this.height = 8,
    this.color,
    this.backgroundColor,
    this.animate = true,
  });

  @override
  State<AnimatedProgressBar> createState() => _AnimatedProgressBarState();
}

class _AnimatedProgressBarState extends State<AnimatedProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    if (widget.animate) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(AnimatedProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return LayoutBuilder(
      builder: (context, constraints) {
        return AnimatedBuilder(
          listenable: _animation,
          builder: (context, child) {
            final displayValue = widget.animate
                ? widget.value * _animation.value
                : widget.value;
            return ClipRRect(
              borderRadius: BorderRadius.circular(widget.height / 2),
              child: Container(
                height: widget.height,
                width: double.infinity,
                color: widget.backgroundColor ??
                    (isDark ? AppColors.darkCardAlt : AppColors.glassWhite),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: displayValue.clamp(0, 1) * constraints.maxWidth,
                    height: widget.height,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(widget.height / 2),
                      gradient: LinearGradient(
                        colors: [
                          widget.color ?? AppColors.neonGreen,
                          (widget.color ?? AppColors.neonGreen).withValues(alpha: 0.7),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (widget.color ?? AppColors.neonGreen).withValues(alpha: 0.4),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class GradientCircularProgressIndicator extends StatelessWidget {
  final double value;
  final double size;
  final double strokeWidth;
  final List<Color> gradientColors;

  const GradientCircularProgressIndicator({
    super.key,
    required this.value,
    this.size = 100,
    this.strokeWidth = 8,
    this.gradientColors = const [AppColors.neonGreen, AppColors.cyan],
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value.clamp(0, 1)),
        duration: const Duration(milliseconds: 1200),
        curve: Curves.easeOutCubic,
        builder: (context, value, child) {
          return CustomPaint(
            size: const Size.square(100),
            painter: _GradientCircularPainter(
              value: value,
              strokeWidth: strokeWidth,
              gradientColors: gradientColors,
              backgroundColor: Colors.transparent,
            ),
          );
        },
      ),
    );
  }
}

class _GradientCircularPainter extends CustomPainter {
  final double value;
  final double strokeWidth;
  final List<Color> gradientColors;
  final Color backgroundColor;

  _GradientCircularPainter({
    required this.value,
    required this.strokeWidth,
    required this.gradientColors,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final bgPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    if (value > 0) {
      final rect = Rect.fromCircle(center: center, radius: radius);
      final gradientPaint = Paint()
        ..shader = LinearGradient(
          colors: gradientColors,
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(rect, -1.5708, value * 6.28319, false, gradientPaint);
    }
  }

  @override
  bool shouldRepaint(_GradientCircularPainter oldDelegate) =>
      oldDelegate.value != value;
}

class AnimatedBuilder extends AnimatedWidget {
  final Widget Function(BuildContext, Widget?) builder;

  const AnimatedBuilder({
    super.key,
    required super.listenable,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return builder(context, null);
  }
}

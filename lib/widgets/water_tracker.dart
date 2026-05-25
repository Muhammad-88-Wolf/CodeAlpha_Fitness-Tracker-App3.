import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class WaterTracker extends StatelessWidget {
  final double currentLiters;
  final double goalLiters;
  final Function(double) onAdd;

  const WaterTracker({
    super.key,
    required this.currentLiters,
    required this.goalLiters,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = (currentLiters / goalLiters).clamp(0, 1).toDouble();
    final glasses = 8;
    final filledGlasses = (progress * glasses).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${currentLiters.toStringAsFixed(1)}L / ${goalLiters.toStringAsFixed(1)}L',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
              ),
            ),
            Text(
              '${(progress * 100).toInt()}%',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.cyan,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Container(
                height: 12,
                width: double.infinity,
                color: isDark ? AppColors.darkCardAlt : AppColors.glassWhite,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: value * constraints.maxWidth,
                        height: 12,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          gradient: const LinearGradient(
                            colors: [AppColors.cyan, AppColors.blueGradientStart],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.cyan.withValues(alpha: 0.4),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: List.generate(glasses, (index) {
            final isFilled = index < filledGlasses;
            return GestureDetector(
              onTap: isFilled
                  ? null
                  : () {
                      final addAmount = goalLiters / glasses;
                      onAdd(currentLiters + addAmount);
                    },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 36,
                height: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: isFilled
                      ? AppColors.cyan.withValues(alpha: 0.8)
                      : isDark
                          ? AppColors.darkCardAlt
                          : AppColors.glassWhite,
                  border: !isFilled
                      ? Border.all(
                          color: isDark
                              ? AppColors.textSecondaryDark.withValues(alpha: 0.3)
                              : AppColors.glassWhite,
                          width: 1.5,
                        )
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.water_drop,
                      size: 18,
                      color: isFilled ? Colors.white : AppColors.textSecondaryDark,
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

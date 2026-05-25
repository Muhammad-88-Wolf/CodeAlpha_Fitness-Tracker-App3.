import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/workout_model.dart';

extension WorkoutTypeExtension on WorkoutType {
  IconData get icon {
    switch (this) {
      case WorkoutType.running:
        return Icons.directions_run;
      case WorkoutType.walking:
        return Icons.directions_walk;
      case WorkoutType.cycling:
        return Icons.directions_bike;
      case WorkoutType.swimming:
        return Icons.pool;
      case WorkoutType.yoga:
        return Icons.self_improvement;
      case WorkoutType.strength:
        return Icons.fitness_center;
      case WorkoutType.hiit:
        return Icons.bolt;
      case WorkoutType.pilates:
        return Icons.accessibility_new;
      case WorkoutType.dancing:
        return Icons.music_note;
      case WorkoutType.gym:
        return Icons.fitness_center;
      case WorkoutType.cardio:
        return Icons.favorite;
      case WorkoutType.stretching:
        return Icons.self_improvement;
      case WorkoutType.other:
        return Icons.sports;
    }
  }

  Color get color {
    switch (this) {
      case WorkoutType.running:
        return AppColors.neonGreen;
      case WorkoutType.walking:
        return AppColors.neonGreen;
      case WorkoutType.cycling:
        return AppColors.cyan;
      case WorkoutType.swimming:
        return AppColors.blueGradientStart;
      case WorkoutType.yoga:
        return AppColors.purpleLight;
      case WorkoutType.strength:
        return AppColors.orange;
      case WorkoutType.hiit:
        return AppColors.pink;
      case WorkoutType.pilates:
        return AppColors.purpleLight;
      case WorkoutType.dancing:
        return AppColors.pink;
      case WorkoutType.gym:
        return AppColors.orange;
      case WorkoutType.cardio:
        return AppColors.pink;
      case WorkoutType.stretching:
        return AppColors.purpleLight;
      case WorkoutType.other:
        return AppColors.textSecondaryLight;
    }
  }

  String get shortName {
    switch (this) {
      case WorkoutType.strength:
        return 'Strength';
      case WorkoutType.pilates:
        return 'Pilates';
      case WorkoutType.stretching:
        return 'Stretch';
      default:
        return name[0].toUpperCase() + name.substring(1);
    }
  }
}

extension DifficultyLevelExtension on DifficultyLevel {
  Color get color {
    switch (this) {
      case DifficultyLevel.beginner:
        return AppColors.neonGreen;
      case DifficultyLevel.intermediate:
        return AppColors.orange;
      case DifficultyLevel.advanced:
        return AppColors.pink;
    }
  }

  IconData get icon {
    switch (this) {
      case DifficultyLevel.beginner:
        return Icons.eco;
      case DifficultyLevel.intermediate:
        return Icons.trending_up;
      case DifficultyLevel.advanced:
        return Icons.bolt;
    }
  }
}

String getGreeting() {
  final hour = DateTime.now().hour;
  if (hour < 12) return 'Good Morning';
  if (hour < 17) return 'Good Afternoon';
  return 'Good Evening';
}

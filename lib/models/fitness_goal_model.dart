enum GoalType {
  dailySteps,
  dailyCalories,
  dailyWater,
  workoutMinutes,
  weightTarget,
  workoutSessions,
  sleepHours,
  meditationMinutes,
  activeCalories,
  standingHours,
  proteinGrams,
  sugarLimit,
}

class FitnessGoal {
  final String id;
  final GoalType type;
  final String title;
  final double targetValue;
  final double currentValue;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isActive;

  FitnessGoal({
    required this.id,
    required this.type,
    required this.title,
    required this.targetValue,
    this.currentValue = 0,
    required this.startDate,
    this.endDate,
    this.isActive = true,
  });

  double get progressPercentage =>
      targetValue > 0 ? (currentValue / targetValue).clamp(0, 1) : 0;

  bool get isCompleted => currentValue >= targetValue;

  String get unit {
    switch (type) {
      case GoalType.dailySteps:
        return 'steps';
      case GoalType.dailyCalories:
        return 'kcal';
      case GoalType.dailyWater:
        return 'L';
      case GoalType.workoutMinutes:
        return 'min';
      case GoalType.weightTarget:
        return 'kg';
      case GoalType.workoutSessions:
        return 'sessions';
      case GoalType.sleepHours:
        return 'hours';
      case GoalType.meditationMinutes:
        return 'min';
      case GoalType.activeCalories:
        return 'kcal';
      case GoalType.standingHours:
        return 'hours';
      case GoalType.proteinGrams:
        return 'g';
      case GoalType.sugarLimit:
        return 'g';
    }
  }

  FitnessGoal copyWith({
    String? id,
    GoalType? type,
    String? title,
    double? targetValue,
    double? currentValue,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
  }) {
    return FitnessGoal(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      targetValue: targetValue ?? this.targetValue,
      currentValue: currentValue ?? this.currentValue,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'title': title,
        'targetValue': targetValue,
        'currentValue': currentValue,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate?.toIso8601String(),
        'isActive': isActive,
      };

  factory FitnessGoal.fromJson(Map<String, dynamic> json) => FitnessGoal(
        id: json['id'] as String,
        type: GoalType.values.firstWhere((e) => e.name == json['type']),
        title: json['title'] as String,
        targetValue: (json['targetValue'] as num).toDouble(),
        currentValue: (json['currentValue'] as num?)?.toDouble() ?? 0,
        startDate: DateTime.parse(json['startDate'] as String),
        endDate: json['endDate'] != null
            ? DateTime.parse(json['endDate'] as String)
            : null,
        isActive: json['isActive'] as bool? ?? true,
      );
}

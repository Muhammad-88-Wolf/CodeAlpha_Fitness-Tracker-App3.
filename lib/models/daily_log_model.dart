class DailyLog {
  final DateTime date;
  final int steps;
  final double caloriesBurned;
  final double waterIntakeLiters;
  final int workoutMinutes;
  final double weightKg;
  final double bmi;

  DailyLog({
    required this.date,
    this.steps = 0,
    this.caloriesBurned = 0,
    this.waterIntakeLiters = 0,
    this.workoutMinutes = 0,
    this.weightKg = 0,
    this.bmi = 0,
  });

  DailyLog copyWith({
    DateTime? date,
    int? steps,
    double? caloriesBurned,
    double? waterIntakeLiters,
    int? workoutMinutes,
    double? weightKg,
    double? bmi,
  }) {
    return DailyLog(
      date: date ?? this.date,
      steps: steps ?? this.steps,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      waterIntakeLiters: waterIntakeLiters ?? this.waterIntakeLiters,
      workoutMinutes: workoutMinutes ?? this.workoutMinutes,
      weightKg: weightKg ?? this.weightKg,
      bmi: bmi ?? this.bmi,
    );
  }

  Map<String, dynamic> toJson() => {
        'date': date.toIso8601String(),
        'steps': steps,
        'caloriesBurned': caloriesBurned,
        'waterIntakeLiters': waterIntakeLiters,
        'workoutMinutes': workoutMinutes,
        'weightKg': weightKg,
        'bmi': bmi,
      };

  factory DailyLog.fromJson(Map<String, dynamic> json) => DailyLog(
        date: DateTime.parse(json['date'] as String),
        steps: json['steps'] as int? ?? 0,
        caloriesBurned: (json['caloriesBurned'] as num?)?.toDouble() ?? 0,
        waterIntakeLiters: (json['waterIntakeLiters'] as num?)?.toDouble() ?? 0,
        workoutMinutes: json['workoutMinutes'] as int? ?? 0,
        weightKg: (json['weightKg'] as num?)?.toDouble() ?? 0,
        bmi: (json['bmi'] as num?)?.toDouble() ?? 0,
      );
}

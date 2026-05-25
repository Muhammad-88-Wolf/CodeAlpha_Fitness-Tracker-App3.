import 'package:uuid/uuid.dart';

class UserProfile {
  final String id;
  final String name;
  final double heightCm;
  final double weightKg;
  final int age;
  final String gender;
  final int dailyStepGoal;
  final double dailyWaterGoal;
  final double dailyCalorieGoal;
  final int weeklyWorkoutGoal;

  UserProfile({
    String? id,
    this.name = 'Fitness Enthusiast',
    this.heightCm = 170,
    this.weightKg = 70,
    this.age = 25,
    this.gender = 'male',
    this.dailyStepGoal = 10000,
    this.dailyWaterGoal = 2.5,
    this.dailyCalorieGoal = 500,
    this.weeklyWorkoutGoal = 5,
  }) : id = id ?? const Uuid().v4();

  double get bmi {
    if (heightCm <= 0) return 0;
    final heightM = heightCm / 100;
    return weightKg / (heightM * heightM);
  }

  String get bmiCategory {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }

  UserProfile copyWith({
    String? id,
    String? name,
    double? heightCm,
    double? weightKg,
    int? age,
    String? gender,
    int? dailyStepGoal,
    double? dailyWaterGoal,
    double? dailyCalorieGoal,
    int? weeklyWorkoutGoal,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      dailyStepGoal: dailyStepGoal ?? this.dailyStepGoal,
      dailyWaterGoal: dailyWaterGoal ?? this.dailyWaterGoal,
      dailyCalorieGoal: dailyCalorieGoal ?? this.dailyCalorieGoal,
      weeklyWorkoutGoal: weeklyWorkoutGoal ?? this.weeklyWorkoutGoal,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'heightCm': heightCm,
        'weightKg': weightKg,
        'age': age,
        'gender': gender,
        'dailyStepGoal': dailyStepGoal,
        'dailyWaterGoal': dailyWaterGoal,
        'dailyCalorieGoal': dailyCalorieGoal,
        'weeklyWorkoutGoal': weeklyWorkoutGoal,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        id: json['id'] as String,
        name: json['name'] as String? ?? 'Fitness Enthusiast',
        heightCm: (json['heightCm'] as num?)?.toDouble() ?? 170,
        weightKg: (json['weightKg'] as num?)?.toDouble() ?? 70,
        age: json['age'] as int? ?? 25,
        gender: json['gender'] as String? ?? 'male',
        dailyStepGoal: json['dailyStepGoal'] as int? ?? 10000,
        dailyWaterGoal: (json['dailyWaterGoal'] as num?)?.toDouble() ?? 2.5,
        dailyCalorieGoal: (json['dailyCalorieGoal'] as num?)?.toDouble() ?? 500,
        weeklyWorkoutGoal: json['weeklyWorkoutGoal'] as int? ?? 5,
      );
}

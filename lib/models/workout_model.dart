import 'package:uuid/uuid.dart';

enum WorkoutType {
  running,
  walking,
  cycling,
  swimming,
  yoga,
  strength,
  hiit,
  pilates,
  dancing,
  gym,
  cardio,
  stretching,
  other,
}

enum DifficultyLevel { beginner, intermediate, advanced }

class Workout {
  final String id;
  final WorkoutType type;
  final DateTime date;
  final int durationMinutes;
  final double caloriesBurned;
  final double distanceKm;
  final String notes;
  final String description;
  final int steps;
  final bool isFavorite;
  final DifficultyLevel difficulty;
  final int? sets;
  final int? reps;

  Workout({
    String? id,
    required this.type,
    required this.date,
    required this.durationMinutes,
    required this.caloriesBurned,
    this.distanceKm = 0,
    this.notes = '',
    this.description = '',
    this.steps = 0,
    this.isFavorite = false,
    this.difficulty = DifficultyLevel.beginner,
    this.sets,
    this.reps,
  }) : id = id ?? const Uuid().v4();

  Workout copyWith({
    String? id,
    WorkoutType? type,
    DateTime? date,
    int? durationMinutes,
    double? caloriesBurned,
    double? distanceKm,
    String? notes,
    String? description,
    int? steps,
    bool? isFavorite,
    DifficultyLevel? difficulty,
    int? sets,
    int? reps,
  }) {
    return Workout(
      id: id ?? this.id,
      type: type ?? this.type,
      date: date ?? this.date,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      distanceKm: distanceKm ?? this.distanceKm,
      notes: notes ?? this.notes,
      description: description ?? this.description,
      steps: steps ?? this.steps,
      isFavorite: isFavorite ?? this.isFavorite,
      difficulty: difficulty ?? this.difficulty,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'date': date.toIso8601String(),
        'durationMinutes': durationMinutes,
        'caloriesBurned': caloriesBurned,
        'distanceKm': distanceKm,
        'notes': notes,
        'description': description,
        'steps': steps,
        'isFavorite': isFavorite,
        'difficulty': difficulty.name,
        'sets': sets,
        'reps': reps,
      };

  factory Workout.fromJson(Map<String, dynamic> json) => Workout(
        id: json['id'] as String,
        type: WorkoutType.values.firstWhere(
          (e) => e.name == json['type'],
          orElse: () => WorkoutType.other,
        ),
        date: DateTime.parse(json['date'] as String),
        durationMinutes: json['durationMinutes'] as int,
        caloriesBurned: (json['caloriesBurned'] as num).toDouble(),
        distanceKm: (json['distanceKm'] as num?)?.toDouble() ?? 0,
        notes: json['notes'] as String? ?? '',
        description: json['description'] as String? ?? '',
        steps: json['steps'] as int? ?? 0,
        isFavorite: json['isFavorite'] as bool? ?? false,
        difficulty: json['difficulty'] != null
            ? DifficultyLevel.values.firstWhere(
                (e) => e.name == json['difficulty'],
                orElse: () => DifficultyLevel.beginner,
              )
            : DifficultyLevel.beginner,
        sets: json['sets'] as int?,
        reps: json['reps'] as int?,
      );

  String get typeName {
    switch (type) {
      case WorkoutType.running:
        return 'Running';
      case WorkoutType.walking:
        return 'Walking';
      case WorkoutType.cycling:
        return 'Cycling';
      case WorkoutType.swimming:
        return 'Swimming';
      case WorkoutType.yoga:
        return 'Yoga';
      case WorkoutType.strength:
        return 'Strength Training';
      case WorkoutType.hiit:
        return 'HIIT';
      case WorkoutType.pilates:
        return 'Pilates';
      case WorkoutType.dancing:
        return 'Dancing';
      case WorkoutType.gym:
        return 'Gym';
      case WorkoutType.cardio:
        return 'Cardio';
      case WorkoutType.stretching:
        return 'Stretching';
      case WorkoutType.other:
        return 'Other';
    }
  }

  String get difficultyName {
    switch (difficulty) {
      case DifficultyLevel.beginner:
        return 'Beginner';
      case DifficultyLevel.intermediate:
        return 'Intermediate';
      case DifficultyLevel.advanced:
        return 'Advanced';
    }
  }
}

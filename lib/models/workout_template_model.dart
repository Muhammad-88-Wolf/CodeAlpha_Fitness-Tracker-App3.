import 'package:uuid/uuid.dart';
import 'workout_model.dart';

class WorkoutTemplate {
  final String id;
  final String name;
  final WorkoutType type;
  final int defaultDurationMinutes;
  final double defaultCaloriesBurned;
  final String notes;
  final String description;
  final DifficultyLevel difficulty;
  final int? defaultSets;
  final int? defaultReps;
  final bool isBuiltIn;

  WorkoutTemplate({
    String? id,
    required this.name,
    required this.type,
    this.defaultDurationMinutes = 30,
    this.defaultCaloriesBurned = 200,
    this.notes = '',
    this.description = '',
    this.difficulty = DifficultyLevel.beginner,
    this.defaultSets,
    this.defaultReps,
    this.isBuiltIn = false,
  }) : id = id ?? const Uuid().v4();

  Workout toWorkout({DateTime? date, double? distanceKm, int? steps}) {
    return Workout(
      type: type,
      date: date ?? DateTime.now(),
      durationMinutes: defaultDurationMinutes,
      caloriesBurned: defaultCaloriesBurned,
      notes: notes,
      description: description,
      difficulty: difficulty,
      sets: defaultSets,
      reps: defaultReps,
      distanceKm: distanceKm ?? 0,
      steps: steps ?? 0,
    );
  }

  WorkoutTemplate copyWith({
    String? id,
    String? name,
    WorkoutType? type,
    int? defaultDurationMinutes,
    double? defaultCaloriesBurned,
    String? notes,
    String? description,
    DifficultyLevel? difficulty,
    int? defaultSets,
    int? defaultReps,
    bool? isBuiltIn,
  }) {
    return WorkoutTemplate(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      defaultDurationMinutes: defaultDurationMinutes ?? this.defaultDurationMinutes,
      defaultCaloriesBurned: defaultCaloriesBurned ?? this.defaultCaloriesBurned,
      notes: notes ?? this.notes,
      description: description ?? this.description,
      difficulty: difficulty ?? this.difficulty,
      defaultSets: defaultSets ?? this.defaultSets,
      defaultReps: defaultReps ?? this.defaultReps,
      isBuiltIn: isBuiltIn ?? this.isBuiltIn,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'type': type.name,
        'defaultDurationMinutes': defaultDurationMinutes,
        'defaultCaloriesBurned': defaultCaloriesBurned,
        'notes': notes,
        'description': description,
        'difficulty': difficulty.name,
        'defaultSets': defaultSets,
        'defaultReps': defaultReps,
        'isBuiltIn': isBuiltIn,
      };

  factory WorkoutTemplate.fromJson(Map<String, dynamic> json) => WorkoutTemplate(
        id: json['id'] as String,
        name: json['name'] as String,
        type: WorkoutType.values.firstWhere(
          (e) => e.name == json['type'],
          orElse: () => WorkoutType.other,
        ),
        defaultDurationMinutes: json['defaultDurationMinutes'] as int? ?? 30,
        defaultCaloriesBurned: (json['defaultCaloriesBurned'] as num?)?.toDouble() ?? 200,
        notes: json['notes'] as String? ?? '',
        description: json['description'] as String? ?? '',
        difficulty: json['difficulty'] != null
            ? DifficultyLevel.values.firstWhere(
                (e) => e.name == json['difficulty'],
                orElse: () => DifficultyLevel.beginner,
              )
            : DifficultyLevel.beginner,
        defaultSets: json['defaultSets'] as int?,
        defaultReps: json['defaultReps'] as int?,
        isBuiltIn: json['isBuiltIn'] as bool? ?? false,
      );

  static List<WorkoutTemplate> builtInTemplates = [
    WorkoutTemplate(
      name: 'Morning Run',
      type: WorkoutType.running,
      defaultDurationMinutes: 30,
      defaultCaloriesBurned: 300,
      notes: 'Start with a 5min warm-up walk',
      difficulty: DifficultyLevel.beginner,
      isBuiltIn: true,
    ),
    WorkoutTemplate(
      name: 'Power Walk',
      type: WorkoutType.walking,
      defaultDurationMinutes: 45,
      defaultCaloriesBurned: 180,
      notes: 'Keep a brisk pace',
      difficulty: DifficultyLevel.beginner,
      isBuiltIn: true,
    ),
    WorkoutTemplate(
      name: 'Full Body Gym',
      type: WorkoutType.gym,
      defaultDurationMinutes: 60,
      defaultCaloriesBurned: 400,
      description: 'Squats, Bench Press, Rows, Overhead Press',
      defaultSets: 4,
      defaultReps: 10,
      difficulty: DifficultyLevel.intermediate,
      isBuiltIn: true,
    ),
    WorkoutTemplate(
      name: 'HIIT Blast',
      type: WorkoutType.hiit,
      defaultDurationMinutes: 20,
      defaultCaloriesBurned: 350,
      notes: '30s work, 15s rest intervals',
      difficulty: DifficultyLevel.advanced,
      isBuiltIn: true,
    ),
    WorkoutTemplate(
      name: 'Evening Yoga',
      type: WorkoutType.yoga,
      defaultDurationMinutes: 40,
      defaultCaloriesBurned: 150,
      notes: 'Focus on breathing and flexibility',
      difficulty: DifficultyLevel.beginner,
      isBuiltIn: true,
    ),
    WorkoutTemplate(
      name: 'Cardio Circuit',
      type: WorkoutType.cardio,
      defaultDurationMinutes: 30,
      defaultCaloriesBurned: 320,
      description: 'Jumping jacks, burpees, mountain climbers',
      difficulty: DifficultyLevel.intermediate,
      isBuiltIn: true,
    ),
    WorkoutTemplate(
      name: 'Cycling Session',
      type: WorkoutType.cycling,
      defaultDurationMinutes: 45,
      defaultCaloriesBurned: 400,
      notes: 'Maintain steady cadence of 80-90 RPM',
      difficulty: DifficultyLevel.intermediate,
      isBuiltIn: true,
    ),
    WorkoutTemplate(
      name: 'Strength Training',
      type: WorkoutType.strength,
      defaultDurationMinutes: 50,
      defaultCaloriesBurned: 350,
      defaultSets: 3,
      defaultReps: 12,
      difficulty: DifficultyLevel.intermediate,
      isBuiltIn: true,
    ),
    WorkoutTemplate(
      name: 'Pool Swim',
      type: WorkoutType.swimming,
      defaultDurationMinutes: 30,
      defaultCaloriesBurned: 280,
      notes: 'Mix freestyle and breaststroke',
      difficulty: DifficultyLevel.intermediate,
      isBuiltIn: true,
    ),
    WorkoutTemplate(
      name: 'Stretching Routine',
      type: WorkoutType.stretching,
      defaultDurationMinutes: 15,
      defaultCaloriesBurned: 50,
      description: 'Full body stretch - hold each stretch 30s',
      difficulty: DifficultyLevel.beginner,
      isBuiltIn: true,
    ),
  ];
}

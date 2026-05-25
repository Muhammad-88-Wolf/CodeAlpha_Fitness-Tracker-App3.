import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';
import '../theme/app_colors.dart';
import '../models/workout_model.dart';
import '../models/workout_template_model.dart';
import '../utils/workout_helpers.dart';

class AddWorkoutSheet extends StatefulWidget {
  const AddWorkoutSheet({super.key});

  @override
  State<AddWorkoutSheet> createState() => _AddWorkoutSheetState();
}

class _AddWorkoutSheetState extends State<AddWorkoutSheet> {
  WorkoutType _selectedType = WorkoutType.running;
  int _duration = 30;
  double _calories = 200;
  double _distance = 0;
  String _notes = '';
  String _description = '';
  DifficultyLevel _difficulty = DifficultyLevel.beginner;
  int? _sets;
  int? _reps;
  WorkoutTemplate? _selectedTemplate;

  final List<WorkoutType> _types = WorkoutType.values;
  final _notesController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _applyTemplate(WorkoutTemplate template) {
    setState(() {
      _selectedTemplate = template;
      _selectedType = template.type;
      _duration = template.defaultDurationMinutes;
      _calories = template.defaultCaloriesBurned;
      _notes = template.notes;
      _description = template.description;
      _difficulty = template.difficulty;
      _sets = template.defaultSets;
      _reps = template.defaultReps;
      _notesController.text = _notes;
      _descriptionController.text = _description;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final provider = context.watch<FitnessProvider>();
    final allTemplates = [
      ...WorkoutTemplate.builtInTemplates,
      ...provider.templates,
    ];

    return Container(
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Log Workout',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Track your exercise and stay fit',
                          style: TextStyle(
                            fontSize: 13,
                            color: isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCardAlt : AppColors.glassWhite,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.close,
                          size: 20,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                if (allTemplates.isNotEmpty) ...[
                  Text(
                    'Quick Templates',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 36,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: allTemplates.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final template = allTemplates[index];
                        final isSelected = _selectedTemplate == template;
                        return GestureDetector(
                          onTap: () => _applyTemplate(template),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.neonGreen.withValues(alpha: 0.2)
                                  : (isDark ? AppColors.darkCardAlt : AppColors.glassWhite),
                              borderRadius: BorderRadius.circular(8),
                              border: isSelected
                                  ? Border.all(color: AppColors.neonGreen, width: 1)
                                  : null,
                            ),
                            child: Center(
                              child: Text(
                                template.name,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                  color: isSelected
                                      ? AppColors.neonGreen
                                      : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                Text(
                  'Exercise Category',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 90,
                  child: GridView.builder(
                    scrollDirection: Axis.horizontal,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 3.2,
                    ),
                    itemCount: _types.length,
                    itemBuilder: (context, index) {
                      final type = _types[index];
                      final isSelected = _selectedType == type;
                      return GestureDetector(
                        onTap: () => setState(() {
                          _selectedType = type;
                          _selectedTemplate = null;
                        }),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? type.color.withValues(alpha: 0.2)
                                : isDark
                                    ? AppColors.darkCardAlt
                                    : AppColors.glassWhite,
                            borderRadius: BorderRadius.circular(10),
                            border: isSelected
                                ? Border.all(color: type.color, width: 1.5)
                                : null,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                type.icon,
                                size: 18,
                                color: isSelected
                                    ? type.color
                                    : isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondaryLight,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                type.shortName,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                  color: isSelected
                                      ? type.color
                                      : isDark
                                          ? AppColors.textSecondaryDark
                                          : AppColors.textSecondaryLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),

                Text(
                  'Difficulty Level',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: DifficultyLevel.values.map((level) {
                    final isSelected = _difficulty == level;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _difficulty = level),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? level.color.withValues(alpha: 0.2)
                                : (isDark ? AppColors.darkCardAlt : AppColors.glassWhite),
                            borderRadius: BorderRadius.circular(10),
                            border: isSelected
                                ? Border.all(color: level.color, width: 1.5)
                                : null,
                          ),
                          child: Column(
                            children: [
                              Icon(
                                level.icon,
                                size: 20,
                                color: isSelected
                                    ? level.color
                                    : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                level.name[0].toUpperCase() + level.name.substring(1),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                  color: isSelected
                                      ? level.color
                                      : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),

                _buildSlider('Duration', _duration.toDouble(), 5, 300, 'min',
                    (v) => setState(() => _duration = v.toInt())),
                const SizedBox(height: 12),
                _buildSlider('Calories', _calories, 10, 2000, 'kcal',
                    (v) => setState(() => _calories = v)),
                const SizedBox(height: 12),
                _buildSlider('Distance', _distance, 0, 100, 'km',
                    (v) => setState(() => _distance = v)),
                const SizedBox(height: 12),

                if (_selectedType == WorkoutType.strength ||
                    _selectedType == WorkoutType.gym) ...[
                  Row(
                    children: [
                      Expanded(
                        child: _buildSlider('Sets', (_sets ?? 3).toDouble(), 1, 20, '',
                            (v) => setState(() => _sets = v.toInt())),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildSlider('Reps', (_reps ?? 10).toDouble(), 1, 50, '',
                            (v) => setState(() => _reps = v.toInt())),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],

                TextField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description (optional)',
                    hintText: 'e.g., Full body workout with focus on legs',
                    prefixIcon: Icon(Icons.description, size: 20),
                  ),
                  maxLines: 2,
                  onChanged: (v) => _description = v,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _notesController,
                  decoration: const InputDecoration(
                    labelText: 'Notes (optional)',
                    hintText: 'e.g., Felt great today!',
                    prefixIcon: Icon(Icons.notes, size: 20),
                  ),
                  maxLines: 2,
                  onChanged: (v) => _notes = v,
                ),
                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            final template = WorkoutTemplate(
                              name: _selectedType.shortName,
                              type: _selectedType,
                              defaultDurationMinutes: _duration,
                              defaultCaloriesBurned: _calories,
                              notes: _notes,
                              description: _description,
                              difficulty: _difficulty,
                              defaultSets: _sets,
                              defaultReps: _reps,
                            );
                            provider.addTemplate(template);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Template saved!')),
                            );
                          },
                          icon: const Icon(Icons.bookmark_add, size: 18),
                          label: const Text('Save Template', style: TextStyle(fontSize: 13)),
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton.icon(
                    onPressed: () {
                      final workout = Workout(
                        type: _selectedType,
                        date: DateTime.now(),
                        durationMinutes: _duration,
                        caloriesBurned: _calories,
                        distanceKm: _distance,
                        notes: _notes,
                        description: _description,
                        difficulty: _difficulty,
                        sets: _sets,
                        reps: _reps,
                      );
                      context.read<FitnessProvider>().addWorkout(workout);
                      Navigator.pop(context);
                      HapticFeedback.mediumImpact();
                    },
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Save Workout'),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
  }

  Widget _buildSlider(String label, double value, double min, double max,
      String unit, ValueChanged<double> onChanged) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
            Text(
              '${value.toInt()} $unit',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
          ],
        ),
        Slider(
          value: value.clamp(min, max),
          min: min,
          max: max,
          activeColor: AppColors.neonGreen,
          inactiveColor: isDark ? AppColors.darkCardAlt : AppColors.glassWhite,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

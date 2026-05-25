import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_card.dart';
import '../models/workout_model.dart';
import '../utils/workout_helpers.dart';

class WorkoutDetailScreen extends StatefulWidget {
  final Workout workout;

  const WorkoutDetailScreen({super.key, required this.workout});

  @override
  State<WorkoutDetailScreen> createState() => _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  late WorkoutType _selectedType;
  late int _duration;
  late double _calories;
  late double _distance;
  late String _notes;
  late String _description;
  late DifficultyLevel _difficulty;
  late int? _sets;
  late int? _reps;
  late bool _isEditing;

  @override
  void initState() {
    super.initState();
    final w = widget.workout;
    _selectedType = w.type;
    _duration = w.durationMinutes;
    _calories = w.caloriesBurned;
    _distance = w.distanceKm;
    _notes = w.notes;
    _description = w.description;
    _difficulty = w.difficulty;
    _sets = w.sets;
    _reps = w.reps;
    _isEditing = false;
  }

  void _save() {
    final updated = widget.workout.copyWith(
      type: _selectedType,
      durationMinutes: _duration,
      caloriesBurned: _calories,
      distanceKm: _distance,
      notes: _notes,
      description: _description,
      difficulty: _difficulty,
      sets: _sets,
      reps: _reps,
    );
    context.read<FitnessProvider>().editWorkout(updated);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Workout' : 'Workout Details'),
        actions: [
          if (_isEditing)
            IconButton(
              icon: const Icon(Icons.check),
              onPressed: _save,
            )
          else
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => setState(() => _isEditing = true),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildTypeSelector(isDark),
            const SizedBox(height: 16),
            _buildDifficultySelector(isDark),
            const SizedBox(height: 16),
            GlassCard(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Workout Details',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildEditableField(
                    label: 'Duration',
                    value: '$_duration min',
                    icon: Icons.timer,
                    isDark: isDark,
                    onEdit: () => _showSliderDialog(
                      'Duration',
                      _duration.toDouble(),
                      5, 300, 'min',
                      (v) => setState(() => _duration = v.toInt()),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildEditableField(
                    label: 'Calories',
                    value: '${_calories.toInt()} kcal',
                    icon: Icons.local_fire_department,
                    isDark: isDark,
                    onEdit: () => _showSliderDialog(
                      'Calories',
                      _calories,
                      10, 2000, 'kcal',
                      (v) => setState(() => _calories = v),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildEditableField(
                    label: 'Distance',
                    value: '${_distance.toStringAsFixed(1)} km',
                    icon: Icons.straighten,
                    isDark: isDark,
                    onEdit: () => _showSliderDialog(
                      'Distance',
                      _distance,
                      0, 100, 'km',
                      (v) => setState(() => _distance = v),
                    ),
                  ),
                  if (_selectedType == WorkoutType.strength ||
                      _selectedType == WorkoutType.gym) ...[
                    const SizedBox(height: 12),
                    _buildEditableField(
                      label: 'Sets',
                      value: '${_sets ?? 0}',
                      icon: Icons.repeat,
                      isDark: isDark,
                      onEdit: () => _showSliderDialog(
                        'Sets',
                        (_sets ?? 3).toDouble(),
                        1, 20, '',
                        (v) => setState(() => _sets = v.toInt()),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildEditableField(
                      label: 'Reps',
                      value: '${_reps ?? 0}',
                      icon: Icons.fitness_center,
                      isDark: isDark,
                      onEdit: () => _showSliderDialog(
                        'Reps',
                        (_reps ?? 10).toDouble(),
                        1, 50, '',
                        (v) => setState(() => _reps = v.toInt()),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            GlassCard(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _isEditing
                      ? TextField(
                          controller: TextEditingController(text: _description),
                          decoration: const InputDecoration(
                            hintText: 'Add a description...',
                            border: InputBorder.none,
                            isDense: true,
                          ),
                          maxLines: 3,
                          onChanged: (v) => _description = v,
                        )
                      : Text(
                          _description.isNotEmpty
                              ? _description
                              : 'No description added',
                          style: TextStyle(
                            fontSize: 14,
                            color: _description.isNotEmpty
                                ? (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight)
                                : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                          ),
                        ),
                  const SizedBox(height: 16),
                  Text(
                    'Notes',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _isEditing
                      ? TextField(
                          controller: TextEditingController(text: _notes),
                          decoration: const InputDecoration(
                            hintText: 'Add notes...',
                            border: InputBorder.none,
                            isDense: true,
                          ),
                          maxLines: 3,
                          onChanged: (v) => _notes = v,
                        )
                      : Text(
                          _notes.isNotEmpty
                              ? _notes
                              : 'No notes added',
                          style: TextStyle(
                            fontSize: 14,
                            color: _notes.isNotEmpty
                                ? (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight)
                                : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                          ),
                        ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildInfoCard(isDark),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeSelector(bool isDark) {
    final types = WorkoutType.values;
    return GlassCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Exercise Category',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: types.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final type = types[index];
                final isSelected = _selectedType == type;
                return GestureDetector(
                  onTap: _isEditing
                      ? () => setState(() => _selectedType = type)
                      : null,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? type.color.withValues(alpha: 0.2)
                          : (isDark ? AppColors.darkCardAlt : AppColors.glassWhite),
                      borderRadius: BorderRadius.circular(10),
                      border: isSelected
                          ? Border.all(color: type.color, width: 1.5)
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        type.shortName,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          color: isSelected
                              ? type.color
                              : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDifficultySelector(bool isDark) {
    final levels = DifficultyLevel.values;
    return GlassCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(
            Icons.speed,
            size: 20,
            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          ),
          const SizedBox(width: 10),
          Text(
            'Difficulty:',
            style: TextStyle(
              fontSize: 13,
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(width: 12),
          ...levels.map((level) {
            final isSelected = _difficulty == level;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: _isEditing
                    ? () => setState(() => _difficulty = level)
                    : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? level.color.withValues(alpha: 0.2)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: isSelected
                        ? Border.all(color: level.color)
                        : Border.all(
                            color: isDark
                                ? AppColors.textSecondaryDark.withValues(alpha: 0.3)
                                : AppColors.textSecondaryLight.withValues(alpha: 0.3),
                          ),
                  ),
                  child: Text(
                    level.name[0].toUpperCase() + level.name.substring(1),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      color: isSelected
                          ? level.color
                          : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildEditableField({
    required String label,
    required String value,
    required IconData icon,
    required bool isDark,
    VoidCallback? onEdit,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.neonGreen.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: AppColors.neonGreen),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                ),
              ),
            ],
          ),
        ),
        if (_isEditing && onEdit != null)
          GestureDetector(
            onTap: onEdit,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCardAlt : AppColors.glassWhite,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.edit,
                size: 16,
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildInfoCard(bool isDark) {
    final w = widget.workout;
    return GlassCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Activity Info',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: 16),
          _buildInfoRow(Icons.calendar_today, 'Date', DateFormat('MMM d, yyyy').format(w.date), isDark),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.favorite, 'Favorite', w.isFavorite ? 'Yes' : 'No', isDark),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.tag, 'ID', w.id.substring(0, 8), isDark),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value, bool isDark) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondaryDark),
        const SizedBox(width: 10),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          ),
        ),
      ],
    );
  }

  void _showSliderDialog(String label, double value, double min, double max,
      String unit, ValueChanged<double> onChanged) {
    showDialog(
      context: context,
      builder: (ctx) {
        double current = value;
        return StatefulBuilder(
          builder: (ctx, setDialogState) => AlertDialog(
            title: Text('Edit $label'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${current.toInt()} $unit',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Slider(
                  value: current.clamp(min, max),
                  min: min,
                  max: max,
                  activeColor: AppColors.neonGreen,
                  onChanged: (v) => setDialogState(() => current = v),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  onChanged(current);
                  Navigator.pop(ctx);
                },
                child: const Text('Done'),
              ),
            ],
          ),
        );
      },
    );
  }
}

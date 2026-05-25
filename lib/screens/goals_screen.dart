import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../providers/fitness_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_card.dart';
import '../models/fitness_goal_model.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  GoalType? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FitnessProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    var goals = provider.goals;

    if (_selectedCategory != null) {
      goals = goals.where((g) => g.type == _selectedCategory).toList();
    }

    final activeGoals = goals.where((g) => g.isActive && !g.isCompleted).length;
    final completedGoals = goals.where((g) => g.isCompleted).length;
    final totalGoals = goals.length;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text('Fitness Goals'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                gradient: AppGradients.primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Text(
                  '$activeGoals active',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: goals.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: AppGradients.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.emoji_events, size: 36, color: Colors.white),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'No goals set yet',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Set your first fitness goal!',
                    style: TextStyle(
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: 28),
                  FilledButton.tonalIcon(
                    onPressed: () => _showAddGoalDialog(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Add Goal'),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                _buildCategoryChips(isDark),
                if (totalGoals > 0)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        Text(
                          _selectedCategory != null
                              ? _getTypeName(_selectedCategory!)
                              : 'All Goals',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '$completedGoals/$totalGoals',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.neonGreen,
                          ),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: goals.length,
                    itemBuilder: (context, index) {
                      final goal = goals[index];
                      return _buildGoalCard(context, goal, isDark, provider);
                    },
                  ),
                ),
              ],
            ),
      floatingActionButton: goals.isNotEmpty
          ? FloatingActionButton(
              onPressed: () => _showAddGoalDialog(context),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  Widget _buildCategoryChips(bool isDark) {
    final categories = GoalType.values;
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          if (index == 0) {
            final isSelected = _selectedCategory == null;
            return GestureDetector(
              onTap: () => setState(() => _selectedCategory = null),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  gradient: isSelected ? AppGradients.primary : null,
                  color: isSelected ? null : (isDark ? AppColors.darkCardAlt : AppColors.glassWhite),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    'All',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                    ),
                  ),
                ),
              ),
            );
          }
          final type = categories[index - 1];
          final isSelected = _selectedCategory == type;
          return GestureDetector(
            onTap: () => setState(() {
              _selectedCategory = isSelected ? null : type;
            }),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? _getGoalColor(type).withValues(alpha: 0.2)
                    : (isDark ? AppColors.darkCardAlt : AppColors.glassWhite),
                borderRadius: BorderRadius.circular(14),
                border: isSelected
                    ? Border.all(color: _getGoalColor(type), width: 1.2)
                    : null,
              ),
              child: Row(
                children: [
                  Icon(
                    _getGoalIcon(type),
                    size: 14,
                    color: isSelected ? _getGoalColor(type) : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _getTypeName(type),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      color: isSelected ? _getGoalColor(type) : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGoalCard(
      BuildContext context, FitnessGoal goal, bool isDark, FitnessProvider provider) {
    final progress = goal.progressPercentage;
    final color = _getGoalColor(goal.type);
    return GlassCard(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withValues(alpha: 0.8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  _getGoalIcon(goal.type),
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goal.title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${goal.currentValue.toInt()} / ${goal.targetValue.toInt()} ${goal.unit}',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),
              if (goal.isCompleted)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: AppGradients.neonGreen,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check, size: 12, color: Colors.white),
                      SizedBox(width: 3),
                      Text(
                        'Done',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  height: 8,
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
                          height: 8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            gradient: LinearGradient(
                              colors: [color, color.withValues(alpha: 0.7)],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: color.withValues(alpha: 0.4),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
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
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 12,
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatDate(goal.startDate),
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    '${(progress * 100).toInt()}%',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => _confirmDelete(context, goal, provider),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.red.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(
                        Icons.delete_outline,
                        size: 16,
                        color: AppColors.red,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[date.month - 1]} ${date.day}';
  }

  void _confirmDelete(
      BuildContext context, FitnessGoal goal, FitnessProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Goal'),
        content: Text('Delete "${goal.title}" goal?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              provider.deleteGoal(goal.id);
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: AppColors.red)),
          ),
        ],
      ),
    );
  }

  void _showAddGoalDialog(BuildContext context) {
    final provider = context.read<FitnessProvider>();
    showDialog(
      context: context,
      builder: (dialogContext) => _AddGoalDialog(provider: provider),
    );
  }

  IconData _getGoalIcon(GoalType type) {
    switch (type) {
      case GoalType.dailySteps:
        return Icons.directions_walk;
      case GoalType.dailyCalories:
        return Icons.local_fire_department;
      case GoalType.dailyWater:
        return Icons.water_drop;
      case GoalType.workoutMinutes:
        return Icons.timer;
      case GoalType.weightTarget:
        return Icons.monitor_weight;
      case GoalType.workoutSessions:
        return Icons.fitness_center;
      case GoalType.sleepHours:
        return Icons.bedtime;
      case GoalType.meditationMinutes:
        return Icons.self_improvement;
      case GoalType.activeCalories:
        return Icons.local_fire_department;
      case GoalType.standingHours:
        return Icons.accessibility_new;
      case GoalType.proteinGrams:
        return Icons.restaurant;
      case GoalType.sugarLimit:
        return Icons.cookie;
    }
  }

  Color _getGoalColor(GoalType type) {
    switch (type) {
      case GoalType.dailySteps:
        return AppColors.neonGreen;
      case GoalType.dailyCalories:
        return AppColors.pink;
      case GoalType.dailyWater:
        return AppColors.cyan;
      case GoalType.workoutMinutes:
        return AppColors.purpleLight;
      case GoalType.weightTarget:
        return AppColors.orange;
      case GoalType.workoutSessions:
        return AppColors.blueGradientStart;
      case GoalType.sleepHours:
        return const Color(0xFF6C5CE7);
      case GoalType.meditationMinutes:
        return const Color(0xFFA29BFE);
      case GoalType.activeCalories:
        return const Color(0xFFFF6B6B);
      case GoalType.standingHours:
        return const Color(0xFFFDCB6E);
      case GoalType.proteinGrams:
        return const Color(0xFFE17055);
      case GoalType.sugarLimit:
        return const Color(0xFFFF7675);
    }
  }

  String _getTypeName(GoalType type) {
    switch (type) {
      case GoalType.dailySteps:
        return 'Daily Steps';
      case GoalType.dailyCalories:
        return 'Daily Calories';
      case GoalType.dailyWater:
        return 'Daily Water';
      case GoalType.workoutMinutes:
        return 'Workout Minutes';
      case GoalType.weightTarget:
        return 'Weight Target';
      case GoalType.workoutSessions:
        return 'Workout Sessions';
      case GoalType.sleepHours:
        return 'Sleep Hours';
      case GoalType.meditationMinutes:
        return 'Meditation';
      case GoalType.activeCalories:
        return 'Active Calories';
      case GoalType.standingHours:
        return 'Stand Hours';
      case GoalType.proteinGrams:
        return 'Protein Intake';
      case GoalType.sugarLimit:
        return 'Sugar Limit';
    }
  }
}

class _AddGoalDialog extends StatefulWidget {
  final FitnessProvider provider;

  const _AddGoalDialog({required this.provider});

  @override
  State<_AddGoalDialog> createState() => _AddGoalDialogState();
}

class _AddGoalDialogState extends State<_AddGoalDialog> {
  GoalType _selectedType = GoalType.dailySteps;
  double _targetValue = 10000;
  final _titleController = TextEditingController();

  final Map<GoalType, String> _descriptions = {
    GoalType.dailySteps: 'Daily step count target',
    GoalType.dailyCalories: 'Daily calories to burn',
    GoalType.dailyWater: 'Daily water intake target',
    GoalType.workoutMinutes: 'Weekly workout minutes',
    GoalType.weightTarget: 'Target weight goal',
    GoalType.workoutSessions: 'Weekly workout sessions',
    GoalType.sleepHours: 'Hours of sleep per night',
    GoalType.meditationMinutes: 'Daily meditation minutes',
    GoalType.activeCalories: 'Daily active calorie burn',
    GoalType.standingHours: 'Hours standing per day',
    GoalType.proteinGrams: 'Daily protein intake',
    GoalType.sugarLimit: 'Daily sugar limit',
  };

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AlertDialog(
      title: const Text('New Goal'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<GoalType>(
              initialValue: _selectedType,
              decoration: InputDecoration(
                labelText: 'Goal Type',
                filled: true,
                fillColor: isDark ? AppColors.darkCardAlt : AppColors.glassWhite,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              items: GoalType.values.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Row(
                    children: [
                      Icon(_getGoalIcon(type), size: 18, color: _getGoalColor(type)),
                      const SizedBox(width: 10),
                      Text(_getTypeName(type)),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  _selectedType = value;
                  _targetValue = _getDefaultTarget(value);
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'e.g., Walk 10K steps daily',
              ),
            ),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Target: ${_targetValue.toInt()}',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                      ),
                    ),
                    Text(
                      _getUnit(_selectedType),
                      style: TextStyle(
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _targetValue,
                  min: _getMinValue(_selectedType),
                  max: _getMaxValue(_selectedType),
                  divisions: 100,
                  activeColor: AppColors.neonGreen,
                  onChanged: (v) => setState(() => _targetValue = v),
                ),
              ],
            ),
            Text(
              _descriptions[_selectedType] ?? '',
              style: TextStyle(
                fontSize: 12,
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final goal = FitnessGoal(
              id: const Uuid().v4(),
              type: _selectedType,
              title: _titleController.text.isNotEmpty
                  ? _titleController.text
                  : _getTypeName(_selectedType),
              targetValue: _targetValue,
              startDate: DateTime.now(),
            );
            widget.provider.addGoal(goal);
            Navigator.pop(context);
          },
          child: const Text('Add Goal'),
        ),
      ],
    );
  }

  IconData _getGoalIcon(GoalType type) {
    switch (type) {
      case GoalType.dailySteps:
        return Icons.directions_walk;
      case GoalType.dailyCalories:
        return Icons.local_fire_department;
      case GoalType.dailyWater:
        return Icons.water_drop;
      case GoalType.workoutMinutes:
        return Icons.timer;
      case GoalType.weightTarget:
        return Icons.monitor_weight;
      case GoalType.workoutSessions:
        return Icons.fitness_center;
      case GoalType.sleepHours:
        return Icons.bedtime;
      case GoalType.meditationMinutes:
        return Icons.self_improvement;
      case GoalType.activeCalories:
        return Icons.local_fire_department;
      case GoalType.standingHours:
        return Icons.accessibility_new;
      case GoalType.proteinGrams:
        return Icons.restaurant;
      case GoalType.sugarLimit:
        return Icons.cookie;
    }
  }

  Color _getGoalColor(GoalType type) {
    switch (type) {
      case GoalType.dailySteps:
        return AppColors.neonGreen;
      case GoalType.dailyCalories:
        return AppColors.pink;
      case GoalType.dailyWater:
        return AppColors.cyan;
      case GoalType.workoutMinutes:
        return AppColors.purpleLight;
      case GoalType.weightTarget:
        return AppColors.orange;
      case GoalType.workoutSessions:
        return AppColors.blueGradientStart;
      case GoalType.sleepHours:
        return const Color(0xFF6C5CE7);
      case GoalType.meditationMinutes:
        return const Color(0xFFA29BFE);
      case GoalType.activeCalories:
        return const Color(0xFFFF6B6B);
      case GoalType.standingHours:
        return const Color(0xFFFDCB6E);
      case GoalType.proteinGrams:
        return const Color(0xFFE17055);
      case GoalType.sugarLimit:
        return const Color(0xFFFF7675);
    }
  }

  String _getTypeName(GoalType type) {
    switch (type) {
      case GoalType.dailySteps:
        return 'Daily Steps';
      case GoalType.dailyCalories:
        return 'Daily Calories';
      case GoalType.dailyWater:
        return 'Daily Water';
      case GoalType.workoutMinutes:
        return 'Workout Minutes';
      case GoalType.weightTarget:
        return 'Weight Target';
      case GoalType.workoutSessions:
        return 'Workout Sessions';
      case GoalType.sleepHours:
        return 'Sleep Hours';
      case GoalType.meditationMinutes:
        return 'Meditation';
      case GoalType.activeCalories:
        return 'Active Calories';
      case GoalType.standingHours:
        return 'Stand Hours';
      case GoalType.proteinGrams:
        return 'Protein Intake';
      case GoalType.sugarLimit:
        return 'Sugar Limit';
    }
  }

  String _getUnit(GoalType type) {
    switch (type) {
      case GoalType.dailySteps:
        return 'steps';
      case GoalType.dailyCalories:
        return 'kcal';
      case GoalType.dailyWater:
        return 'liters';
      case GoalType.workoutMinutes:
        return 'minutes';
      case GoalType.weightTarget:
        return 'kg';
      case GoalType.workoutSessions:
        return 'sessions';
      case GoalType.sleepHours:
        return 'hours';
      case GoalType.meditationMinutes:
        return 'minutes';
      case GoalType.activeCalories:
        return 'kcal';
      case GoalType.standingHours:
        return 'hours';
      case GoalType.proteinGrams:
        return 'grams';
      case GoalType.sugarLimit:
        return 'grams';
    }
  }

  double _getDefaultTarget(GoalType type) {
    switch (type) {
      case GoalType.dailySteps:
        return 10000;
      case GoalType.dailyCalories:
        return 500;
      case GoalType.dailyWater:
        return 2.5;
      case GoalType.workoutMinutes:
        return 150;
      case GoalType.weightTarget:
        return 70;
      case GoalType.workoutSessions:
        return 5;
      case GoalType.sleepHours:
        return 8;
      case GoalType.meditationMinutes:
        return 15;
      case GoalType.activeCalories:
        return 300;
      case GoalType.standingHours:
        return 8;
      case GoalType.proteinGrams:
        return 120;
      case GoalType.sugarLimit:
        return 25;
    }
  }

  double _getMinValue(GoalType type) {
    switch (type) {
      case GoalType.dailySteps:
        return 1000;
      case GoalType.dailyCalories:
        return 50;
      case GoalType.dailyWater:
        return 0.5;
      case GoalType.workoutMinutes:
        return 10;
      case GoalType.weightTarget:
        return 30;
      case GoalType.workoutSessions:
        return 1;
      case GoalType.sleepHours:
        return 4;
      case GoalType.meditationMinutes:
        return 2;
      case GoalType.activeCalories:
        return 50;
      case GoalType.standingHours:
        return 2;
      case GoalType.proteinGrams:
        return 20;
      case GoalType.sugarLimit:
        return 0;
    }
  }

  double _getMaxValue(GoalType type) {
    switch (type) {
      case GoalType.dailySteps:
        return 30000;
      case GoalType.dailyCalories:
        return 2000;
      case GoalType.dailyWater:
        return 5;
      case GoalType.workoutMinutes:
        return 600;
      case GoalType.weightTarget:
        return 200;
      case GoalType.workoutSessions:
        return 14;
      case GoalType.sleepHours:
        return 12;
      case GoalType.meditationMinutes:
        return 120;
      case GoalType.activeCalories:
        return 1500;
      case GoalType.standingHours:
        return 16;
      case GoalType.proteinGrams:
        return 300;
      case GoalType.sugarLimit:
        return 100;
    }
  }
}

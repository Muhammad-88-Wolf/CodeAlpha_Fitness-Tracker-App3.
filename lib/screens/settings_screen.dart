import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_card.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _stepGoalController;
  late TextEditingController _waterGoalController;
  late TextEditingController _calorieGoalController;
  late TextEditingController _weeklyWorkoutController;

  @override
  void initState() {
    super.initState();
    final user = context.read<FitnessProvider>().userProfile;
    _stepGoalController =
        TextEditingController(text: user.dailyStepGoal.toString());
    _waterGoalController =
        TextEditingController(text: user.dailyWaterGoal.toString());
    _calorieGoalController =
        TextEditingController(text: user.dailyCalorieGoal.toInt().toString());
    _weeklyWorkoutController =
        TextEditingController(text: user.weeklyWorkoutGoal.toString());
  }

  @override
  void dispose() {
    _stepGoalController.dispose();
    _waterGoalController.dispose();
    _calorieGoalController.dispose();
    _weeklyWorkoutController.dispose();
    super.dispose();
  }

  void _saveGoals() {
    final provider = context.read<FitnessProvider>();
    provider.updateUserProfile(
      provider.userProfile.copyWith(
        dailyStepGoal: int.tryParse(_stepGoalController.text) ?? 10000,
        dailyWaterGoal: double.tryParse(_waterGoalController.text) ?? 2.5,
        dailyCalorieGoal:
            (double.tryParse(_calorieGoalController.text) ?? 500).toDouble(),
        weeklyWorkoutGoal: int.tryParse(_weeklyWorkoutController.text) ?? 5,
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Goals saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FitnessProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildThemeToggle(context, provider, isDark),
            const SizedBox(height: 16),
            _buildGoalSettings(context, isDark),
            const SizedBox(height: 16),
            _buildDataManagement(context, provider, isDark),
            const SizedBox(height: 16),
            _buildAboutCard(context, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeToggle(
      BuildContext context, FitnessProvider provider, bool isDark) {
    return GlassCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: (isDark ? AppColors.neonGreen : AppColors.blueGradientStart)
                  .withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isDark ? Icons.dark_mode : Icons.light_mode,
              color: isDark ? AppColors.neonGreen : AppColors.blueGradientStart,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              'Dark Mode',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
          ),
          Switch(
            value: isDark,
            onChanged: (_) => provider.toggleTheme(),
            activeThumbColor: AppColors.neonGreen,
          ),
        ],
      ),
    );
  }

  Widget _buildGoalSettings(BuildContext context, bool isDark) {
    return GlassCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Daily Goals',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _stepGoalController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Daily Step Goal',
              prefixIcon: Icon(Icons.directions_walk),
              suffixText: 'steps',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _waterGoalController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Daily Water Goal',
              prefixIcon: Icon(Icons.water_drop),
              suffixText: 'L',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _calorieGoalController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Daily Calorie Goal',
              prefixIcon: Icon(Icons.local_fire_department),
              suffixText: 'kcal',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _weeklyWorkoutController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Weekly Workout Goal',
              prefixIcon: Icon(Icons.fitness_center),
              suffixText: 'sessions',
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saveGoals,
              child: const Text('Save Goals'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataManagement(
      BuildContext context, FitnessProvider provider, bool isDark) {
    return GlassCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Data Management',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Your data is stored locally on this device.',
            style: TextStyle(
              fontSize: 13,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Workouts: ${provider.workouts.length}',
            style: TextStyle(
              fontSize: 13,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Daily logs: ${provider.dailyLogs.length}',
            style: TextStyle(
              fontSize: 13,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Goals: ${provider.goals.length}',
            style: TextStyle(
              fontSize: 13,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutCard(BuildContext context, bool isDark) {
    return GlassCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: 12),
          _buildAboutRow('Version', '1.0.0', isDark),
          const SizedBox(height: 8),
          _buildAboutRow('Platform', 'Flutter', isDark),
          const SizedBox(height: 8),
          _buildAboutRow('Developer', 'Fitness Tracker', isDark),
        ],
      ),
    );
  }

  Widget _buildAboutRow(String label, String value, bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isDark
                ? AppColors.textPrimaryDark
                : AppColors.textPrimaryLight,
          ),
        ),
      ],
    );
  }
}

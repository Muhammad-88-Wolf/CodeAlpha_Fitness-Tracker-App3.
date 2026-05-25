import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_card.dart';
import '../widgets/activity_ring.dart';
import '../widgets/stat_card.dart';
import '../widgets/water_tracker.dart';
import '../widgets/fitness_chart.dart';
import '../widgets/quick_action_button.dart';
import '../models/workout_model.dart';
import '../models/user_profile_model.dart';
import '../models/daily_log_model.dart';
import '../utils/workout_helpers.dart';
import 'workouts_screen.dart';
import 'settings_screen.dart';
import 'add_workout_sheet.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _showAddWorkoutDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddWorkoutSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FitnessProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = provider.userProfile;
    final todayLog = provider.todayLog;
    final monthlyLogs = provider.monthlyLogs;

    final stepProgress = user.dailyStepGoal > 0
        ? provider.totalStepsToday / user.dailyStepGoal
        : 0.0;
    final calorieProgress = user.dailyCalorieGoal > 0
        ? provider.totalCaloriesToday / user.dailyCalorieGoal
        : 0.0;
    final waterProgress = user.dailyWaterGoal > 0
        ? todayLog.waterIntakeLiters / user.dailyWaterGoal
        : 0.0;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 80),
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context, provider, user, isDark),
                  _buildActivityRings(context, provider, stepProgress, calorieProgress, waterProgress, isDark),
                  _buildQuickActions(context, isDark),
                  _buildStatsGrid(context, provider, todayLog, isDark),
                  _buildWaterTracker(context, provider, isDark),
                  _buildWeeklyChart(context, monthlyLogs, isDark),
                  _buildTodayWorkouts(context, provider, isDark),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddWorkoutDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Log Workout'),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, FitnessProvider provider,
      UserProfile user, bool isDark) {
    final now = DateTime.now();
    final greeting = getGreeting();
    final dateStr = DateFormat('EEEE, MMMM d').format(now);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$greeting, ${user.name.split(' ').first}',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                dateStr,
                style: TextStyle(
                  fontSize: 13,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildLevelBadge(context, provider, isDark),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SettingsScreen(),
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkCardAlt
                        : AppColors.glassWhite,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.settings,
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                    size: 22,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLevelBadge(
      BuildContext context, FitnessProvider provider, bool isDark) {
    final totalWorkouts = provider.workouts.length;
    final level = (totalWorkouts ~/ 10) + 1;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: AppGradients.primary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.blueGradientStart.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.bolt, color: Colors.white, size: 16),
          const SizedBox(width: 4),
          Text(
            'Lv.$level',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityRings(BuildContext context, FitnessProvider provider,
      double stepProgress, double calorieProgress, double waterProgress, bool isDark) {
    return GlassCard(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSingleRing(
                'Steps',
                stepProgress,
                AppColors.neonGreen,
                '${provider.totalStepsToday}',
                isDark,
              ),
              _buildSingleRing(
                'Calories',
                calorieProgress,
                AppColors.pink,
                '${provider.totalCaloriesToday.toInt()}',
                isDark,
              ),
              _buildSingleRing(
                'Water',
                waterProgress,
                AppColors.cyan,
                '${provider.todayLog.waterIntakeLiters.toStringAsFixed(1)}L',
                isDark,
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(12),
              color: isDark
                  ? AppColors.darkCardAlt
                  : AppColors.glassWhite,
              child: Row(
                children: [
                  Icon(
                    Icons.emoji_events,
                    color: AppColors.premiumGold,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Goal completion: ${(provider.goalCompletionPercentage * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight,
                      ),
                    ),
                  ),
                  Text(
                    '${provider.goals.where((g) => g.isCompleted).length}/${provider.goals.length}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.neonGreen,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSingleRing(
      String label, double progress, Color color, String value, bool isDark) {
    return Column(
      children: [
        ActivityRing(
          progress: progress.clamp(0, 1),
          size: 80,
          strokeWidth: 8,
          color: color,
          child: Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context, bool isDark) {
    final actions = [
      (Icons.directions_run, 'Running', AppColors.neonGreen),
      (Icons.directions_bike, 'Cycling', AppColors.cyan),
      (Icons.self_improvement, 'Yoga', AppColors.purpleLight),
      (Icons.fitness_center, 'Strength', AppColors.orange),
      (Icons.pool, 'Swimming', AppColors.cyan),
      (Icons.water_drop, 'Water', AppColors.blueGradientStart),
      (Icons.fitness_center, 'Gym', AppColors.orange),
      (Icons.favorite, 'Cardio', AppColors.pink),
      (Icons.self_improvement, 'Stretch', AppColors.purpleLight),
    ];
    return Container(
      height: 110,
      margin: const EdgeInsets.only(top: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: actions.map((a) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: QuickActionButton(
              icon: a.$1,
              label: a.$2,
              color: a.$3,
              onTap: () => _showAddWorkoutDialog(context),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context, FitnessProvider provider,
      DailyLog todayLog, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 12),
            child: Text(
              'Today\'s Summary',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Calories Burned',
                  value: '${provider.totalCaloriesToday.toInt()}',
                  icon: Icons.local_fire_department,
                  iconColor: AppColors.pink,
                  subtitle: 'Goal: ${provider.userProfile.dailyCalorieGoal.toInt()}',
                  progress: (provider.totalCaloriesToday /
                          provider.userProfile.dailyCalorieGoal)
                      .clamp(0, 1),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatCard(
                  title: 'Steps',
                  value: NumberFormat.compact().format(provider.totalStepsToday),
                  icon: Icons.directions_walk,
                  iconColor: AppColors.neonGreen,
                  subtitle: 'Goal: ${NumberFormat.compact().format(provider.userProfile.dailyStepGoal)}',
                  progress: (provider.totalStepsToday /
                          provider.userProfile.dailyStepGoal)
                      .clamp(0, 1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Workout Duration',
                  value: '${provider.totalDurationToday} min',
                  icon: Icons.timer,
                  iconColor: AppColors.cyan,
                  subtitle: 'Today',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatCard(
                  title: 'Weekly Workouts',
                  value: '${provider.weeklyLogs.length}',
                  icon: Icons.calendar_view_week,
                  iconColor: AppColors.purpleLight,
                  subtitle: 'This week',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWaterTracker(
      BuildContext context, FitnessProvider provider, bool isDark) {
    return GlassCard(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.cyan.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.water_drop,
                  color: AppColors.cyan,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Water Intake',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          WaterTracker(
            currentLiters: provider.todayLog.waterIntakeLiters,
            goalLiters: provider.userProfile.dailyWaterGoal,
            onAdd: (liters) => provider.updateWaterIntake(liters),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyChart(
      BuildContext context, List<DailyLog> logs, bool isDark) {
    return GlassCard(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Weekly Progress',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              Text(
                'Calories',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: WeeklyChart(
              logs: logs,
              type: ChartType.calories,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayWorkouts(
      BuildContext context, FitnessProvider provider, bool isDark) {
    final todayWorkouts = provider.todayWorkouts;
    return GlassCard(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Today\'s Workouts',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WorkoutsScreen(),
                    ),
                  );
                },
                child: Text(
                  'View All',
                  style: TextStyle(
                    color: isDark ? AppColors.neonGreen : AppColors.blueGradientStart,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          if (todayWorkouts.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.fitness_center,
                      size: 40,
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'No workouts logged today',
                      style: TextStyle(
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap + to add a workout',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark
                            ? AppColors.textSecondaryDark.withValues(alpha: 0.7)
                            : AppColors.textSecondaryLight.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ...todayWorkouts.take(3).map((workout) => _buildWorkoutItem(workout, isDark)),
        ],
      ),
    );
  }

  Widget _buildWorkoutItem(Workout workout, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCardAlt : AppColors.glassWhite,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: workout.type.color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                workout.type.icon,
                color: workout.type.color,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    workout.typeName,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimaryLight,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${workout.durationMinutes} min | ${workout.caloriesBurned.toInt()} kcal',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

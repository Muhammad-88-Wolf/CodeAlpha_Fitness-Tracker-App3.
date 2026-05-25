import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/workout_model.dart';
import '../models/workout_template_model.dart';
import '../models/daily_log_model.dart';
import '../models/fitness_goal_model.dart';
import '../models/user_profile_model.dart';

class FitnessProvider extends ChangeNotifier {
  UserProfile _userProfile = UserProfile();
  List<Workout> _workouts = [];
  List<DailyLog> _dailyLogs = [];
  List<FitnessGoal> _goals = [];
  List<WorkoutTemplate> _templates = [];
  bool _isDarkMode = true;
  bool _isLoading = false;
  String? _lastError;

  UserProfile get userProfile => _userProfile;
  List<Workout> get workouts => _workouts;
  List<DailyLog> get dailyLogs => _dailyLogs;
  List<FitnessGoal> get goals => _goals;
  List<WorkoutTemplate> get templates => _templates;
  bool get isDarkMode => _isDarkMode;
  bool get isLoading => _isLoading;
  String? get lastError => _lastError;

  List<Workout> get favoriteWorkouts =>
      _workouts.where((w) => w.isFavorite).toList();

  List<Workout> getWorkoutsByType(WorkoutType type) =>
      _workouts.where((w) => w.type == type).toList();

  DailyLog get todayLog {
    final today = DateTime.now();
    final existing = _dailyLogs.where(
      (l) =>
          l.date.year == today.year &&
          l.date.month == today.month &&
          l.date.day == today.day,
    ).firstOrNull;
    if (existing != null) return existing;
    final newLog = DailyLog(date: today);
    _dailyLogs.add(newLog);
    return newLog;
  }

  List<DailyLog> get weeklyLogs {
    final now = DateTime.now();
    final weekAgo = now.subtract(const Duration(days: 7));
    return _dailyLogs.where((l) => l.date.isAfter(weekAgo)).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
  }

  List<DailyLog> get monthlyLogs {
    final now = DateTime.now();
    final monthAgo = now.subtract(const Duration(days: 30));
    return _dailyLogs.where((l) => l.date.isAfter(monthAgo)).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
  }

  double get weeklyCalories =>
      weeklyLogs.fold(0, (sum, l) => sum + l.caloriesBurned);
  int get weeklySteps =>
      weeklyLogs.fold(0, (sum, l) => sum + l.steps);
  int get weeklyWorkoutMinutes =>
      weeklyLogs.fold(0, (sum, l) => sum + l.workoutMinutes);

  double get monthlyCalories =>
      monthlyLogs.fold(0, (sum, l) => sum + l.caloriesBurned);
  int get monthlySteps =>
      monthlyLogs.fold(0, (sum, l) => sum + l.steps);
  int get monthlyWorkoutMinutes =>
      monthlyLogs.fold(0, (sum, l) => sum + l.workoutMinutes);

  List<Workout> get todayWorkouts {
    final today = DateTime.now();
    return _workouts.where(
      (w) =>
          w.date.year == today.year &&
          w.date.month == today.month &&
          w.date.day == today.day,
    ).toList();
  }

  double get totalCaloriesToday =>
      todayWorkouts.fold(0, (sum, w) => sum + w.caloriesBurned);
  int get totalDurationToday =>
      todayWorkouts.fold(0, (sum, w) => sum + w.durationMinutes);
  int get totalStepsToday => todayLog.steps;

  double get goalCompletionPercentage {
    if (_goals.isEmpty) return 0;
    final completed = _goals.where((g) => g.isCompleted).length;
    return completed / _goals.length;
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    _saveData();
    notifyListeners();
  }

  void updateUserProfile(UserProfile profile) {
    _userProfile = profile;
    _saveData();
    notifyListeners();
  }

  void addWorkout(Workout workout) {
    _workouts.insert(0, workout);
    _updateTodayLog(workout);
    _updateGoals(workout);
    _saveData();
    notifyListeners();
  }

  void editWorkout(Workout updated) {
    final index = _workouts.indexWhere((w) => w.id == updated.id);
    if (index >= 0) {
      _workouts[index] = updated;
      _updateTodayLog(updated);
      _saveData();
      notifyListeners();
    }
  }

  void deleteWorkout(String id) {
    _workouts.removeWhere((w) => w.id == id);
    _saveData();
    notifyListeners();
  }

  void toggleFavorite(String id) {
    final index = _workouts.indexWhere((w) => w.id == id);
    if (index >= 0) {
      _workouts[index] = _workouts[index].copyWith(
        isFavorite: !_workouts[index].isFavorite,
      );
      _saveData();
      notifyListeners();
    }
  }

  void _updateTodayLog(Workout workout) {
    final today = DateTime.now();
    final index = _dailyLogs.indexWhere(
      (l) =>
          l.date.year == today.year &&
          l.date.month == today.month &&
          l.date.day == today.day,
    );
    final log = DailyLog(
      date: today,
      steps: _dailyLogs.isNotEmpty && index >= 0
          ? _dailyLogs[index].steps
          : 0,
      caloriesBurned: totalCaloriesToday,
      waterIntakeLiters: _dailyLogs.isNotEmpty && index >= 0
          ? _dailyLogs[index].waterIntakeLiters
          : 0,
      workoutMinutes: totalDurationToday,
      weightKg: _userProfile.weightKg,
      bmi: _userProfile.bmi,
    );
    if (index >= 0) {
      _dailyLogs[index] = log;
    } else {
      _dailyLogs.add(log);
    }
  }

  void updateSteps(int steps) {
    final today = DateTime.now();
    final index = _dailyLogs.indexWhere(
      (l) =>
          l.date.year == today.year &&
          l.date.month == today.month &&
          l.date.day == today.day,
    );
    final oldLog = index >= 0 ? _dailyLogs[index] : DailyLog(date: today);
    final newLog = oldLog.copyWith(steps: steps);
    if (index >= 0) {
      _dailyLogs[index] = newLog;
    } else {
      _dailyLogs.add(newLog);
    }
    _saveData();
    notifyListeners();
  }

  void updateWaterIntake(double liters) {
    final today = DateTime.now();
    final index = _dailyLogs.indexWhere(
      (l) =>
          l.date.year == today.year &&
          l.date.month == today.month &&
          l.date.day == today.day,
    );
    final oldLog = index >= 0 ? _dailyLogs[index] : DailyLog(date: today);
    final newLog = oldLog.copyWith(waterIntakeLiters: liters);
    if (index >= 0) {
      _dailyLogs[index] = newLog;
    } else {
      _dailyLogs.add(newLog);
    }
    _updateWaterGoals(liters);
    _saveData();
    notifyListeners();
  }

  void addGoal(FitnessGoal goal) {
    _goals.add(goal);
    _saveData();
    notifyListeners();
  }

  void updateGoal(FitnessGoal goal) {
    final index = _goals.indexWhere((g) => g.id == goal.id);
    if (index >= 0) {
      _goals[index] = goal;
      _saveData();
      notifyListeners();
    }
  }

  void deleteGoal(String id) {
    _goals.removeWhere((g) => g.id == id);
    _saveData();
    notifyListeners();
  }

  void _updateGoals(Workout workout) {
    for (var i = 0; i < _goals.length; i++) {
      final goal = _goals[i];
      switch (goal.type) {
        case GoalType.dailyCalories:
          if (workout.date.isToday()) {
            _goals[i] = goal.copyWith(
              currentValue: goal.currentValue + workout.caloriesBurned,
            );
          }
        case GoalType.workoutMinutes:
          if (workout.date.isToday()) {
            _goals[i] = goal.copyWith(
              currentValue: goal.currentValue + workout.durationMinutes,
            );
          }
        case GoalType.workoutSessions:
          _goals[i] = goal.copyWith(
            currentValue: goal.currentValue + 1,
          );
        case GoalType.dailySteps:
        case GoalType.dailyWater:
        case GoalType.weightTarget:
        case GoalType.sleepHours:
        case GoalType.meditationMinutes:
        case GoalType.activeCalories:
        case GoalType.standingHours:
        case GoalType.proteinGrams:
        case GoalType.sugarLimit:
          break;
      }
    }
  }

  void _updateWaterGoals(double liters) {
    for (var i = 0; i < _goals.length; i++) {
      final goal = _goals[i];
      if (goal.type == GoalType.dailyWater) {
        _goals[i] = goal.copyWith(currentValue: liters);
      }
    }
  }

  void updateStepsGoal(int steps) {
    for (var i = 0; i < _goals.length; i++) {
      final goal = _goals[i];
      if (goal.type == GoalType.dailySteps) {
        _goals[i] = goal.copyWith(currentValue: steps.toDouble());
      }
    }
  }

  void addTemplate(WorkoutTemplate template) {
    _templates.add(template);
    _saveData();
    notifyListeners();
  }

  void deleteTemplate(String id) {
    _templates.removeWhere((t) => t.id == id);
    _saveData();
    notifyListeners();
  }

  void editTemplate(WorkoutTemplate updated) {
    final index = _templates.indexWhere((t) => t.id == updated.id);
    if (index >= 0) {
      _templates[index] = updated;
      _saveData();
      notifyListeners();
    }
  }

  Future<void> loadData() async {
    _isLoading = true;
    _lastError = null;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      final userData = prefs.getString('user_profile');
      final workoutsData = prefs.getString('workouts');
      final logsData = prefs.getString('daily_logs');
      final goalsData = prefs.getString('goals');
      final templatesData = prefs.getString('templates');
      final themeData = prefs.getBool('is_dark_mode');

      if (userData != null) {
        _userProfile = UserProfile.fromJson(jsonDecode(userData));
      }
      if (workoutsData != null) {
        final list = jsonDecode(workoutsData) as List;
        _workouts = list.map((e) => Workout.fromJson(e)).toList();
        _workouts.sort((a, b) => b.date.compareTo(a.date));
      }
      if (logsData != null) {
        final list = jsonDecode(logsData) as List;
        _dailyLogs = list.map((e) => DailyLog.fromJson(e)).toList();
      }
      if (goalsData != null) {
        final list = jsonDecode(goalsData) as List;
        _goals = list.map((e) => FitnessGoal.fromJson(e)).toList();
      }
      if (templatesData != null) {
        final list = jsonDecode(templatesData) as List;
        _templates = list.map((e) => WorkoutTemplate.fromJson(e)).toList();
      }
      if (themeData != null) {
        _isDarkMode = themeData;
      }
    } catch (e) {
      _lastError = 'Failed to load data: $e';
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _saveData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_profile', jsonEncode(_userProfile.toJson()));
      await prefs.setString(
        'workouts',
        jsonEncode(_workouts.map((w) => w.toJson()).toList()),
      );
      await prefs.setString(
        'daily_logs',
        jsonEncode(_dailyLogs.map((l) => l.toJson()).toList()),
      );
      await prefs.setString(
        'goals',
        jsonEncode(_goals.map((g) => g.toJson()).toList()),
      );
      await prefs.setString(
        'templates',
        jsonEncode(_templates.map((t) => t.toJson()).toList()),
      );
      await prefs.setBool('is_dark_mode', _isDarkMode);
    } catch (e) {
      _lastError = 'Failed to save data: $e';
    }
  }
}

extension DateHelper on DateTime {
  bool isToday() {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
}

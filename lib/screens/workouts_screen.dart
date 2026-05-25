import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_card.dart';
import '../models/workout_model.dart';
import '../utils/workout_helpers.dart';
import 'workout_detail_screen.dart';

class WorkoutsScreen extends StatefulWidget {
  final WorkoutType? filterType;

  const WorkoutsScreen({super.key, this.filterType});

  @override
  State<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  bool _showFavoritesOnly = false;
  WorkoutType? _selectedFilter;
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _selectedFilter = widget.filterType;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Workout> _filteredWorkouts(List<Workout> workouts) {
    var filtered = workouts.toList();

    if (_showFavoritesOnly) {
      filtered = filtered.where((w) => w.isFavorite).toList();
    }

    if (_selectedFilter != null) {
      filtered = filtered.where((w) => w.type == _selectedFilter).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      filtered = filtered.where((w) {
        return w.typeName.toLowerCase().contains(query) ||
            w.notes.toLowerCase().contains(query) ||
            w.description.toLowerCase().contains(query);
      }).toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FitnessProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final workouts = provider.workouts;
    final filtered = _filteredWorkouts(workouts);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout History'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCardAlt : AppColors.glassWhite,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.fitness_center,
                    size: 16,
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${workouts.length} total',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(isDark),
          _buildFilterBar(provider, isDark),
          Expanded(
            child: filtered.isEmpty
                ? _buildEmptyState(isDark)
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final workout = filtered[index];
                      return _buildWorkoutCard(context, workout, isDark, provider);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search workouts...',
          prefixIcon: const Icon(Icons.search, size: 20),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, size: 18),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                )
              : null,
          filled: true,
          fillColor: isDark ? AppColors.darkCardAlt : AppColors.glassWhite,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          isDense: true,
        ),
        onChanged: (v) => setState(() => _searchQuery = v),
      ),
    );
  }

  Widget _buildFilterBar(FitnessProvider provider, bool isDark) {
    final types = WorkoutType.values;
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => setState(() => _showFavoritesOnly = !_showFavoritesOnly),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: _showFavoritesOnly
                    ? AppColors.pink.withValues(alpha: 0.2)
                    : (isDark ? AppColors.darkCardAlt : AppColors.glassWhite),
                borderRadius: BorderRadius.circular(10),
                border: _showFavoritesOnly
                    ? Border.all(color: AppColors.pink, width: 1)
                    : null,
              ),
              child: Row(
                children: [
                  Icon(
                    _showFavoritesOnly ? Icons.favorite : Icons.favorite_outline,
                    size: 16,
                    color: _showFavoritesOnly ? AppColors.pink : AppColors.textSecondaryDark,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Favorites',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: _showFavoritesOnly ? FontWeight.w600 : FontWeight.normal,
                      color: _showFavoritesOnly ? AppColors.pink : AppColors.textSecondaryDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: types.length,
              separatorBuilder: (_, __) => const SizedBox(width: 6),
              itemBuilder: (context, index) {
                final type = types[index];
                final isSelected = _selectedFilter == type;
                return GestureDetector(
                  onTap: () => setState(() {
                    _selectedFilter = isSelected ? null : type;
                  }),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.neonGreen.withValues(alpha: 0.2)
                          : (isDark ? AppColors.darkCardAlt : AppColors.glassWhite),
                      borderRadius: BorderRadius.circular(10),
                      border: isSelected
                          ? Border.all(color: AppColors.neonGreen, width: 1)
                          : null,
                    ),
                    child: Text(
                      type.shortName,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        color: isSelected
                            ? AppColors.neonGreen
                            : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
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

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            _showFavoritesOnly ? Icons.favorite : Icons.fitness_center,
            size: 64,
            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          ),
          const SizedBox(height: 16),
          Text(
            _showFavoritesOnly
                ? 'No favorite workouts'
                : _selectedFilter != null
                    ? 'No ${_selectedFilter!.shortName} workouts'
                    : 'No workouts yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _searchQuery.isNotEmpty
                ? 'No workouts match your search'
                : _showFavoritesOnly
                    ? 'Tap the heart icon to favorite a workout'
                    : 'Start your fitness journey today!',
            style: TextStyle(
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutCard(
      BuildContext context, Workout workout, bool isDark, FitnessProvider provider) {
    final dateStr = DateFormat('MMM d, yyyy - h:mm a').format(workout.date);
    return GlassCard(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(16),
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WorkoutDetailScreen(workout: workout),
          ),
        );
        if (result == true) {
          setState(() {});
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: workout.type.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  workout.type.icon,
                  color: workout.type.color,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            workout.typeName,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                            ),
                          ),
                        ),
                        if (workout.isFavorite)
                          const Icon(Icons.favorite, size: 16, color: AppColors.pink),
                        if (workout.isFavorite) const SizedBox(width: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: workout.difficulty.color.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            workout.difficultyName,
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: workout.difficulty.color,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dateStr,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _buildInfoChip(Icons.timer, '${workout.durationMinutes} min', isDark),
                        const SizedBox(width: 10),
                        _buildInfoChip(Icons.local_fire_department,
                            '${workout.caloriesBurned.toInt()} kcal', isDark),
                        if (workout.distanceKm > 0) ...[
                          const SizedBox(width: 10),
                          _buildInfoChip(Icons.straighten,
                              '${workout.distanceKm.toStringAsFixed(1)} km', isDark),
                        ],
                        if (workout.sets != null && workout.reps != null) ...[
                          const SizedBox(width: 10),
                          _buildInfoChip(Icons.repeat,
                              '${workout.sets}x${workout.reps}', isDark),
                        ],
                      ],
                    ),
                    if (workout.description.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        workout.description,
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () => provider.toggleFavorite(workout.id),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: (workout.isFavorite ? AppColors.pink : AppColors.neonGreen)
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    workout.isFavorite ? Icons.favorite : Icons.favorite_border,
                    size: 18,
                    color: workout.isFavorite ? AppColors.pink : AppColors.neonGreen,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WorkoutDetailScreen(workout: workout),
                    ),
                  );
                  if (result == true) setState(() {});
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.cyan.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.edit,
                    size: 18,
                    color: AppColors.cyan,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => _confirmDelete(context, workout, provider),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.delete_outline,
                    size: 18,
                    color: AppColors.red,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text, bool isDark) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.textSecondaryDark),
        const SizedBox(width: 3),
        Text(
          text,
          style: TextStyle(
            fontSize: 11,
            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          ),
        ),
      ],
    );
  }

  void _confirmDelete(BuildContext context, Workout workout, FitnessProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Workout'),
        content: Text('Delete this ${workout.typeName} workout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              provider.deleteWorkout(workout.id);
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: AppColors.red)),
          ),
        ],
      ),
    );
  }
}

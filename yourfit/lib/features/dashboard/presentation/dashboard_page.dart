import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('YourFit'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back!',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            _buildQuickStats(context),
            const SizedBox(height: 24),
            _buildTodayWorkout(context),
            const SizedBox(height: 24),
            _buildNutritionSummary(context),
            const SizedBox(height: 24),
            _buildHydrationCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Today\'s Progress',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(context, '1,850', 'Calories', Icons.local_fire_department),
                _buildStatItem(context, '2.5L', 'Water', Icons.water_drop),
                _buildStatItem(context, '45min', 'Exercise', Icons.fitness_center),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 8),
        Text(value, style: Theme.of(context).textTheme.titleMedium),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }

  Widget _buildTodayWorkout(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.fitness_center, size: 40),
        title: const Text('Today\'s Workout'),
        subtitle: const Text('Upper Body Strength'),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => context.go('/workouts'),
      ),
    );
  }

  Widget _buildNutritionSummary(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.restaurant, size: 40),
        title: const Text('Nutrition'),
        subtitle: const Text('1,850 / 2,200 kcal'),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => context.go('/nutrition'),
      ),
    );
  }

  Widget _buildHydrationCard(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.water_drop, size: 40),
        title: const Text('Hydration'),
        subtitle: const Text('2.5 / 3.0 L'),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => context.go('/hydration'),
      ),
    );
  }
}

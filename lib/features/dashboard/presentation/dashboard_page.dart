import 'package:flutter/material.dart';

import '../../hydration/presentation/hydration_page.dart';
import '../../nutrition/presentation/daily_summary_page.dart';

class DashboardPage extends StatefulWidget {
	const DashboardPage({super.key});

	@override
	State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
	int _index = 0;

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('YourFit')),
			body: IndexedStack(
				index: _index,
				children: const [
					_HomeTab(),
					Center(child: Text('Workouts')),
					DailySummaryPage(),
					HydrationPage(),
					Center(child: Text('Progress')),
					Center(child: Text('Settings')),
				],
			),
			bottomNavigationBar: NavigationBar(
				selectedIndex: _index,
				onDestinationSelected: (i) => setState(() => _index = i),
				destinations: const [
					NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
					NavigationDestination(icon: Icon(Icons.fitness_center_outlined), selectedIcon: Icon(Icons.fitness_center), label: 'Workouts'),
					NavigationDestination(icon: Icon(Icons.restaurant_outlined), selectedIcon: Icon(Icons.restaurant), label: 'Nutrition'),
					NavigationDestination(icon: Icon(Icons.water_drop_outlined), selectedIcon: Icon(Icons.water_drop), label: 'Hydration'),
					NavigationDestination(icon: Icon(Icons.insights_outlined), selectedIcon: Icon(Icons.insights), label: 'Progress'),
					NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Settings'),
				],
			),
		);
	}
}

class _HomeTab extends StatelessWidget {
	const _HomeTab();

	@override
	Widget build(BuildContext context) {
		return RefreshIndicator(
			onRefresh: () async {},
			child: ListView(
				padding: const EdgeInsets.all(16),
				children: [
					Card(child: SizedBox(height: 140, child: Center(child: Text("Today's Workouts")))),
					const SizedBox(height: 12),
					Card(child: SizedBox(height: 140, child: Center(child: Text('Nutrition Summary')))),
					const SizedBox(height: 12),
					Card(child: SizedBox(height: 140, child: Center(child: Text('Hydration')))),
				],
			),
		);
	}
}
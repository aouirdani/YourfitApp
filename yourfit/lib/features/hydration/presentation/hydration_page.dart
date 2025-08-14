import 'package:flutter/material.dart';

class HydrationPage extends StatelessWidget {
  const HydrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hydration')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.fitness_center, size: 80),
            const SizedBox(height: 24),
            Text('Hydration Feature', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            const Text('This feature is coming soon!'),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'bootstrap.dart';
import 'routing/app_router.dart';
import 'theme/app_theme.dart';

void main() async {
  // Initialize the app
  await Bootstrap.init();
  
  // Run the app
  runApp(
    const ProviderScope(
      child: YourFitApp(),
    ),
  );
}

/// Main application widget
class YourFitApp extends ConsumerWidget {
  const YourFitApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    
    return MaterialApp.router(
      title: 'YourFit',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}

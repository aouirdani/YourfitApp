import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'bootstrap.dart';
import 'routing/app_router.dart';
import 'theme/app_theme.dart';

void main() async {
	final container = await bootstrap();
	runApp(
		UncontrolledProviderScope(
			container: container,
			child: const YourFitApp(),
		),
	);
}

class YourFitApp extends ConsumerWidget {
	const YourFitApp({super.key});

	@override
	Widget build(BuildContext context, WidgetRef ref) {
		final router = ref.watch(appRouterProvider);
		return MaterialApp.router(
			title: 'YourFit',
			theme: AppTheme.light,
			darkTheme: AppTheme.dark,
			themeMode: ThemeMode.system,
			routerConfig: router,
		);
	}
}
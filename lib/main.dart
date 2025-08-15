import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/core/theme.dart';
import 'package:wine_bubbles_now/core/routes.dart';
import 'package:wine_bubbles_now/features/splash/splash_screen.dart';
import 'package:wine_bubbles_now/providers/providers.dart';

void main() {
  runApp(const ProviderScope(child: WineApp()));
}

class WineApp extends ConsumerWidget {
  const WineApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return MaterialApp(
      title: 'WineApp',
      theme: appThemeData[AppTheme.light],
      darkTheme: appThemeData[AppTheme.dark],
      themeMode: themeMode,
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
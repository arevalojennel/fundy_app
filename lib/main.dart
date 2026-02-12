// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'repositories/storage_repository.dart';
import 'repositories/transaction_repository.dart';
import 'providers/savings_provider.dart';
import 'providers/theme_provider.dart'; // This now includes materialThemeModeProvider
import 'theme/theme.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize shared preferences
  await StorageRepository.init();

  runApp(
    ProviderScope(
      overrides: [
        // Override with actual repository
        repositoryProvider.overrideWithValue(
          TransactionRepository(
            StorageRepository(),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the Material ThemeMode provider
    final themeMode = ref.watch(materialThemeModeProvider);

    return MaterialApp(
      title: 'Fundy Finance',
      theme: FundyTheme.lightTheme,
      darkTheme: FundyTheme.darkTheme,
      themeMode: themeMode,
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

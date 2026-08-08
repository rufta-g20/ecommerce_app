import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/services/storage_service.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/auth/state/auth_provider.dart';
import 'features/home/presentation/main_screen.dart';

void main() async {
  // 1. Ensure Flutter binding is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Initialize SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        // 3. Override storageServiceProvider with the initialized StorageService
        storageServiceProvider.overrideWithValue(
          StorageService(sharedPreferences),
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
    final authState = ref.watch(authProvider);

    return MaterialApp(
      title: 'E-Commerce App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3F51B5),
          primary: const Color(0xFF3F51B5),
          secondary: const Color(0xFF7C4DFF),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F5F7),
        useMaterial3: true,
      ),
      home: _buildHomeWidget(authState),
    );
  }

  Widget _buildHomeWidget(AuthState state) {
    if (state is AuthLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    } else if (state is AuthAuthenticated) {
      return const MainScreen();
    } else {
      return const LoginScreen();
    }
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym101/app/theme.dart';
import 'package:gym101/screens/auth/login_screen.dart';
import 'package:gym101/screens/home/dashboard_screen.dart';
import 'package:gym101/services/auth_service.dart';

class Gym101App extends ConsumerWidget {
  const Gym101App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return MaterialApp(
      title: 'Gym101',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: authState.when(
        data: (user) {
          if (user != null) {
            return const DashboardScreen();
          }
          return const LoginScreen();
        },
        loading: () => const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
        error: (_, _) => const Scaffold(
          body: Center(
            child: Text('Something went wrong'),
          ),
        ),
      ),
    );
  }
}

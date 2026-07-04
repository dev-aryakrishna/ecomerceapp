import 'package:ecomerceapp/core/localization/localization_service.dart';
import 'package:ecomerceapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:ecomerceapp/features/auth/presentation/bloc/auth_event.dart';
import 'package:ecomerceapp/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ecomerceapp/dependency_injection/injection.dart';
import 'package:ecomerceapp/core/themes/theme_service.dart';
import 'package:ecomerceapp/router/route_names.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthUnauthenticated) {
            context.go(RouteNames.login);
          }
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Theme Section
            const Text(
              'Theme',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ListenableBuilder(
              listenable: sl<ThemeService>(),
              builder: (context, _) {
                return Column(
                  children: [
                    RadioListTile<ThemeMode>(
                      title: const Text('Light'),
                      value: ThemeMode.light,
                      groupValue: sl<ThemeService>().currentThemeMode,
                      onChanged: (_) =>
                          sl<ThemeService>().setThemeMode(ThemeMode.light),
                    ),
                    RadioListTile<ThemeMode>(
                      title: const Text('Dark'),
                      value: ThemeMode.dark,
                      groupValue: sl<ThemeService>().currentThemeMode,
                      onChanged: (_) =>
                          sl<ThemeService>().setThemeMode(ThemeMode.dark),
                    ),
                    RadioListTile<ThemeMode>(
                      title: const Text('System'),
                      value: ThemeMode.system,
                      groupValue: sl<ThemeService>().currentThemeMode,
                      onChanged: (_) =>
                          sl<ThemeService>().setThemeMode(ThemeMode.system),
                    ),
                  ],
                );
              },
            ),
            const Divider(height: 32),

            // Language Section
            const Text(
              'Language',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ListenableBuilder(
              listenable: sl<LocalizationService>(),
              builder: (context, _) {
                return Column(
                  children: [
                    RadioListTile<Locale>(
                      title: const Text('English'),
                      value: const Locale('en'),
                      groupValue: sl<LocalizationService>().currentLocale,
                      onChanged: (_) => sl<LocalizationService>()
                          .setLocale(const Locale('en')),
                    ),
                    RadioListTile<Locale>(
                      title: const Text('Spanish'),
                      value: const Locale('es'),
                      groupValue: sl<LocalizationService>().currentLocale,
                      onChanged: (_) => sl<LocalizationService>()
                          .setLocale(const Locale('es')),
                    ),
                  ],
                );
              },
            ),
            const Divider(height: 32),

            // App Version
            const ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('App Version'),
              trailing: Text('1.0.0'),
            ),
            const Divider(),

            // Logout
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Logout',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () =>
                  context.read<AuthBloc>().add(LogoutRequested()),
            ),
          ],
        ),
      ),
    );
  }
}
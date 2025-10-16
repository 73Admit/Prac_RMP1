import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'settings_repository.dart';
import 'settings_bloc.dart';
import 'settings_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final repo = SettingsRepository();
  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final SettingsRepository repo;
  const MyApp({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: repo,
      child: BlocProvider(
        create: (_) => SettingsBloc(repo)..add(const SettingsLoadRequested()),
        child: BlocBuilder<SettingsBloc, SettingsState>(
          buildWhen: (p, c) =>
              p.themeMode != c.themeMode || p.isLoading != c.isLoading,
          builder: (context, state) {
            // Пока грузится — временно светлая тема; как только загрузится, применится сохранённая.
            final mode = state.isLoading ? ThemeMode.light : state.themeMode;
            return MaterialApp(
              title: 'Settings Demo',
              theme:
                  ThemeData(useMaterial3: true, brightness: Brightness.light),
              darkTheme:
                  ThemeData(useMaterial3: true, brightness: Brightness.dark),
              themeMode: mode,
              home: const SettingsScreen(),
            );
          },
        ),
      ),
    );
  }
}

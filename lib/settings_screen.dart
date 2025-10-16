import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'settings_bloc.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final bloc = context.read<SettingsBloc>();
        final nameController = TextEditingController(text: state.name);

        // Чтобы курсор не прыгал при rebuild:
        nameController.selection = TextSelection.fromPosition(
          TextPosition(offset: nameController.text.length),
        );

        return Scaffold(
          appBar: AppBar(title: const Text('Настройки')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SwitchListTile(
                title: const Text('Тёмная тема'),
                value: state.themeMode == ThemeMode.dark,
                onChanged: (_) => bloc.add(const SettingsThemeToggled()),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Ваше имя',
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => bloc.add(SettingsNameChanged(v)),
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                title: const Text('Показывать подсказки'),
                value: state.showHints,
                onChanged: (v) => bloc.add(SettingsHintsToggled(v)),
              ),
              const SizedBox(height: 16),
              if (state.name.isNotEmpty && state.showHints)
                Text('Привет, ${state.name}!',
                    style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
        );
      },
    );
  }
}

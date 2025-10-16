import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'settings_repository.dart';

class SettingsState extends Equatable {
  final ThemeMode themeMode;
  final String name;
  final bool showHints;
  final bool isLoading;

  const SettingsState({
    required this.themeMode,
    required this.name,
    required this.showHints,
    required this.isLoading,
  });

  factory SettingsState.initial() => const SettingsState(
        themeMode: ThemeMode.light,
        name: '',
        showHints: true,
        isLoading: true,
      );

  SettingsState copyWith({
    ThemeMode? themeMode,
    String? name,
    bool? showHints,
    bool? isLoading,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      name: name ?? this.name,
      showHints: showHints ?? this.showHints,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [themeMode, name, showHints, isLoading];
}

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();
  @override
  List<Object?> get props => [];
}

class SettingsLoadRequested extends SettingsEvent {
  const SettingsLoadRequested();
}

class SettingsThemeToggled extends SettingsEvent {
  const SettingsThemeToggled();
}

class SettingsNameChanged extends SettingsEvent {
  final String name;
  const SettingsNameChanged(this.name);
  @override
  List<Object?> get props => [name];
}

class SettingsHintsToggled extends SettingsEvent {
  final bool value;
  const SettingsHintsToggled(this.value);
  @override
  List<Object?> get props => [value];
}

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsRepository repo;
  SettingsBloc(this.repo) : super(SettingsState.initial()) {
    on<SettingsLoadRequested>(_onLoad);
    on<SettingsThemeToggled>(_onThemeToggle);
    on<SettingsNameChanged>(_onNameChanged);
    on<SettingsHintsToggled>(_onHintsToggled);
  }

  Future<void> _onLoad(
      SettingsLoadRequested event, Emitter<SettingsState> emit) async {
    emit(state.copyWith(isLoading: true));
    final data = await repo.load();
    emit(SettingsState(
      themeMode: data.themeMode,
      name: data.name,
      showHints: data.showHints,
      isLoading: false,
    ));
  }

  Future<void> _onThemeToggle(
      SettingsThemeToggled event, Emitter<SettingsState> emit) async {
    final next =
        state.themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    emit(state.copyWith(themeMode: next));
    await repo.saveTheme(next);
  }

  Future<void> _onNameChanged(
      SettingsNameChanged event, Emitter<SettingsState> emit) async {
    emit(state.copyWith(name: event.name));
    await repo.saveName(event.name);
  }

  Future<void> _onHintsToggled(
      SettingsHintsToggled event, Emitter<SettingsState> emit) async {
    emit(state.copyWith(showHints: event.value));
    await repo.saveShowHints(event.value);
  }
}

import 'package:aira/core/core.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';

part 'switch_theme_cubit.freezed.dart';
part 'switch_theme_state.dart';

class SwitchThemeCubit extends Cubit<SwitchThemeState> {
  new({required HiveService hiveService})
    : super(const SwitchThemeState.initial()) {
    _hiveService = hiveService;
  }

  late HiveService _hiveService;

  void retrieveTheme() {
    final storedTheme = _hiveService.retrieveThemeMode();
    emit(SwitchThemeState.loaded(theme: storedTheme));
  }

  void switchTheme(ThemeMode theme) {
    emit(const SwitchThemeState.loading());
    _hiveService.persistThemeMode(theme);
    final storedTheme = _hiveService.retrieveThemeMode();
    emit(SwitchThemeState.loaded(theme: storedTheme));
  }
}

import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'switch_theme_cubit.freezed.dart';
part 'switch_theme_state.dart';

class SwitchThemeCubit extends Cubit<SwitchThemeState> {
  SwitchThemeCubit({required HiveService hiveService})
    : super(const SwitchThemeState.initial()) {
    _hiveService = hiveService;
  }

  late HiveService _hiveService;

  void retrieveTheme() {
    final storedTheme = _hiveService.retrieveTheme();
    emit(SwitchThemeState.loaded(theme: storedTheme));
  }

  void switchTheme(UserTheme theme) {
    emit(const SwitchThemeState.loading());
    _hiveService.persistTheme(theme);
    final storedTheme = _hiveService.retrieveTheme()!;
    emit(SwitchThemeState.loaded(theme: storedTheme));
  }
}

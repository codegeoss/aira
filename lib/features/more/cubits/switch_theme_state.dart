part of 'switch_theme_cubit.dart';

@freezed
class SwitchThemeState with _$SwitchThemeState {
  const factory SwitchThemeState.initial() = _Initial;
  const factory SwitchThemeState.loading() = _Loading;
  const factory SwitchThemeState.loaded({required UserTheme? theme}) = _Loaded;
}

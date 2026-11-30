part of 'switch_theme_cubit.dart';

@freezed
class SwitchThemeState with _$SwitchThemeState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({required UserTheme? theme}) = _Loaded;
}

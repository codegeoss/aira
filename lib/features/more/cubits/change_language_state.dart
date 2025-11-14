part of 'change_language_cubit.dart';

@freezed
class ChangeLanguageState with _$ChangeLanguageState {
  const factory ChangeLanguageState.initial() = _Initial;
  const factory ChangeLanguageState.loading() = _Loading;
  const factory ChangeLanguageState.loaded({Language? language}) = _Loaded;
}

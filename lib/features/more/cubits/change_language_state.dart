part of 'change_language_cubit.dart';

@freezed
class ChangeLanguageState with _$ChangeLanguageState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({required Language language}) = _Loaded;
}

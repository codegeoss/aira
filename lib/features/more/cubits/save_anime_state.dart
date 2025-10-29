part of 'save_anime_cubit.dart';

@freezed
class SaveAnimeState with _$SaveAnimeState {
  const factory SaveAnimeState.initial() = _Initial;
  const factory SaveAnimeState.loading() = _Loading;
  const factory SaveAnimeState.loaded({required bool isSaved}) = _Loaded;
  const factory SaveAnimeState.error({required String error}) = _Error;
}

part of 'save_anime_cubit.dart';

@freezed
class SaveAnimeState with _$SaveAnimeState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({required bool isSaved}) = _Loaded;
  const factory error({required String error}) = _Error;
}

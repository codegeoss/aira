part of 'search_anime_cubit.dart';

@freezed
class SearchAnimeState with _$SearchAnimeState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({required TraceMoeDto response}) = _Loaded;
  const factory error({required String error}) = _Error;
}

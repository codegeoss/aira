part of 'search_anime_cubit.dart';

@freezed
class SearchAnimeState with _$SearchAnimeState {
  const factory SearchAnimeState.initial() = _Initial;
  const factory SearchAnimeState.loading() = _Loading;
  const factory SearchAnimeState.loaded({required TraceMoeDto response}) =
      _Loaded;
  const factory SearchAnimeState.error({required String error}) = _Error;
}

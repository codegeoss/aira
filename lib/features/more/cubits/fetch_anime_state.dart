part of 'fetch_anime_cubit.dart';

@freezed
class FetchAnimeState with _$FetchAnimeState {
  const factory FetchAnimeState.initial() = _Initial;
  const factory FetchAnimeState.loading() = _Loading;
  const factory FetchAnimeState.loaded({
    required List<TraceMoeResultDto> animes,
  }) = _Loaded;
  const factory FetchAnimeState.error({required String error}) = _Error;
}

part of 'fetch_anime_cubit.dart';

@freezed
class FetchAnimeState with _$FetchAnimeState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({required List<TraceMoeResultDto> animes}) = _Loaded;
  const factory error({required String error}) = _Error;
}

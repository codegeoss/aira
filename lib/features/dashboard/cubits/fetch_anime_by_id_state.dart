part of 'fetch_anime_by_id_cubit.dart';

@freezed
class FetchAnimeByIdState with _$FetchAnimeByIdState {
  const factory FetchAnimeByIdState.initial() = _Initial;
  const factory FetchAnimeByIdState.loading() = _Loading;
  const factory FetchAnimeByIdState.loaded({required MetadataDto response}) =
      _Loaded;
  const factory FetchAnimeByIdState.error({required String error}) = _Error;
}

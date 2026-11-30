part of 'fetch_anime_by_id_cubit.dart';

@freezed
class FetchAnimeByIdState with _$FetchAnimeByIdState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({required MetadataDto response}) = _Loaded;
  const factory error({required String error}) = _Error;
}

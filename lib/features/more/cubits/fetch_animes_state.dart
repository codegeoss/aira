part of 'fetch_animes_cubit.dart';

@freezed
class FetchAnimesState with _$FetchAnimesState {
  const factory FetchAnimesState.initial() = _Initial;
  const factory FetchAnimesState.loading() = _Loading;
  const factory FetchAnimesState.loaded({
    required List<TraceMoeResultDto> animes,
  }) = _Loaded;
  const factory FetchAnimesState.error({required String error}) = _Error;
}

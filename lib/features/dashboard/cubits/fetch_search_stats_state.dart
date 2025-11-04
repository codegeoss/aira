part of 'fetch_search_stats_cubit.dart';

@freezed
class FetchSearchStatsState with _$FetchSearchStatsState {
  const factory FetchSearchStatsState.initial() = _Initial;
  const factory FetchSearchStatsState.loading() = _Loading;
  const factory FetchSearchStatsState.loaded({
    required List<SearchStatsDto> searchStats,
  }) = _Loaded;
  const factory FetchSearchStatsState.error({required String error}) = _Error;
}

part of 'fetch_search_stats_cubit.dart';

@freezed
class FetchSearchStatsState with _$FetchSearchStatsState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({required SearchStatsDto? searchStats}) = _Loaded;
  const factory error({required String error}) = _Error;
}

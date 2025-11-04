part of 'update_search_stats_cubit.dart';

@freezed
class UpdateSearchStatsState with _$UpdateSearchStatsState {
  const factory UpdateSearchStatsState.initial() = _Initial;
  const factory UpdateSearchStatsState.loading() = _Loading;
  const factory UpdateSearchStatsState.loaded({required bool isUpdated}) =
      _Loaded;
  const factory UpdateSearchStatsState.error({required String error}) = _Error;
}

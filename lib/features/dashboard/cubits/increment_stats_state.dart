part of 'increment_stats_cubit.dart';

@freezed
class IncrementStatsState with _$IncrementStatsState {
  const factory IncrementStatsState.initial() = _Initial;
  const factory IncrementStatsState.loading() = _Loading;
  const factory IncrementStatsState.loaded({required bool hasUpdated}) =
      _Loaded;
  const factory IncrementStatsState.error({required String error}) = _Error;
}

part of 'increment_stats_cubit.dart';

@freezed
class IncrementStatsState with _$IncrementStatsState {
  const factory initial() = _Initial;
  const factory loading() = _Loading;
  const factory loaded({required bool hasUpdated}) = _Loaded;
  const factory error({required String error}) = _Error;
}

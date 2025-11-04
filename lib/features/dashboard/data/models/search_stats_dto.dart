import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_stats_dto.freezed.dart';
part 'search_stats_dto.g.dart';

@freezed
abstract class SearchStatsDto with _$SearchStatsDto {
  const factory SearchStatsDto({
    required String user_id,
    required int total_searches,
    required int searches_failed,
    required int searches_passed,
  }) = _SearchStatsDto;

  factory SearchStatsDto.fromJson(Map<String, dynamic> json) =>
      _$SearchStatsDtoFromJson(json);
}

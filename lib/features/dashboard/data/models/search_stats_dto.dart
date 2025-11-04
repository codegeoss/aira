import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_stats_dto.freezed.dart';
part 'search_stats_dto.g.dart';

@freezed
abstract class SearchStatsDto with _$SearchStatsDto {
  const factory SearchStatsDto({
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'total_searches') required int totalSearches,
    @JsonKey(name: 'searches_failed') required int searchesFailed,
    @JsonKey(name: 'searches_passed') required int searchesPassed,
  }) = _SearchStatsDto;

  factory SearchStatsDto.fromJson(Map<String, dynamic> json) =>
      _$SearchStatsDtoFromJson(json);
}

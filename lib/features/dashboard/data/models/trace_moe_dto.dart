import 'package:aira/features/features.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trace_moe_dto.freezed.dart';
part 'trace_moe_dto.g.dart';

@freezed
abstract class TraceMoeDto with _$TraceMoeDto {
  const factory({
    required int frameCount,
    required String error,
    required List<TraceMoeResultDto> result,
  }) = _TraceMoeDto;

  factory fromJson(Map<String, dynamic> json) => _$TraceMoeDtoFromJson(json);
}

@freezed
abstract class TraceMoeResultDto with _$TraceMoeResultDto {
  const factory({
    required TraceMoeAnilistDto anilist,
    required String filename,
    required double duration,
    required double from,
    required double to,
    required double at,
    required double similarity,
    required String video,
    required String image,
    @StringOrIntConverter() StringOrInt? episode,
  }) = _TraceMoeResultDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$TraceMoeResultDtoFromJson(json);
}

@freezed
abstract class TraceMoeAnilistDto with _$TraceMoeAnilistDto {
  const factory({
    required int id,
    required int idMal,
    required TraceMoeTitleDto title,
    required List<String> synonyms,
    required bool isAdult,
  }) = _TraceMoeAnilistDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$TraceMoeAnilistDtoFromJson(json);
}

@freezed
abstract class TraceMoeTitleDto with _$TraceMoeTitleDto {
  const factory({
    required String native,
    required String? romaji,
    required String? english,
  }) = _TraceMoeTitleDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$TraceMoeTitleDtoFromJson(json);
}

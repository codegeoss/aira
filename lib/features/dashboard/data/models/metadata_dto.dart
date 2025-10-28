import 'package:freezed_annotation/freezed_annotation.dart';

part 'metadata_dto.freezed.dart';
part 'metadata_dto.g.dart';

@freezed
abstract class MetadataDto with _$MetadataDto {
  const factory MetadataDto({
    required MetadataData data,
  }) = _MetadataDto;

  factory MetadataDto.fromJson(Map<String, dynamic> json) =>
      _$MetadataDtoFromJson(json);
}

@freezed
abstract class MetadataData with _$MetadataData {
  const factory MetadataData({
    @JsonKey(name: 'Media') required MediaDto media,
  }) = _MetadataData;

  factory MetadataData.fromJson(Map<String, dynamic> json) =>
      _$MetadataDataFromJson(json);
}

@freezed
abstract class MediaDto with _$MediaDto {
  const factory MediaDto({
    required int id,
    required TitleDto title,
    String? description,
    String? status,
    CharacterConnectionDto? characters,
    StaffConnectionDto? staff,
  }) = _MediaDto;

  factory MediaDto.fromJson(Map<String, dynamic> json) =>
      _$MediaDtoFromJson(json);
}

@freezed
abstract class TitleDto with _$TitleDto {
  const factory TitleDto({
    String? romaji,
    String? english,
    String? native,
  }) = _TitleDto;

  factory TitleDto.fromJson(Map<String, dynamic> json) =>
      _$TitleDtoFromJson(json);
}

@freezed
abstract class CharacterConnectionDto with _$CharacterConnectionDto {
  const factory CharacterConnectionDto({
    required List<CharacterEdgeDto> edges,
  }) = _CharacterConnectionDto;

  factory CharacterConnectionDto.fromJson(Map<String, dynamic> json) =>
      _$CharacterConnectionDtoFromJson(json);
}

@freezed
abstract class CharacterEdgeDto with _$CharacterEdgeDto {
  const factory CharacterEdgeDto({
    required CharacterNodeDto node,
  }) = _CharacterEdgeDto;

  factory CharacterEdgeDto.fromJson(Map<String, dynamic> json) =>
      _$CharacterEdgeDtoFromJson(json);
}

@freezed
abstract class CharacterNodeDto with _$CharacterNodeDto {
  const factory CharacterNodeDto({
    required CharacterNameDto name,
    required CharacterImageDto image,
  }) = _CharacterNodeDto;

  factory CharacterNodeDto.fromJson(Map<String, dynamic> json) =>
      _$CharacterNodeDtoFromJson(json);
}

@freezed
abstract class CharacterNameDto with _$CharacterNameDto {
  const factory CharacterNameDto({
    required String full,
  }) = _CharacterNameDto;

  factory CharacterNameDto.fromJson(Map<String, dynamic> json) =>
      _$CharacterNameDtoFromJson(json);
}

@freezed
abstract class CharacterImageDto with _$CharacterImageDto {
  const factory CharacterImageDto({
    required String medium,
  }) = _CharacterImageDto;

  factory CharacterImageDto.fromJson(Map<String, dynamic> json) =>
      _$CharacterImageDtoFromJson(json);
}

@freezed
abstract class StaffConnectionDto with _$StaffConnectionDto {
  const factory StaffConnectionDto({
    required List<StaffEdgeDto> edges,
  }) = _StaffConnectionDto;

  factory StaffConnectionDto.fromJson(Map<String, dynamic> json) =>
      _$StaffConnectionDtoFromJson(json);
}

@freezed
abstract class StaffEdgeDto with _$StaffEdgeDto {
  const factory StaffEdgeDto({
    required StaffNodeDto node,
  }) = _StaffEdgeDto;

  factory StaffEdgeDto.fromJson(Map<String, dynamic> json) =>
      _$StaffEdgeDtoFromJson(json);
}

@freezed
abstract class StaffNodeDto with _$StaffNodeDto {
  const factory StaffNodeDto({
    required StaffNameDto name,
    required StaffImageDto image,
  }) = _StaffNodeDto;

  factory StaffNodeDto.fromJson(Map<String, dynamic> json) =>
      _$StaffNodeDtoFromJson(json);
}

@freezed
abstract class StaffNameDto with _$StaffNameDto {
  const factory StaffNameDto({
    required String full,
  }) = _StaffNameDto;

  factory StaffNameDto.fromJson(Map<String, dynamic> json) =>
      _$StaffNameDtoFromJson(json);
}

@freezed
abstract class StaffImageDto with _$StaffImageDto {
  const factory StaffImageDto({
    required String medium,
  }) = _StaffImageDto;

  factory StaffImageDto.fromJson(Map<String, dynamic> json) =>
      _$StaffImageDtoFromJson(json);
}

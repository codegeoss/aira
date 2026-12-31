import 'package:freezed_annotation/freezed_annotation.dart';

part 'metadata_dto.freezed.dart';
part 'metadata_dto.g.dart';

@freezed
abstract class MetadataDto with _$MetadataDto {
  const factory({@JsonKey(name: 'Media') required MediaDto media}) =
      _MetadataDto;

  factory fromJson(Map<String, dynamic> json) => _$MetadataDtoFromJson(json);
}

@freezed
abstract class MediaDto with _$MediaDto {
  const factory({
    required int id,
    required TitleDto title,
    String? description,
    String? status,
    CharacterConnectionDto? characters,
    StaffConnectionDto? staff,
  }) = _MediaDto;

  factory fromJson(Map<String, dynamic> json) => _$MediaDtoFromJson(json);
}

@freezed
abstract class TitleDto with _$TitleDto {
  const factory({String? romaji, String? english, String? native}) = _TitleDto;

  factory fromJson(Map<String, dynamic> json) => _$TitleDtoFromJson(json);
}

@freezed
abstract class CharacterConnectionDto with _$CharacterConnectionDto {
  const factory({required List<CharacterEdgeDto> edges}) =
      _CharacterConnectionDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$CharacterConnectionDtoFromJson(json);
}

@freezed
abstract class CharacterEdgeDto with _$CharacterEdgeDto {
  const factory({required CharacterNodeDto node}) = _CharacterEdgeDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$CharacterEdgeDtoFromJson(json);
}

@freezed
abstract class CharacterNodeDto with _$CharacterNodeDto {
  const factory({
    required CharacterNameDto name,
    required CharacterImageDto image,
  }) = _CharacterNodeDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$CharacterNodeDtoFromJson(json);
}

@freezed
abstract class CharacterNameDto with _$CharacterNameDto {
  const factory({required String full}) = _CharacterNameDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$CharacterNameDtoFromJson(json);
}

@freezed
abstract class CharacterImageDto with _$CharacterImageDto {
  const factory({required String medium}) = _CharacterImageDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$CharacterImageDtoFromJson(json);
}

@freezed
abstract class StaffConnectionDto with _$StaffConnectionDto {
  const factory({required List<StaffEdgeDto> edges}) = _StaffConnectionDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$StaffConnectionDtoFromJson(json);
}

@freezed
abstract class StaffEdgeDto with _$StaffEdgeDto {
  const factory({required StaffNodeDto node}) = _StaffEdgeDto;

  factory fromJson(Map<String, dynamic> json) => _$StaffEdgeDtoFromJson(json);
}

@freezed
abstract class StaffNodeDto with _$StaffNodeDto {
  const factory({required StaffNameDto name, required StaffImageDto image}) =
      _StaffNodeDto;

  factory fromJson(Map<String, dynamic> json) => _$StaffNodeDtoFromJson(json);
}

@freezed
abstract class StaffNameDto with _$StaffNameDto {
  const factory({required String full}) = _StaffNameDto;

  factory fromJson(Map<String, dynamic> json) => _$StaffNameDtoFromJson(json);
}

@freezed
abstract class StaffImageDto with _$StaffImageDto {
  const factory({required String medium}) = _StaffImageDto;

  factory fromJson(Map<String, dynamic> json) => _$StaffImageDtoFromJson(json);
}

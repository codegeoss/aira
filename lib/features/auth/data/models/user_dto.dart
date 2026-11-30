import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
abstract class UserDto with _$UserDto {
  const factory({String? id, String? username, String? email}) = _UserDto;

  factory fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);
}

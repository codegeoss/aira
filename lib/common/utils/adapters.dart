import 'dart:convert';

import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';
import 'package:hive_ce/hive.dart';

class UserDetailsAdapter extends TypeAdapter<UserDto> {
  @override
  final typeId = 1;

  @override
  UserDto read(BinaryReader reader) {
    return UserDto.fromJson(
      Map<String, dynamic>.of(
        json.decode(reader.read() as String) as Map<String, dynamic>,
      ),
    );
  }

  @override
  void write(BinaryWriter writer, UserDto obj) {
    writer.write(json.encode(obj.toJson()));
  }
}

class TraceMoeAdapter extends TypeAdapter<TraceMoeResultDto> {
  @override
  final typeId = 2;

  @override
  TraceMoeResultDto read(BinaryReader reader) {
    return TraceMoeResultDto.fromJson(
      Map<String, dynamic>.of(
        json.decode(reader.read() as String) as Map<String, dynamic>,
      ),
    );
  }

  @override
  void write(BinaryWriter writer, TraceMoeResultDto obj) {
    writer.write(json.encode(obj.toJson()));
  }
}

class ThemeAdapter extends TypeAdapter<UserTheme> {
  @override
  final typeId = 3;

  @override
  UserTheme read(BinaryReader reader) {
    return UserTheme.values[reader.readInt()];
  }

  @override
  void write(BinaryWriter writer, UserTheme obj) {
    writer.writeInt(obj.index);
  }
}

class LanguageAdapter extends TypeAdapter<Language> {
  @override
  final typeId = 4;

  @override
  Language read(BinaryReader reader) {
    return Language.values[reader.readInt()];
  }

  @override
  void write(BinaryWriter writer, Language obj) {
    writer.writeInt(obj.index);
  }
}

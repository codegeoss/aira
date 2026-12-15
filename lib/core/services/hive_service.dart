import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:logger/logger.dart';
import 'package:material_ui/material_ui.dart';

abstract class HiveService {
  Future<void> initBoxes();
  void persistUserDetails({required UserDto userDetails});
  UserDto? retrieveUserDetails();
  void persistAnime({required List<TraceMoeResultDto> anime});
  List<TraceMoeResultDto>? retrieveAnime();
  void persistThemeMode(ThemeMode themeMode);
  ThemeMode retrieveThemeMode();
  void persistLanguage(Language language);
  Language retrieveLanguage();
  void clearBox();
}

class HiveServiceImplementation implements HiveService {
  @override
  Future<void> initBoxes() async {
    await Hive.initFlutter();

    const secureStorage = FlutterSecureStorage();
    final encryptionKeyString = await secureStorage.read(
      key: AiraConfig.instance!.values.hiveBoxEncryptionKey,
    );
    if (encryptionKeyString == null) {
      final key = Hive.generateSecureKey();
      await secureStorage.write(
        key: AiraConfig.instance!.values.hiveBoxEncryptionKey,
        value: base64UrlEncode(key),
      );
    }
    final key = await secureStorage.read(
      key: AiraConfig.instance!.values.hiveBoxEncryptionKey,
    );
    final encryptionKeyUint8List = base64Url.decode(key!);

    Hive
      ..registerAdapter(UserDetailsAdapter())
      ..registerAdapter(TraceMoeAdapter());

    await _openSafeHiveBox(
      name: AiraConfig.instance!.values.hiveBoxKey,
      encryptionKey: encryptionKeyUint8List,
    );
  }

  Future<Box<dynamic>> _openSafeHiveBox({
    required String name,
    required Uint8List encryptionKey,
  }) async {
    try {
      final box = await Hive.openBox<dynamic>(
        name,
        encryptionCipher: HiveAesCipher(encryptionKey),
      );

      _validateBoxContents(box);

      return box;
    } catch (e) {
      final isCorruption =
          e is HiveError ||
          e is FormatException ||
          e is TypeError ||
          e is NoSuchMethodError ||
          (e is FileSystemException && _isTornWriteError(e));

      if (!isCorruption) rethrow;

      Logger().d(
        '[Hive] Corruption detected in box "$name": $e. '
        'Deleting and re-creating.',
      );

      await Hive.deleteBoxFromDisk(name);

      return await Hive.openBox<dynamic>(
        name,
        encryptionCipher: HiveAesCipher(encryptionKey),
      );
    }
  }

  void _validateBoxContents(Box<dynamic> box) {
    for (final key in box.keys) {
      final value = box.get(key);
      _deepRead(value);
    }
  }

  void _deepRead(dynamic value) {
    if (value is List) {
      value.forEach(_deepRead);
      return;
    }

    if (value is Map) {
      for (final entry in value.entries) {
        _deepRead(entry.value);
      }
    }
  }

  bool _isTornWriteError(FileSystemException e) {
    final msg = e.message.toLowerCase();
    return msg.contains('corrupt') ||
        msg.contains('unexpected end') ||
        msg.contains('invalid') ||
        msg.contains('truncated');
  }

  @override
  void clearBox() {
    unawaited(
      Hive.box<dynamic>(AiraConfig.instance!.values.hiveBoxKey)
          .deleteAll(['userDetails', 'anime']),
    );
  }

  @override
  void persistUserDetails({required UserDto userDetails}) {
    unawaited(
      Hive.box<dynamic>(AiraConfig.instance!.values.hiveBoxKey)
          .put('userDetails', userDetails),
    );
  }

  @override
  UserDto? retrieveUserDetails() {
    final box = Hive.box<dynamic>(AiraConfig.instance!.values.hiveBoxKey);
    final userDetails = box.get('userDetails') as UserDto?;
    if (userDetails == null) return null;
    return userDetails;
  }

  @override
  void persistAnime({required List<TraceMoeResultDto> anime}) {
    unawaited(
      Hive.box<dynamic>(AiraConfig.instance!.values.hiveBoxKey)
          .put('anime', anime),
    );
  }

  @override
  List<TraceMoeResultDto>? retrieveAnime() {
    final box = Hive.box<dynamic>(AiraConfig.instance!.values.hiveBoxKey);
    final anime = box.get('anime') as List<TraceMoeResultDto>?;
    if (anime == null) return null;
    return anime;
  }

  @override
  void persistThemeMode(ThemeMode themeMode) {
    unawaited(
      Hive.box<dynamic>(AiraConfig.instance!.values.hiveBoxKey)
          .put('themeMode', themeMode.toString()),
    );
  }

  @override
  ThemeMode retrieveThemeMode() {
    final themeMode = Hive.box<dynamic>(
      AiraConfig.instance!.values.hiveBoxKey,
    ).get('themeMode') as String?;

    return ThemeMode.values.firstWhere(
      (element) => element.toString() == themeMode,
      orElse: () => ThemeMode.light,
    );
  }

  @override
  void persistLanguage(Language language) {
    unawaited(
      Hive.box<dynamic>(AiraConfig.instance!.values.hiveBoxKey)
          .put('language', language.toString()),
    );
  }

  @override
  Language retrieveLanguage() {
    final language = Hive.box<dynamic>(
      AiraConfig.instance!.values.hiveBoxKey,
    ).get('language') as String?;

    return Language.values.firstWhere(
      (element) => element.toString() == language,
      orElse: () => Language.english,
    );
  }
}

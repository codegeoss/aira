import 'dart:async';
import 'dart:convert';

import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:hive_ce_flutter/adapters.dart';

abstract class HiveService {
  Future<void> initBoxes();
  void persistUserDetails({required UserDto userDetails});
  UserDto? retrieveUserDetails();
  void persistAnime({required List<TraceMoeResultDto> anime});
  List<TraceMoeResultDto>? retrieveAnime();
  void persistTheme(UserTheme theme);
  UserTheme? retrieveTheme();
  void persistLanguage(Language language);
  Language? retrieveLanguage();
  Store? cacheStore();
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
      ..registerAdapter(TraceMoeAdapter())
      ..registerAdapter(ThemeAdapter())
      ..registerAdapter(LanguageAdapter());

    await Hive.openBox<dynamic>(
      AiraConfig.instance!.values.hiveBoxKey,
      encryptionCipher: HiveAesCipher(encryptionKeyUint8List),
    );
  }

  @override
  void clearBox() {
    unawaited(
      Hive.box<dynamic>(
        AiraConfig.instance!.values.hiveBoxKey,
      ).deleteAll([
        'userDetails',
        'anime',
      ]),
    );
  }

  @override
  void persistUserDetails({required UserDto userDetails}) {
    unawaited(
      Hive.box<dynamic>(
        AiraConfig.instance!.values.hiveBoxKey,
      ).put('userDetails', userDetails),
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
      Hive.box<dynamic>(
        AiraConfig.instance!.values.hiveBoxKey,
      ).put('anime', anime),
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
  void persistTheme(UserTheme theme) {
    unawaited(
      Hive.box<dynamic>(
        AiraConfig.instance!.values.hiveBoxKey,
      ).put('theme', theme),
    );
  }

  @override
  UserTheme? retrieveTheme() {
    final box = Hive.box<dynamic>(AiraConfig.instance!.values.hiveBoxKey);
    final theme = box.get('theme') as UserTheme?;
    if (theme == null) return null;
    return theme;
  }

  @override
  void persistLanguage(Language language) {
    unawaited(
      Hive.box<dynamic>(
        AiraConfig.instance!.values.hiveBoxKey,
      ).put('language', language),
    );
  }

  @override
  Language? retrieveLanguage() {
    final box = Hive.box<dynamic>(AiraConfig.instance!.values.hiveBoxKey);
    final language = box.get('language') as Language?;
    if (language == null) return null;
    return language;
  }

  @override
  Store? cacheStore() {
    final box = Hive.box<dynamic>(AiraConfig.instance!.values.hiveBoxKey);
    final store = box.get('store') as Store?;
    if (store == null) return null;
    return store;
  }
}

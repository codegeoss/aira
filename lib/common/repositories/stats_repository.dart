import 'package:aira/common/constants/enums.dart';
import 'package:aira/common/constants/global.dart';
import 'package:aira/features/features.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class StatsRepository {
  Future<bool> updateSearchStats(SearchStatsDto stats);
  Stream<SearchStatsDto?> fetchSearchStats({required String userId});
  Future<bool> incrementStats({
    required String userId,
    required bool isSuccess,
  });
}

class StatsRepositoryImpl implements StatsRepository {
  new({required this._firebaseFirestore});

  late final FirebaseFirestore _firebaseFirestore;
  final BuildFlavour _buildFlavour = AiraConfig.instance!.values.buildFlavour;

  String get _statsCollection => switch (_buildFlavour) {
    .development => 'development_search_stats',
    .production => 'production_search_stats',
    _ => throw UnsupportedError('Unsupported build flavour: $_buildFlavour'),
  };

  CollectionReference<Map<String, dynamic>> get _statsRef =>
      _firebaseFirestore.collection(_statsCollection);

  @override
  Future<bool> updateSearchStats(SearchStatsDto stats) async {
    try {
      await _statsRef
          .doc(stats.userId)
          .set(stats.toJson(), SetOptions(merge: true));

      return true;
    } catch (_) {
      rethrow;
    }
  }

  @override
  Stream<SearchStatsDto?> fetchSearchStats({required String userId}) {
    try {
      return _statsRef
          .doc(userId)
          .snapshots()
          .map(
            (snapshot) => snapshot.exists
                ? SearchStatsDto.fromJson(snapshot.data()!)
                : null,
          );
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<bool> incrementStats({
    required String userId,
    required bool isSuccess,
  }) async {
    try {
      return await _firebaseFirestore.runTransaction((transaction) async {
        final document = _statsRef.doc(userId);
        final snapshot = await transaction.get(document);

        final currentStats = snapshot.exists
            ? SearchStatsDto.fromJson(snapshot.data()!)
            : SearchStatsDto(
                userId: userId,
                totalSearches: 0,
                searchesFailed: 0,
                searchesPassed: 0,
              );

        final updatedStats = currentStats.copyWith(
          totalSearches: currentStats.totalSearches + 1,
          searchesPassed: isSuccess
              ? currentStats.searchesPassed + 1
              : currentStats.searchesPassed,
          searchesFailed: isSuccess
              ? currentStats.searchesFailed
              : currentStats.searchesFailed + 1,
        );

        transaction.set(document, updatedStats.toJson());

        return true;
      });
    } catch (_) {
      rethrow;
    }
  }
}

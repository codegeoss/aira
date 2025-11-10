import 'package:aira/features/features.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StatsRepository {
  StatsRepository({required SupabaseClient supabase}) : _supabase = supabase;

  late final SupabaseClient _supabase;
  static const String _statsTable = 'search_stats';

  Future<bool> updateSearchStats(
    SearchStatsDto stats,
  ) async {
    try {
      final response = await _supabase
          .from(_statsTable)
          .upsert(
            stats.toJson(),
          )
          .select();

      return response.isNotEmpty;
    } catch (_) {
      rethrow;
    }
  }

  Stream<SearchStatsDto?> fetchSearchStats({
    required String userId,
  }) {
    try {
      final stats = _supabase
          .from(_statsTable)
          .stream(primaryKey: ['id'])
          .eq('user_id', userId)
          .map(
            (rows) =>
                rows.isNotEmpty ? SearchStatsDto.fromJson(rows.first) : null,
          );

      return stats;
    } catch (_) {
      rethrow;
    }
  }

  Future<bool> incrementStats({
    required String userId,
    required bool isSuccess,
  }) async {
    try {
      final response = await _supabase
          .from(_statsTable)
          .select()
          .eq('user_id', userId)
          .maybeSingle();

      final currentStats = response != null
          ? SearchStatsDto.fromJson(response)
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

      final isUpdated = await updateSearchStats(updatedStats);

      return isUpdated;
    } catch (_) {
      rethrow;
    }
  }
}

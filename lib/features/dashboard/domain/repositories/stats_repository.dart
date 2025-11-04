import 'package:aira/features/features.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StatsRepository {
  StatsRepository({required SupabaseClient supabase}) : _supabase = supabase;

  late final SupabaseClient _supabase;
  static const String _statsTable = 'search_stats';

  Future<bool> updateSearchStats({
    required String userId,
    required int total,
    required int failed,
    required int passed,
  }) async {
    try {
      final response = await _supabase
          .from(_statsTable)
          .upsert(
            SearchStatsDto(
              user_id: userId,
              total_searches: total,
              searches_failed: failed,
              searches_passed: passed,
            ).toJson(),
          )
          .select();

      return response.isNotEmpty;
    } catch (_) {
      rethrow;
    }
  }
}

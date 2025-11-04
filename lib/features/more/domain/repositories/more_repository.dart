import 'package:aira/features/features.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MoreRepository {
  MoreRepository({required SupabaseClient supabase}) : _supabase = supabase;

  late final SupabaseClient _supabase;
  static const String _profilesTable = 'profiles';
  static const String _historiesTable = 'histories';

  Future<UserDto?> fetchUser(String userId) async {
    try {
      final response = await _supabase
          .from(_profilesTable)
          .select()
          .eq('id', userId)
          .maybeSingle();

      if (response == null) return null;

      return UserDto.fromJson(response);
    } catch (_) {
      rethrow;
    }
  }

  Future<bool> saveAnime({
    required String userId,
    required String image,
    required TraceMoeResultDto result,
  }) async {
    try {
      final response = await _supabase
          .from(_historiesTable)
          .insert({
            'user_id': userId,
            'anilist': result.anilist.toJson(),
            'filename': result.filename,
            'duration': result.duration,
            'from': result.from,
            'to': result.to,
            'at': result.at,
            'similarity': result.similarity,
            'video': result.video,
            'image': image,
            'episode': result.episode?.value.toString(),
          })
          .select()
          .single();

      return response.isNotEmpty;
    } catch (_) {
      rethrow;
    }
  }

  Stream<List<TraceMoeResultDto>> fetchAnimes(String userId) {
    try {
      final animes = _supabase
          .from(_historiesTable)
          .stream(primaryKey: ['id'])
          .eq('user_id', userId)
          .map((rows) => rows.map(TraceMoeResultDto.fromJson).toList());

      return animes;
    } catch (_) {
      rethrow;
    }
  }
}

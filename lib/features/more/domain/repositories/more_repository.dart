import 'package:aira/features/features.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MoreRepository {
  MoreRepository({required SupabaseClient supabase}) : _supabase = supabase;

  late final SupabaseClient _supabase;
  static const String profileTable = 'profiles';

  Future<UserDto?> fetchUser(String id) async {
    try {
      final response = await _supabase
          .from(profileTable)
          .select()
          .eq('id', id)
          .maybeSingle();

      if (response == null) return null;

      return UserDto.fromJson(response);
    } catch (_) {
      rethrow;
    }
  }
}

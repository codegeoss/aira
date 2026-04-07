import 'package:aira/features/features.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  AuthRepository({required SupabaseClient supabase}) : _supabase = supabase;

  late final SupabaseClient _supabase;
  static const String profilesTable = 'profiles';

  Future<AuthResponse> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      return response;
    } catch (_) {
      rethrow;
    }
  }

  Future<AuthResponse> signUpWithEmailAndPassword({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user != null) {
        await _supabase
            .from(profilesTable)
            .insert(
              UserDto(
                id: response.user!.id,
                email: email,
                username: username,
              ).toJson(),
            );
      }

      return response;
    } catch (_) {
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } catch (_) {
      rethrow;
    }
  }

  Future<bool> checkUserExists(String email) async {
    try {
      await _supabase.auth.signInWithOtp(
        email: email,
        shouldCreateUser: false,
      );
      return true;
    } on AuthApiException catch (error) {
      if (error.statusCode == '422') {
        return false;
      }
      rethrow;
    } on Exception catch (_) {
      rethrow;
    }
  }
}

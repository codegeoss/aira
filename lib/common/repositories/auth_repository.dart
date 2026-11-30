import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide User;

class AuthRepository {
  new({required this._supabase, required this._firebaseAuth});

  late final SupabaseClient _supabase;
  late final FirebaseAuth _firebaseAuth;
  static const String profilesTable = 'profiles';

  Future<User?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      return response.user;
    } catch (_) {
      rethrow;
    }
  }

  Future<User?> signUpWithEmailAndPassword({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      await response.user?.updateDisplayName(username);

      return response.user;
    } catch (_) {
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } catch (_) {
      rethrow;
    }
  }

  Future<bool> checkUserExists(String email) async {
    try {
      final userExists = await _supabase
          .from(profilesTable)
          .select('id')
          .eq('email', email)
          .limit(1)
          .maybeSingle();

      return userExists != null;
    } catch (_) {
      rethrow;
    }
  }
}

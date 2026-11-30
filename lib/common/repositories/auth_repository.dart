import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository {
  new({required this._firebaseAuth});

  late final FirebaseAuth _firebaseAuth;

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
}

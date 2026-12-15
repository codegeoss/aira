import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  Future<User?> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<User?> signUpWithEmailAndPassword({
    required String username,
    required String email,
    required String password,
  });

  Future<void> forgotPassword(String email);

  Future<void> signOut();
}

class AuthRepositoryImpl implements AuthRepository {
  new({required this._firebaseAuth});

  late final FirebaseAuth _firebaseAuth;

  @override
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

  @override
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

  @override
  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<void> forgotPassword(String email) {
    try {
      return _firebaseAuth.sendPasswordResetEmail(
        email: email.trim(),
        actionCodeSettings: ActionCodeSettings(
          url: 'https://aira.page.link/reset-password',
          handleCodeInApp: true,
          androidPackageName: 'com.aira.app',
          iOSBundleId: 'com.aira.app',
        ),
      );
    } catch (_) {
      rethrow;
    }
  }
}

import '../entities/auth_user.dart';

/// Repository contract for authentication operations
abstract class AuthRepository {
  Future<AuthUser?> getCurrentUser();

  Future<AuthUser> signUp({
    required String email,
    required String password,
    required String displayName,
    String? phoneNumber,
  });

  /// Sign up as a Church Official account
  Future<AuthUser> signUpOfficial({
    required String email,
    required String password,
    required String displayName,
    required String phoneNumber,
    required String organization,
    required String title,
  });

  Future<AuthUser> signIn({
    required String email,
    required String password,
  });

  Future<void> signInWithOTP({required String phoneNumber});

  Future<AuthUser> verifyOTP({
    required String phoneNumber,
    required String token,
  });

  Future<void> signOut();

  Future<void> resetPassword({required String email});

  Future<AuthUser> updateProfile({
    String? displayName,
    String? phoneNumber,
    String? profilePictureUrl,
    String? bio,
  });

  Future<void> deleteAccount();

  Stream<AuthUser?> get authStateChanges;
}

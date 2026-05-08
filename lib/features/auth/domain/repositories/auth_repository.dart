import '../entities/auth_user.dart';

/// Repository contract for authentication operations
abstract class AuthRepository {
  /// Get current authenticated user
  Future<AuthUser?> getCurrentUser();

  /// Sign up with email and password
  Future<AuthUser> signUp({
    required String email,
    required String password,
    required String displayName,
    String? phoneNumber,
  });

  /// Sign in with email and password
  Future<AuthUser> signIn({
    required String email,
    required String password,
  });

  /// Sign in with OTP (for SMS-based auth)
  Future<void> signInWithOTP({
    required String phoneNumber,
  });

  /// Verify OTP token
  Future<AuthUser> verifyOTP({
    required String phoneNumber,
    required String token,
  });

  /// Sign out current user
  Future<void> signOut();

  /// Reset password
  Future<void> resetPassword({
    required String email,
  });

  /// Update user profile
  Future<AuthUser> updateProfile({
    String? displayName,
    String? phoneNumber,
    String? profilePictureUrl,
    String? bio,
  });

  /// Delete user account
  Future<void> deleteAccount();

  /// Stream of auth state changes
  Stream<AuthUser?> get authStateChanges;
}

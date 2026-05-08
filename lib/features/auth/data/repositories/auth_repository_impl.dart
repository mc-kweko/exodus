import 'package:supabase_flutter/supabase_flutter.dart' hide AuthUser;

import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/auth_user_model.dart';

/// Supabase implementation of AuthRepository
class AuthRepositoryImpl implements AuthRepository {
  final SupabaseClient _supabaseClient;

  AuthRepositoryImpl(this._supabaseClient);

  @override
  Future<AuthUser?> getCurrentUser() async {
    try {
      final user = _supabaseClient.auth.currentUser;
      if (user == null) return null;

      // Fetch extended user profile from users table
      final response = await _supabaseClient
          .from('users')
          .select()
          .eq('id', user.id)
          .single();

      return AuthUserModel.fromSupabaseAuth(
        userId: user.id,
        email: user.email ?? '',
        userProfile: response as Map<String, dynamic>,
      );
    } on PostgrestException catch (e) {
      if (e.code == 'PGRST116') {
        // User profile not found, create it
        return _createUserProfile(user: _supabaseClient.auth.currentUser);
      }
      rethrow;
    }
  }

  @override
  Future<AuthUser> signUp({
    required String email,
    required String password,
    required String displayName,
    String? phoneNumber,
  }) async {
    // display_name stored in Supabase Auth metadata — always works,
    // no custom table required.
    final response = await _supabaseClient.auth.signUp(
      email: email,
      password: password,
      data: {
        'display_name': displayName,
        if (phoneNumber != null) 'phone': phoneNumber,
      },
    );

    final userId = response.user?.id;
    if (userId == null) throw Exception('Sign up failed — please try again.');

    // Best-effort profile row — only works if the table exists.
    try {
      await _supabaseClient.from('users').upsert({
        'id': userId,
        'email': email,
        'display_name': displayName,
        if (phoneNumber != null) 'phone': phoneNumber,
      });
    } catch (_) {}

    // Best-effort notification prefs row.
    try {
      await _supabaseClient
          .from('notification_preferences')
          .upsert({'user_id': userId});
    } catch (_) {}

    return AuthUserModel(
      id: userId,
      email: email,
      displayName: displayName,
      phoneNumber: phoneNumber,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _supabaseClient.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.user == null) throw Exception('Sign in failed.');

    // Return a minimal user immediately; profile loads lazily.
    return AuthUserModel(
      id: response.user!.id,
      email: response.user!.email ?? email,
      createdAt: DateTime.parse(response.user!.createdAt),
    );
  }

  @override
  Future<void> signInWithOTP({
    required String phoneNumber,
  }) async {
    try {
      await _supabaseClient.auth.signInWithOtp(
        phone: phoneNumber,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AuthUser> verifyOTP({
    required String phoneNumber,
    required String token,
  }) async {
    try {
      final response = await _supabaseClient.auth.verifyOTP(
        phone: phoneNumber,
        token: token,
        type: OtpType.sms,
      );

      if (response.user == null) {
        throw Exception('OTP verification failed');
      }

      final user = await getCurrentUser();
      if (user == null) throw Exception('User profile not found after OTP verify');

      return user;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _supabaseClient.auth.signOut();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> resetPassword({
    required String email,
  }) async {
    try {
      await _supabaseClient.auth.resetPasswordForEmail(email);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AuthUser> updateProfile({
    String? displayName,
    String? phoneNumber,
    String? profilePictureUrl,
    String? bio,
  }) async {
    try {
      final user = _supabaseClient.auth.currentUser;
      if (user == null) throw Exception('No authenticated user');

      final updates = <String, dynamic>{};
      if (displayName != null) updates['display_name'] = displayName;
      if (phoneNumber != null) updates['phone'] = phoneNumber;
      if (profilePictureUrl != null) updates['profile_picture_url'] = profilePictureUrl;
      if (bio != null) updates['bio'] = bio;
      updates['updated_at'] = DateTime.now().toIso8601String();

      await _supabaseClient
          .from('users')
          .update(updates)
          .eq('id', user.id);

      final updated = await getCurrentUser();
      if (updated == null) throw Exception('Failed to fetch updated profile');

      return updated;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteAccount() async {
    try {
      // In a real app, this would trigger a Supabase Function to delete the user
      // For now, just sign out
      await signOut();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Stream<AuthUser?> get authStateChanges {
    return _supabaseClient.auth.onAuthStateChange.map((data) {
      final session = data.session;
      if (session == null) return null;

      return AuthUserModel(
        id: session.user.id,
        email: session.user.email ?? '',
        createdAt: DateTime.parse(session.user.createdAt),
      );
    });
  }

  /// Helper to create user profile when it doesn't exist
  Future<AuthUser?> _createUserProfile({required User? user}) async {
    if (user == null) return null;

    try {
      await _supabaseClient.from('users').insert({
        'id': user.id,
        'email': user.email,
        'display_name': user.userMetadata?['display_name'] as String? ?? 'User',
      });

      await _supabaseClient.from('notification_preferences').insert({
        'user_id': user.id,
      });

      return AuthUserModel(
        id: user.id,
        email: user.email ?? '',
        createdAt: DateTime.parse(user.createdAt),
      );
    } catch (e) {
      return null;
    }
  }
}

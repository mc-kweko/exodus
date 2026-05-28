import 'package:supabase_flutter/supabase_flutter.dart' hide AuthUser;

import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/auth_user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SupabaseClient _supabaseClient;

  AuthRepositoryImpl(this._supabaseClient);

  @override
  Future<AuthUser?> getCurrentUser() async {
    try {
      final user = _supabaseClient.auth.currentUser;
      if (user == null) return null;

      final response = await _supabaseClient
          .from('users')
          .select()
          .eq('id', user.id)
          .single();

      return AuthUserModel.fromSupabaseAuth(
        userId: user.id,
        email: user.email ?? '',
        userProfile: response,
      );
    } on PostgrestException catch (e) {
      if (e.code == 'PGRST116') {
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
    final response = await _supabaseClient.auth.signUp(
      email: email,
      password: password,
      data: {
        'display_name': displayName,
        'account_type': 'member',
        if (phoneNumber != null) 'phone': phoneNumber,
      },
    );

    final userId = response.user?.id;
    if (userId == null) throw Exception('Sign up failed — please try again.');

    try {
      await _supabaseClient.from('users').upsert({
        'id': userId,
        'email': email,
        'display_name': displayName,
        'account_type': 'member',
        if (phoneNumber != null) 'phone': phoneNumber,
      });
    } catch (_) {}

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
      accountType: AccountType.member,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<AuthUser> signUpOfficial({
    required String email,
    required String password,
    required String displayName,
    required String phoneNumber,
    required String organization,
    required String title,
  }) async {
    final response = await _supabaseClient.auth.signUp(
      email: email,
      password: password,
      data: {
        'display_name': displayName,
        'account_type': 'official',
        'phone': phoneNumber,
        'organization': organization,
        'title': title,
      },
    );

    final userId = response.user?.id;
    if (userId == null) throw Exception('Sign up failed — please try again.');

    // Persist official profile row — account_type = 'official'
    try {
      await _supabaseClient.from('users').upsert({
        'id': userId,
        'email': email,
        'display_name': displayName,
        'phone': phoneNumber,
        'account_type': 'official',
        // Store organization & title in bio field until a dedicated column exists
        'bio': '$title — $organization',
      });
    } catch (_) {}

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
      bio: '$title — $organization',
      accountType: AccountType.official,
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

    if (response.user == null) {
      throw Exception(
        'Please confirm your email first, then try signing in again.',
      );
    }

    return AuthUserModel(
      id: response.user!.id,
      email: response.user!.email ?? email,
      accountType: AuthUserModel.parseAccountType(
        response.user!.userMetadata?['account_type'],
      ),
      createdAt: DateTime.parse(response.user!.createdAt),
    );
  }

  @override
  Future<void> signInWithOTP({required String phoneNumber}) async {
    await _supabaseClient.auth.signInWithOtp(phone: phoneNumber);
  }

  @override
  Future<AuthUser> verifyOTP({
    required String phoneNumber,
    required String token,
  }) async {
    final response = await _supabaseClient.auth.verifyOTP(
      phone: phoneNumber,
      token: token,
      type: OtpType.sms,
    );

    if (response.user == null) throw Exception('OTP verification failed');

    final user = await getCurrentUser();
    if (user == null) throw Exception('User profile not found after OTP verify');
    return user;
  }

  @override
  Future<void> signOut() async {
    await _supabaseClient.auth.signOut();
  }

  @override
  Future<void> resetPassword({required String email}) async {
    await _supabaseClient.auth.resetPasswordForEmail(email);
  }

  @override
  Future<AuthUser> updateProfile({
    String? displayName,
    String? phoneNumber,
    String? profilePictureUrl,
    String? bio,
  }) async {
    final user = _supabaseClient.auth.currentUser;
    if (user == null) throw Exception('No authenticated user');

    final updates = <String, dynamic>{
      'updated_at': DateTime.now().toIso8601String(),
      if (displayName != null) 'display_name': displayName,
      if (phoneNumber != null) 'phone': phoneNumber,
      if (profilePictureUrl != null) 'profile_picture_url': profilePictureUrl,
      if (bio != null) 'bio': bio,
    };

    await _supabaseClient.from('users').update(updates).eq('id', user.id);

    final updated = await getCurrentUser();
    if (updated == null) throw Exception('Failed to fetch updated profile');
    return updated;
  }

  @override
  Future<void> deleteAccount() async {
    await signOut();
  }

  @override
  Stream<AuthUser?> get authStateChanges {
    return _supabaseClient.auth.onAuthStateChange.map((data) {
      final session = data.session;
      if (session == null) return null;

      return AuthUserModel(
        id: session.user.id,
        email: session.user.email ?? '',
        accountType: AuthUserModel.parseAccountType(
          session.user.userMetadata?['account_type'],
        ),
        createdAt: DateTime.parse(session.user.createdAt),
      );
    });
  }

  Future<AuthUser?> _createUserProfile({required User? user}) async {
    if (user == null) return null;
    try {
      final accountType =
          user.userMetadata?['account_type'] as String? ?? 'member';
      await _supabaseClient.from('users').insert({
        'id': user.id,
        'email': user.email,
        'display_name':
            user.userMetadata?['display_name'] as String? ?? 'User',
        'account_type': accountType,
      });
      await _supabaseClient
          .from('notification_preferences')
          .insert({'user_id': user.id});

      return AuthUserModel(
        id: user.id,
        email: user.email ?? '',
        accountType: AuthUserModel.parseAccountType(accountType),
        createdAt: DateTime.parse(user.createdAt),
      );
    } catch (_) {
      return null;
    }
  }
}

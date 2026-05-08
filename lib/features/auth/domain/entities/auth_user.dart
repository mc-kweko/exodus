import 'package:flutter/foundation.dart';

/// Auth user entity representing authenticated user
@immutable
class AuthUser {
  final String id;
  final String email;
  final String? displayName;
  final String? phoneNumber;
  final String? profilePictureUrl;
  final String? bio;
  final bool emailVerified;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const AuthUser({
    required this.id,
    required this.email,
    this.displayName,
    this.phoneNumber,
    this.profilePictureUrl,
    this.bio,
    this.emailVerified = false,
    required this.createdAt,
    this.updatedAt,
  });

  /// Returns true if user profile is complete
  bool get isProfileComplete =>
      displayName != null && displayName!.isNotEmpty;

  @override
  String toString() =>
      'AuthUser(id: $id, email: $email, displayName: $displayName)';
}

import 'package:flutter/foundation.dart';

enum AccountType { member, official }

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
  final AccountType accountType;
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
    this.accountType = AccountType.member,
    required this.createdAt,
    this.updatedAt,
  });

  bool get isOfficial => accountType == AccountType.official;

  /// Returns true if user profile is complete
  bool get isProfileComplete =>
      displayName != null && displayName!.isNotEmpty;

  @override
  String toString() =>
      'AuthUser(id: $id, email: $email, displayName: $displayName, accountType: $accountType)';
}

import '../../../auth/domain/entities/auth_user.dart';

/// Data model for AuthUser with JSON serialization
class AuthUserModel extends AuthUser {
  AuthUserModel({
    required String id,
    required String email,
    String? displayName,
    String? phoneNumber,
    String? profilePictureUrl,
    String? bio,
    bool emailVerified = false,
    AccountType accountType = AccountType.member,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) : super(
    id: id,
    email: email,
    displayName: displayName,
    phoneNumber: phoneNumber,
    profilePictureUrl: profilePictureUrl,
    bio: bio,
    emailVerified: emailVerified,
    accountType: accountType,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );

  // ignore: library_private_types_in_public_api
  static AccountType parseAccountType(dynamic raw) {
    if (raw == 'official') return AccountType.official;
    return AccountType.member;
  }

  /// Create from Supabase user and extended profile
  factory AuthUserModel.fromSupabaseAuth({
    required String userId,
    required String email,
    Map<String, dynamic>? userProfile,
  }) {
    return AuthUserModel(
      id: userId,
      email: email,
      displayName: userProfile?['display_name'] as String?,
      phoneNumber: userProfile?['phone'] as String?,
      profilePictureUrl: userProfile?['profile_picture_url'] as String?,
      bio: userProfile?['bio'] as String?,
      emailVerified: userProfile?['email_verified'] as bool? ?? false,
      accountType: parseAccountType(userProfile?['account_type']),
      createdAt: userProfile?['created_at'] != null
          ? DateTime.parse(userProfile!['created_at'] as String)
          : DateTime.now(),
      updatedAt: userProfile?['updated_at'] != null
          ? DateTime.parse(userProfile!['updated_at'] as String)
          : null,
    );
  }

  /// Convert to JSON for API requests
  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'display_name': displayName,
    'phone': phoneNumber,
    'profile_picture_url': profilePictureUrl,
    'bio': bio,
    'account_type': accountType.name,
  };

  /// Create copy with modifications
  AuthUserModel copyWith({
    String? id,
    String? email,
    String? displayName,
    String? phoneNumber,
    String? profilePictureUrl,
    String? bio,
    bool? emailVerified,
    AccountType? accountType,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AuthUserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profilePictureUrl: profilePictureUrl ?? this.profilePictureUrl,
      bio: bio ?? this.bio,
      emailVerified: emailVerified ?? this.emailVerified,
      accountType: accountType ?? this.accountType,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

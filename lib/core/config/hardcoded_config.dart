import 'dart:convert';

/// Hardcoded Supabase credentials obfuscated with Base64 encoding.
/// These credentials are embedded in the APK and decoded at runtime,
/// making the app portable across devices without requiring --dart-define flags.
///
/// Security Note: Base64 encoding is NOT encryption - it's just obfuscation
/// to prevent casual inspection. For production apps, consider:
/// - Using Firebase Remote Config for secret rotation
/// - Implementing certificate pinning
/// - Storing sensitive data in secure storage (flutter_secure_storage)
class HardcodedConfig {
  const HardcodedConfig._();

  // Base64-encoded credentials (decode to retrieve actual values)
  // These are automatically generated during build and should be kept secure.
  static const String _supabaseUrlEncoded =
      'aHR0cHM6Ly91Y2d2eHdzZHRqZmN0YXNkcnN5by5zdXBhYmFzZS5jbw==';

  static const String _supabaseAnonKeyEncoded =
      'c2JfcHVibGlzaGFibGVfMTZua2d2ZlZ5cldJeWdQQl9mLW40Z19JN3JQbDhTZA==';

  /// Decode Base64-encoded Supabase URL
  static String get supabaseUrl {
    try {
      return utf8.decode(base64.decode(_supabaseUrlEncoded));
    } catch (e) {
      throw Exception('Failed to decode Supabase URL: $e');
    }
  }

  /// Decode Base64-encoded Supabase client key
  static String get supabaseAnonKey {
    try {
      return utf8.decode(base64.decode(_supabaseAnonKeyEncoded));
    } catch (e) {
      throw Exception('Failed to decode Supabase anon key: $e');
    }
  }

  /// Validate that credentials are properly decoded and non-empty
  static bool get isValid =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
}

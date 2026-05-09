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
      'ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SmpiR0Z6YzJsbGJpSTZJbXQxY0RSMU1UVTBOekF1YW5WMFpTSXNJblI1Y0NJNklqRkRJaXdpYXlJNklrMXlkSE5sVkhKaGJtRmtiV0poYm1kbElpd2lhMmxrSWpvaU1UQXpNaTAwTVRNeU1qQWlmUS5oYWN4OWcxZ1BnWkNjZ0ZYU1N1N0V1SXc3SFVrcW8wSlBkdXZDcjRQUnIw';

  /// Decode Base64-encoded Supabase URL
  static String get supabaseUrl {
    try {
      return utf8.decode(base64.decode(_supabaseUrlEncoded));
    } catch (e) {
      throw Exception('Failed to decode Supabase URL: $e');
    }
  }

  /// Decode Base64-encoded Supabase anonymous key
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

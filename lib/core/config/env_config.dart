import 'hardcoded_config.dart';

class EnvConfig {
  const EnvConfig._();

  // Environment variables take precedence (set via --dart-define at build time)
  // If not provided, fall back to hardcoded values embedded in the APK
  static String get supabaseUrl {
    final envUrl = String.fromEnvironment('SUPABASE_URL');
    if (envUrl.isNotEmpty) return envUrl;
    return HardcodedConfig.supabaseUrl;
  }

  static String get supabaseAnonKey {
    final envKey = String.fromEnvironment('SUPABASE_ANON_KEY');
    if (envKey.isNotEmpty) return envKey;
    return HardcodedConfig.supabaseAnonKey;
  }

  static bool get hasSupabaseConfig =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
}

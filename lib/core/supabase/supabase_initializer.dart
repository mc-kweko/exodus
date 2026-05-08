import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/env_config.dart';

class SupabaseInitializer {
  const SupabaseInitializer._();

  static Future<void> initialize() async {
    if (!EnvConfig.hasSupabaseConfig) {
      // App can boot in offline-first mode; Supabase operations fail gracefully.
      return;
    }

    await Supabase.initialize(
      url: EnvConfig.supabaseUrl,
      anonKey: EnvConfig.supabaseAnonKey,
    );
  }
}

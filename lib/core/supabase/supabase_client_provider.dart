import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/env_config.dart';

final supabaseClientProvider = Provider<SupabaseClient?>((ref) {
  if (!EnvConfig.hasSupabaseConfig) {
    return null;
  }

  return Supabase.instance.client;
});

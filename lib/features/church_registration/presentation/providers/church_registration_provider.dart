import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/supabase/supabase_client_provider.dart';
import '../../data/church_registration_repository.dart';

final churchRegistrationRepositoryProvider =
    Provider<ChurchRegistrationRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) {
    throw StateError('Supabase is not configured');
  }
  return ChurchRegistrationRepository(client);
});
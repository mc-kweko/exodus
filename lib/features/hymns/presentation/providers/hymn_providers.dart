import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/supabase/supabase_client_provider.dart';
import '../../data/repositories/hymn_repository_impl.dart';
import '../../domain/entities/hymn.dart';

final hymnRepositoryProvider = Provider<HymnRepositoryImpl>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) {
    throw StateError('Supabase is not configured');
  }

  return HymnRepositoryImpl(client);
});

final hymnsProvider = FutureProvider<List<Hymn>>((ref) async {
  return ref.watch(hymnRepositoryProvider).getHymns();
});
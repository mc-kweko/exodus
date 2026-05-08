import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/hymn.dart';
import '../models/hymn_model.dart';

class HymnRepositoryImpl {
  final SupabaseClient _supabaseClient;

  HymnRepositoryImpl(this._supabaseClient);

  Future<List<Hymn>> getHymns() async {
    final data = await _supabaseClient
        .from('hymns')
        .select()
        .eq('category', 'gospel_hymn_book')
        .eq('is_public', true)
        .order('hymn_number', ascending: true);

    return (data as List)
        .map((json) => HymnModel.fromJson(json as Map<String, dynamic>))
        .toList(growable: false);
  }
}
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/domain/taxonomy/taxonomy_models.dart';

final taxonomyProvider = FutureProvider<List<TaxonomyModel>>((ref) async {
  try {
    final response = await Supabase.instance.client
        .from('v5_taxonomies')
        .select()
        .order('name', ascending: true);

    final rawList = List<Map<String, dynamic>>.from(response as List);
    return rawList.map((json) => TaxonomyModel.fromJson(json)).toList();
  } catch (e, stack) {
    print('🔥 SUPABASE TAXONOMY FETCH ERROR: $e');
    print('🔥 STACKTRACE: $stack');
    throw Exception('Failed to fetch taxonomies: $e\n$stack');
  }
});

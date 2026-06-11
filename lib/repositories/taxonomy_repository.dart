import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/domain/taxonomy/taxonomy_models.dart';

final taxonomyRepositoryProvider = Provider<TaxonomyRepository>((ref) {
  return TaxonomyRepository(Supabase.instance.client);
});

final taxonomyGraphProvider = FutureProvider<List<TaxonomyModel>>((ref) async {
  final repository = ref.watch(taxonomyRepositoryProvider);
  return repository.fetchTaxonomyGraph();
});

class TaxonomyRepository {
  final SupabaseClient supabase;

  TaxonomyRepository(this.supabase);

  Future<List<TaxonomyModel>> fetchTaxonomyGraph() async {
    try {
      final response = await supabase
          .from('v5_taxonomies')
          .select('*, v5_taxonomy_mappings(v5_recruiting_bodies(*))')
          .order('name', ascending: true);

      final rawList = List<Map<String, dynamic>>.from(response as List);
      return rawList.map((json) => TaxonomyModel.fromJson(json)).toList();
    } catch (e, stack) {
      print('🔥 SUPABASE TAXONOMY GRAPH FETCH ERROR: $e');
      print('🔥 STACKTRACE: $stack');
      throw Exception('Failed to fetch taxonomy graph: $e\n$stack');
    }
  }
}

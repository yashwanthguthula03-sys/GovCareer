import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/repositories/taxonomy_repository.dart';

abstract final class _C {
  static const Color bg         = Color(0xFF111111);
  static const Color surface    = Color(0xFF1A1A1A);
  static const Color border     = Color(0xFF2A2A2A);
  static const Color textHi     = Color(0xFFFFFFFF);
  static const Color textMid    = Color(0xFFA0A0A0);
  static const Color emerald    = Color(0xFF2E7B54); 
}

class TaxonomyValidationScreen extends ConsumerWidget {
  const TaxonomyValidationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final graphAsync = ref.watch(taxonomyGraphProvider);

    return Scaffold(
      backgroundColor: _C.bg,
      appBar: AppBar(
        backgroundColor: _C.surface,
        title: const Text(
          "Dev: Taxonomy Graph",
          style: TextStyle(color: _C.textHi, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: _C.textHi),
      ),
      body: SafeArea(
        child: graphAsync.when(
          loading: () => const Center(child: CircularProgressIndicator(color: _C.emerald)),
          error: (err, stack) => Center(child: Text("Error: $err", style: const TextStyle(color: Colors.red))),
          data: (taxonomies) {
            if (taxonomies.isEmpty) {
              return const Center(child: Text("No taxonomies found.", style: TextStyle(color: _C.textHi)));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: taxonomies.length,
              itemBuilder: (context, index) {
                final taxonomy = taxonomies[index];
                return Card(
                  color: _C.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: _C.border),
                  ),
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          taxonomy.name ?? 'Unknown Taxonomy',
                          style: const TextStyle(
                            color: _C.textHi,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Bodies: ${taxonomy.bodies.length}",
                          style: const TextStyle(
                            color: _C.textMid,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: taxonomy.bodies.map((body) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: _C.bg,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: _C.border),
                              ),
                              child: Text(
                                body.name ?? 'Unknown',
                                style: const TextStyle(
                                  color: _C.textHi,
                                  fontSize: 12,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

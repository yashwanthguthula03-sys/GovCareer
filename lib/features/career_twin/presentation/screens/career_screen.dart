import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/career_twin_form_provider.dart';

class CareerScreen extends ConsumerWidget {
  const CareerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final formState = ref.watch(careerTwinFormProvider);
    final twin = formState.twin;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Career Twin'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'IDENTITY',
              style: theme.textTheme.labelLarge?.copyWith(
                letterSpacing: 2.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    _buildIdentityRow(Icons.flag, 'Target Role', twin.targetRole ?? 'Not set', theme),
                    const Divider(height: 32),
                    _buildIdentityRow(Icons.school, 'Education', 'Not set', theme), // Hardcoded placeholder until schema mapped
                    const Divider(height: 32),
                    _buildIdentityRow(Icons.public, 'Target Country', twin.targetCountry ?? 'Not set', theme),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 48),

            Text(
              'CAREER EVIDENCE VAULT',
              style: theme.textTheme.labelLarge?.copyWith(
                letterSpacing: 2.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Skills Vault Empty State
            _buildVaultEmptyState(
              icon: Icons.psychology,
              title: 'Skills',
              message: 'Add your first skill to improve Career Fitness.',
              theme: theme,
            ),
            const SizedBox(height: 16),

            // Projects Vault Empty State
            _buildVaultEmptyState(
              icon: Icons.account_tree,
              title: 'Projects',
              message: 'Add your first project to improve Career Fitness.',
              theme: theme,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIdentityRow(IconData icon, String label, String value, ThemeData theme) {
    return Row(
      children: [
        Icon(icon, color: theme.colorScheme.outline),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: theme.textTheme.labelLarge?.copyWith(fontSize: 12)),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVaultEmptyState({required IconData icon, required String title, required String message, required ThemeData theme}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                shape: BoxShape.circle,
                border: Border.all(color: theme.colorScheme.outline),
              ),
              child: Icon(icon, color: theme.colorScheme.onSurface),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(message, style: theme.textTheme.labelLarge),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/career_twin_provider.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class CareerTwinScreen extends ConsumerWidget {
  const CareerTwinScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final twinState = ref.watch(careerTwinNotifierProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('My Career Twin', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white70),
            onPressed: () {
              ref.read(authNotifierProvider.notifier).signOut();
            },
          )
        ],
      ),
      body: twinState.when(
        loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF6366F1))),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.redAccent, size: 48),
              const SizedBox(height: 16),
              Text('Failed to load twin: $error', style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.invalidate(careerTwinNotifierProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (twin) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildIdentityCard(
                  context: context,
                  ref: ref,
                  title: 'Target Role',
                  value: twin?.targetRole,
                  icon: Icons.work_outline,
                  fieldKey: 'targetRole',
                ),
                const SizedBox(height: 16),
                _buildIdentityCard(
                  context: context,
                  ref: ref,
                  title: 'Target Country',
                  value: twin?.targetCountry,
                  icon: Icons.public,
                  fieldKey: 'targetCountry',
                ),
                const SizedBox(height: 16),
                _buildIdentityCard(
                  context: context,
                  ref: ref,
                  title: 'Current Status',
                  value: twin?.currentStatus,
                  icon: Icons.school_outlined,
                  fieldKey: 'currentStatus',
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildIdentityCard({
    required BuildContext context,
    required WidgetRef ref,
    required String title,
    required String? value,
    required IconData icon,
    required String fieldKey,
  }) {
    final isSet = value != null && value.isNotEmpty;

    return InkWell(
      onTap: () => _showEditBottomSheet(context, ref, title, value, fieldKey),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSet ? const Color(0xFF1E1E24) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSet ? const Color(0xFF6366F1).withOpacity(0.5) : Colors.white24,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSet ? const Color(0xFF6366F1) : Colors.grey, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title.toUpperCase(),
                    style: TextStyle(
                      color: isSet ? const Color(0xFF6366F1) : Colors.grey,
                      fontSize: 10,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isSet ? value! : 'Not set',
                    style: TextStyle(
                      color: isSet ? Colors.white : Colors.grey,
                      fontSize: 18,
                      fontWeight: isSet ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.edit, color: Colors.grey, size: 20),
          ],
        ),
      ),
    );
  }

  void _showEditBottomSheet(
    BuildContext context,
    WidgetRef ref,
    String title,
    String? currentValue,
    String fieldKey,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E1E24),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: _EditTwinForm(
          title: title,
          initialValue: currentValue,
          fieldKey: fieldKey,
          onSave: (newValue) {
            final notifier = ref.read(careerTwinNotifierProvider.notifier);
            
            // Map the fieldKey to the respective update parameter
            switch (fieldKey) {
              case 'targetRole':
                notifier.updateTwinData(targetRole: newValue);
                break;
              case 'targetCountry':
                notifier.updateTwinData(targetCountry: newValue);
                break;
              case 'currentStatus':
                notifier.updateTwinData(currentStatus: newValue);
                break;
            }
          },
        ),
      ),
    );
  }
}

class _EditTwinForm extends StatefulWidget {
  final String title;
  final String? initialValue;
  final String fieldKey;
  final Function(String) onSave;

  const _EditTwinForm({
    required this.title,
    required this.initialValue,
    required this.fieldKey,
    required this.onSave,
  });

  @override
  State<_EditTwinForm> createState() => _EditTwinFormState();
}

class _EditTwinFormState extends State<_EditTwinForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onSave(_controller.text.trim());
      // Because we use Optimistic UI, we can pop immediately!
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Update ${widget.title}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _controller,
              style: const TextStyle(color: Colors.white),
              autofocus: true,
              decoration: InputDecoration(
                labelText: widget.title,
                labelStyle: const TextStyle(color: Colors.grey),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.white24),
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Color(0xFF6366F1)),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a value';
                }
                return null;
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6366F1),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'SAVE',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/career_twin_form_provider.dart';
import '../widgets/dynamic_skills_section.dart';
import '../widgets/dynamic_projects_section.dart';
import '../widgets/dynamic_certificates_section.dart';
import '../../../../core/presentation/screens/main_scaffold.dart';

class CareerTwinSetupScreen extends ConsumerStatefulWidget {
  const CareerTwinSetupScreen({super.key});

  @override
  ConsumerState<CareerTwinSetupScreen> createState() => _CareerTwinSetupScreenState();
}

class _CareerTwinSetupScreenState extends ConsumerState<CareerTwinSetupScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(careerTwinFormProvider.notifier).loadTwin(ref.read(currentUserIdProvider));
    });
  }

  void _onSave() async {
    if (_formKey.currentState!.validate()) {
      final success = await ref.read(careerTwinFormProvider.notifier).saveTwin();
      if (!mounted) return;

      if (!success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to save profile. Please try again.'), backgroundColor: Colors.red),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Career Twin Profile Saved Successfully!'), backgroundColor: Colors.green),
      );
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => MainScaffold()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(careerTwinFormProvider);
    final provider = ref.read(careerTwinFormProvider.notifier);
    final userId = ref.watch(currentUserIdProvider);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Edit Career Twin'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('CORE PROFILE', style: theme.textTheme.labelLarge?.copyWith(fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1.5)),
              const SizedBox(height: 16),
              
              // Education (New)
              TextFormField(
                initialValue: '', // Add mapping to twin model if added to schema
                style: TextStyle(color: colors.onSurface),
                decoration: const InputDecoration(
                  labelText: 'Highest Education',
                ),
              ),
              const SizedBox(height: 16),

              // Current Role
              TextFormField(
                initialValue: formState.twin.currentRole,
                style: TextStyle(color: colors.onSurface),
                onChanged: (val) => provider.updateTwin(currentRole: val),
                decoration: const InputDecoration(
                  labelText: 'Current Role',
                ),
              ),
              const SizedBox(height: 16),

              // Target Role
              TextFormField(
                initialValue: formState.twin.targetRole,
                style: TextStyle(color: colors.onSurface),
                onChanged: (val) => provider.updateTwin(targetRole: val),
                validator: (val) => val == null || val.isEmpty ? 'Target Role is required' : null,
                decoration: const InputDecoration(
                  labelText: 'Target Role *',
                ),
              ),
              const SizedBox(height: 16),

              // Target Country
              TextFormField(
                initialValue: formState.twin.targetCountry,
                style: TextStyle(color: colors.onSurface),
                onChanged: (val) => provider.updateTwin(targetCountry: val),
                decoration: const InputDecoration(
                  labelText: 'Target Country',
                ),
              ),
              
              const SizedBox(height: 32),
              const Divider(),
              const SizedBox(height: 32),

              DynamicSkillsSection(
                initialSkills: formState.skills,
                userId: userId,
                onChanged: provider.updateSkills,
              ),

              const SizedBox(height: 32),
              const Divider(),
              const SizedBox(height: 32),

              DynamicProjectsSection(
                initialProjects: formState.projects,
                userId: userId,
                onChanged: provider.updateProjects,
              ),

              const SizedBox(height: 32),
              const Divider(),
              const SizedBox(height: 32),

              DynamicCertificatesSection(
                initialCertificates: formState.certificates,
                userId: userId,
                onChanged: provider.updateCertificates,
              ),

              const SizedBox(height: 48),

              ElevatedButton(
                onPressed: formState.isLoading ? null : _onSave,
                child: formState.isLoading 
                    ? SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: colors.surface))
                    : const Text('Save Career Twin', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }
}

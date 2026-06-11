import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/career_twin_model.dart';
import '../../data/models/skill_model.dart';
import '../../data/models/project_model.dart';
import '../../data/models/certificate_model.dart';
import '../../data/repositories/career_twin_repository.dart';

// Provides the user ID. Normally this would read from the Auth state.
// For now, we mock a fallback or require it to be passed.
final currentUserIdProvider = Provider<String>((ref) => 'TEMP_USER_ID');

class CareerTwinFormState {
  final CareerTwinModel twin;
  final List<SkillModel> skills;
  final List<ProjectModel> projects;
  final List<CertificateModel> certificates;
  final bool isLoading;
  final String? error;

  CareerTwinFormState({
    required this.twin,
    required this.skills,
    required this.projects,
    required this.certificates,
    this.isLoading = false,
    this.error,
  });

  CareerTwinFormState copyWith({
    CareerTwinModel? twin,
    List<SkillModel>? skills,
    List<ProjectModel>? projects,
    List<CertificateModel>? certificates,
    bool? isLoading,
    String? error,
  }) {
    return CareerTwinFormState(
      twin: twin ?? this.twin,
      skills: skills ?? this.skills,
      projects: projects ?? this.projects,
      certificates: certificates ?? this.certificates,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class CareerTwinFormProvider extends StateNotifier<CareerTwinFormState> {
  final CareerTwinRepository _repository;
  final String _userId;

  CareerTwinFormProvider(this._repository, this._userId)
      : super(CareerTwinFormState(
          twin: CareerTwinModel(id: '', userId: _userId),
          skills: [],
          projects: [],
          certificates: [],
        ));

  void updateTwin({String? currentRole, String? targetRole, String? targetCountry}) {
    state = state.copyWith(
      twin: state.twin.copyWith(
        currentRole: currentRole ?? state.twin.currentRole,
        targetRole: targetRole ?? state.twin.targetRole,
        targetCountry: targetCountry ?? state.twin.targetCountry,
      ),
    );
  }

  void updateSkills(List<SkillModel> skills) {
    state = state.copyWith(skills: skills);
  }

  void updateProjects(List<ProjectModel> projects) {
    state = state.copyWith(projects: projects);
  }

  void updateCertificates(List<CertificateModel> certificates) {
    state = state.copyWith(certificates: certificates);
  }

  Future<void> saveForm() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      // Upsert the main twin profile
      await _repository.upsertCareerTwin(state.twin);
      
      // In a full implementation, you would also sync skills, projects, and certificates here.
      // This might involve deleting old ones and bulk inserting the new ones, or upserting individually.
      
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final careerTwinFormProvider = StateNotifierProvider<CareerTwinFormProvider, CareerTwinFormState>((ref) {
  final repo = ref.watch(careerTwinRepositoryProvider);
  final userId = ref.watch(currentUserIdProvider);
  return CareerTwinFormProvider(repo, userId);
});

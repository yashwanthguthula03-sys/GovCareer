// lib/features/career_twin/domain/entities/career_twin_entity.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Feature : career_twin
// Layer   : Domain → Entities
// ────────────────────────────────────────────────────────────────────────────

class CareerTwinEntity {
  final String id;
  final String userId;
  final String currentRole;
  final String targetRole;
  final String targetCountry;
  final List<String> skills;
  final int careerScore;

  const CareerTwinEntity({
    required this.id,
    required this.userId,
    required this.currentRole,
    required this.targetRole,
    required this.targetCountry,
    required this.skills,
    required this.careerScore,
  });

  CareerTwinEntity copyWith({
    String? id,
    String? userId,
    String? currentRole,
    String? targetRole,
    String? targetCountry,
    List<String>? skills,
    int? careerScore,
  }) {
    return CareerTwinEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      currentRole: currentRole ?? this.currentRole,
      targetRole: targetRole ?? this.targetRole,
      targetCountry: targetCountry ?? this.targetCountry,
      skills: skills ?? List.from(this.skills),
      careerScore: careerScore ?? this.careerScore,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CareerTwinEntity) return false;
    
    if (id != other.id) return false;
    if (userId != other.userId) return false;
    if (currentRole != other.currentRole) return false;
    if (targetRole != other.targetRole) return false;
    if (targetCountry != other.targetCountry) return false;
    if (careerScore != other.careerScore) return false;
    
    if (skills.length != other.skills.length) return false;
    for (int i = 0; i < skills.length; i++) {
      if (skills[i] != other.skills[i]) return false;
    }
    
    return true;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      userId,
      currentRole,
      targetRole,
      targetCountry,
      careerScore,
      Object.hashAll(skills),
    );
  }

  @override
  String toString() {
    return 'CareerTwinEntity(id: $id, userId: $userId, currentRole: $currentRole, targetRole: $targetRole, targetCountry: $targetCountry, skills: $skills, careerScore: $careerScore)';
  }
}

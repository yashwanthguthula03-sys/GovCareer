import '../../domain/entities/income_stream_entity.dart';

class IncomeStreamModel {
  final String backendId;
  final String title;
  final String difficultyLevel;
  final bool isActive;

  IncomeStreamModel({
    required this.backendId,
    required this.title,
    required this.difficultyLevel,
    required this.isActive,
  });

  factory IncomeStreamModel.fromJson(Map<String, dynamic> json) {
    String mapTier(String tier) {
      switch (tier.toUpperCase()) {
        case 'EASY': return 'Easy';
        case 'DIFFICULT': return 'Difficult';
        case 'MODERATE':
        default: return 'Moderate';
      }
    }

    return IncomeStreamModel(
      backendId: json['id'] as String,
      title: json['name'] as String,
      difficultyLevel: mapTier(json['tier'] as String),
      isActive: json['active'] as bool,
    );
  }

  IncomeStreamEntity toEntity() {
    return IncomeStreamEntity(
      id: backendId,
      title: title,
      difficultyLevel: difficultyLevel,
      isActive: isActive,
    );
  }
}
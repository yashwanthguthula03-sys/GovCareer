class Skill {
  final String id;
  final String name;
  final int marketDemandScore;
  final String? sourceUrl;
  final DateTime lastUpdated;

  Skill({
    required this.id,
    required this.name,
    required this.marketDemandScore,
    this.sourceUrl,
    required this.lastUpdated,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'marketDemandScore': marketDemandScore,
    'sourceUrl': sourceUrl,
    'lastUpdated': lastUpdated.toIso8601String(),
  };
}

import 'package:isar/isar.dart';

part 'taxonomy_models.g.dart';

@embedded
class TaxonomyModel {
  String? id;
  String? name;
  String? slug;
  String? icon;
  String? color;
  List<RecruitingBodyModel> bodies;

  TaxonomyModel({
    this.id,
    this.name,
    this.slug,
    this.icon,
    this.color,
    this.bodies = const [],
  });

  factory TaxonomyModel.fromJson(Map<String, dynamic> json) {
    return TaxonomyModel(
      id: json['id']?.toString(),
      name: json['name']?.toString(),
      slug: json['slug']?.toString(),
      icon: json['icon']?.toString(),
      color: json['color']?.toString(),
      bodies: (json['v5_taxonomy_mappings'] as List?)?.map((mapping) {
        final bodyJson = mapping['v5_recruiting_bodies'] as Map<String, dynamic>?;
        return bodyJson != null ? RecruitingBodyModel.fromJson(bodyJson) : null;
      }).whereType<RecruitingBodyModel>().toList() ?? [],
    );
  }
}

@embedded
class RecruitingBodyModel {
  String? id;
  String? name;
  String? officialSite;
  int? trustScore;

  RecruitingBodyModel({
    this.id,
    this.name,
    this.officialSite,
    this.trustScore,
  });

  factory RecruitingBodyModel.fromJson(Map<String, dynamic> json) {
    return RecruitingBodyModel(
      id: json['id']?.toString(),
      name: json['name']?.toString(),
      officialSite: json['official_site']?.toString(),
      trustScore: json['trust_score'] != null ? int.tryParse(json['trust_score'].toString()) : null,
    );
  }
}

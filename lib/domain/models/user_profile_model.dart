import 'package:isar/isar.dart';

part 'user_profile_model.g.dart';

@collection
class UserProfileModel {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  String id; // Supabase UUID

  String? fullName;
  String? dateOfBirth;       // ISO 8601 string 'YYYY-MM-DD'
  int? birthYear;            // derived from dateOfBirth for fast age-eligibility checks
  String? category;          // 'UR' | 'OBC' | 'SC' | 'ST' | 'EWS'
  String? highestDegree;
  String? state;
  String? branch;

  // Career objectives
  String? primaryGoal;
  List<String> secondaryGoals;

  // Career Graph Engine (Layer 2.5)
  List<String> trackedSectors;  // ['railway', 'banking', 'ssc']
  List<String> careerGoals;     // ['SSC CGL', 'IBPS PO', 'IAS']

  String syncStatus; // 'pending' or 'synced'

  UserProfileModel({
    required this.id,
    this.fullName,
    this.dateOfBirth,
    this.birthYear,
    this.category,
    this.highestDegree,
    this.state,
    this.branch,
    this.primaryGoal,
    this.secondaryGoals = const [],
    this.trackedSectors = const [],
    this.careerGoals = const [],
    this.syncStatus = 'pending',
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    final dob = json['date_of_birth']?.toString();
    int? birthYear;
    if (dob != null && dob.length >= 4) {
      birthYear = int.tryParse(dob.substring(0, 4));
    }
    return UserProfileModel(
      id: json['id']?.toString() ?? '',
      fullName: json['full_name']?.toString(),
      dateOfBirth: dob,
      birthYear: birthYear,
      category: json['category']?.toString(),
      highestDegree: json['highest_degree']?.toString(),
      state: json['state']?.toString(),
      branch: json['branch']?.toString(),
      primaryGoal: json['primary_goal']?.toString(),
      secondaryGoals: (json['secondary_goals'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      trackedSectors: (json['tracked_sectors'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      careerGoals: (json['career_goals'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      syncStatus: json['sync_status']?.toString() ?? 'synced',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      if (fullName != null) 'full_name': fullName,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (category != null) 'category': category,
      if (highestDegree != null) 'highest_degree': highestDegree,
      if (state != null) 'state': state,
      if (branch != null) 'branch': branch,
      if (primaryGoal != null) 'primary_goal': primaryGoal,
      'secondary_goals': secondaryGoals,
      'tracked_sectors': trackedSectors,
      'career_goals': careerGoals,
    };
  }

  UserProfileModel copyWith({
    String? id,
    String? fullName,
    String? dateOfBirth,
    int? birthYear,
    String? category,
    String? highestDegree,
    String? state,
    String? branch,
    String? primaryGoal,
    List<String>? secondaryGoals,
    List<String>? trackedSectors,
    List<String>? careerGoals,
    String? syncStatus,
  }) {
    return UserProfileModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      birthYear: birthYear ?? this.birthYear,
      category: category ?? this.category,
      highestDegree: highestDegree ?? this.highestDegree,
      state: state ?? this.state,
      branch: branch ?? this.branch,
      primaryGoal: primaryGoal ?? this.primaryGoal,
      secondaryGoals: secondaryGoals ?? this.secondaryGoals,
      trackedSectors: trackedSectors ?? this.trackedSectors,
      careerGoals: careerGoals ?? this.careerGoals,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }

  /// Calculated strict completeness based on core required fields.
  @ignore
  bool get isComplete => dateOfBirth != null && category != null && highestDegree != null && primaryGoal != null;

  /// Calculates completion percentage based on core fields.
  @ignore
  double get completionPercentage {
    int totalFields = 6;
    int filledFields = 0;

    if (fullName != null && fullName!.trim().isNotEmpty) filledFields++;
    if (dateOfBirth != null && dateOfBirth!.trim().isNotEmpty) filledFields++;
    if (category != null && category!.trim().isNotEmpty) filledFields++;
    if (highestDegree != null && highestDegree!.trim().isNotEmpty) filledFields++;
    if (state != null && state!.trim().isNotEmpty) filledFields++;
    if (primaryGoal != null && primaryGoal!.trim().isNotEmpty) filledFields++;

    return (filledFields / totalFields) * 100.0;
  }
}

enum EducationLevel {
  none(0),
  tenth(1),
  twelfth(2),
  diploma(3),
  bachelor(4),
  master(5),
  doctorate(6);

  final int weight;
  const EducationLevel(this.weight);
}

class EducationTaxonomy {
  static EducationLevel parseEducationLevel(String? value) {
    if (value == null || value.trim().isEmpty) {
      return EducationLevel.none;
    }

    final lowerValue = value.toLowerCase().trim();

    if (lowerValue.contains('10th') || lowerValue.contains('matriculation') || lowerValue.contains('ssc')) {
      return EducationLevel.tenth;
    }
    if (lowerValue.contains('12th') || lowerValue.contains('intermediate') || lowerValue.contains('hsc')) {
      return EducationLevel.twelfth;
    }
    if (lowerValue.contains('diploma') || lowerValue.contains('polytechnic')) {
      return EducationLevel.diploma;
    }
    if (lowerValue.contains('b.tech') || 
        lowerValue.contains('degree') || 
        lowerValue.contains('bachelor') || 
        lowerValue.contains('b.sc') || 
        lowerValue.contains('b.a') || 
        lowerValue.contains('b.com') ||
        lowerValue.contains('graduation')) {
      return EducationLevel.bachelor;
    }
    if (lowerValue.contains('m.tech') || 
        lowerValue.contains('master') || 
        lowerValue.contains('m.sc') || 
        lowerValue.contains('m.a') || 
        lowerValue.contains('m.com') ||
        lowerValue.contains('post graduation') ||
        lowerValue.contains('pg')) {
      return EducationLevel.master;
    }
    if (lowerValue.contains('phd') || lowerValue.contains('doctorate') || lowerValue.contains('d.phil')) {
      return EducationLevel.doctorate;
    }

    return EducationLevel.none;
  }
}

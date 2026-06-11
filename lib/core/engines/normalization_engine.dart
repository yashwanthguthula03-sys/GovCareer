// ─────────────────────────────────────────────────────────────────────────────
// NormalizationEngine
//
// Maps the chaotic real-world variation in Indian government job data to
// canonical keys used by the Eligibility Engine.
//
// This is what makes eligibility computation reliable across 10,000+
// recruitments from dozens of sources, all with different wording.
//
// Runs 100% locally — zero network calls, zero latency.
// ─────────────────────────────────────────────────────────────────────────────
abstract final class NormalizationEngine {

  // ── Qualification Normalization ─────────────────────────────────────────────
  // Maps hundreds of real-world qualification strings to 10 canonical keys.

  static const Map<String, List<String>> _qualificationPatterns = {
    '10th': [
      'matric', '10th', 'class x', 'class 10', 'sslc', 'high school',
      'secondary', 'madhyamik', '10 pass', '10th pass', 'hsc matriculation',
      'board exam class x',
    ],
    '12th': [
      '12th', 'class xii', 'class 12', 'intermediate', 'hsc', 'higher secondary',
      '10+2', 'hs', '12 pass', '12th pass', 'senior secondary', 'puc',
      'pre-university', '+2', 'a-level', 'class-12',
    ],
    'iti': [
      'iti', 'industrial training institute', 'ncvt', 'scvt', 'trade certificate',
      'craftsman', 'artisan', 'apprenticeship', 'fitter', 'electrician',
      'welder', 'machinist', 'mechanic (motor vehicle)', 'diesel mechanic',
      'electronics mechanic', 'wireman', 'copa',
    ],
    'grad': [
      'graduate', 'graduation', 'any graduate', 'any degree', 'bachelor',
      'ba', 'b.a', 'b.sc', 'bsc', 'b.com', 'bcom', 'bachelor\'s degree',
      'ug degree', 'undergraduate', 'degree holder', 'arts graduate',
      'science graduate', 'commerce graduate', 'bachelor of arts',
      'bachelor of science', 'bachelor of commerce', 'b.a./b.sc./b.com',
      'any recognized degree', 'degree in any discipline', 'any ug degree',
      'any bachelor degree',
    ],
    'btech': [
      'b.tech', 'btech', 'b.e', 'be', 'bachelor of engineering',
      'bachelor of technology', 'engineering graduate', 'b.arch', 'b.plan',
      'b.tech/be', 'be/b.tech', 'engineering degree', '4-year engineering',
      'b.e./b.tech', 'polytechnic diploma', 'diploma in engineering',
      '3 year diploma', 'diploma (engineering)',
    ],
    'mbbs': [
      'mbbs', 'bachelor of medicine', 'bachelor of surgery', 'medical graduate',
      'mbbs degree', 'medical degree', 'bams', 'bhms', 'bds', 'bums',
      'ayush degree', 'dental degree',
    ],
    'law': [
      'llb', 'l.l.b', 'bachelor of laws', 'law degree', 'law graduate',
      'llb degree', '3 year llb', '5 year llb', 'integrated llb', 'bl',
    ],
    'ca': [
      'ca', 'chartered accountant', 'cma', 'cost accountant', 'cs',
      'company secretary', 'icai', 'icmai', 'icsi', 'ca final',
    ],
    'pg': [
      'post graduate', 'postgraduate', 'pg', 'master', 'ma', 'm.a', 'msc',
      'm.sc', 'mcom', 'm.com', 'mba', 'm.b.a', 'mca', 'm.c.a', 'mtech',
      'm.tech', 'me', 'm.e', 'llm', 'l.l.m', 'pg degree', 'master\'s degree',
      'pg diploma', 'post-graduation', 'm.phil',
    ],
    'phd': [
      'phd', 'ph.d', 'doctorate', 'doctoral', 'd.sc', 'd.litt', 'dsc',
      'doctor of philosophy',
    ],
  };

  /// Normalizes a raw qualification string to a canonical key.
  /// Returns null if the qualification cannot be mapped (caller should treat as unknown).
  ///
  /// Example:
  ///   normalize('B.A./B.Sc./B.Com') → 'grad'
  ///   normalize('10+2 with PCM') → '12th'
  ///   normalize('MBBS or BAMS') → 'mbbs'
  static String? normalizeQualification(String raw) {
    if (raw.trim().isEmpty) return null;
    final lower = raw.toLowerCase().trim();

    for (final entry in _qualificationPatterns.entries) {
      for (final pattern in entry.value) {
        if (lower.contains(pattern)) {
          return entry.key;
        }
      }
    }
    return null;
  }

  // ── Sector Normalization ────────────────────────────────────────────────────
  // Maps recruiting body names and keywords to canonical sector keys.

  static const Map<String, List<String>> _sectorPatterns = {
    'railway': [
      'rrb', 'rrb-', 'railway recruitment', 'rail', 'irctc', 'indian railway',
      'northern railway', 'southern railway', 'central railway', 'eastern railway',
      'western railway', 'ntpc', 'alp', 'loco pilot', 'railway protection',
      'rdso', 'rites', 'ircon', 'railtel',
    ],
    'banking': [
      'sbi', 'state bank', 'ibps', 'rbi', 'reserve bank', 'nabard', 'sidbi',
      'bank', 'bancassurance', 'bank of baroda', 'bank of india', 'canara bank',
      'pnb', 'punjab national bank', 'union bank', 'syndicate bank', 'uco bank',
      'allahabad bank', 'indian bank', 'dena bank', 'vijaya bank',
    ],
    'ssc': [
      'ssc', 'staff selection commission', 'cgl', 'chsl', 'cpo', 'mts',
      'selection post', 'ssc je', 'gd constable', 'steno', 'stenographer',
    ],
    'upsc': [
      'upsc', 'union public service', 'civil services', 'ias', 'ips', 'ifs',
      'capf', 'cds', 'nda', 'ese', 'engineering services', 'geologist',
      'scra', 'ies', 'combined defence',
    ],
    'defense': [
      'army', 'navy', 'air force', 'coast guard', 'agniveer', 'agnipath',
      'territorial army', 'military', 'nda', 'oca', 'ssb', 'defence',
      'defense', 'soldier', 'airman', 'sailor',
    ],
    'police': [
      'police', 'constable', 'sub-inspector', 'si', 'asi', 'inspector',
      'cisf', 'crpf', 'bsf', 'itbp', 'ssb paramilitary', 'rpf', 'rpsf',
      'capf', 'central armed police', 'home guard',
    ],
    'teaching': [
      'teacher', 'teaching', 'ctet', 'tet', 'stet', 'ded', 'bed', 'ncte',
      'kendriya vidyalaya', 'kvs', 'nvs', 'navodaya', 'pgt', 'tgt',
      'primary teacher', 'trained graduate teacher', 'school',
    ],
    'statepsc': [
      'psc', 'public service commission', 'state civil services', 'appsc',
      'uppsc', 'mpsc', 'bpsc', 'rpsc', 'tnpsc', 'kpsc', 'mppsc', 'opsc',
      'jpsc', 'hpsc', 'gpsc', 'wbpsc', 'apsc', 'hppsc', 'ukpsc', 'cgpsc',
      'dhc', 'high court',
    ],
    'psu': [
      'bhel', 'ongc', 'iocl', 'bpcl', 'hpcl', 'gail', 'coal india',
      'sail', 'ntpc ltd', 'nhpc', 'pgcil', 'recl', 'irfc', 'mecl',
      'hal', 'drdo', 'isro', 'barc', 'npcil', 'cil', 'nalco', 'ril',
      'psu', 'public sector undertaking', 'navratna', 'maharatna', 'miniratna',
    ],
    'medical': [
      'esic', 'aiims', 'pgimer', 'nimhans', 'nursing', 'staff nurse',
      'paramedical', 'pharmacist', 'lab technician', 'health worker',
      'asha', 'anm', 'gnm', 'medical officer', 'community health',
      'national health mission', 'nhm',
    ],
    'research': [
      'csir', 'icar', 'icmr', 'dst', 'dbt', 'jrf', 'srf', 'net',
      'research fellow', 'junior research', 'senior research', 'scientist',
      'laboratory', 'iit', 'nit', 'iisc',
    ],
    'it': [
      'nic', 'nielit', 'cdac', 'stpi', 'it officer', 'system analyst',
      'programmer', 'developer', 'software', 'database administrator',
      'network engineer', 'cyber', 'information technology', 'bsnl',
    ],
    'insurance': [
      'lic', 'nia', 'gic', 'new india', 'oriental insurance',
      'national insurance', 'united india', 'insurance', 'ao', 'aao',
      'development officer', 'agent', 'assistant',
    ],
    'judicial': [
      'judiciary', 'judge', 'magistrate', 'court', 'high court', 'district court',
      'sessions court', 'judicial services', 'law officer', 'legal',
    ],
    'postal': [
      'postal', 'post office', 'india post', 'department of posts', 'gds',
      'gramin dak sevak', 'postman', 'mail guard', 'postal assistant',
      'sorting assistant', 'dak sevak',
    ],
    'forest': [
      'forest', 'forester', 'forest guard', 'range officer', 'wildlife',
      'van rakshak', 'divisional forest', 'environment', 'ecology',
    ],
    'municipal': [
      'municipal', 'municipality', 'corporation', 'mcd', 'bmc', 'nmmc',
      'pcmc', 'ghmc', 'bbmp', 'dsssb', 'urban local body', 'panchayat',
      'gram panchayat', 'jal shakti', 'water department',
    ],
  };

  /// Normalizes a recruiting body name or job title to a canonical sector key.
  static String? normalizeSector(String rawBodyOrTitle) {
    if (rawBodyOrTitle.trim().isEmpty) return null;
    final lower = rawBodyOrTitle.toLowerCase().trim();

    for (final entry in _sectorPatterns.entries) {
      for (final pattern in entry.value) {
        if (lower.contains(pattern)) {
          return entry.key;
        }
      }
    }
    return null;
  }

  // ── State Normalization ─────────────────────────────────────────────────────
  // Maps abbreviations and common misspellings to canonical state names.

  static const Map<String, List<String>> _statePatterns = {
    'All India': ['all india', 'nationwide', 'pan india', 'central', 'national'],
    'Andhra Pradesh': ['andhra', 'ap', 'andhra pradesh'],
    'Arunachal Pradesh': ['arunachal', 'ar', 'arunachal pradesh'],
    'Assam': ['assam', 'as'],
    'Bihar': ['bihar', 'br'],
    'Chhattisgarh': ['chhattisgarh', 'cg', 'chattisgarh'],
    'Delhi': ['delhi', 'ncr', 'new delhi', 'dl'],
    'Goa': ['goa'],
    'Gujarat': ['gujarat', 'gj'],
    'Haryana': ['haryana', 'hr'],
    'Himachal Pradesh': ['himachal', 'hp', 'himachal pradesh'],
    'Jharkhand': ['jharkhand', 'jh'],
    'Karnataka': ['karnataka', 'ka', 'bangalore', 'bengaluru'],
    'Kerala': ['kerala', 'kl'],
    'Madhya Pradesh': ['madhya pradesh', 'mp', 'madhya-pradesh'],
    'Maharashtra': ['maharashtra', 'mh', 'mumbai', 'pune'],
    'Manipur': ['manipur', 'mn'],
    'Meghalaya': ['meghalaya', 'ml'],
    'Mizoram': ['mizoram', 'mz'],
    'Nagaland': ['nagaland', 'nl'],
    'Odisha': ['odisha', 'orissa', 'od'],
    'Punjab': ['punjab', 'pb'],
    'Rajasthan': ['rajasthan', 'rj'],
    'Sikkim': ['sikkim', 'sk'],
    'Tamil Nadu': ['tamil', 'tn', 'tamil nadu', 'tamilnadu', 'chennai'],
    'Telangana': ['telangana', 'tg', 'ts', 'hyderabad'],
    'Tripura': ['tripura', 'tr'],
    'Uttar Pradesh': ['uttar pradesh', 'up', 'u.p', 'u.p.', 'lucknow'],
    'Uttarakhand': ['uttarakhand', 'uk', 'uttaranchal', 'dehradun'],
    'West Bengal': ['west bengal', 'wb', 'kolkata', 'calcutta'],
  };

  static String normalizeState(String raw) {
    if (raw.trim().isEmpty) return 'All India';
    final lower = raw.toLowerCase().trim();
    for (final entry in _statePatterns.entries) {
      for (final pattern in entry.value) {
        if (lower.contains(pattern)) return entry.key;
      }
    }
    return 'All India'; // Default: All India scope
  }

  // ── Status Normalization ────────────────────────────────────────────────────

  static const Map<String, List<String>> _statusPatterns = {
    'Upcoming': ['upcoming', 'expected', 'anticipated', 'tentative', 'soon'],
    'Notification Released': ['notification released', 'notified', 'notification out', 'advt released'],
    'Applications Open': ['application open', 'apply now', 'apply online', 'registration open', 'accepting applications'],
    'Applications Closed': ['application closed', 'last date passed', 'closed', 'registration closed'],
    'Admit Card Released': ['admit card', 'hall ticket', 'call letter', 'e-admit'],
    'Exam Scheduled': ['exam date', 'exam on', 'scheduled', 'exam scheduled', 'test date'],
    'Result Declared': ['result declared', 'result out', 'result released', 'cutoff released'],
    'Final Result': ['final result', 'merit list', 'selection list', 'appointment letter', 'joining'],
  };

  static String normalizeStatus(String raw) {
    if (raw.trim().isEmpty) return 'Upcoming';
    final lower = raw.toLowerCase().trim();
    for (final entry in _statusPatterns.entries) {
      for (final pattern in entry.value) {
        if (lower.contains(pattern)) return entry.key;
      }
    }
    return raw; // Return as-is if no match
  }

  // ── Vacancy Number Normalization ────────────────────────────────────────────
  // Handles "17,000", "17000", "17 thousand", "~17000", "approx 17,000"

  static int? normalizeVacancy(String raw) {
    if (raw.trim().isEmpty) return null;
    // Remove commas, spaces, approximation marks
    var cleaned = raw.replaceAll(RegExp(r'[,\s~≈approx]'), '').toLowerCase();
    // Handle "thousand" suffix
    if (cleaned.endsWith('k')) {
      final num = double.tryParse(cleaned.replaceAll('k', ''));
      if (num != null) return (num * 1000).round();
    }
    if (cleaned.contains('lakh') || cleaned.contains('lac')) {
      final num = double.tryParse(cleaned.replaceAll(RegExp(r'lakh|lac'), '').trim());
      if (num != null) return (num * 100000).round();
    }
    return int.tryParse(cleaned);
  }

  // ── Full Normalization Audit ─────────────────────────────────────────────────
  // Run this on raw imported data before inserting to DB.

  static Map<String, String?> auditRecord(Map<String, String?> raw) {
    return {
      'title': raw['title'],
      'qualification_key': normalizeQualification(raw['qualification'] ?? ''),
      'sector_key': normalizeSector(raw['body'] ?? raw['title'] ?? ''),
      'state_scope': normalizeState(raw['state'] ?? ''),
      'recruitment_status': normalizeStatus(raw['status'] ?? ''),
      'total_vacancies': normalizeVacancy(raw['vacancies'] ?? '')?.toString(),
    };
  }
}

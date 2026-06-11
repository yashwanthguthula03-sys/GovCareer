class SectorMetric {
  final String? taxonomyId;
  final String sectorName;
  final int activeJobsCount;
  final int totalEstimatedVacancies;

  const SectorMetric({
    this.taxonomyId,
    required this.sectorName,
    required this.activeJobsCount,
    required this.totalEstimatedVacancies,
  });
}

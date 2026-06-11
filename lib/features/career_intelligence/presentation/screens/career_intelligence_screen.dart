import 'package:flutter/material.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';
import 'package:careeros_mobile/features/career_intelligence/data/models/career_intelligence_model.dart';
import 'package:careeros_mobile/services/database_service.dart';
import 'package:isar/isar.dart';
import '../widgets/market_intelligence_grid.dart';
import '../widgets/hard_truths_card.dart';
import '../widgets/competency_matrix_widget.dart';
import '../widgets/active_roadmap_timeline.dart';

class CareerIntelligenceScreen extends StatefulWidget {
  final String careerId;

  const CareerIntelligenceScreen({super.key, required this.careerId});

  @override
  State<CareerIntelligenceScreen> createState() => _CareerIntelligenceScreenState();
}

class _CareerIntelligenceScreenState extends State<CareerIntelligenceScreen> {
  CareerIntelligence? _career;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchCareer();
  }

  Future<void> _fetchCareer() async {
    final isar = DatabaseService.instance;
    final career = await isar.careerIntelligences.where().careerIdEqualTo(widget.careerId).findFirst();
    setState(() {
      _career = career;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: AppTheme.darkBg,
        body: Center(child: CircularProgressIndicator(color: AppTheme.primaryColor)),
      );
    }

    if (_career == null) {
      return const Scaffold(
        backgroundColor: AppTheme.darkBg,
        body: Center(child: Text("Career Intelligence not found.", style: TextStyle(color: Colors.white))),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      appBar: AppBar(
        backgroundColor: AppTheme.darkBg,
        title: Text(
          _career!.layer.toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
            color: AppTheme.darkTextMid,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _career!.title,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkTextHi,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _career!.summary,
              style: const TextStyle(
                fontSize: 16,
                color: AppTheme.darkTextMid,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            
            // Market Intelligence
            const _SectionHeader(title: "Market Intelligence"),
            const SizedBox(height: 16),
            MarketIntelligenceGrid(marketData: _career!.marketIntelligence),
            
            const SizedBox(height: 40),
            
            // Hard Truths
            const _SectionHeader(title: "Reality Check"),
            const SizedBox(height: 16),
            HardTruthsCard(hardTruths: _career!.hardTruths.toList()),

            const SizedBox(height: 40),

            // Progression Intelligence
            const _SectionHeader(title: "Progression Intelligence"),
            const SizedBox(height: 24),
            ActiveRoadmapTimeline(
              timeline: _career!.progressionTimeline.toList(),
              currentRoleTitle: "Backend Engineer",
            ),
            
            const SizedBox(height: 40),

            // Competency Matrix
            const _SectionHeader(title: "Competency Matrix"),
            const SizedBox(height: 16),
            CompetencyMatrixWidget(competencies: _career!.competencyMatrix.toList()),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showStrategistSheet(context),
        backgroundColor: AppTheme.pureBlack,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AppTheme.primaryColor.withOpacity(0.5)),
        ),
        icon: const Icon(Icons.auto_awesome, color: AppTheme.primaryColor, size: 18),
        label: const Text(
          "Career Strategist",
          style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 12),
        ),
      ),
    );
  }

  void _showStrategistSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppTheme.darkSurface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppTheme.darkBorder),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryColor.withOpacity(0.15),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.auto_awesome, color: AppTheme.primaryColor),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      "Strategic Recommendation",
                      style: TextStyle(
                        color: AppTheme.darkTextHi,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: AppTheme.darkTextMid),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                "You are 32% ready for Backend Engineering.",
                style: TextStyle(color: AppTheme.darkTextMid, fontSize: 14),
              ),
              const SizedBox(height: 24),
              _buildStrategyRow("Biggest Bottleneck:", "Projects"),
              const SizedBox(height: 16),
              _buildStrategyRow("Fastest Improvement:", "Build 2 REST API projects."),
              const SizedBox(height: 16),
              _buildStrategyRow("Expected Readiness Gain:", "+12%", color: AppTheme.success),
              const SizedBox(height: 16),
              _buildStrategyRow("Estimated Time:", "14 Days"),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Accept Strategy"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStrategyRow(String label, String value, {Color color = AppTheme.darkTextHi}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppTheme.darkTextMid, fontSize: 12, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.w900),
        ),
      ],
    );
  }

}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title.toUpperCase(),
          style: const TextStyle(
            color: AppTheme.darkTextHi,
            fontSize: 14,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(child: Divider(color: AppTheme.darkBorder)),
      ],
    );
  }
}

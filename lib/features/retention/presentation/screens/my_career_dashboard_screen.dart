import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/features/retention/presentation/providers/dashboard_aggregator_provider.dart';
import 'package:careeros_mobile/domain/models/lifecycle_event_model.dart';
import 'package:careeros_mobile/domain/models/v5_job_model.dart';
import 'package:careeros_mobile/features/retention/presentation/screens/debug/taxonomy_validation_screen.dart';
import 'package:intl/intl.dart';

// Minimal linear aesthetic design tokens
abstract final class _C {
  static const Color bg         = Color(0xFF111111);
  static const Color surface    = Color(0xFF1A1A1A);
  static const Color border     = Color(0xFF2A2A2A);
  
  static const Color textHi     = Color(0xFFFFFFFF);
  static const Color textMid    = Color(0xFFA0A0A0);
  static const Color textLo     = Color(0xFF606060);

  static const Color emerald    = Color(0xFF2E7B54); 
  static const Color emeraldBg  = Color(0xFF162B1F);
  static const Color warning    = Color(0xFFD97706);
  static const Color warningBg  = Color(0xFF3B240B);
}

class MyCareerDashboardScreen extends ConsumerWidget {
  const MyCareerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardStateAsync = ref.watch(dashboardAggregatorProvider);

    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: dashboardStateAsync.when(
          loading: () => const Center(child: CircularProgressIndicator(color: _C.textHi)),
          error: (err, stack) => Center(child: Text("Error: $err", style: const TextStyle(color: Colors.red))),
          data: (state) {
            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                _buildSliverAppBar(context),
                _buildMetricsHeader(state),
                if (state.upcomingDeadlines.isNotEmpty) _buildActionableDeadlines(state.upcomingDeadlines),
                _buildTrackedJobsFeed(state.trackedJobCards),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: _C.bg,
      elevation: 0,
      pinned: true,
      expandedHeight: 80,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        title: GestureDetector(
          onDoubleTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const TaxonomyValidationScreen()),
            );
          },
          child: const Text(
            "My Career Dashboard",
            style: TextStyle(
              color: _C.textHi,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: _C.border, height: 1),
      ),
    );
  }

  Widget _buildMetricsHeader(DashboardState state) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Row(
          children: [
            Expanded(
              child: _MetricCard(
                title: "Tracked Jobs",
                value: "${state.totalTrackedJobs}",
                icon: Icons.track_changes,
                color: _C.textHi,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _MetricCard(
                title: "Active Stages",
                value: "${state.activeStagesCount}",
                icon: Icons.local_fire_department,
                color: _C.emerald,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionableDeadlines(List<TimelineNode> deadlines) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              "ACTIONABLE DEADLINES",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _C.textLo,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 100,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: deadlines.length,
              separatorBuilder: (context, index) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                final node = deadlines[index];
                return _DeadlineCard(node: node);
              },
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildTrackedJobsFeed(List<TrackedJobCardData> jobs) {
    if (jobs.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(48.0),
          child: Column(
            children: [
              Icon(Icons.inbox, size: 48, color: _C.textLo),
              const SizedBox(height: 16),
              const Text(
                "No jobs tracked yet.",
                style: TextStyle(color: _C.textMid, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: _TrackedJobCard(data: jobs[index]),
            );
          },
          childCount: jobs.length,
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _C.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: color,
                  letterSpacing: -1,
                ),
              ),
              Icon(icon, color: color, size: 20),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _C.textMid,
            ),
          ),
        ],
      ),
    );
  }
}

class _DeadlineCard extends StatelessWidget {
  final TimelineNode node;

  const _DeadlineCard({required this.node});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM d, yyyy');
    final dateStr = node.event.endDate != null ? dateFormat.format(node.event.endDate!) : 'TBD';
    
    // Determine urgency color based on days left
    Color bg = _C.surface;
    Color fg = _C.textMid;
    if (node.event.endDate != null) {
      final daysLeft = node.event.endDate!.difference(DateTime.now()).inDays;
      if (daysLeft <= 3) {
        bg = _C.warningBg;
        fg = _C.warning;
      } else if (daysLeft <= 14) {
        bg = _C.emeraldBg;
        fg = _C.emerald;
      }
    }

    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: fg.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.event, size: 14, color: fg),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  dateStr,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: fg,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            node.event.stageName,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: fg.withOpacity(0.8),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _TrackedJobCard extends StatelessWidget {
  final TrackedJobCardData data;

  const _TrackedJobCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.job.recruitingBody?.name ?? 'Unknown',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: _C.textMid,
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        data.job.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: _C.textHi,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _C.emeraldBg,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "${data.job.vacancies.fold(0, (sum, v) => sum + v.totalAggregate)} Posts",
                    style: const TextStyle(
                      color: _C.emerald,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(color: _C.border, height: 1),
            const SizedBox(height: 16),
            
            // Timeline Node Component
            if (data.activeNode != null)
              _buildActiveNodeInfo(data.activeNode!)
            else
              const Row(
                children: [
                  Icon(Icons.check_circle, color: _C.textLo, size: 16),
                  SizedBox(width: 8),
                  Text("Recruitment Cycle Complete", style: TextStyle(color: _C.textLo, fontSize: 13, fontWeight: FontWeight.w500)),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveNodeInfo(TimelineNode node) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: const BoxDecoration(
            color: _C.emerald,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: _C.emerald, blurRadius: 6, spreadRadius: 1),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "CURRENT STAGE",
                style: TextStyle(fontSize: 10, color: _C.textLo, fontWeight: FontWeight.w700, letterSpacing: 0.5),
              ),
              const SizedBox(height: 2),
              Text(
                node.event.stageName,
                style: const TextStyle(fontSize: 14, color: _C.textHi, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        if (node.event.endDate != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                "DEADLINE",
                style: TextStyle(fontSize: 10, color: _C.textLo, fontWeight: FontWeight.w700, letterSpacing: 0.5),
              ),
              const SizedBox(height: 2),
              Text(
                DateFormat('MMM d').format(node.event.endDate!),
                style: const TextStyle(fontSize: 14, color: _C.textMid, fontWeight: FontWeight.w600),
              ),
            ],
          ),
      ],
    );
  }
}

// lib/features/income_streams/presentation/widgets/IncomeStreamCarousel.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Feature : income_streams
// Layer   : Presentation → Widgets
//
// Horizontally-scrolling carousel of animated glassmorphism income stream cards.
//
// ### Animation model (per card)
// 1. PRESS  — GestureDetector drives _isPressed, AnimatedScale shrinks card to
//             0.93× on tap-down and snaps back to 1.0 on release (150 ms).
// 2. GLOW   — AnimatedContainer transitions boxShadow between a single soft
//             shadow (inactive) and a two-layer tier-coloured halo (active, 400ms).
// 3. BG     — Inner AnimatedContainer fades the card background from neutral
//             dark to the tier-specific tinted glass colour (400 ms).
// 4. TEXT   — AnimatedDefaultTextStyle transitions title opacity/colour and
//             the status label between dim grey and tier accent (250 ms).
//
// State is owned entirely by [IncomeStreamNotifier] — the widget carries zero
// business state. All toggles are delegated via [IncomeStreamNotifier.toggleStream].
// ────────────────────────────────────────────────────────────────────────────

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:careeros_mobile/features/income_streams/domain/entities/income_stream_entity.dart';
import 'package:careeros_mobile/features/income_streams/presentation/providers/income_stream_notifier.dart';

// ─────────────────────────────────────────────────────────────────────────────
// TIER COLOR SYSTEM
// ─────────────────────────────────────────────────────────────────────────────

final class _TierColors {
  const _TierColors({
    required this.gradientStart,
    required this.gradientEnd,
    required this.cardBg,
    required this.accent,
  });

  final Color gradientStart;
  final Color gradientEnd;
  final Color cardBg;
  final Color accent;

  List<Color> get gradient => [gradientStart, gradientEnd];

  // Easy — Emerald
  static const _TierColors easy = _TierColors(
    gradientStart: Color(0xFF10B981),
    gradientEnd:   Color(0xFF6EE7B7),
    cardBg:        Color(0xFF041209),
    accent:        Color(0xFF10B981),
  );

  // Moderate — Amber
  static const _TierColors moderate = _TierColors(
    gradientStart: Color(0xFFF59E0B),
    gradientEnd:   Color(0xFFFDE68A),
    cardBg:        Color(0xFF100A02),
    accent:        Color(0xFFF59E0B),
  );

  // Difficult — Red → Purple
  static const _TierColors difficult = _TierColors(
    gradientStart: Color(0xFFFF4D6D),
    gradientEnd:   Color(0xFF7C3AED),
    cardBg:        Color(0xFF0F0208),
    accent:        Color(0xFFFF4D6D),
  );

  static _TierColors forLevel(String level) => switch (level) {
    DifficultyLevel.easy     => easy,
    DifficultyLevel.moderate => moderate,
    _                        => difficult,
  };
}

// ─────────────────────────────────────────────────────────────────────────────
// CAROUSEL ROOT — ConsumerWidget
// ─────────────────────────────────────────────────────────────────────────────

class IncomeStreamCarousel extends ConsumerWidget {
  const IncomeStreamCarousel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncStreams = ref.watch(incomeStreamNotifierProvider);

    return asyncStreams.when(
      skipLoadingOnRefresh: true,
      skipLoadingOnReload:  true,
      loading: ()       => const _SkeletonCarousel(),
      error:   (e, _)   => _ErrorRow(message: e.toString()),
      data:    (streams) => _LiveCarousel(
        streams:  streams,
        onToggle: (id) =>
            ref.read(incomeStreamNotifierProvider.notifier).toggleStream(id),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// LIVE CAROUSEL
// ─────────────────────────────────────────────────────────────────────────────

class _LiveCarousel extends StatelessWidget {
  const _LiveCarousel({required this.streams, required this.onToggle});

  final List<IncomeStreamEntity> streams;
  final void Function(String id) onToggle;

  @override
  Widget build(BuildContext context) {
    final int activeCount = streams.where((s) => s.isActive).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: _SectionHeader(
            totalStreams: streams.length,
            activeCount:  activeCount,
          ),
        ),
        const SizedBox(height: 14),

        SizedBox(
          height: 252,
          child: ListView.separated(
            scrollDirection:  Axis.horizontal,
            padding:          const EdgeInsets.symmetric(horizontal: 20),
            physics:          const BouncingScrollPhysics(),
            itemCount:        streams.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (_, i) {
              if (i == streams.length) return const _AddStreamCard();
              final stream = streams[i];
              return _StreamCard(
                key:      ValueKey(stream.id),
                stream:   stream,
                onToggle: () => onToggle(stream.id),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SECTION HEADER
// ─────────────────────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.totalStreams, required this.activeCount});
  final int totalStreams;
  final int activeCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Accent dot
        Container(
          width: 6, height: 6,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [Color(0xFF00D4FF), Color(0xFF7C3AED)],
              begin:  Alignment.topLeft,
              end:    Alignment.bottomRight,
            ),
          ),
        ),
        const SizedBox(width: 8),
        const Text(
          'INCOME STREAMS',
          style: TextStyle(
            fontSize:     10,
            fontWeight:   FontWeight.w700,
            letterSpacing: 2.0,
            color:        Color(0xFF8898B8),
          ),
        ),
        const Spacer(),
        // Active count badge — animates in/out
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, anim) =>
              ScaleTransition(scale: anim, child: child),
          child: activeCount > 0
              ? _ActiveBadge(key: ValueKey(activeCount), count: activeCount)
              : Text(
                  '$totalStreams opportunities',
                  key: const ValueKey('none'),
                  style: const TextStyle(
                    fontSize:   10,
                    color:      Color(0xFF3A4F72),
                    fontWeight: FontWeight.w400,
                  ),
                ),
        ),
      ],
    );
  }
}

class _ActiveBadge extends StatelessWidget {
  const _ActiveBadge({super.key, required this.count});
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF10B981), Color(0xFF00D4FF)],
        ),
      ),
      child: Text(
        '$count active',
        style: const TextStyle(
          fontSize:     9,
          fontWeight:   FontWeight.w700,
          letterSpacing: 0.8,
          color:        Colors.white,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STREAM CARD — StatefulWidget for press-state animation
// ─────────────────────────────────────────────────────────────────────────────
//
// Animation layers (outermost → innermost):
//
//   GestureDetector
//   └─ AnimatedScale          [PRESS: 1.0 → 0.93, 150ms]
//      └─ AnimatedContainer   [GLOW:  boxShadow fades/intensifies, 400ms]
//         └─ ClipRRect
//            └─ BackdropFilter (blur)
//               └─ AnimatedContainer  [BG: dark ↔ tier-tinted, 400ms]
//                  └─ Column
//                     ├─ _DifficultyBadge
//                     ├─ AnimatedDefaultTextStyle (title)   [300ms]
//                     └─ Row: AnimatedDefaultTextStyle + Switch

class _StreamCard extends StatefulWidget {
  const _StreamCard({super.key, required this.stream, required this.onToggle});

  final IncomeStreamEntity stream;
  final VoidCallback        onToggle;

  @override
  State<_StreamCard> createState() => _StreamCardState();
}

class _StreamCardState extends State<_StreamCard> {
  bool _isPressed = false;

  void _onTapDown(TapDownDetails _)  => setState(() => _isPressed = true);
  void _onTapUp(TapUpDetails _)      => setState(() => _isPressed = false);
  void _onTapCancel()                => setState(() => _isPressed = false);

  @override
  Widget build(BuildContext context) {
    final _TierColors colors = _TierColors.forLevel(widget.stream.difficultyLevel);
    final bool        active = widget.stream.isActive;

    return GestureDetector(
      // Forward tap events to the Switch via onTapDown/Up/Cancel tracking only.
      // The Switch widget handles its own onChanged; these just drive scale anim.
      onTapDown:   _onTapDown,
      onTapUp:     _onTapUp,
      onTapCancel: _onTapCancel,

      child: AnimatedScale(
        // ── PRESS ANIMATION ────────────────────────────────────────────────
        scale:    _isPressed ? 0.93 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve:    Curves.easeOut,

        child: AnimatedContainer(
          // ── GLOW ANIMATION (outer border + shadow) ─────────────────────
          // AnimatedContainer interpolates boxShadow between the two states
          // producing a smooth glowing pulse when the toggle is switched.
          duration: const Duration(milliseconds: 400),
          curve:    Curves.easeOut,
          width:    186,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: colors.gradient,
              begin:  Alignment.topLeft,
              end:    Alignment.bottomRight,
            ),
            boxShadow: active
                ? [
                    // Layer 1: tight, bright, close — the "core glow"
                    BoxShadow(
                      color:       colors.gradientStart.withOpacity(0.34),
                      blurRadius:  28,
                      spreadRadius: 2,
                      offset:      const Offset(0, 8),
                    ),
                    // Layer 2: wide, dim, far — diffuse ambient halo
                    BoxShadow(
                      color:       colors.gradientEnd.withOpacity(0.18),
                      blurRadius:  52,
                      spreadRadius: -4,
                      offset:      const Offset(0, 18),
                    ),
                  ]
                : [
                    // Inactive: single soft shadow, no colour pop
                    BoxShadow(
                      color:      colors.gradientStart.withOpacity(0.08),
                      blurRadius: 12,
                      offset:     const Offset(0, 4),
                    ),
                  ],
          ),
          padding: const EdgeInsets.all(1.5), // gradient border thickness

          child: ClipRRect(
            borderRadius: BorderRadius.circular(18.5),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

              child: AnimatedContainer(
                // ── BG COLOUR ANIMATION (inner glass) ──────────────────
                duration: const Duration(milliseconds: 400),
                curve:    Curves.easeOut,
                decoration: BoxDecoration(
                  color: active
                      ? colors.cardBg.withOpacity(0.96)
                      : const Color(0xFF070B18).withOpacity(0.92),
                  borderRadius: BorderRadius.circular(18.5),
                ),
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Difficulty badge
                    _DifficultyBadge(
                      level:  widget.stream.difficultyLevel,
                      colors: colors,
                      active: active,
                    ),
                    const SizedBox(height: 14),

                    // Title — animated colour/weight on activation
                    Expanded(
                      child: AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 300),
                        curve:    Curves.easeOut,
                        style: TextStyle(
                          fontSize:      15,
                          fontWeight:    active
                              ? FontWeight.w700
                              : FontWeight.w600,
                          color:         active
                              ? const Color(0xFFEAF0FF)
                              : const Color(0xFF8898B8),
                          height:        1.30,
                          letterSpacing: -0.2,
                        ),
                        child: Text(widget.stream.title),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Toggle row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Status label
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 250),
                          style: TextStyle(
                            fontSize:      11,
                            fontWeight:    FontWeight.w600,
                            letterSpacing: 0.3,
                            color: active
                                ? colors.accent
                                : const Color(0xFF3A4F72),
                          ),
                          child: Text(active ? 'Active' : 'Inactive'),
                        ),

                        // Switch — scaled down to avoid overflow
                        Transform.scale(
                          scale:     0.78,
                          alignment: Alignment.centerRight,
                          child: Switch(
                            value:              active,
                            onChanged: (_) {
                              HapticFeedback.selectionClick();
                              widget.onToggle();
                            },
                            activeColor:        Colors.white,
                            activeTrackColor:   colors.accent,
                            inactiveThumbColor: const Color(0xFF2E3F5C),
                            inactiveTrackColor: const Color(0xFF141B30),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DIFFICULTY BADGE
// ─────────────────────────────────────────────────────────────────────────────

class _DifficultyBadge extends StatelessWidget {
  const _DifficultyBadge({
    required this.level,
    required this.colors,
    required this.active,
  });

  final String      level;
  final _TierColors colors;
  final bool        active;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      padding:  const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color:        colors.accent.withOpacity(active ? 0.18 : 0.10),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: colors.accent.withOpacity(active ? 0.40 : 0.22),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Dot — glows brighter when active
          AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            width:  active ? 6 : 5,
            height: active ? 6 : 5,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.accent,
              boxShadow: active
                  ? [BoxShadow(
                      color:      colors.accent.withOpacity(0.6),
                      blurRadius: 6,
                    )]
                  : [],
            ),
          ),
          const SizedBox(width: 6),
          Text(
            level.toUpperCase(),
            style: TextStyle(
              fontSize:     8,
              fontWeight:   FontWeight.w800,
              letterSpacing: 1.6,
              color:        colors.accent,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ADD STREAM CARD — Future expansion placeholder
// ─────────────────────────────────────────────────────────────────────────────

class _AddStreamCard extends StatelessWidget {
  const _AddStreamCard();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xFF1A2540), Color(0xFF22183D)],
            begin:  Alignment.topLeft,
            end:    Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(1.5),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18.5),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              decoration: BoxDecoration(
                color:        const Color(0xFF070B18).withOpacity(0.86),
                borderRadius: BorderRadius.circular(18.5),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 50, height: 50,
                    decoration: BoxDecoration(
                      shape:  BoxShape.circle,
                      border: Border.all(color: const Color(0xFF2E3F5C), width: 1.5),
                    ),
                    child: const Icon(
                      Icons.add_rounded,
                      color: Color(0xFF3A4F72),
                      size:  26,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Explore New Stream',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize:   12,
                        fontWeight: FontWeight.w600,
                        color:      Color(0xFF3A4F72),
                        height:     1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF1E2B47), width: 1),
                    ),
                    child: const Text(
                      'COMING SOON',
                      style: TextStyle(
                        fontSize:     7,
                        fontWeight:   FontWeight.w700,
                        letterSpacing: 1.4,
                        color:        Color(0xFF2E3F5C),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SKELETON — Shimmer placeholder while Isar loads
// ─────────────────────────────────────────────────────────────────────────────

class _SkeletonCarousel extends StatefulWidget {
  const _SkeletonCarousel();
  @override
  State<_SkeletonCarousel> createState() => _SkeletonCarouselState();
}

class _SkeletonCarouselState extends State<_SkeletonCarousel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double>   _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
      ..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Skeleton header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Container(
                width: 6, height: 6,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF2E3F5C),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 120, height: 9,
                decoration: BoxDecoration(
                  color:        const Color(0xFF1A2540),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Skeleton cards
        SizedBox(
          height: 252,
          child: ListView.separated(
            scrollDirection:  Axis.horizontal,
            padding:          const EdgeInsets.symmetric(horizontal: 20),
            physics:          const NeverScrollableScrollPhysics(),
            itemCount:        4,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (_, __) => AnimatedBuilder(
              animation: _anim,
              builder: (_, __) => Container(
                width: 186,
                decoration: BoxDecoration(
                  color:        Color.lerp(
                    const Color(0xFF0D1526),
                    const Color(0xFF111D36),
                    _anim.value,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF1E2B47), width: 1),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ERROR STATE
// ─────────────────────────────────────────────────────────────────────────────

class _ErrorRow extends StatelessWidget {
  const _ErrorRow({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        padding:    const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color:        const Color(0xFF3D0B17),
          borderRadius: BorderRadius.circular(12),
          border:       Border.all(color: const Color(0xFFFF4D6D), width: 1),
        ),
        child: Row(
          children: [
            const Icon(Icons.error_outline_rounded,
                color: Color(0xFFFF4D6D), size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Income Streams unavailable: $message',
                style: const TextStyle(fontSize: 11, color: Color(0xFFFF8099)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

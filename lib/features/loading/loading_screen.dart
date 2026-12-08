import 'dart:math';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../shared/fade_route.dart';
import '../../shared/hud_decor.dart';
import '../../shared/segmented_progress.dart';
import '../../shared/watermark_marquee.dart';
import '../auth/login_screen.dart';

/// Écran de chargement affiché après LAUNCH : les segments s'allument un à
/// un, puis l'écran de login remplace celui-ci.
class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  /// Durée du remplissage complet de la barre.
  static const fillDuration = Duration(milliseconds: 2400);

  /// Pause barre pleine avant d'afficher le login.
  static const holdDuration = Duration(milliseconds: 400);

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with SingleTickerProviderStateMixin {
  static final _total = LoadingScreen.fillDuration + LoadingScreen.holdDuration;

  /// Fraction du timeline où la barre est pleine.
  static final _fillEnd =
      LoadingScreen.fillDuration.inMicroseconds / _total.inMicroseconds;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _total,
  )..addStatusListener(_onStatus);

  late final Animation<double> _progress = CurvedAnimation(
    parent: _controller,
    curve: Interval(0, _fillEnd),
  );

  static const _segments = 24;

  /// Instant (0 à 1 sur la durée de remplissage) où chaque segment
  /// s'allume. Tiré au hasard à chaque lancement.
  late final List<double> _schedule = _randomSchedule(Random());

  /// Rafales, pauses et pas normaux mélangés, puis normalisés pour que
  /// le dernier segment s'allume pile à la fin du remplissage.
  static List<double> _randomSchedule(Random random) {
    final gaps = List.generate(_segments, (_) {
      final roll = random.nextDouble();
      if (roll < 0.15) return 3 + random.nextDouble() * 3; // pause
      if (roll < 0.45) return 0.05 + random.nextDouble() * 0.15; // rafale
      return 0.4 + random.nextDouble() * 0.8; // pas normal
    });
    final total = gaps.reduce((a, b) => a + b);
    var cumulative = 0.0;
    return [
      for (final gap in gaps) (cumulative += gap) / total,
    ];
  }

  int get _litSegments =>
      _schedule.where((time) => time <= _progress.value).length;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller.isAnimating || _controller.isCompleted) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      // Animations réduites : barre pleine d'emblée, seule la pause reste.
      _controller.forward(from: _fillEnd);
    } else {
      _controller.forward();
    }
  }

  void _onStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed || !mounted) return;
    Navigator.of(context).pushReplacement(fadeRoute(const LoginScreen()));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light, // Android
        statusBarBrightness: Brightness.dark, // iOS
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: ArgusColors.bg000,
        body: Stack(
          children: [
            Positioned(
              top: MediaQuery.paddingOf(context).top,
              left: 0,
              right: 0,
              child: const WatermarkMarquee(direction: MarqueeDirection.left),
            ),
            const Positioned(
              bottom: -24,
              left: 0,
              right: 0,
              child: WatermarkMarquee(direction: MarqueeDirection.right),
            ),
            const HudDecor(),
            Center(
              child: AnimatedBuilder(
                animation: _progress,
                builder: (context, _) => SegmentedProgress(
                  label: 'Retrieving manifest data',
                  segments: _segments,
                  value: _litSegments / _segments,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

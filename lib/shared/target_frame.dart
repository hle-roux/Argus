import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';
import 'idle_loop.dart';

/// Cadre de visée autour d'un widget, façon viseur HUD : quatre coins en
/// équerre et un repère au milieu de chaque côté, pointé vers le centre.
///
/// De temps en temps, le cadre se resserre sur sa cible puis se relâche,
/// comme un verrouillage. Le cadre est peint autour de [child] sans
/// changer sa taille ni sa position dans la mise en page.
class TargetFrame extends StatefulWidget {
  const TargetFrame({
    super.key,
    required this.child,
    this.gap = 14,
    this.arm = 12,
  });

  final Widget child;

  /// Écart entre le widget et les coins, au repos.
  final double gap;

  /// Longueur des branches de chaque coin.
  final double arm;

  @override
  State<TargetFrame> createState() => _TargetFrameState();
}

class _TargetFrameState extends State<TargetFrame>
    with SingleTickerProviderStateMixin {
  late final AnimationController _lock = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  late final IdleLoop _loop = IdleLoop(
    controller: _lock,
    minPause: const Duration(seconds: 4),
    maxPause: const Duration(seconds: 8),
    canPlay: () => mounted && !MediaQuery.disableAnimationsOf(context),
  );

  @override
  void initState() {
    super.initState();
    _loop.start();
  }

  @override
  void dispose() {
    _loop.dispose();
    _lock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _TargetFramePainter(
        lock: _lock,
        gap: widget.gap,
        arm: widget.arm,
      ),
      child: widget.child,
    );
  }
}

class _TargetFramePainter extends CustomPainter {
  _TargetFramePainter({
    required this.lock,
    required this.gap,
    required this.arm,
  }) : super(repaint: lock);

  final Animation<double> lock;
  final double gap;
  final double arm;

  /// Resserrement maximal du cadre pendant le verrouillage.
  static const _tighten = 7.0;

  /// Repères des côtés : longueur et écart avec le cadre.
  // static const _tick = 6.0;
  // static const _tickGap = 5.0;

  /// 0 au repos, 1 au plus serré : aller-retour en douceur, avec un
  /// court maintien au milieu.
  double get _amount {
    final t = lock.value;
    if (t <= 0 || t >= 1) return 0;
    final x = (min(t, 1 - t) / 0.4).clamp(0.0, 1.0);
    return Curves.easeInOutCubic.transform(x);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final amount = _amount;
    final r = (Offset.zero & size).inflate(gap - _tighten * amount);
    // final c = r.center;

    final brackets = Path()
      // Haut gauche.
      ..moveTo(r.left, r.top + arm)
      ..lineTo(r.left, r.top)
      ..lineTo(r.left + arm, r.top)
      // Haut droite.
      ..moveTo(r.right - arm, r.top)
      ..lineTo(r.right, r.top)
      ..lineTo(r.right, r.top + arm)
      // Bas droite.
      ..moveTo(r.right, r.bottom - arm)
      ..lineTo(r.right, r.bottom)
      ..lineTo(r.right - arm, r.bottom)
      // Bas gauche.
      ..moveTo(r.left + arm, r.bottom)
      ..lineTo(r.left, r.bottom)
      ..lineTo(r.left, r.bottom - arm);

    // final ticks = Path()
    //   ..moveTo(r.left - _tickGap - _tick, c.dy)
    //   ..lineTo(r.left - _tickGap, c.dy)
    //   ..moveTo(r.right + _tickGap, c.dy)
    //   ..lineTo(r.right + _tickGap + _tick, c.dy)
    //   ..moveTo(c.dx, r.top - _tickGap - _tick)
    //   ..lineTo(c.dx, r.top - _tickGap)
    //   ..moveTo(c.dx, r.bottom + _tickGap)
    //   ..lineTo(c.dx, r.bottom + _tickGap + _tick);

    // Halo (Halo/glow-text), puis trait net par-dessus.
    final glow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = ArgusSize.strokeHair
      ..color = ArgusColors.glow.withValues(alpha: 0.45 + 0.3 * amount)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = ArgusSize.strokeHair
      ..color = ArgusColors.phosphor;

    canvas
      ..drawPath(brackets, glow)
      ..drawPath(brackets, line);
      // ..drawPath(ticks, line..color = ArgusColors.phosphorDim);
  }

  @override
  bool shouldRepaint(_TargetFramePainter oldDelegate) =>
      oldDelegate.lock != lock ||
      oldDelegate.gap != gap ||
      oldDelegate.arm != arm;
}

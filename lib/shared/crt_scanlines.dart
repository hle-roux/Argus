import 'dart:math';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';
import 'idle_loop.dart';

/// Effet `mx-crt` : lignes de balayage superposées en dernier calque
/// de l'écran. L'opacité (scanline, 7 %) est déjà incluse dans le SVG.
///
/// Par-dessus, les « tubes » (les lignes claires entre deux scanlines)
/// luisent légèrement en phosphor sur tout l'écran, comme un panneau néon.
/// De temps en temps, leur intensité varie par épisodes :
/// - montée : l'écran s'illumine lentement puis redescend ;
/// - grésillement : le néon hésite, s'éteint et se rallume par à-coups.
///
/// Entre deux épisodes, la lueur est fixe et rien n'est redessiné.
class CrtScanlines extends StatefulWidget {
  const CrtScanlines({super.key});

  @override
  State<CrtScanlines> createState() => _CrtScanlinesState();
}

class _CrtScanlinesState extends State<CrtScanlines>
    with SingleTickerProviderStateMixin {
  final _rng = Random();
  late final AnimationController _episode = AnimationController(vsync: this);
  late final _NeonEpisode _neon = _NeonEpisode(_episode);

  late final IdleLoop _loop = IdleLoop(
    controller: _episode,
    minPause: const Duration(seconds: 2),
    maxPause: const Duration(seconds: 6),
    canPlay: () => mounted && !MediaQuery.disableAnimationsOf(context),
    onPlay: () => _neon.pick(_rng),
  );

  @override
  void initState() {
    super.initState();
    _loop.start();
  }

  @override
  void dispose() {
    _loop.dispose();
    _episode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ExcludeSemantics(
        child: Stack(
          fit: StackFit.expand,
          children: [
            RepaintBoundary(
              child: SvgPicture.asset(
                'assets/images/crt_scanlines.svg',
                fit: BoxFit.fill,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
            RepaintBoundary(
              child: CustomPaint(painter: _NeonTubesPainter(_neon)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Intensité du néon au fil d'un épisode : 1 au repos, au début et à la fin.
class _NeonEpisode extends Animation<double>
    with AnimationWithParentMixin<double> {
  _NeonEpisode(this.parent);

  @override
  final AnimationController parent;

  /// Durée de chaque palier du grésillement : assez longue pour que
  /// l'œil suive la variation au lieu de la percevoir comme un éclair.
  static const _stepMs = 180;

  /// Paliers du grésillement, encadrés par 1 (null pour une montée lente).
  List<double>? _steps;

  /// Tire la variante du prochain épisode et règle sa durée.
  void pick(Random rng) {
    if (rng.nextDouble() < 0.45) {
      // Montée lente.
      _steps = null;
      parent.duration = Duration(milliseconds: 2500 + rng.nextInt(1500));
    } else {
      // Grésillement : quelques paliers éteints ou surexposés, reliés
      // en fondu (voir [value]).
      final count = 4 + rng.nextInt(4);
      _steps = [
        1,
        for (var i = 0; i < count; i++)
          switch (rng.nextDouble()) {
            < 0.35 => 0.15 + rng.nextDouble() * 0.3, // Presque éteint.
            < 0.7 => 1.8 + rng.nextDouble() * 0.8, // Surtension.
            _ => 0.9 + rng.nextDouble() * 0.2, // Normal.
          },
        1,
      ];
      parent.duration = Duration(
        milliseconds: _stepMs * (count + 1) + rng.nextInt(200),
      );
    }
  }

  @override
  double get value {
    final t = parent.value;
    if (t <= 0 || t >= 1) return 1;

    final steps = _steps;
    if (steps != null) {
      // Fondu en douceur (ease in-out) d'un palier au suivant.
      final pos = t * (steps.length - 1);
      final i = pos.floor();
      final f = Curves.easeInOut.transform(pos - i);
      return steps[i] + (steps[i + 1] - steps[i]) * f;
    }

    // Montée lente avec un léger bourdonnement.
    final swell = pow(sin(pi * t), 2).toDouble();
    final hum = 0.92 + 0.08 * sin(t * 2 * pi * 23);
    return 1 + 1.6 * swell * hum;
  }
}

/// Lignes lumineuses entre les scanlines du SVG, plus un léger voile.
class _NeonTubesPainter extends CustomPainter {
  _NeonTubesPainter(this.intensity) : super(repaint: intensity);

  final Animation<double> intensity;

  /// Repères du SVG (393×852) : une scanline sombre tous les 3px, la
  /// première à 2,5px. Le tube clair est centré entre deux scanlines.
  static const _svgHeight = 852.0;
  static const _pitch = 3.0;
  static const _firstTube = 1.0;

  /// Opacités au repos (intensité 1).
  static const _tubeAlpha = 0.045;
  static const _washAlpha = 0.012;

  Path? _tubes;
  Size? _tubesSize;

  /// Chemin des tubes, recalculé seulement si la taille change.
  Path _tubesFor(Size size) {
    if (_tubes != null && _tubesSize == size) return _tubes!;
    final scale = size.height / _svgHeight;
    final path = Path();
    for (var y = _firstTube; y < _svgHeight; y += _pitch) {
      path
        ..moveTo(0, y * scale)
        ..lineTo(size.width, y * scale);
    }
    _tubesSize = size;
    return _tubes = path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final k = intensity.value;
    final scale = size.height / _svgHeight;

    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..color = ArgusColors.glow.withValues(
          alpha: (_washAlpha * k).clamp(0, 1),
        ),
    );
    canvas.drawPath(
      _tubesFor(size),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = scale
        ..color = ArgusColors.glow.withValues(
          alpha: (_tubeAlpha * k).clamp(0, 1),
        ),
    );
  }

  @override
  bool shouldRepaint(_NeonTubesPainter oldDelegate) =>
      oldDelegate.intensity != intensity;
}

import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';
import 'idle_loop.dart';

/// Zone sombre décorative : un grand réticule centré et deux petits
/// dans les coins opposés. S'adapte à la taille disponible.
///
/// De temps en temps, les réticules font un quart de tour l'un après
/// l'autre (haut gauche, centre, bas droite). Une croix tournée d'un quart
/// est identique à la croix de départ : la boucle est invisible.
class ReticleField extends StatefulWidget {
  const ReticleField({super.key});

  @override
  State<ReticleField> createState() => _ReticleFieldState();
}

class _ReticleFieldState extends State<ReticleField>
    with SingleTickerProviderStateMixin {
  /// Durée d'un quart de tour et décalage entre deux réticules.
  static const _turnMs = 700;
  static const _staggerMs = 2000;
  static const _count = 3;
  static const _totalMs = _turnMs + _staggerMs * (_count - 1);

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: _totalMs),
  );

  late final IdleLoop _loop = IdleLoop(
    controller: _controller,
    minPause: const Duration(seconds: 3),
    maxPause: const Duration(seconds: 6),
    canPlay: () => mounted && !MediaQuery.disableAnimationsOf(context),
  );

  /// Rotation (en tours, 0 → ¼) de chaque réticule dans la séquence.
  late final List<Animation<double>> _turns = [
    for (var i = 0; i < _count; i++)
      _controller
          .drive(
            CurveTween(
              curve: Interval(
                i * _staggerMs / _totalMs,
                (i * _staggerMs + _turnMs) / _totalMs,
                curve: Curves.easeInOutCubic,
              ),
            ),
          )
          .drive(Tween(begin: 0.0, end: 0.25)),
  ];

  @override
  void initState() {
    super.initState();
    _loop.start();
  }

  @override
  void dispose() {
    _loop.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget turning(int i, double size) =>
        RotationTransition(turns: _turns[i], child: Reticle(size: size));

    return Stack(
      children: [
        Positioned(
          left: ArgusSpace.s6,
          top: ArgusSpace.s6,
          child: turning(0, Reticle.small),
        ),
        Center(child: turning(1, Reticle.large)),
        Positioned(
          right: ArgusSpace.s6,
          bottom: ArgusSpace.s12,
          child: turning(2, Reticle.small),
        ),
      ],
    );
  }
}

/// Réticule de cadrage décoratif : une croix phosphor 1px avec halo.
/// Tailles Figma : LG 48px, SM 24px.
class Reticle extends StatelessWidget {
  const Reticle({super.key, this.size = large});

  static const double large = 48;
  static const double small = 24;

  final double size;

  @override
  Widget build(BuildContext context) {
    const line = DecoratedBox(
      decoration: BoxDecoration(
        color: ArgusColors.phosphor,
        boxShadow: ArgusGlow.text,
      ),
    );

    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: const Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: double.infinity,
              height: ArgusSize.strokeHair,
              child: line,
            ),
            SizedBox(
              width: ArgusSize.strokeHair,
              height: double.infinity,
              child: line,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';

/// Zone sombre décorative : un grand réticule centré et deux petits
/// dans les coins opposés. S'adapte à la taille disponible.
class ReticleField extends StatelessWidget {
  const ReticleField({super.key});

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        Positioned(
          left: ArgusSpace.s6,
          top: ArgusSpace.s6,
          child: Reticle(size: Reticle.small),
        ),
        Center(child: Reticle()),
        Positioned(
          right: ArgusSpace.s6,
          bottom: ArgusSpace.s12,
          child: Reticle(size: Reticle.small),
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

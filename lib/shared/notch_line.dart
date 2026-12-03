import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';

/// Sens de l'encoche par rapport à la ligne.
enum NotchDirection { up, down }

/// Trait horizontal pleine largeur avec une encoche centrée (tracé Figma
/// « Vector » de l'écran de lancement) : plat de 58px, pans à 45° de 26px.
///
/// Redessiné plutôt qu'importé en SVG pour s'étirer sur toute la largeur
/// sans déformer l'encoche.
class NotchLine extends StatelessWidget {
  const NotchLine({super.key, required this.direction});

  final NotchDirection direction;

  static const depth = 26.0;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        height: depth + 1,
        width: double.infinity,
        child: CustomPaint(painter: _NotchPainter(direction)),
      ),
    );
  }
}

class _NotchPainter extends CustomPainter {
  const _NotchPainter(this.direction);

  final NotchDirection direction;

  static const _flat = 58.0;
  static const _stroke = 2.0;

  @override
  void paint(Canvas canvas, Size size) {
    const d = NotchLine.depth;
    final half = _stroke / 2;
    // Ligne au bord opposé à l'encoche.
    final base = direction == NotchDirection.up ? size.height - half : half;
    final tip = direction == NotchDirection.up ? base - d : base + d;
    final cx = size.width / 2;

    final path = Path()
      ..moveTo(0, base)
      ..lineTo(cx - _flat / 2 - d, base)
      ..lineTo(cx - _flat / 2, tip)
      ..lineTo(cx + _flat / 2, tip)
      ..lineTo(cx + _flat / 2 + d, base)
      ..lineTo(size.width, base);

    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = _stroke
        ..color = ArgusColors.phosphorFaint,
    );
  }

  @override
  bool shouldRepaint(_NotchPainter oldDelegate) =>
      oldDelegate.direction != direction;
}

import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';

/// Composant `mx-progress` : libellé lumineux au-dessus d'une barre de
/// [segments] segments 8×32. Chaque segment est allumé (phosphor + halo)
/// ou éteint (phosphorFaint) selon [value] (0 à 1).
class SegmentedProgress extends StatelessWidget {
  const SegmentedProgress({
    super.key,
    required this.label,
    required this.value,
    this.segments = 24,
  });

  final String label;
  final double value;
  final int segments;

  @override
  Widget build(BuildContext context) {
    // Petite marge : 5/24 * 24 peut donner 4,999… en virgule flottante.
    final lit = (value.clamp(0.0, 1.0) * segments + 1e-9).floor();

    return Semantics(
      label: label,
      value: '${(value.clamp(0.0, 1.0) * 100).round()} %',
      child: ExcludeSemantics(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label.toUpperCase(),
              style: ArgusText.caption.copyWith(shadows: ArgusGlow.text),
            ),
            const SizedBox(height: ArgusSpace.s3),
            ClipRect(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: ArgusSpace.s1,
                children: [
                  for (var i = 0; i < segments; i++) _Segment(on: i < lit),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({required this.on});

  final bool on;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 32,
      decoration: BoxDecoration(
        color: on ? ArgusColors.phosphor : ArgusColors.phosphorFaint,
        borderRadius: BorderRadius.circular(ArgusRadius.r1),
        boxShadow: on ? ArgusGlow.strong : null,
      ),
    );
  }
}

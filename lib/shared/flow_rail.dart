import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';

/// Composant `mx-flow` horizontal : étapes séparées par des flèches,
/// l'étape [current] (index) est mise en avant avec un halo.
class FlowSteps extends StatelessWidget {
  const FlowSteps({super.key, required this.steps, required this.current});

  final List<String> steps;
  final int current;

  @override
  Widget build(BuildContext context) {
    final base = ArgusText.caption;
    final children = <InlineSpan>[];

    for (var i = 0; i < steps.length; i++) {
      if (i > 0) {
        children.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: ArgusSpace.s2),
              child: Text(
                '→',
                style: base.copyWith(color: ArgusColors.phosphorFaint),
              ),
            ),
          ),
        );
      }
      final isCurrent = i == current;
      children.add(
        TextSpan(
          text: steps[i].toUpperCase(),
          style: base.copyWith(
            color: isCurrent ? ArgusColors.phosphor : ArgusColors.phosphorDim,
            shadows: isCurrent ? ArgusGlow.text : null,
          ),
        ),
      );
    }

    return Text.rich(
      TextSpan(children: children),
      maxLines: 1,
      softWrap: false,
    );
  }
}

/// Composant `mx-flow` en orientation verticale : rail de 40px où les étapes
/// se lisent de bas en haut.
class FlowRail extends StatelessWidget {
  const FlowRail({super.key, required this.steps, required this.current});

  final List<String> steps;
  final int current;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ArgusSize.rail,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: ArgusSpace.s4),
        child: Align(
          alignment: Alignment.topCenter,
          child: RotatedBox(
            quarterTurns: 3,
            child: FlowSteps(steps: steps, current: current),
          ),
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';
import 'glitch.dart';

/// Styles `mx-btn` : Signal (orange, défaut), Ink (noir, sur fond orange)
/// ou Ok (vert, bouton de lancement).
enum PrimaryButtonStyle { signal, ink, ok }

/// Bouton principal de l'app, sur toute la largeur disponible.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = PrimaryButtonStyle.signal,
    this.glitch = false,
    this.glitchInterval,
  });

  final String label;
  final VoidCallback onPressed;
  final PrimaryButtonStyle style;

  /// Effet [Glitch] au survol et à l'appui.
  final bool glitch;

  /// Si renseigné (avec [glitch]), rafales spontanées espacées d'une pause
  /// aléatoire entre ces deux durées.
  final (Duration, Duration)? glitchInterval;

  @override
  Widget build(BuildContext context) {
    final buttonStyle = switch (style) {
      PrimaryButtonStyle.signal => null,
      PrimaryButtonStyle.ink =>
        FilledButton.styleFrom(
          backgroundColor: ArgusColors.ink,
          foregroundColor: ArgusColors.phosphor,
        ).copyWith(
          overlayColor: WidgetStatePropertyAll(
            ArgusColors.phosphor.withValues(alpha: 0.08),
          ),
        ),
      PrimaryButtonStyle.ok =>
        FilledButton.styleFrom(
          backgroundColor: ArgusColors.ok,
          foregroundColor: ArgusColors.bg100,
        ).copyWith(
          overlayColor: WidgetStatePropertyAll(
            ArgusColors.ink.withValues(alpha: 0.12),
          ),
        ),
    };

    return SizedBox(
      width: double.infinity,
      child: Glitch(
        enabled: glitch,
        idleInterval: glitchInterval,
        child: FilledButton(
          onPressed: onPressed,
          style: buttonStyle,
          child: Text(label.toUpperCase()),
        ),
      ),
    );
  }
}

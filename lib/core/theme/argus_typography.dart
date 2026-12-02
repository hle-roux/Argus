import 'package:material_ui/material_ui.dart';

import 'argus_tokens.dart';

/// Styles typographiques Figma.
///
/// Flutter n'a pas de `text-transform` : les styles marqués « CAPITALES »
/// doivent être affichés avec `.toUpperCase()` sur le texte.
abstract final class ArgusText {
  static const interface = 'Chakra Petch';
  static const data = 'Share Tech Mono';

  static TextStyle _style(
    String family,
    FontWeight weight,
    double size,
    double lineHeight,
    double trackingEm,
  ) {
    return TextStyle(
      fontFamily: family,
      fontWeight: weight,
      fontSize: size,
      height: lineHeight / size,
      letterSpacing: trackingEm * size,
      color: ArgusColors.phosphor,
    );
  }

  /// Logotype ARGUS (surcharge, 88px). CAPITALES.
  static final logo = _style(interface, FontWeight.w700, 88, 88, 0.02);

  /// Filigrane ARGUS de l'écran de lancement (120px, opacité watermark).
  static final watermark = _style(interface, FontWeight.w700, 120, 120, -0.02)
      .copyWith(
        color: ArgusColors.phosphorFaint.withValues(
          alpha: ArgusSize.opacityWatermark,
        ),
      );

  /// Display/hero. CAPITALES.
  static final displayHero = _style(interface, FontWeight.w700, 44, 40, 0.02);

  /// Display/title. CAPITALES.
  static final displayTitle = _style(interface, FontWeight.w700, 28, 30, 0.01);

  /// Display/heading. CAPITALES.
  static final displayHeading =
      _style(interface, FontWeight.w600, 20, 24, 0.03);

  /// Interface/label. CAPITALES.
  static final label = _style(interface, FontWeight.w600, 15, 20, 0.06);

  /// Interface/body.
  static final body = _style(interface, FontWeight.w400, 16, 22, 0);

  /// Interface/caption. CAPITALES.
  static final caption = _style(interface, FontWeight.w600, 12, 16, 0.1);

  /// Interface/tab. CAPITALES.
  static final tab = _style(interface, FontWeight.w600, 11, 14, 0.1);

  /// Data/data.
  static final dataMd = _style(data, FontWeight.w400, 15, 20, 0.04);

  /// Data/data-sm.
  static final dataSm = _style(data, FontWeight.w400, 12, 16, 0.06);
}

import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';
import 'notch_line.dart';

/// Décor HUD commun au lancement et au chargement : traits à encoche sous
/// le filigrane du haut et au-dessus de celui du bas (Figma : y 170 et
/// y 746 sur 852), et identifiants système en bas à droite.
///
/// À placer dans un [Stack] plein écran : occupe toute la surface et ne
/// capte aucun geste.
class HudDecor extends StatelessWidget {
  const HudDecor({super.key});

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;

    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            Positioned(
              top: topInset + 116,
              left: 0,
              right: 0,
              child: const NotchLine(direction: NotchDirection.down),
            ),
            const Positioned(
              bottom: 106,
              left: 0,
              right: 0,
              child: NotchLine(direction: NotchDirection.up),
            ),
            // Identifiants système, juste au-dessus du trait du bas.
            Positioned(
              right: ArgusSpace.s4,
              bottom: 115,
              child: ExcludeSemantics(
                child: Text(
                  'SYS://NEXUS_09\n0x7F / A3.C8.01',
                  style: ArgusText.dataSm.copyWith(
                    color: ArgusColors.phosphorDim,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';

/// Bande logo : logotype ARGUS rogné dans une bande phosphor de 64px.
/// Si [onTap] est fourni, toute la bande est cliquable (retour à l'accueil).
class LogoBand extends StatelessWidget {
  const LogoBand({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final band = ClipRect(
      child: Container(
        height: ArgusSpace.s16,
        color: ArgusColors.phosphor,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: ArgusSpace.s2,
              top: -14,
              child: Text(
                'ARGUS',
                semanticsLabel: 'Argus',
                maxLines: 1,
                softWrap: false,
                style: ArgusText.logo.copyWith(color: ArgusColors.bg100),
              ),
            ),
          ],
        ),
      ),
    );

    if (onTap == null) return band;

    return Semantics(
      button: true,
      label: "Retour à l'accueil",
      excludeSemantics: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: band,
        ),
      ),
    );
  }
}

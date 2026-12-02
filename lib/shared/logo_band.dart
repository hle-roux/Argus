import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';

/// Bande logo : logotype ARGUS rogné dans une bande phosphor de 64px.
class LogoBand extends StatelessWidget {
  const LogoBand({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRect(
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
  }
}

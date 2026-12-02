import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Effet `mx-crt` : lignes de balayage superposées en dernier calque
/// de l'écran. L'opacité (scanline, 7 %) est déjà incluse dans le SVG.
class CrtScanlines extends StatelessWidget {
  const CrtScanlines({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ExcludeSemantics(
        child: SvgPicture.asset(
          'assets/images/crt_scanlines.svg',
          fit: BoxFit.fill,
          width: double.infinity,
          height: double.infinity,
        ),
      ),
    );
  }
}

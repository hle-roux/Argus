import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../shared/fade_route.dart';
import '../../shared/flow_rail.dart';
import '../../shared/notch_line.dart';
import '../../shared/primary_button.dart';
import '../../shared/target_frame.dart';
import '../../shared/watermark_marquee.dart';
import '../loading/loading_screen.dart';

/// Écran de lancement : bouton LAUNCH centré dans un cadre de visée,
/// deux filigranes ARGUS qui défilent en sens opposés, bordés de traits
/// à encoche, et les identifiants système en bas à droite.
class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  void _launch(BuildContext context) {
    Navigator.of(context).push(fadeRoute<void>(const LoadingScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light, // Android
        statusBarBrightness: Brightness.dark, // iOS
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: ArgusColors.bg000,
        body: Stack(
          children: [
            Positioned(
              top: topInset,
              left: 0,
              right: 0,
              child: const WatermarkMarquee(direction: MarqueeDirection.left),
            ),
            const Positioned(
              bottom: -24,
              left: 0,
              right: 0,
              child: WatermarkMarquee(direction: MarqueeDirection.right),
            ),
            // Traits à encoche sous le filigrane du haut et au-dessus de
            // celui du bas (Figma : y 170 et y 746 sur 852).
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
            Center(
              child: TargetFrame(
                child: SizedBox(
                  width: 160,
                  height: 55,
                  child: PrimaryButton(
                    label: '< Launch >',
                    style: PrimaryButtonStyle.ok,
                    glitch: true,
                    onPressed: () => _launch(context),
                  ),
                ),
              ),
            ),
            // Étapes centrées 110px sous le centre de l'écran.
            const Center(
              child: Padding(
                padding: EdgeInsets.only(top: 220),
                child: FlowSteps(
                  steps: ['Store', 'Access', 'Deliver'],
                  current: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

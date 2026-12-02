import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../shared/fade_route.dart';
import '../../shared/flow_rail.dart';
import '../../shared/primary_button.dart';
import '../../shared/watermark_marquee.dart';
import '../loading/loading_screen.dart';

/// Écran de lancement : bouton LAUNCH centré, deux filigranes ARGUS
/// qui défilent en sens opposés.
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
            Center(
              child: SizedBox(
                width: 160,
                height: 55,
                child: PrimaryButton(
                  label: '< Launch >',
                  style: PrimaryButtonStyle.ok,
                  onPressed: () => _launch(context),
                ),
              ),
            ),
            // Étapes centrées 70px sous le centre de l'écran.
            const Center(
              child: Padding(
                padding: EdgeInsets.only(top: 140),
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

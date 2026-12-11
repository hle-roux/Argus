import 'package:material_ui/material_ui.dart';
import 'Service/api42.dart';
import 'core/app_theme.dart';
import 'features/landing/landing_screen.dart';
import 'shared/crt_scanlines.dart';

class ArgusApp extends StatelessWidget {
  const ArgusApp({super.key, required this.api});

  final Api42 api;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Argus',
      theme: appTheme,
      home: const LandingScreen(),
      // Texture CRT posée en dernier calque, au-dessus de tous les écrans.
      builder: (context, child) => Stack(
        fit: StackFit.expand,
        children: [
          ?child,
          const Positioned.fill(child: CrtScanlines()),
        ],
      ),
    );
  }
}

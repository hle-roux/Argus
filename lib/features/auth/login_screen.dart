import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../shared/argus_field.dart';
import '../../shared/fade_route.dart';
import '../../shared/flow_rail.dart';
import '../../shared/logo_band.dart';
import '../../shared/primary_button.dart';
import '../../shared/reticle.dart';
import '../landing/landing_screen.dart';
import '../search/search_screen.dart';

/// Connexion factice : les champs sont décoratifs, seul le bouton LOGIN
/// est fonctionnel. Rien n'est envoyé ni stocké.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  /// Durée de la montée des bandes blanche et orange.
  static const _entryDuration = Duration(milliseconds: 700);

  /// Au-delà de cette largeur, le bandeau est centré à largeur plafonnée.
  static const _wideBreakpoint = 700.0;
  static const _panelMaxWidth = 580.0;

  final _user = TextEditingController(text: 'ADMIN_01480');
  final _password = TextEditingController(text: '••••••••••');
  final _node = TextEditingController();

  late final AnimationController _entry = AnimationController(
    vsync: this,
    duration: _entryDuration,
  )..addStatusListener((_) => setState(() {}));

  /// Part de sa propre hauteur sous l'écran (1) et remonte en ease-out.
  /// Au repli (reverse), `flipped` garde un ease-out dans l'autre sens :
  /// départ rapide, arrivée en douceur en bas de l'écran.
  late final Animation<Offset> _slideUp = Tween(
    begin: const Offset(0, 1),
    end: Offset.zero,
  ).animate(
    CurvedAnimation(
      parent: _entry,
      curve: Curves.easeOutQuart,
      reverseCurve: Curves.easeOutQuart.flipped,
    ),
  );

  /// Évite de relancer le repli si LOGIN est tapé plusieurs fois.
  bool _leaving = false;

  /// L'entrée ne se joue qu'une fois par écran.
  bool _entryStarted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Rappelé aussi quand la route change (push de la destination) :
    // sans ce verrou, la montée repartait après le repli, pendant le fondu.
    if (_entryStarted || _leaving) return;
    _entryStarted = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _entry.value = 1; // Animations réduites : écran directement en place.
    } else {
      _entry.forward();
    }
  }

  @override
  void dispose() {
    _entry.dispose();
    _user.dispose();
    _password.dispose();
    _node.dispose();
    super.dispose();
  }

  void _login() => _leave(const SearchScreen());

  void _backToLanding() => _leave(const LandingScreen());

  /// Replie les bandes blanche et orange vers le bas, puis affiche
  /// [destination] en fondu.
  Future<void> _leave(Widget destination) async {
    if (_leaving) return;
    _leaving = true;
    FocusScope.of(context).unfocus();

    if (!MediaQuery.disableAnimationsOf(context)) {
      await _entry.reverse();
    }
    if (!mounted) return;

    // Vide l'historique : le bouton retour ne ramène pas à la connexion.
    Navigator.of(context).pushAndRemoveUntil(
      fadeRoute<void>(destination),
      (route) => false,
    );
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
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= _wideBreakpoint;

          return Scaffold(
            // Sombre pendant la montée (zone découverte sous les bandes),
            // orange ensuite pour prolonger le formulaire en cas de rebond.
            // En vue large, les côtés du panneau restent sombres.
            backgroundColor: _entry.isCompleted && !wide
                ? ArgusColors.signal
                : ArgusColors.bg100,
            body: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(height: topInset, color: ArgusColors.bg100),
                      const _DarkBand(),
                      Expanded(
                        child: SlideTransition(
                          position: _slideUp,
                          child: _buildPanel(wide: wide),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// Bandeau logo + formulaire. Sur téléphone il occupe toute la largeur
  /// jusqu'en bas ; en vue large il devient un panneau centré, à largeur
  /// plafonnée, toujours collé au bas de l'écran.
  Widget _buildPanel({required bool wide}) {
    final panel = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LogoBand(key: const Key('logo'), onTap: _backToLanding),
        Expanded(
          child: ColoredBox(color: ArgusColors.signal, child: _buildForm()),
        ),
      ],
    );
    if (!wide) return panel;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _panelMaxWidth),
        child: panel,
      ),
    );
  }

  Widget _buildForm() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(ArgusSpace.s6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ArgusField(
              key: const Key('userField'),
              label: 'User',
              controller: _user,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: ArgusSpace.s4),
            ArgusField(
              key: const Key('passwordField'),
              label: 'Password',
              controller: _password,
              obscureText: true,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: ArgusSpace.s4),
            ArgusField(
              key: const Key('nodeField'),
              label: 'Node',
              controller: _node,
              hint: 'NODE_ID',
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _login(),
            ),
            const SizedBox(height: ArgusSpace.s4 + ArgusSpace.s2),
            PrimaryButton(
              label: 'Login',
              style: PrimaryButtonStyle.ink,
              onPressed: _login,
            ),
          ],
        ),
      ),
    );
  }
}

/// Bande sombre : rail d'étapes à gauche, réticules décoratifs à droite.
class _DarkBand extends StatelessWidget {
  const _DarkBand();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      color: ArgusColors.bg100,
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FlowRail(steps: ['Contain', 'Process', 'Deliver'], current: 2),
          Expanded(child: ReticleField()),
        ],
      ),
    );
  }
}

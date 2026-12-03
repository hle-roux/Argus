import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../shared/argus_field.dart';
import '../../shared/fade_route.dart';
import '../../shared/flow_rail.dart';
import '../../shared/logo_band.dart';
import '../../shared/reticle.dart';
import '../auth/login_screen.dart';
import '../landing/landing_screen.dart';
import 'search_item.dart';

/// Écran de recherche : bande logo, étapes, puis le champ RECHERCHE
/// entre deux zones sombres qui se partagent la hauteur restante.
/// Les résultats remplacent la zone du bas dès qu'une saisie est faite.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  /// Largeur max du champ sur grand écran (tablette, paysage).
  static const maxContentWidth = 560.0;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';

  /// Remplace tout l'historique par [destination] (fondu).
  void _goTo(Widget destination) {
    FocusScope.of(context).unfocus();
    Navigator.of(context).pushAndRemoveUntil(
      fadeRoute<void>(destination),
      (route) => false,
    );
  }

  void _backToLogin() => _goTo(const LoginScreen());

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final query = _query.trim().toLowerCase();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light, // Android
        statusBarBrightness: Brightness.dark, // iOS
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      // Le retour système (Android, geste iOS) ramène aussi au login
      // au lieu de quitter l'app.
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _backToLogin();
        },
        child: Scaffold(
          backgroundColor: ArgusColors.bg100,
          body: _buildBody(topInset, query),
        ),
      ),
    );
  }

  Widget _buildBody(double topInset, String query) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Petite bande sombre au-dessus du logo, même sans encoche (web).
        SizedBox(height: topInset + ArgusSpace.s6),
        LogoBand(
          key: const Key('logo'),
          onTap: () => _goTo(const LandingScreen()),
        ),
        const SizedBox(
          height: 34,
          child: Center(
            child: FlowSteps(
              steps: ['Contain', 'Process', 'Deliver'],
              current: 2,
            ),
          ),
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.only(top: ArgusSpace.s2),
            child: TextButton(
              key: const Key('backToLogin'),
              onPressed: _backToLogin,
              style: TextButton.styleFrom(
                foregroundColor: ArgusColors.onSignal,
                backgroundColor: ArgusColors.signal,
                textStyle: ArgusText.caption,
                minimumSize: const Size(200, 40),
                shape: const RoundedRectangleBorder(),
                side: const BorderSide(color: ArgusColors.line),
                padding: const EdgeInsets.symmetric(horizontal: ArgusSpace.s6),
              ),
              child: Text('< Login'.toUpperCase()),
            ),
          ),
        ),
        const Expanded(child: ReticleField()),
        _Constrained(
          child: ArgusField(
            key: const Key('searchField'),
            label: 'Recherche',
            surface: ArgusFieldSurface.dark,
            hint: '> Rechercher…',
            textInputAction: TextInputAction.search,
            onChanged: (value) => setState(() => _query = value),
          ),
        ),
        Expanded(
          child: SafeArea(
            top: false,
            child: query.isEmpty
                ? const ReticleField()
                : _Results(
                    items: sampleItems
                        .where(
                          (item) => item.title.toLowerCase().contains(query),
                        )
                        .toList(),
                  ),
          ),
        ),
      ],
    );
  }
}

/// Marges latérales qui suivent l'écran, largeur plafonnée et centrée
/// sur les grands écrans.
class _Constrained extends StatelessWidget {
  const _Constrained({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: ArgusSpace.s6),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: SearchScreen.maxContentWidth,
          ),
          child: SizedBox(width: double.infinity, child: child),
        ),
      ),
    );
  }
}

class _Results extends StatelessWidget {
  const _Results({required this.items});

  final List<SearchItem> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(
        child: Text(
          'Aucun résultat'.toUpperCase(),
          style: ArgusText.caption.copyWith(color: ArgusColors.phosphorDim),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: ArgusSpace.s2),
      itemCount: items.length,
      separatorBuilder: (context, index) => const _Constrained(
        child: Divider(height: 1, thickness: 1, color: ArgusColors.line),
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return _Constrained(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: ArgusSpace.s3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title.toUpperCase(), style: ArgusText.dataMd),
                Text(
                  item.description,
                  style: ArgusText.dataSm.copyWith(
                    color: ArgusColors.phosphorDim,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

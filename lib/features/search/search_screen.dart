import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../shared/argus_field.dart';
import '../../shared/flow_rail.dart';
import '../../shared/logo_band.dart';
import '../../shared/reticle.dart';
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
      child: Scaffold(
        backgroundColor: ArgusColors.bg100,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: topInset),
            const LogoBand(),
            const SizedBox(
              height: 34,
              child: Center(
                child: FlowSteps(
                  steps: ['Contain', 'Process', 'Deliver'],
                  current: 2,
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
                              (item) =>
                                  item.title.toLowerCase().contains(query),
                            )
                            .toList(),
                      ),
              ),
            ),
          ],
        ),
      ),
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

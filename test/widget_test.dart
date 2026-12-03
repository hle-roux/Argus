import 'package:argus/app.dart';
import 'package:argus/features/auth/login_screen.dart';
import 'package:argus/features/landing/landing_screen.dart';
import 'package:argus/features/loading/loading_screen.dart';
import 'package:argus/features/search/search_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> openLogin(WidgetTester tester) async {
    await tester.pumpWidget(const ArgusApp());
    expect(find.byType(LandingScreen), findsOneWidget);

    await tester.tap(find.text('< LAUNCH >'));
    // 1re image : la route est construite hors écran (mesure des Hero).
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(LoadingScreen), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);

    // Fin du remplissage + pause : le login remplace le chargement.
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(LoadingScreen), findsNothing);
  }

  testWidgets('les champs passent la saisie en capitales', (tester) async {
    await openLogin(tester);

    await tester.enterText(
      find.descendant(
        of: find.byKey(const Key('nodeField')),
        matching: find.byType(TextField),
      ),
      'node_42',
    );
    expect(find.text('NODE_42'), findsOneWidget);
  });

  testWidgets('le bouton LOGIN ouvre la recherche', (tester) async {
    await openLogin(tester);

    await tester.ensureVisible(find.text('LOGIN'));
    await tester.tap(find.text('LOGIN'));
    await tester.pumpAndSettle();

    expect(find.byType(SearchScreen), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);
  });

  /// L'accueil anime ses filigranes en boucle : `pumpAndSettle` ne se
  /// terminerait jamais, on avance donc le temps à la main.
  Future<void> settleTransition(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('le logo ARGUS du login ramène à l\'accueil', (tester) async {
    await openLogin(tester);

    await tester.tap(find.byKey(const Key('logo')));
    await settleTransition(tester);

    expect(find.byType(LandingScreen), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);
  });

  testWidgets('< LOGIN ramène de la recherche au login', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SearchScreen()));

    await tester.tap(find.byKey(const Key('backToLogin')));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(SearchScreen), findsNothing);
  });

  testWidgets('le logo ARGUS de la recherche ramène à l\'accueil', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SearchScreen()));

    await tester.tap(find.byKey(const Key('logo')));
    await settleTransition(tester);

    expect(find.byType(LandingScreen), findsOneWidget);
    expect(find.byType(SearchScreen), findsNothing);
  });

  testWidgets('la recherche filtre les résultats', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SearchScreen()));
    final field = find.descendant(
      of: find.byKey(const Key('searchField')),
      matching: find.byType(TextField),
    );
    // Sans saisie : zone décorative, aucun résultat affiché.
    expect(find.text('PARIS'), findsNothing);

    await tester.enterText(field, 'par');
    await tester.pump();
    expect(find.text('PARIS'), findsOneWidget);
    expect(find.text('LYON'), findsNothing);

    await tester.enterText(field, 'zzz');
    await tester.pump();
    expect(find.text('AUCUN RÉSULTAT'), findsOneWidget);
  });
}

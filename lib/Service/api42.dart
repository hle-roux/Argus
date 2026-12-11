// TODO ÉTAPE 1 : après `flutter pub add http flutter_dotenv`, décommente :
// import 'dart:convert';
// import 'package:http/http.dart' as http;

import '../models/user42.dart';
import 'access_token.dart';
import 'api_exception.dart';

/// Client de l'API de l'intra 42 (https://api.intra.42.fr/apidoc).
///
/// Flow utilisé : **Client Credentials** (pas de login utilisateur, l'app
/// s'authentifie avec son UID/SECRET). Suffisant pour lire les profils.
///
/// Règle d'or : AUCUN widget n'appelle `http` directement. Les écrans
/// appellent uniquement les méthodes publiques de cette classe.
class Api42 {
  Api42({required this.uid, required this.secret});

  static const _host = 'api.intra.42.fr';

  final String uid;
  final String secret;

  /// Token en mémoire. Null tant qu'on ne s'est pas authentifié.
  AccessToken? _token;

  // ---------------------------------------------------------------------------
  // AUTH
  // ---------------------------------------------------------------------------

  /// TODO ÉTAPE 3 : récupère un token et stocke-le dans [_token].
  ///
  /// Requête :
  ///   POST https://api.intra.42.fr/oauth/token
  ///   body (form-urlencoded) :
  ///     grant_type=client_credentials
  ///     client_id=<uid>
  ///     client_secret=<secret>
  ///
  /// Indices :
  /// - `Uri.https(_host, '/oauth/token')`
  /// - `http.post(uri, body: {...})` → une Map en body est envoyée
  ///   automatiquement en form-urlencoded.
  /// - statusCode != 200 → lance une [ApiException].
  /// - `jsonDecode(response.body)` puis [AccessToken.fromJson].
  Future<void> authenticate() async {
    throw UnimplementedError('Api42.authenticate');
  }

  /// TODO ÉTAPE 4 : renvoie un token valide, en le (re)demandant si besoin.
  ///
  /// C'est ici que se gère l'expiration (exigé par le sujet) :
  /// - _token null ou expiré → `await authenticate()`
  /// - sinon on réutilise le token existant.
  Future<String> _validToken() async {
    throw UnimplementedError('Api42._validToken');
  }

  // ---------------------------------------------------------------------------
  // REQUÊTES
  // ---------------------------------------------------------------------------

  /// TODO ÉTAPE 4 : GET générique authentifié, renvoie le JSON décodé.
  ///
  /// - header : `{'Authorization': 'Bearer ${await _validToken()}'}`
  /// - ajoute un `.timeout(const Duration(seconds: 10))`
  /// - gère les codes : 200 OK / 401 (token invalide → réessayer une fois
  ///   après authenticate()) / 404 (introuvable) / 429 (trop de requêtes)
  /// - entoure de try/catch : `SocketException`, `TimeoutException`,
  ///   `FormatException` → [ApiException] avec un message clair.
  Future<dynamic> _get(String path, [Map<String, String>? query]) async {
    throw UnimplementedError('Api42._get');
  }

  /// TODO ÉTAPE 5 : profil complet d'un étudiant.
  ///
  ///   GET /v2/users/:login
  ///
  /// - nettoie le login (trim + lowercase), refuse une chaîne vide.
  /// - 404 → ApiException('Login introuvable', statusCode: 404)
  /// - convertis avec [User42.fromJson].
  Future<User42> fetchUser(String login) async {
    throw UnimplementedError('Api42.fetchUser');
  }

  /// TODO ÉTAPE 7 (optionnel) : suggestions pendant la frappe.
  ///
  ///   GET /v2/users?range[login]=<q>,<q>z&page[size]=10
  ///
  /// Attention au rate limit (2 req/s) : ajoute un debounce côté écran.
  Future<List<String>> searchLogins(String prefix) async {
    throw UnimplementedError('Api42.searchLogins');
  }
}

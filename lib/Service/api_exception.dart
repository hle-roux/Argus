/// Erreur unique remontée par la couche API vers l'UI.
///
/// L'UI ne doit jamais voir une exception `http` ou `FormatException` brute :
/// [Api42] attrape tout et relance une [ApiException] avec un message
/// affichable.
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});

  /// Message court, affichable tel quel à l'écran.
  final String message;

  /// Code HTTP si l'erreur vient du serveur (401, 404, 429…), sinon null
  /// (pas de réseau, timeout, JSON invalide…).
  final int? statusCode;

  // TODO ÉTAPE 5 : ajoute des getters pratiques, par ex.
  //   bool get isNotFound => statusCode == 404;
  //   bool get isUnauthorized => statusCode == 401;

  @override
  String toString() => 'ApiException($statusCode): $message';
}

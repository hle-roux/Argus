/// Token OAuth2 renvoyé par `POST https://api.intra.42.fr/oauth/token`.
///
/// Exemple de réponse JSON :
/// ```json
/// {
///   "access_token": "abc123...",
///   "token_type": "bearer",
///   "expires_in": 7200,
///   "scope": "public",
///   "created_at": 1733650000,
///   "secret_valid_until": 1740000000
/// }
/// ```
class AccessToken {
  const AccessToken({required this.value, required this.expiresAt});

  /// La chaîne à mettre dans le header `Authorization: Bearer <value>`.
  final String value;

  /// Moment où le token n'est plus valide.
  final DateTime expiresAt;

  /// TODO ÉTAPE 3 : construis un AccessToken depuis le JSON ci-dessus.
  ///
  /// Indices :
  /// - `created_at` est en SECONDES depuis epoch →
  ///   `DateTime.fromMillisecondsSinceEpoch(seconds * 1000)`
  /// - expiresAt = created_at + expires_in
  /// - fais attention aux types : `json['expires_in'] as int`
  factory AccessToken.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError('AccessToken.fromJson');
  }

  /// TODO ÉTAPE 3 : vrai si le token est expiré OU expire bientôt.
  ///
  /// Garde une marge (ex. 30 s) pour ne pas envoyer un token qui
  /// expire pendant que la requête voyage.
  bool get isExpired {
    throw UnimplementedError('AccessToken.isExpired');
  }
}

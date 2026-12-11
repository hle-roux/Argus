import 'cursus_user.dart';
import 'project_user.dart';

/// Profil d'un étudiant, construit depuis `GET /v2/users/:login`.
///
/// Astuce : fais la requête une fois à la main (curl, voir le guide) et
/// garde le JSON sous les yeux pour remplir ce modèle.
///
/// Champs utiles dans la réponse :
/// - `login`, `email`, `displayname`, `phone`, `location` (null si pas
///   connecté en cluster), `wallet`, `correction_point`
/// - `image` → `{ "link": "...", "versions": { "medium": "...", ... } }`
/// - `cursus_users` → liste (niveau + skills par cursus)
/// - `projects_users` → liste (projets, notes, statut)
class User42 {
  const User42({
    required this.login,
    required this.displayName,
    required this.email,
    required this.imageUrl,
    required this.location,
    required this.wallet,
    required this.correctionPoints,
    required this.cursus,
    required this.projects,
  });

  final String login;
  final String displayName;
  final String email;

  /// Peut être null : certains comptes n'ont pas de photo.
  final String? imageUrl;

  /// Null = pas en cluster actuellement.
  final String? location;

  final int wallet;
  final int correctionPoints;
  final List<CursusUser> cursus;
  final List<ProjectUser> projects;

  /// TODO ÉTAPE 5 : parse le JSON.
  ///
  /// Indices :
  /// - champ nullable : `json['location'] as String?`
  /// - objet imbriqué : `(json['image'] as Map<String, dynamic>?)?['link']`
  /// - liste : `(json['cursus_users'] as List)
  ///              .map((e) => CursusUser.fromJson(e as Map<String, dynamic>))
  ///              .toList()`
  factory User42.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError('User42.fromJson');
  }

  /// TODO ÉTAPE 6 : le cursus à afficher par défaut.
  ///
  /// Un étudiant a souvent plusieurs cursus (Piscine, 42cursus…).
  /// Choisis celui dont `cursus.slug == '42cursus'`, sinon le dernier.
  CursusUser? get mainCursus {
    throw UnimplementedError('User42.mainCursus');
  }
}

/// Un élément de `cursus_users` dans la réponse `/v2/users/:login`.
///
/// ```json
/// {
///   "level": 8.42,
///   "grade": "Member",
///   "cursus": { "id": 21, "name": "42cursus", "slug": "42cursus" },
///   "skills": [ { "id": 1, "name": "Algorithms & AI", "level": 7.65 } ]
/// }
/// ```
class CursusUser {
  const CursusUser({
    required this.cursusName,
    required this.cursusSlug,
    required this.level,
    required this.grade,
    required this.skills,
  });

  final String cursusName;
  final String cursusSlug;

  /// Ex. 8.42 → niveau 8, 42 % vers le niveau 9.
  final double level;

  /// Null pour la Piscine.
  final String? grade;

  final List<Skill> skills;

  /// TODO ÉTAPE 5 : parse le JSON.
  ///
  /// Piège : `level` peut arriver en `int` (ex. `0`) ou en `double`.
  /// Utilise `(json['level'] as num).toDouble()`.
  factory CursusUser.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError('CursusUser.fromJson');
  }
}

class Skill {
  const Skill({required this.name, required this.level});

  final String name;
  final double level;

  /// TODO ÉTAPE 5 : parse le JSON (même piège `num` que plus haut).
  factory Skill.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError('Skill.fromJson');
  }

  /// Pourcentage à afficher : le sujet demande niveau + %.
  /// TODO ÉTAPE 6 : ex. level 7.65 → 65 (partie décimale × 100).
  int get percent {
    throw UnimplementedError('Skill.percent');
  }
}

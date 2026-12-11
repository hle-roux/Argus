/// Un élément de `projects_users` dans la réponse `/v2/users/:login`.
///
/// ```json
/// {
///   "final_mark": 125,
///   "status": "finished",
///   "validated?": true,
///   "cursus_ids": [21],
///   "project": { "id": 1314, "name": "Libft", "slug": "42cursus-libft" }
/// }
/// ```
///
/// `status` peut valoir : "finished", "in_progress", "searching_a_group",
/// "creating_group", "waiting_for_correction"…
class ProjectUser {
  const ProjectUser({
    required this.name,
    required this.status,
    required this.finalMark,
    required this.validated,
    required this.cursusIds,
  });

  final String name;
  final String status;

  /// Null tant que le projet n'est pas noté.
  final int? finalMark;

  /// Null tant que le projet n'est pas terminé. Attention à la clé JSON :
  /// elle contient un point d'interrogation → `json['validated?']`.
  final bool? validated;

  /// Pour filtrer les projets selon le cursus affiché.
  final List<int> cursusIds;

  /// TODO ÉTAPE 5 : parse le JSON.
  ///
  /// Indice pour une liste d'int :
  /// `(json['cursus_ids'] as List).cast<int>()`
  factory ProjectUser.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError('ProjectUser.fromJson');
  }

  /// TODO ÉTAPE 6 : vrai si le projet est terminé mais raté
  /// (le sujet demande d'afficher les projets réussis ET ratés).
  bool get isFailed {
    throw UnimplementedError('ProjectUser.isFailed');
  }
}

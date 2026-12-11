# Roadmap API 42 — Argus

Les fichiers sont préparés avec des `TODO ÉTAPE N`. Cherche `TODO ÉTAPE` dans
le projet pour retrouver chaque trou à remplir. Avance dans l'ordre : chaque
étape se teste avant de passer à la suivante.

```
lib/
├── Service/
│   ├── api42.dart          ← client HTTP (auth + requêtes)
│   ├── access_token.dart   ← token + expiration
│   └── api_exception.dart  ← erreur unique vers l'UI
└── models/
    ├── user42.dart         ← profil
    ├── cursus_user.dart    ← niveau + skills
    └── project_user.dart   ← projets
```

---

## Étape 0 — Créer l'application sur l'intra

1. Va sur https://profile.intra.42.fr/oauth/applications → **REGISTER A NEW APP**.
2. Nom : `Argus`. Redirect URI : `http://localhost` (inutilisée en client
   credentials, mais obligatoire). Scope : `public`.
3. Récupère **UID** et **SECRET**.
4. `cp .env.example .env` et remplis les deux valeurs.
5. Vérifie que `.env` n'apparaît PAS dans `git status` (il est déjà dans
   `.gitignore`).

> ⚠️ Le SECRET expire (voir `secret_valid_until`). Pense à le régénérer
> avant ta correction.

## Étape 1 — Tester l'API à la main (avant d'écrire du Dart)

```sh
# 1. Obtenir un token
curl -X POST https://api.intra.42.fr/oauth/token \
  -d grant_type=client_credentials \
  -d client_id=$API42_UID \
  -d client_secret=$API42_SECRET

# 2. Utiliser le token
curl -H "Authorization: Bearer <TOKEN>" https://api.intra.42.fr/v2/users/<ton_login> > me.json
```

Garde `me.json` ouvert (hors du repo) : c'est ta référence pour écrire les
modèles. Teste aussi un login qui n'existe pas → observe le 404.

## Étape 2 — Dépendances

```sh
flutter pub add http flutter_dotenv
```

Puis dans `pubspec.yaml`, section `flutter: assets:` ajoute `- .env`.

Dans `main.dart` :
- `main` devient `async`
- `WidgetsFlutterBinding.ensureInitialized();`
- `await dotenv.load(fileName: '.env');`
- crée UNE instance `Api42(uid: dotenv.env['API42_UID']!, secret: ...)`

Décommente les imports en haut de `api42.dart`.

> Question à te poser : comment les écrans vont accéder à cette instance ?
> Options simples : la passer en paramètre de constructeur, ou un
> `InheritedWidget`. (Provider/Riverpod plus tard si tu veux.)

## Étape 3 — Authentification

- `AccessToken.fromJson` et `isExpired`
- `Api42.authenticate`

Test : appelle `authenticate()` dans `main` et `print` le token.

## Étape 4 — Requête générique + expiration du token

- `_validToken` : réutilise le token, en redemande un si expiré.
- `_get` : header Bearer, timeout, gestion des codes HTTP, try/catch.

Test de l'expiration : force `expiresAt` à une date passée et vérifie qu'un
nouveau token est demandé (le sujet l'exige — bonus évalué).

## Étape 5 — Modèles + fetchUser

- `fromJson` de `Skill`, `CursusUser`, `ProjectUser`, `User42`
- `Api42.fetchUser`

Test : `print(user.login, user.cursus.length, user.projects.length)`.
Teste avec plusieurs logins (un ancien, un piscineux, un sans photo).

## Étape 6 — Brancher sur l'UI

- `SearchScreen` : au submit du champ → `fetchUser(query)`.
- Pendant la requête : afficher ton `LoadingScreen` / un indicateur.
- Succès → naviguer vers un nouvel écran `ProfileScreen(user: user)`
  (`lib/features/profile/profile_screen.dart`, à créer).
- Erreur → afficher `e.message` (snackbar ou texte sous le champ).
- Supprime `sample_items` une fois branché.
- Getters `mainCursus`, `Skill.percent`, `ProjectUser.isFailed`.

Le sujet demande sur le profil : login, email, mobile, niveau, location,
wallet, photo, + au moins 4 infos → skills (niveau + %) et projets
(réussis ET ratés).

## Étape 7 — Finitions

- Gérer tous les cas d'erreur sans crash (login vide, inexistant, pas de
  réseau, API down). Le correcteur testera.
- Recherche avec suggestions (`searchLogins`) + debounce de ~300 ms.
- Layout adaptatif (déjà bien parti avec tes `maxContentWidth`).

---

### Rappels

- **Rate limit** : 2 requêtes/s, 1200/h. Ne pas spammer pendant la frappe.
- **Ne jamais** commit `.env`, ni coller le SECRET dans le code.
- Le token client_credentials dure 2 h (`expires_in: 7200`).
- Doc : https://api.intra.42.fr/apidoc

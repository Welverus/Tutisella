# Erreurs fréquentes

La plupart des erreurs rencontrées pendant le développement proviennent de la séparation entre serveur et client dans Tutisella! ainsi que de son modèle réactif. Sur cette page, tu trouveras les messages d'erreur les plus courants et leurs solutions classés par thème.

## 1. Erreurs de compilation et de sécurité

### `Vous devez définir vos pages dans app.dart.`

Le compilateur recherche un fichier `app.dart` contenant une fonction `pages()` à côté de ton fichier d'entrée (comme `bin/example.dart`). Place le fichier `app.dart` dans le même dossier que ton fichier d'entrée et exporte la fonction `List<Page> pages()`.

### `[SECURITY] Fichier en conflit` et `Échec de la vérification de sécurité`

Cela signifie qu'un même fichier est importé à la fois par le serveur (`main`) et par le client (`app.dart`). Tutisella! arrête la compilation pour éviter que des informations confidentielles du serveur ne fuient vers le navigateur.

- Si le fichier n'est utilisé que sur le serveur, supprime son importation dans `app.dart` ou dans les pages.
- Si le fichier est un modèle de données ou un utilitaire destiné aux deux côtés, ajoute-le à la liste `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

Les chemins sont résolus depuis le dossier du fichier d’entrée. Avec `bin/my_app.dart`, le fichier `bin/app/shared/models.dart` doit être indiqué par `app/shared/models.dart`.

### Erreur `dart:io` ou `shelf` côté client

`app.dart` et les pages sont compilés en JavaScript. Dans ces fichiers, il est impossible d'utiliser `dart:io`, `shelf`, `File` ou `FileUpload`. Déplace les traitements serveur dans `handle` et appelle-les depuis le navigateur avec `Client.send(...)`.

## 2. Erreurs d'état et d'interface

### Le compteur n'augmente pas ou la variable ne se met pas à jour

Tu as probablement déclaré la variable d'état à l'intérieur de la fonction `builder`. À chaque appel à `setState()`, `builder` s'exécute à nouveau et la variable est réinitialisée. Déplace la variable en dehors de `builder`.

### La variable a changé mais l'écran ne s'est pas mis à jour

Tu as probablement oublié d'appeler `setState()` après la modification. Mettre à jour une variable ne rafraîchit pas l'écran à lui seul.

### `State('id')` ne fait rien

- Tu n'as peut-être pas donné le paramètre `id` au bloc.
- L'`id` indiqué est peut-être mal orthographié ou le bloc n'est pas présent sur la page à cet instant. Vérifie avec `State('id').exists()`.

### J'ai appelé `setState()` mais le texte modifié avec `State` ne revient pas à sa valeur initiale

Les modifications effectuées via `State` sont persistantes et prennent le pas sur la sortie de `builder`. Pour réinitialiser le bloc à son état initial, appelle `State('id').reset()`.

### La page fige ou le navigateur se bloque

Tu as probablement appelé `setState()` directement dans `builder`. Cela déclenche une boucle infinie de redessin. `setState()` ne doit être appelé qu'à la suite d'un clic sur un bouton, d'un événement de saisie ou après des opérations asynchrones dans `pageStarted`.

### À l'envoi du formulaire, toute la page se recharge

Tu as probablement oublié d'ajouter `details.preventDefault()` à la première ligne du gestionnaire `onSubmit` dans `.form`.

## 3. Erreurs de serveur, de requête et de navigation

### `getPage ne peut être utilisé que dans handle.`

`Server.getPage(...)` ne peut être appelé que depuis `Tutisella().init(..., handle: (request) { ... })`.

### `L'adresse de la requête et celle de la page ne correspondent pas.` (`400`)

Lorsque tu appelles `Server.getPage('/autre-chemin')` dans `handle`, ce chemin doit correspondre à l'adresse de la requête entrante. Pour rediriger vers une autre adresse, utilise `Navigator.goPage('/autre-chemin')` dans le navigateur ou une redirection HTTP (`Response.found(...)`).

### `[NAVIGATOR] Navigator ne peut être utilisé que dans le navigateur.`

Tu as appelé des méthodes comme `Navigator.goPage` ou `Navigator.backPage` dans le code serveur ou pendant l'exécution de `builder`. Utilise-les uniquement dans des événements de clic ou dans `pageStarted`.

### `Les versions de la page et du JavaScript ne correspondent pas.`

Une ancienne page HTML restée ouverte dans le navigateur entre en conflit avec le fichier `main.js` nouvellement compilé. Effectue un rechargement forcé de la page dans le navigateur (`Ctrl + Shift + R`).

## 4. Erreurs de session et de stockage

### `Session.setSession` n'écrit pas dans le navigateur

Par mesure de sécurité, `Session.setSession` et `Session.removeSession` ne fonctionnent que pour les requêtes `POST`, `PUT`, `PATCH` et `DELETE`. Aucune session n'est écrite lors de l'ouverture d'une page en `GET`. Envoie une requête `POST` depuis le client avec `Client.send(...)` et écris la session dans `handle`.

### `Session.getSession` retourne toujours `null` dans le navigateur

Les cookies de `Session` sont marqués `HttpOnly` ; le code exécuté dans le navigateur ne peut pas les lire. Lis la valeur sur le serveur dans `handle` et transmets-la à la page via `Server.getPage(..., data: ...)`.

### `TutisellaDB` retourne une valeur vide sur le serveur et affiche un avertissement

`TutisellaDB` utilise la base de données `IndexedDB` du navigateur et ne fonctionne pas sur le serveur. Lis les données dans `pageStarted` puis applique-les à l'écran avec `setState()`.

## 5. Téléversement de fichiers et ressources

### J'obtiens une erreur `403` en accédant au fichier téléversé

`UploadApproval()` utilise par défaut `FileAccess.conditional`. Si le fichier doit être accessible à tout le monde, passe `UploadApproval(access: .public)` ; s'il doit être conditionnel, ajoute la fonction `onAccess` dans `FileUpload`.

### `pickFile()` ou `showFilePicker()` a retourné `null`

- L'utilisateur a peut-être annulé la fenêtre de sélection.
- L'extension du fichier est en dehors de `allowedExtensions` ou figure dans `FileRules.defaultBlocked`.
- La taille du fichier dépasse la limite `maxFileSize`.
- `FileUpload` n'est pas configuré sur le serveur, ou `onAuthorize` / `onApprove` a refusé le téléversement.

### `Le répertoire de téléversement entre en conflit avec les répertoires de fichiers publics.`

Tu as défini `FileUpload.directory` sur `assets` ou un sous-dossier de `assets`. Utilise un nom de dossier distinct comme `.uploads`.

### `Assets.read` ou le fichier image est introuvable

Les fichiers statiques du projet doivent se trouver dans le dossier `assets/` à la racine du projet. Pour les utiliser dans une page, indique `Assets.get('images/logo.png')` sans le préfixe `assets/`, ou passe directement l'adresse `/assets/...`.

## 6. SEO, exportation statique et mise en ligne

### `/sitemap.xml` retourne `404`

`isDebugMode: true` est activé, ou aucune `siteUrl` valide (`https://...`) n'est définie dans la configuration globale `Seo`.

### `robots.txt` contient toujours `Disallow: /`

Lorsque `isDebugMode: true`, l'indexation est automatiquement bloquée pour empêcher les moteurs de recherche d'explorer le site. Passe `isDebugMode: false` en production.

### `build/static` n'a pas été généré

`isDebugMode: false` doit être défini et `exportStatic: true` doit être configuré sur les pages à exporter. Les routes dynamiques (`/docs/:id`) ne peuvent pas être exportées statiquement.

### Le serveur est inaccessible depuis le réseau ou un autre appareil

Lorsque `isDebugMode: true`, le serveur écoute uniquement sur `127.0.0.1`. Utilise `isDebugMode: false` pour autoriser l'accès externe.

## Résumé

| Symptôme | Premier élément à vérifier |
|---|---|
| Compilation arrêtée (`SECURITY`) | Fuite d'un fichier serveur vers le client et `sharedFiles` |
| L'interface ne se met pas à jour | Variable en dehors de `builder` et `setState()` |
| `Session` n'est pas enregistrée | Requête `POST` et `Client.send()` |
| Erreur `403` sur un fichier | `FileAccess.public` ou `onAccess` |
| Problème de sitemap et de mise en ligne | `isDebugMode: false` et `Seo.siteUrl` |
# Session et Stockage

Les données conservées dans des variables sont perdues lorsque la page est entièrement rechargée. Pour conserver l'état de connexion de l'utilisateur, sauvegarder un panier ou mémoriser une préférence de thème, vous avez besoin d'un stockage persistant.

Tutisella! propose deux systèmes distincts pour cela.

| Système | Où s'exécute-t-il ? | À quoi sert-il ? |
|---|---|---|
| `Session` | Serveur | Informations de connexion, clé de session et données sécurisées propres à l'utilisateur. |
| `TutisellaDB` | Client (navigateur) | Préférences, cache, brouillons et données devant rester dans le navigateur. |

## 1. Session côté serveur

`Session` fonctionne via des cookies HTTP (`Cookie`). Les données sont stockées avec les protections `HttpOnly` et `SameSite=Lax` ; le code JavaScript dans le navigateur ne peut donc pas accéder à ces valeurs.

### Opérations de base

```dart
Session.setSession('user', 'ali', duration: Duration(days: 7));
final user = Session.getSession('user');
Session.removeSession('user');
```

| Méthode | Retour | Description |
|---|---|---|
| `Session.isAvailable` | `bool` | Sommes-nous actuellement dans une requête serveur valide ? |
| `Session.getSession(key)` | `String?` | Lit la valeur de session. Retourne `null` si elle n'existe pas. |
| `Session.setSession(key, value, {duration})` | `bool` | Écrit la valeur de session. Retourne `true` en cas de succès. |
| `Session.removeSession(key)` | `bool` | Supprime la valeur de session. Retourne `true` en cas de succès. |

Si `duration` n'est pas fourni, la session reste valide jusqu'à ce que l'utilisateur ferme le navigateur. S'il est fourni, il doit être d'au moins 1 seconde.

### Règles de sécurité importantes

`Session` applique des règles strictes pour éviter toute mauvaise utilisation.

- **L'écriture et la suppression ne fonctionnent que sur les requêtes `POST`, `PUT`, `PATCH`, `DELETE`.** Si vous appelez `setSession` ou `removeSession` dans une requête `GET` comme l'ouverture d'une page, l'opération est refusée et retourne `false`.
- **La lecture (`getSession`) fonctionne sur toutes les requêtes.** Lors d'une requête de page, vous pouvez appeler `getSession` dans `handle` et transmettre le résultat à la page via `Server.getPage(..., data: ...)`.
- **La vérification de même origine est effectuée.** Les requêtes provenant d'un autre site ne sont pas autorisées à modifier la session.
- **Règles pour la clé :** La clé ne peut contenir que des lettres, des chiffres, `_` et `-`, et doit comporter entre 1 et 100 caractères.
- **Limite de taille :** Le cookie généré peut faire au maximum 4096 octets. Conservez les données volumineuses dans la base de données du serveur plutôt que dans le cookie, et ne stockez qu'une clé de session dans le cookie.
- **Environnement de production :** Lorsque `isDebugMode: false`, les cookies sont envoyés avec `Secure` et le préfixe `__Host-tutisella-` (valide sur une connexion HTTPS). En mode développement (`isDebugMode: true`), l'obligation `Secure` est levée afin de pouvoir fonctionner en local sur `http://localhost`.

### Exemple : Flux de connexion

Exemple de connexion, lecture et déconnexion dans `handle` côté serveur :

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/login') {
      final body = await Server.read(request);
      if (body == null) {
        return Server.reply({'ok': false}, statusCode: 400);
      }
      if (body['user'] == 'ali' && body['pass'] == '1234') {
        final saved = Session.setSession('user', 'ali', duration: Duration(days: 7));
        if (!saved) {
          return Server.reply({'ok': false}, statusCode: 403);
        }
        return Server.reply({'ok': true});
      }
      return Server.reply({'ok': false}, statusCode: 401);
    }
    if (path == '/api/logout') {
      if (request.method != 'POST') {
        return Server.reply({'ok': false}, statusCode: 405);
      }
      final removed = Session.removeSession('user');
      if (!removed) {
        return Server.reply({'ok': false}, statusCode: 403);
      }
      return Server.reply({'ok': true});
    }
    if (path == '/profile') {
      final user = Session.getSession('user');
      if (user == null) {
        return Server.getPage('/login');
      }
      return Server.getPage('/profile', data: {'user': user});
    }
    return null;
  },
);
```

Les résultats de `setSession` et de `removeSession` sont vérifiés. Une opération refusée renvoie `403` avec `ok: false` ; une réponse de succès est envoyée uniquement si l’opération renvoie `true`.

Côté client, une requête `POST` est envoyée au serveur via `Client.send` depuis le bouton de connexion.

```dart
.button(
  text: 'Se connecter',
  onClick: (details) async {
    final result = await Client.send('/api/login', {
      'user': 'ali',
      'pass': '1234',
    });
    if (result != null && result['ok'] == true) {
      await Navigator.goPage('/profile');
    } else {
      showErrorToast('Échec de la connexion.');
    }
  },
)
```

> L'en-tête de cache des réponses utilisant `Session` est automatiquement défini sur `private, no-store`. Ainsi, la page privée d'un utilisateur n'est jamais servie à quelqu'un d'autre depuis le cache.

> Effectuez toujours la vérification de sécurité sur le serveur. Faites en sorte que la valeur du cookie n'ait de sens qu'avec votre mécanisme d'authentification.

## 2. TutisellaDB côté navigateur

`TutisellaDB` est un outil de stockage persistant qui fonctionne au-dessus de la base de données intégrée `IndexedDB` du navigateur. Même si la page est rechargée ou si le navigateur est fermé puis rouvert, les données restent sur l'appareil de l'utilisateur.

### Initialisation et logique des boîtes

Les données sont organisées en deux niveaux : `box` (boîte) et `tag` (étiquette).

```dart
final db = TutisellaDB('my_app');
```

Si aucun nom de base de données n'est fourni, `'default'` est utilisé par défaut. Comme toutes les opérations sont asynchrones, elles doivent être attendues avec `await`.

### Écriture et lecture de données

```dart
await db.add(
  box: 'settings',
  tag: 'theme',
  value: 'dark',
);

final theme = await db.get(
  box: 'settings',
  tag: 'theme',
);
```

En tant que `value`, vous pouvez stocker tous les types de base convertibles en JSON (`String`, `int`, `double`, `bool`, `List`, `Map`). Si vous appelez à nouveau `add` avec le même `box` et le même `tag`, l'ancienne valeur est écrasée.

### Toutes les méthodes

| Méthode | Retour | Description |
|---|---|---|
| `add(box:, tag:, value:)` | `Future<void>` | Ajoute ou met à jour un enregistrement. |
| `get(box:, tag:)` | `Future<dynamic>` | Lit un seul enregistrement. Retourne `null` s'il n'existe pas. |
| `getBox(box:)` | `Future<Map<String, dynamic>>` | Retourne toutes les étiquettes et valeurs de la boîte. |
| `contains(box:, tag:)` | `Future<bool>` | Vérifie si une étiquette donnée existe dans la boîte. |
| `existsBox(box:)` | `Future<bool>` | Vérifie si la boîte contient au moins un enregistrement. |
| `remove(box:, tag:)` | `Future<void>` | Supprime un seul enregistrement de la boîte. |
| `removeBox(box:)` | `Future<void>` | Supprime l'intégralité d'une boîte. |
| `clear()` | `Future<void>` | Efface toutes les données de la base de données. |

### Exemple : Mémoriser la préférence de thème

```dart
final db = TutisellaDB('app');
String activeMode = 'dark';

Page(
  path: '/',
  pageStarted: () async {
    final saved = await db.get(box: 'prefs', tag: 'mode');
    if (saved is String) {
      activeMode = saved;
      setState();
    }
  },
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .p('Mode actif : $activeMode'),
        .button(
          text: 'Changer le mode',
          onClick: (details) async {
            activeMode = activeMode == 'dark' ? 'light' : 'dark';
            await db.add(box: 'prefs', tag: 'mode', value: activeMode);
            setState();
          },
        ),
      ],
    ),
  ],
)
```

## 3. Séparation serveur et client

Les deux systèmes fonctionnent dans des environnements opposés.

| Appel | Côté serveur | Côté client |
|---|---|---|
| Lecture `Session` | Lit depuis le cookie. | Retourne `null`. |
| Écriture ou suppression `Session` | Écrit dans une requête `POST/PUT/PATCH/DELETE`. | Écrit un journal d'avertissement, retourne `false`. |
| Méthodes `TutisellaDB` | Écrit un journal d'avertissement, retourne une valeur vide. | Fonctionne sur `IndexedDB` du navigateur. |

Utilisez donc les appels `Session` dans `handle` (ou dans du code spécifique au serveur), et les appels `TutisellaDB` dans les fonctions d'événement ou dans `pageStarted`.

## 4. Erreurs fréquentes

**J'ai appelé `Session.setSession` dans `handle`, mais rien n'a été écrit dans le navigateur.**
Vous avez peut-être essayé d'écrire dans une requête `GET` comme une navigation de page. L'écriture et la suppression ne sont autorisées que sur les requêtes `POST`, `PUT`, `PATCH` ou `DELETE`. Envoyez une requête `POST` depuis le navigateur avec `Client.send(...)` et écrivez côté serveur.

**Dans le navigateur, `Session.getSession` retourne toujours `null`.**
Les cookies `Session` sont marqués comme `HttpOnly` et sont inaccessibles au code du navigateur. Lisez la valeur sur le serveur et envoyez-la au client via les données de page (`data`) ou `Server.reply`.

**J'ai enregistré une valeur avec `TutisellaDB`, mais elle n'apparaît pas à l'ouverture de la page.**
Lorsque `builder` s'exécute pour la première fois sur le serveur, il ne peut pas accéder à la base de données du navigateur. Lisez la donnée enregistrée dans `pageStarted`, puis mettez à jour l'interface avec `setState()`.

**J'ai passé une classe Dart personnalisée à `TutisellaDB`, et j'ai obtenu une erreur.**
Les valeurs sont stockées au format JSON. Convertissez votre propre classe au format `Map<String, dynamic>` avant de l'enregistrer.

**J'ai passé `duration: Duration.zero`, la session n'a pas été supprimée.**
Dans `setSession`, la durée doit être d'au moins 1 seconde. Pour supprimer la session, utilisez `Session.removeSession('cle')`.

## Résumé

| Besoin | Utiliser |
|---|---|
| Lire la session sur le serveur | `Session.getSession(key)` |
| Écrire la session sur le serveur avec une requête `POST` | `Session.setSession(key, value, duration: ...)` |
| Fermer la session sur le serveur | `Session.removeSession(key)` |
| Stocker des données persistantes dans le navigateur | `add` et `get` dans `TutisellaDB` |
| Récupérer ou supprimer toutes les données d'une boîte | `getBox`, `removeBox`, `clear` |
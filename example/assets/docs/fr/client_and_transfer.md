# Requêtes JSON et gestion des erreurs

Il n'est pas nécessaire de recharger la page ni de renvoyer une nouvelle `Page` complète pour chaque interaction. Pour envoyer un formulaire en arrière-plan, ajouter un j'aime, récupérer des résultats de recherche ou ouvrir une session, tu peux envoyer des données JSON directement du client vers le serveur et recevoir une réponse.

Pour cela, Tutisella! propose `Client.send` dans le navigateur, ainsi que `Server.read` et `Server.reply` côté serveur.

## 1. Envoyer une requête depuis le client (`Client.send`)

`Client.send` envoie de manière sécurisée une requête JSON `POST` depuis le navigateur vers ton propre serveur et décode l'objet JSON renvoyé par le serveur.

```dart
.button(
  text: 'Enregistrer',
  onClick: (details) async {
    final res = await Client.send('/api/profile', {
      'name': 'Ada',
      'role': 'Développeur',
    });
    if (res != null && res['ok'] == true) {
      showSuccessToast('Profil mis à jour.');
    } else {
      showErrorToast('L\'opération n\'a pas pu être terminée.');
    }
  },
)
```

### Paramètres

| Paramètre | Type | Défaut | Description |
|---|---|---|---|
| `path` | `String` | Obligatoire | Chemin serveur de même origine commençant par `/`. |
| `data` | `Map<String, dynamic>` | Obligatoire | Table de données à envoyer au format JSON. |
| `timeout` | `Duration` | `20 secondes` | Si la requête ne se termine pas dans le délai imparti, elle est annulée (`408`). |
| `maxBytes` | `int` | `1048576` (1 Mo) | Taille maximale en octets du corps JSON envoyé. |

> `Client.send` n'autorise pas l'envoi de requêtes vers des adresses externes (`https://...` ou `//...`) et ajoute automatiquement l'en-tête `X-Tutisella-Request: 1` à la requête envoyée.

## 2. Lire et répondre à la requête sur le serveur

Dans `handle` côté serveur, `Server.read(request)` sert à lire le corps JSON entrant, et `Server.reply(...)` sert à renvoyer une réponse JSON.

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/profile') {
      final body = await Server.read(request);
      if (body == null) {
        return null;
      }
      final name = body['name']?.toString().trim() ?? '';
      if (name.isEmpty) {
        return Server.reply({'error': 'Le nom ne peut pas être vide.'}, statusCode: 400);
      }
      return Server.reply({'ok': true, 'savedName': name});
    }
    return null;
  },
);
```

### Que vérifie automatiquement `Server.read` ?

Lorsqu'on appelle `Server.read`, il ne se contente pas de lire le corps : il effectue aussi lui-même les vérifications de sécurité et de format de base :

- Il attend une méthode de requête `POST` (sinon `405`).
- Il vérifie l'en-tête `X-Tutisella-Request: 1` et l'origine `same-origin` (en cas de non-correspondance, `403`).
- Il exige que l'en-tête `Content-Type` soit `application/json` (sinon `415`).
- Il empêche la taille du corps de dépasser la limite `maxBytes` et le temps de lecture de dépasser la limite `timeout` (`413` et `408`).
- Il impose que le corps JSON soit un objet `Map<String, dynamic>` (dans le cas contraire, `400`).

Si l'une de ces règles est enfreinte, `Server.read` renvoie `null` et, à la sortie de `handle`, Tutisella! envoie automatiquement la réponse JSON `{"error": "..."}` avec le code de statut HTTP correspondant.

### Paramètres de `Server.read` et `Server.reply`

| Méthode | Paramètre | Défaut | Description |
|---|---|---|---|
| `Server.read` | `maxBytes` | `1048576` (1 Mo) | Plus grand corps JSON accepté. |
| `Server.read` | `timeout` | `10 secondes` | Délai d'expiration de lecture du flux. |
| `Server.read` | `allowedOrigin` | `null` | Validation d'une adresse d'origine personnalisée si souhaité. |
| `Server.reply` | `data` | Obligatoire | Table JSON à écrire dans le corps de la réponse. |
| `Server.reply` | `statusCode` | `200` | Code de statut HTTP. |

## 3. Gérer les erreurs avec des valeurs de retour

Une fonction de service peut renvoyer `null` en cas d’échec. La fonction appelante vérifie le résultat et renvoie un message d’erreur et un statut HTTP avec `Server.reply` ; `return` arrête le traitement.

```dart
import 'package:tutisella/tutisella.dart';

Future<Map<String, dynamic>?> loadUser(String id) async {
  if (id.isEmpty) return null;
  return {'id': id, 'name': 'Ada'};
}

Future<Response?> handleUser(Request request) async {
  if (request.url.path != 'api/user') return null;
  final user = await loadUser(request.url.queryParameters['id'] ?? '');
  if (user == null) {
    return Server.reply({'error': 'Un identifiant utilisateur est requis.'}, statusCode: 400);
  }
  return Server.reply(user);
}
```

Passe `handleUser` à `init()` avec `handle: handleUser`. Si `id` est vide dans une requête vers `/api/user`, le gestionnaire renvoie un message d’erreur avec le statut `400`. Pour les autres chemins, `null` laisse le routage normal continuer. Les erreurs applicatives sont ainsi traitées explicitement sans lever d’exception.

## 4. Que se passe-t-il lorsque `Client.send` renvoie une erreur ?

Si le serveur renvoie un code HTTP autre que `2xx` ou si la connexion réseau est interrompue, `Client.send` ne lève pas d'exception : il écrit un journal d'erreur dans la console du client au format `[STATUS] message` et renvoie `null`. Grâce à cela, tu peux afficher une notification sûre à l'utilisateur avec une vérification `if (res == null)`.

## 5. Serveur et client

`Client.send` n'a de sens que dans le navigateur ; s'il est appelé sur le serveur, il affiche un avertissement et renvoie `null`. Quant à `Server.read` et `Server.reply`, ils ne peuvent être utilisés que côté serveur dans `handle`.

Si une requête `X-Tutisella-Request: 1` n'est prise en charge par aucune branche de `handle` et renvoie `null`, le serveur renvoie automatiquement une réponse JSON `{"error": "Action introuvable."}` avec le code de statut `404`.

## Résumé

| Besoin | Utiliser |
|---|---|
| Envoyer du JSON du navigateur vers le serveur | `await Client.send('/api/yol', {...})` |
| Lire le corps JSON sur le serveur | `await Server.read(request)` |
| Renvoyer une réponse JSON depuis le serveur | `Server.reply({...}, statusCode: 200)` |
| Quitter un traitement avec une erreur HTTP | `return Server.reply({'error': 'Un identifiant utilisateur est requis.'}, statusCode: 400);` |

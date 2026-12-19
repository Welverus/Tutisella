# Interception avec Handle

Lorsque vous visitez un site web, votre navigateur envoie une requête HTTP au serveur concerné. Le serveur évalue cette requête et renvoie une réponse HTTP.

Cette réponse peut être un document HTML, des données JSON, une image, un fichier ou simplement du texte brut.

Lorsque vous définissez une `Page` dans Tutisella!, des opérations telles que le traitement des requêtes entrantes et la génération du document HTML correspondant sont effectuées automatiquement.

Cependant, dans certains cas, vous pouvez souhaiter récupérer des informations depuis une base de données avant la génération de la page, vérifier les autorisations de l'utilisateur ou renvoyer directement une réponse d'API.

Vous pouvez effectuer ces opérations à l'aide de la fonction `handle`.

## 1. Qu'est-ce que handle ?

`handle` est une fonction qui vous permet de traiter au niveau de l'application les requêtes HTTP arrivant sur le serveur Tutisella!.

Elle est passée en paramètre à la méthode `Tutisella().init()` lors du démarrage de votre application.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      print(request.url.path);

      return null;
    },
  );
}
```

Dans cet exemple, nous affichons dans la console du serveur le chemin de chaque requête qui atteint la fonction `handle`.

Lorsque vous visitez l'adresse `http://localhost:8884/about` depuis votre navigateur, vous pouvez voir une sortie similaire à la suivante dans la console.

```text
about
main.js
```

N'oubliez pas que lorsque vous visitez une page web, le navigateur peut envoyer plusieurs requêtes HTTP. Les fichiers JavaScript, les images et les autres ressources peuvent être récupérés via des requêtes HTTP distinctes.

### Signature de la fonction handle

Dans le code source de Tutisella!, `handle` est défini comme suit.

```dart
FutureOr<Response?> Function(Request request)? handle
```

Nous pouvons tirer quatre enseignements importants de cette définition.

- L'utilisation de `handle` est facultative.
- Elle reçoit un objet `Request` en paramètre.
- Elle peut fonctionner de manière synchrone ou asynchrone.
- Elle peut renvoyer un objet `Response` ou `null`.

[Voir le code source | Configuration du serveur Tutisella!](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Request et Response

Tutisella! s'appuie sur le paquet [Shelf](https://pub.dev/packages/shelf) de l'écosystème Dart pour la gestion des requêtes et des réponses HTTP.

Vous pouvez donc utiliser directement les classes `Request` et `Response` via Tutisella!.

### Request

`Request` représente la requête HTTP envoyée par le client au serveur.

Supposons que l'adresse suivante soit visitée.

```text
http://localhost:8884/books/42?lang=tr&view=detail
```

Nous pouvons accéder aux différentes informations de cette requête de la manière suivante.

```dart
handle: (request) async {
  print(request.method);
  print(request.url.path);
  print(request.url.pathSegments);
  print(request.url.queryParameters);
  print(request.requestedUri);
  print(request.headers);

  return null;
},
```

| Propriété | Exemple de valeur |
|---|---|
| `request.method` | `GET` |
| `request.url.path` | `books/42` |
| `request.url.pathSegments` | `[books, 42]` |
| `request.url.queryParameters` | `{lang: tr, view: detail}` |
| `request.requestedUri` | `http://localhost:8884/books/42?lang=tr&view=detail` |
| `request.headers` | En-têtes de la requête HTTP |

Il y a ici un détail auquel vous devez particulièrement prêter attention.

La valeur `request.url.path` ne commence pas par le caractère `/`. En revanche, la valeur `path` utilisée dans la classe `Page` commence par le caractère `/`.

```dart
// Request
request.url.path == 'books/42'

// Page
Page(path: '/books/42')
```

Pour une requête vers la page d'accueil, `request.url.path` sera une chaîne `String` vide.

[Dart Shelf | Documentation de Request](https://pub.dev/documentation/shelf/latest/shelf/Request-class.html)

### Response

`Response` représente la réponse HTTP que le serveur enverra au client.

Créons un exemple simple.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Bonjour le monde !');
  }

  return null;
},
```

Désormais, lorsque vous visitez l'adresse `http://localhost:8884/hello`, le texte suivant s'affiche.

```text
Bonjour le monde !
```

Nous n'avons eu besoin de définir aucune `Page` pour cela.

La classe `Response` propose plusieurs constructeurs correspondant à différents codes d'état HTTP.

| Utilisation | Code HTTP | Description |
|---|---|---|
| `Response.ok()` | `200` | La requête a été traitée avec succès. |
| `Response.movedPermanently()` | `301` | La ressource a été déplacée de façon permanente. |
| `Response.found()` | `302` | Le client est redirigé vers une autre adresse. |
| `Response.badRequest()` | `400` | Requête invalide. |
| `Response.forbidden()` | `403` | Accès non autorisé. |
| `Response.notFound()` | `404` | Ressource introuvable. |
| `Response.internalServerError()` | `500` | Une erreur s'est produite sur le serveur. |

Vous pouvez également créer une réponse HTTP personnalisée.

```dart
return Response(
  201,
  body: 'Enregistrement créé avec succès.',
  headers: {
    'Content-Type': 'text/plain; charset=utf-8',
  },
);
```

[Dart Shelf | Documentation de Response](https://pub.dev/documentation/shelf/latest/shelf/Response-class.html)

## 3. Que signifie return null ?

Pour comprendre le fonctionnement de la fonction `handle`, nous devons saisir le rôle de l'instruction `return null`.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Bonjour !');
  }

  return null;
},
```

Dans cet exemple, nous répondons nous-mêmes à la requête envoyée à `/hello`. Pour les autres requêtes, nous laissons Tutisella! s'en charger.

| Valeur renvoyée | Comportement |
|---|---|
| `Response` | La réponse HTTP préparée est envoyée au client. |
| `Server.getPage()` | La page correspondante est générée et renvoyée sous forme de réponse HTTP. |
| `Server.reply()` | Une réponse HTTP au format JSON est renvoyée. |
| `null` | Le fonctionnement par défaut de Tutisella! se poursuit pour les requêtes HTTP normales. |

Par exemple, l'utilisation suivante peut bloquer le fonctionnement de l'application.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Bonjour !');
  }

  return Response.notFound('Introuvable.');
},
```

En effet, nous avons renvoyé une réponse `404` pour toutes les adresses autres que `/hello`. Cela inclut nos pages enregistrées, le fichier `/main.js` ainsi que les ressources servies via `/assets/`.

Pour les requêtes que vous ne traitez pas spécifiquement, vous devez généralement utiliser `return null`.

> Pour les requêtes Tutisella! spécifiques envoyées via `Client.send()` qui ne trouvent pas de correspondance, le serveur génère automatiquement une réponse d'erreur JSON avec le code d'état `404`.

## 4. Vérifier les méthodes HTTP

Lors de l'évaluation d'une requête HTTP, nous pouvons vérifier non seulement l'adresse, mais aussi la méthode utilisée pour l'envoi de la requête.

| Méthode HTTP | Usage général |
|---|---|
| `GET` | Lire une ressource |
| `POST` | Envoyer des données ou créer une nouvelle ressource |
| `PUT` | Mettre à jour intégralement une ressource |
| `PATCH` | Mettre à jour partiellement une ressource |
| `DELETE` | Supprimer une ressource |
| `HEAD` | Récupérer les en-têtes de réponse de la ressource |

Il est possible d'effectuer différentes opérations sur une même adresse.

```dart
handle: (request) async {
  if (request.url.path == 'api/books') {
    switch (request.method) {
      case 'GET':
        return Response.ok('Liste des livres récupérée.');

      case 'POST':
        return Response.ok('Demande d\'ajout de livre reçue.');

      default:
        return Response(
          405,
          headers: {'Allow': 'GET, POST'},
        );
    }
  }

  return null;
},
```

Dans cet exemple, l'adresse `/api/books` n'accepte que les méthodes `GET` et `POST`.

Lorsqu'une méthode non prise en charge est utilisée, une réponse `405 Method Not Allowed` est envoyée.

## 5. Renvoyer une page avec Server.getPage

Imaginons que nous souhaitions créer une page de détail d'un livre.

Lorsque l'utilisateur visite l'adresse `/books/42`, nous voulons que le serveur trouve le livre correspondant et génère une page à l'aide des informations de ce livre.

Commençons par définir notre page dans `app.dart`.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/books/:id',
    builder: (data) {
      return [
        .h1(data['title'] as String),
        .p(data['author'] as String),
        .p('Numéro du livre : ${data['routeParams']['id']}'),
      ];
    },
  ),
];
```

Créons maintenant une source de données d'exemple dans le fichier où nous démarrons notre application.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const books = {
  '42': {
    'title': 'Çalıkuşu',
    'author': 'Reşat Nuri Güntekin',
  },
  '43': {
    'title': 'Kürk Mantolu Madonna',
    'author': 'Sabahattin Ali',
  },
};

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      final parts = request.url.pathSegments;

      if (parts.length == 2 && parts.first == 'books') {
        if (request.method != 'GET' &&
            request.method != 'HEAD') {
          return Response(
            405,
            headers: {'Allow': 'GET, HEAD'},
          );
        }

        final id = parts[1];
        final book = books[id];

        if (book == null) {
          return Response.notFound('Livre introuvable.');
        }

        return Server.getPage(
          '/${request.url.path}',
          data: book,
        );
      }

      return null;
    },
  );
}
```

Désormais, lorsque nous visitons l'adresse `/books/42`, le contenu suivant sera généré.

```text
Çalıkuşu
Reşat Nuri Güntekin
Numéro du livre : 42
```

### Que s'est-il passé en arrière-plan ?

1. Le navigateur a envoyé une requête HTTP vers l'adresse `/books/42`.
2. La fonction `handle` a analysé l'adresse de la requête.
3. La valeur `42` a été extraite via `pathSegments`.
4. Le livre correspondant a été trouvé dans la source de données.
5. Les informations du livre ont été transmises à la méthode `Server.getPage()`.
6. Tutisella! a localisé la page `/books/:id`.
7. La fonction `builder` de la page a été exécutée.
8. Le document HTML généré a été envoyé au navigateur.

À l'issue de ces étapes, l'objet `data` reçu par la fonction `builder` possède la structure suivante.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin",
  "routeParams": {
    "id": "42"
  }
}
```

Nous avons fourni les valeurs `title` et `author`. Le champ `routeParams` a quant à lui été généré automatiquement par Tutisella! à partir de l'adresse dynamique de la page.

Dans une application réelle, vous pouvez remplacer la variable `books` de notre exemple par une base de données, un système de fichiers ou un service externe.

[Voir le code source | Server.getPage](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[Voir le code source | Génération de la page](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

## 6. Renvoyer une page et effectuer une redirection

Il existe une règle importante à respecter lorsque vous utilisez `Server.getPage()`.

Tutisella! exige que l'adresse de la requête entrante corresponde à l'adresse de la page à générer.

Par exemple, pour une requête adressée à `/books/42`, l'utilisation suivante est correcte.

```dart
return Server.getPage(
  '/books/42',
  data: book,
);
```

En revanche, les utilisations suivantes provoquent une non-concordance d'adresse.

```dart
return Server.getPage('/books/:id');
```

```dart
return Server.getPage('/404');
```

Dans ce cas, Tutisella! renvoie une réponse avec le code d'état `400`.

Lorsque vous travaillez avec des adresses dynamiques, vous pouvez utiliser le chemin de la requête courante.

```dart
return Server.getPage(
  '/${request.url.path}',
  data: book,
);
```

Si vous souhaitez réellement rediriger l'utilisateur vers une autre adresse, vous pouvez utiliser les redirections HTTP.

```dart
handle: (request) async {
  if (request.url.path == 'old-profile') {
    return Response.found('/profile');
  }

  return null;
},
```

Après avoir reçu la réponse `302`, le navigateur envoie une nouvelle requête vers l'adresse `/profile`.

[Voir le code source | Validation de l'adresse de page](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L164-L183)

## 7. Lire les paramètres de requête (Query)

Les paramètres de requête sont des informations supplémentaires transmises après le caractère `?` dans une URL.

```text
/search?q=dart&page=2&limit=10
```

Vous pouvez accéder à ces paramètres via `request.url.queryParameters`.

```dart
handle: (request) async {
  if (request.url.path == 'search') {
    final params = request.url.queryParameters;

    final query = params['q'] ?? '';
    final page = int.tryParse(params['page'] ?? '') ?? 1;
    final limit = int.tryParse(params['limit'] ?? '') ?? 10;

    return Server.getPage(
      '/search',
      data: {
        'query': query,
        'page': page,
        'limit': limit,
      },
    );
  }

  return null;
},
```

Nous pouvons ensuite utiliser ces données dans la page correspondante.

```dart
Page(
  path: '/search',
  builder: (data) => [
    .h1('Résultats de recherche'),
    .p('Terme recherché : ${data['query']}'),
    .p('Page : ${data['page']}'),
    .p('Limite de résultats : ${data['limit']}'),
  ],
)
```

Les paramètres de requête sont récupérés sous forme de `String`. Lorsque vous travaillez avec des valeurs numériques, vous devez effectuer une conversion de type et valider également les plages de valeurs acceptables.

## 8. Créer une réponse JSON avec Server.reply

Vous pouvez créer vos propres services d'API dans Tutisella!.

La méthode `Server.reply()` convertit l'objet `Map<String, dynamic>` qui lui est fourni au format JSON et l'envoie au client avec les en-têtes HTTP appropriés.

```dart
handle: (request) async {
  if (request.url.path == 'api/status' &&
      request.method == 'GET') {
    return Server.reply({
      'success': true,
      'message': 'Le serveur fonctionne.',
      'version': '1.0.0',
    });
  }

  return null;
},
```

Lorsque nous visitons l'adresse `/api/status`, nous recevons la réponse JSON suivante.

```json
{
  "success": true,
  "message": "Le serveur fonctionne.",
  "version": "1.0.0"
}
```

Vous pouvez également définir vous-même le code d'état HTTP.

```dart
return Server.reply(
  {
    'success': false,
    'error': 'Livre introuvable.',
  },
  statusCode: 404,
);
```

Par défaut, `Server.reply()` utilise le code d'état `200` et génère les en-têtes HTTP suivants.

```http
Content-Type: application/json; charset=utf-8
Cache-Control: no-store
X-Content-Type-Options: nosniff
```

## 9. Recevoir des données du client avec Server.read

Tutisella! propose trois méthodes compatibles entre elles pour échanger des données au format JSON entre le client et le serveur.

| Méthode | Environnement d'exécution | Rôle |
|---|---|---|
| `Client.send()` | Client | Envoie des données au serveur. |
| `Server.read()` | Serveur | Valide la requête entrante et lit les données JSON. |
| `Server.reply()` | Serveur | Envoie une réponse JSON au client. |

Préparons un service de recherche de livres en utilisant la source de données `books` créée dans notre exemple précédent.

### Côté serveur

```dart
handle: (request) async {
  if (request.url.path == 'api/books/find') {
    final body = await Server.read(request);

    if (body == null) return null;

    final id = body['id'];

    if (id is! String || id.isEmpty) {
      return Server.reply(
        {'error': 'Numéro de livre invalide.'},
        statusCode: 400,
      );
    }

    final book = books[id];

    if (book == null) {
      return Server.reply(
        {'error': 'Livre introuvable.'},
        statusCode: 404,
      );
    }

    return Server.reply(book);
  }

  return null;
},
```

### Côté client

```dart
Block.button(
  text: 'Récupérer le livre',
  onClick: (details) async {
    final result = await Client.send(
      '/api/books/find',
      {'id': '42'},
    );

    if (result == null) return;

    print(result['title']);
    print(result['author']);
  },
)
```

Lorsque le bouton est cliqué, le client envoie une requête `POST` au serveur. Le serveur valide la requête, trouve le livre correspondant et renvoie le résultat au format JSON.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin"
}
```

Cette opération ne nécessite aucun rechargement de la page.

Lorsque la requête échoue ou que le serveur renvoie un code d'état HTTP d'erreur, `Client.send()` journalise l'erreur et renvoie `null`.

### Quelles vérifications Server.read effectue-t-il ?

`Server.read()` effectue plusieurs validations avant de lire les données entrantes.

| Vérification | Comportement par défaut |
|---|---|
| Méthode HTTP | Seule la méthode `POST` est acceptée. |
| Type de contenu | Doit être `application/json`. |
| En-tête de requête Tutisella! | Recherche `X-Tutisella-Request: 1`. |
| Origine de la requête | Des contrôles de source et de même origine sont effectués. |
| Taille maximale des données | 1 MiB |
| Délai d'expiration | 10 secondes |
| Structure des données | Doit être un objet JSON. |

Vous pouvez modifier certains paramètres selon vos besoins.

```dart
final body = await Server.read(
  request,
  maxBytes: 524288,
  timeout: const Duration(seconds: 5),
);
```

Lorsque la validation échoue, `Server.read()` vaut `null`. Tutisella! prépare automatiquement la réponse d'erreur HTTP correspondante.

C'est pourquoi vous devez effectuer la vérification suivante après l'opération de lecture.

```dart
if (body == null) return null;
```

Ces vérifications ne remplacent pas les procédures d'authentification ou d'autorisation des utilisateurs.

[Voir le code source | Server.read et Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[Voir le code source | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

## 10. Comment handle fonctionne-t-il en arrière-plan ?

Nous pouvons représenter de manière simplifiée l'ordre général de traitement des requêtes du serveur Tutisella! comme suit.

```text
Requête HTTP
    │
    ├── Contrôle de santé
    │
    ├── File d'attente des requêtes
    │
    ├── Gestion de session
    │
    ├── Services internes de Tutisella!
    │
    ├── Server.dispatch()
    │       │
    │       └── handle(request)
    │               │
    │               ├── Response → Envoyer la réponse
    │               │
    │               └── null → Fonctionnement par défaut
    │
    ├── Fichiers de configuration de publication
    │
    ├── /assets/
    │
    ├── /main.js
    │
    └── Correspondance de page et génération HTML
```

Les services internes de Tutisella!, tels que le téléversement de fichiers, les journaux clients et la vérification de version en développement, peuvent être évalués avant la fonction `handle`.

Le traitement des requêtes au niveau de l'application est géré par la méthode `Server.dispatch()`.

Cette méthode s'appuie sur le mécanisme [Zone](https://api.dart.dev/dart-async/Zone-class.html) de Dart pour créer un contexte d'exécution propre à chaque requête.

Ainsi, les méthodes statiques telles que `Server.getPage()` et `Server.read()` peuvent accéder aux informations relatives à la requête en cours de traitement.

De plus, lorsqu'une erreur non interceptée se produit dans `handle`, `Server.dispatch()` journalise l'erreur et tente de générer une réponse d'erreur HTTP appropriée.

[Voir le code source | Algorithme Server.dispatch](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/network/server.dart#L124-L156)

## 11. Organiser le code serveur

À mesure que votre application grandit, définir toutes les opérations directement dans `init()` peut nuire à la lisibilité du code.

Vous pouvez déplacer la fonction `handle` dans un fichier séparé.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── handle.dart
│   ├── books.dart
│   └── authentication.dart
└── app/
    └── pages/
        ├── home.dart
        └── books.dart
```

### server/handle.dart

```dart
import 'package:tutisella/tutisella.dart';

Future<Response?> handleRequest(Request request) async {
  final path = request.url.path;

  if (path == 'api/status') {
    return Server.reply({
      'online': true,
    });
  }

  return null;
}
```

### my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/handle.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}
```

Vous pouvez ainsi gérer les traitements serveur et l'interface utilisateur dans des fichiers distincts.

## 12. Points d'attention en matière de sécurité

La fonction `handle` s'exécute côté serveur. Par conséquent, les connexions aux bases de données, les clés d'API privées ainsi que les opérations d'authentification et d'autorisation peuvent être effectuées ici ou dans des fichiers utilisés uniquement côté serveur.

Cependant, vous ne devez jamais oublier que toutes les données que vous envoyez au client peuvent être inspectées par l'utilisateur.

Par exemple, l'utilisation suivante n'est pas sécurisée.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'mot-de-passe-secret',
    'apiKey': 'cle-api-secrete',
  },
);
```

Tutisella! convertit les données transmises à la page au format JSON, les encode en Base64 et les intègre au document HTML généré.

Base64 n'est pas une méthode de chiffrement. Même une donnée que vous n'affichez pas dans l'interface peut être lue par l'utilisateur.

Vous ne devez envoyer que les informations dont le client a réellement besoin.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
  },
);
```

Vous devez également veiller à respecter les règles suivantes.

- Validez côté serveur toutes les données provenant du client.
- Vérifiez que l'utilisateur dispose des droits nécessaires pour effectuer l'action demandée.
- N'envoyez pas d'informations sensibles via `Server.reply()` ou `Server.getPage()`.
- N'importez pas de fichiers spécifiques au serveur depuis `app.dart`.
- N'affichez pas directement à l'utilisateur les erreurs de base de données ou les détails d'erreurs internes.

Tutisella! dispose également d'un mécanisme qui contrôle les dépendances serveur et client lors de la compilation.

[Voir le code source | Contrôle des dépendances](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## Résumé

`handle` vous permet de gérer par programmation les requêtes HTTP de votre application Tutisella!.

| Besoin | Méthode utilisable |
|---|---|
| Connaître l'adresse de la requête | `request.url.path` |
| Récupérer les segments de l'adresse | `request.url.pathSegments` |
| Lire les paramètres de requête | `request.url.queryParameters` |
| Connaître la méthode HTTP | `request.method` |
| Renvoyer une réponse texte | `Response.ok()` |
| Générer une page | `Server.getPage()` |
| Lire des données JSON | `Server.read()` |
| Renvoyer une réponse JSON | `Server.reply()` |
| Rediriger vers une autre adresse | `Response.found()` |
| Poursuivre le traitement par défaut | `return null` |

Avec cette architecture, vous pouvez créer des pages web dynamiques, effectuer des opérations en base de données et développer vos propres services d'API HTTP au sein de la même application Tutisella!.
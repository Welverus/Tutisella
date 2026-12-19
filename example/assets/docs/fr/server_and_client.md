# Communication entre le serveur et le client

Lors du développement d'applications avec Tutisella!, nous écrivons le code côté serveur et côté client dans le langage de programmation Dart. Cependant, ces codes s'exécutent dans des environnements d'exécution différents et avec des autorisations différentes.

Le serveur peut se connecter à la base de données, accéder au système de fichiers et utiliser des clés d'API privées. Le client, quant à lui, s'exécute dans le navigateur de l'utilisateur et est responsable de la gestion de l'interface utilisateur.

Bien comprendre les frontières entre ces deux environnements d'exécution est essentiel pour développer une application Tutisella! sécurisée et maintenable.

Dans cette section, nous allons examiner comment le code client est compilé, comment le serveur et le client communiquent, et comment protéger les informations sensibles.

## 1. Qu'est-ce que le serveur et le client ?

L'une des architectures les plus couramment utilisées dans les applications web est appelée **Client-Server Architecture**, ou **Architecture Client-Serveur**.

Dans cette architecture, le client demande un service et le serveur évalue cette demande pour produire une réponse appropriée.

```text
┌─────────────────────────┐
│         Client          │
│                         │
│  Interface utilisateur  │
│  Événements navigateur  │
│  Gestion du DOM         │
└────────────┬────────────┘
             │
             │ Requête HTTP
             ▼
┌─────────────────────────┐
│         Serveur         │
│                         │
│  Base de données        │
│  Autorisations          │
│  Logique métier         │
└────────────┬────────────┘
             │
             │ Réponse HTTP
             ▼
          Client
```

Dans Tutisella!, nous pouvons répartir les responsabilités de ces deux environnements de la manière suivante.

| Opération | Serveur | Client |
|---|---|---|
| Générer le document HTML initial | Oui | Non |
| Réévaluer l'interface utilisateur | Oui | Oui |
| Écouter les clics sur les boutons | Non | Oui |
| Se connecter directement à la base de données du serveur | Oui | Non |
| Stocker des clés d'API privées | Oui | Non |
| Gérer l'historique du navigateur | Non | Oui |
| Accéder au système de fichiers du serveur | Oui | Non |
| Vérifier les autorisations de l'utilisateur | Oui | Non fiable |
| Accéder aux données IndexedDB dans le navigateur | Non | Oui |

**Garde toujours à l'esprit que le code exécuté côté client peut être inspecté, modifié et imité par l'utilisateur.**

## 2. Architecture de fonctionnement de Tutisella!

Lors de la création d'un projet Tutisella!, nous avons rencontré la structure de fichiers suivante.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
├── assets/
└── pubspec.yaml
```

Ici, deux fichiers Dart distincts jouent des rôles essentiels.

### my_app.dart

C'est le point d'entrée côté serveur de l'application.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

Ce fichier est exécuté sur la machine virtuelle Dart (Dart VM).

Les connexions aux bases de données, les services serveur, les configurations privées et la gestion des requêtes HTTP peuvent être organisés à partir de ce fichier.

### app.dart

C'est le fichier qui définit les pages et l'interface utilisateur de l'application.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Bonjour le monde !'),
      Block.button(
        text: 'Cliquer',
        onClick: (details) {
          print('Bouton cliqué.');
        },
      ),
    ],
  ),
];
```

Il y a ici un détail particulièrement important.

**`app.dart` est utilisé à la fois par le serveur et par le client.**

Le serveur utilise les définitions de pages de ce fichier pour générer le document HTML. Le client utilise quant à lui la version compilée en JavaScript de ces mêmes définitions de pages pour gérer les interactions de l'interface.

```text
                       app.dart
                          │
             ┌────────────┴────────────┐
             ▼                         ▼
          Dart VM                  JavaScript
             │                         │
             ▼                         ▼
    Génération HTML              Gestion du DOM
    Construction des pages       Gestion des événements
    Traitements serveur          Mise à jour de l'interface
```

Par conséquent, `app.dart` et ses dépendances incluses dans la compilation client doivent être compatibles avec l'exécution dans un navigateur.

## 3. Comment le code client est-il compilé ?

Imaginons que nous lancions l'application Tutisella! avec la commande suivante.

```bash
dart run bin/my_app.dart
```

La fonction `main()` est exécutée et la méthode `Tutisella().init()` est appelée.

Au cours de cette opération, Tutisella! lance son propre processus de compilation afin de générer le fichier JavaScript utilisé côté client.

Les opérations de compilation client de Tutisella! sont effectuées par la fonction `compileClient()`.

### Étape 1 | Localisation du fichier app.dart

Tutisella! identifie tout d'abord le répertoire dans lequel se trouve le fichier d'entrée de l'application.

Dans le code source, cette opération est réalisée de la manière suivante.

```dart
final directory = File.fromUri(Platform.script).parent;
final app = File("${directory.path}/app.dart");
```

Il vérifie ensuite si le fichier `app.dart` existe.

Si ce fichier est introuvable, le processus de compilation est interrompu.

C'est la raison pour laquelle `app.dart` doit se trouver dans le même répertoire que le fichier d'entrée.

### Étape 2 | Création d'un fichier d'entrée temporaire

Pour que le code Dart puisse être compilé en JavaScript, un point d'entrée propre au client est nécessaire.

Tutisella! génère ce point d'entrée automatiquement.

Le contenu simplifié du fichier temporaire généré est le suivant.

```dart
import 'package:tutisella/client.dart';

import '../app.dart';

void main() {
  initClient(
    pages,
    buildId: '...',
  );
}
```

Ici, `my_app.dart`, qui est le fichier d'entrée serveur de l'application, n'est pas importé.

La compilation client est effectuée à partir de `app.dart` et des dépendances dont il a besoin.

### Étape 3 | Vérification des dépendances

Avant la compilation, Tutisella! analyse les dépendances de fichiers côté serveur et côté client.

Il cherche à détecter les bibliothèques incompatibles avec l'environnement client ainsi que les fichiers partagés non autorisés.

Nous examinerons ce mécanisme en détail dans les sections suivantes.

### Étape 4 | Génération de la sortie JavaScript

Lorsque la vérification des dépendances réussit, le compilateur JavaScript du SDK Dart est exécuté.

L'équivalent simplifié de la commande exécutée par Tutisella! est le suivant.

```bash
dart compile js main.dart -o main.js
```

Une fois la compilation terminée, il est vérifié que les fichiers sources n'ont pas été modifiés pendant la compilation, puis la sortie validée est déplacée vers l'emplacement suivant.

```text
build/
└── main.js
```

Tu n'as pas besoin d'effectuer ces étapes manuellement. Tutisella! gère l'ensemble du processus automatiquement.

[Consulter le code source | compileClient](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

[Dart | Compilation vers JavaScript](https://dart.dev/tools/dart-compile)

## 4. Quels codes sont envoyés au navigateur ?

Imaginons que nous ayons la structure de projet suivante.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── database.dart
│   ├── authentication.dart
│   └── configuration.dart
└── app/
    ├── home_page.dart
    ├── profile_page.dart
    └── components/
        └── profile_card.dart
```

Supposons que notre fichier d'entrée serveur possède les dépendances suivantes.

```dart
// my_app.dart

import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/database.dart';
import 'server/authentication.dart';
import 'server/configuration.dart';
```

Et que notre fichier `app.dart` utilise les dépendances suivantes.

```dart
// app.dart

import 'package:tutisella/tutisella.dart';

import 'app/home_page.dart';
import 'app/profile_page.dart';
```

Dans ce cas, la relation de dépendance globale se présente comme suit.

```text
my_app.dart
├── server/database.dart
├── server/authentication.dart
├── server/configuration.dart
└── app.dart
    ├── app/home_page.dart
    └── app/profile_page.dart
        └── app/components/profile_card.dart
```

Le compilateur client évalue les dépendances accessibles via `app.dart` et sélectionnées pour le client.

| Fichier | Est-il inclus dans la compilation client ? |
|---|---|
| `my_app.dart` | Non |
| `server/database.dart` | Non |
| `server/authentication.dart` | Non |
| `server/configuration.dart` | Non |
| `app.dart` | Oui |
| `app/home_page.dart` | Oui |
| `app/profile_page.dart` | Oui |
| `app/components/profile_card.dart` | Oui |

Ce tableau est valable pour la structure de dépendances que nous venons de définir.

Le simple fait qu'un fichier se trouve dans un répertoire nommé `server` ne garantit pas sa sécurité à lui seul. Ce qui est déterminant, c'est quel code importe ce fichier.

Par exemple, l'utilisation suivante est incorrecte.

```dart
// app.dart

import 'server/database.dart';
```

De la même manière, une dépendance indirecte peut également poser problème.

```text
app.dart
└── profile_page.dart
    └── profile_card.dart
        └── database.dart
```

Même si `app.dart` n'importe pas directement `database.dart`, ce fichier est tout de même atteint via la chaîne de dépendances.

## 5. DependencyCheck et contrôle de sécurité

Tutisella! utilise un mécanisme de vérification des dépendances nommé `DependencyCheck` pour réduire le risque d'inclure accidentellement du code spécifique au serveur dans la compilation client.

Ce mécanisme analyse les fichiers sources Dart via leur AST.

### Qu'est-ce qu'un AST ?

AST est l'abréviation de **Abstract Syntax Tree**, ce qui se traduit en français par arbre syntaxique abstrait.

Il permet de représenter de manière structurelle un code source écrit dans un langage de programmation.

Prenons par exemple le code Dart suivant.

```dart
import 'database.dart';

void main() {
  connectDatabase();
}
```

Une représentation AST très simplifiée de ce code peut être imaginée comme suit.

```text
CompilationUnit
├── ImportDirective
│   └── database.dart
└── FunctionDeclaration
    ├── main
    └── MethodInvocation
        └── connectDatabase
```

Lors de la vérification des dépendances, Tutisella! inspecte en particulier les directives Dart suivantes.

- `import`
- `export`
- `part`
- Les importations et exportations conditionnelles

À l'issue de cette analyse, les listes de dépendances du serveur et du client sont constituées.

```text
Dépendances du serveur
         │
         ├── database.dart
         ├── authentication.dart
         └── book.dart
                   │
                   └── Dépendance commune
                   │
Dépendances du client
         │
         ├── book.dart
         ├── home_page.dart
         └── profile_page.dart
```

Tutisella! compare les deux listes de dépendances en tenant compte de ses propres dépendances communes du framework et des fichiers autorisés.

Si un conflit non autorisé est détecté, la compilation est annulée.

De plus, les bibliothèques du SDK inutilisables côté client sont également contrôlées.

Par exemple, la bibliothèque suivante ne peut pas être utilisée dans le code client car elle donne accès au système de fichiers du serveur et aux ressources du système d'exploitation.

```dart
import 'dart:io';
```

> La vérification des dépendances est un mécanisme d'aide à la sécurité. Elle ne peut pas deviner automatiquement qu'une variable contient un mot de passe ou une clé d'API. La responsabilité de conserver les données sensibles dans le bon environnement appartient au développeur.

[Consulter le code source | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 6. Partager du code commun avec SharedFiles

Dans certains cas, nous pouvons avoir besoin des mêmes modèles de données ou des mêmes fonctions utilitaires côté serveur et côté client.

Prenons par exemple la classe Dart suivante représentant un livre.

```dart
class Book {
  final String id;
  final String title;
  final String author;

  const Book({
    required this.id,
    required this.title,
    required this.author,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'author': author,
  };

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
    );
  }
}
```

Imaginons que nous enregistrions cette classe à l'emplacement suivant.

```text
bin/
├── my_app.dart
├── app.dart
└── shared/
    └── book.dart
```

Nous pouvons autoriser ce fichier, utilisé à la fois côté serveur et côté client, via `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

Les chemins de fichiers sont évalués par rapport au répertoire où se trouve le fichier d'entrée serveur.

### Quels fichiers peuvent être partagés ?

| Contenu du fichier | Adapté au partage ? |
|---|---|
| Modèles de données | Oui |
| Calculs mathématiques | Oui |
| Fonctions de formatage de dates | Oui |
| Fonctions de validation générales | Oui |
| Valeurs constantes publiques | Oui |
| Informations de connexion à la base de données | Non |
| Clés d'API privées | Non |
| Clés secrètes utilisées pour le chiffrement | Non |
| Services d'authentification propres au serveur | Non |

Le paramètre `sharedFiles` autorise l'utilisation commune d'un fichier. Il ne masque ni ne chiffre les informations contenues dans ce fichier.

Lorsque tu rencontres une erreur de dépendance, tu dois examiner le contenu du fichier concerné ainsi que ses dépendances avant de l'ajouter directement à la liste `sharedFiles`.

## 7. Comment le même package fonctionne-t-il dans deux environnements différents ?

Tu as peut-être remarqué que nous utilisons le package suivant aussi bien côté serveur que côté client.

```dart
import 'package:tutisella/tutisella.dart';
```

Mais comment un même package gère-t-il des fonctionnalités propres à deux environnements d'exécution différents ?

Pour cela, Tutisella! s'appuie sur la fonctionnalité de **Conditional Exports** de Dart, c'est-à-dire les exportations conditionnelles.

Par exemple, dans le code source, la classe `Client` est exportée de la manière suivante.

```dart
export 'src/utils/network/client_server.dart'
    if (dart.library.js_interop)
        'src/utils/network/client_web.dart';
```

Selon l'environnement de compilation, des fichiers différents sont sélectionnés.

```text
                  Client
                    │
        ┌───────────┴───────────┐
        ▼                       ▼
     Serveur                Navigateur
        │                       │
client_server.dart       client_web.dart
```

Côté navigateur, `Client.send()` effectue une véritable requête HTTP.

Son équivalent côté serveur indique que cette méthode ne peut être utilisée que dans le navigateur et renvoie `null`.

Une approche similaire est également utilisée pour les structures suivantes.

- `Navigator`
- `State`
- `Session`
- `Assets`
- `TutisellaDB`
- Les systèmes Picker
- Les systèmes d'animation

Grâce à ce mécanisme, des implémentations adaptées aux différents environnements d'exécution peuvent être sélectionnées via une même interface Dart.

[Consulter le code source | Exportations conditionnelles de Tutisella!](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart)

[Dart | Importations et exportations conditionnelles](https://dart.dev/tools/pub/create-packages#conditionally-importing-and-exporting-library-files)

## 8. Que se passe-t-il lors de la première requête de page ?

Imaginons qu'un utilisateur visite notre site web pour la première fois.

```text
http://localhost:8884/profile
```

Le navigateur envoie une requête HTTP à l'adresse correspondante.

Le serveur évalue la requête, trouve la page appropriée et exécute la fonction `builder` pour générer le document HTML.

Cette méthode est appelée **Server-Side Rendering (SSR)** (rendu côté serveur).

```text
Navigateur
    │
    │ GET /profile
    ▼
Serveur Tutisella!
    │
    ├── handle()
    ├── Correspondance de page
    ├── builder(data)
    ├── Block.toHTML()
    └── Document HTML
            │
            ▼
        Navigateur
```

Une fois le document HTML reçu, le navigateur charge le fichier JavaScript qui y est référencé.

```html
<script defer src="/main.js"></script>
```

Dans une application réelle, l'identifiant de compilation peut également être ajouté à l'adresse du fichier.

Lorsque le JavaScript s'exécute, Tutisella! effectue les opérations d'initialisation côté client.

1. Il vérifie les identifiants de compilation du document HTML et de la sortie JavaScript.
2. Il lit les données de page envoyées par le serveur.
3. Il réévalue la structure Block de la page courante.
4. Il attache les écouteurs d'événements aux éléments HTML correspondants.
5. Il démarre le système de navigation.
6. S'il existe, il exécute la fonction `pageStarted`.

Le fait de rendre interactif côté client un document HTML généré sur le serveur est généralement désigné par le concept d'**hydratation** (**hydration**).

### Pourquoi la fonction builder s'exécute-t-elle plusieurs fois ?

Examinons l'exemple suivant.

```dart
Page(
  path: '/',
  builder: (data) {
    print('Construction de la page.');

    return [
      Block.h1('Accueil'),
    ];
  },
)
```

Cette fonction peut s'exécuter aussi bien lorsque le serveur génère le document HTML que lorsque le client prépare l'interface.

De plus, elle peut être réévaluée lors des appels à `setState()` et pendant les transitions de pages au sein de l'application.

Pour cette raison, tu dois éviter d'effectuer dans `builder` des opérations ayant des effets de bord, telles que les suivantes.

- Ajouter un nouvel enregistrement dans la base de données.
- Lancer une opération de paiement.
- Envoyer un e-mail.
- Créer continuellement de nouveaux minuteurs.
- Envoyer une requête HTTP à chaque réévaluation.

La responsabilité principale de la fonction `builder` est de construire l'interface utilisateur à partir des données disponibles.

[Consulter le code source | Génération HTML côté serveur](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

[Consulter le code source | Mécanisme d'initialisation du client](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart)

[Consulter le code source | Client réactif](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 9. Transférer des données du serveur vers le client

Pour transmettre à une page des données obtenues sur le serveur, nous pouvons utiliser la méthode `Server.getPage()`.

```dart
handle: (request) async {
  if (request.url.path == 'profile') {
    return Server.getPage(
      '/profile',
      data: {
        'username': 'JeaFriday',
        'level': 15,
      },
    );
  }

  return null;
},
```

Nous pouvons ensuite utiliser ces données dans `app.dart`.

```dart
Page(
  path: '/profile',
  builder: (data) => [
    Block.h1(data['username']),
    Block.p('Niveau : ${data['level']}'),
  ],
)
```

Mais comment ces données sont-elles transférées entre le serveur et le client ?

Tutisella! convertit d'abord l'objet `data` transmis à la page au format JSON.

```dart
final json = jsonEncode(data);
```

Il applique ensuite les encodages UTF-8 et Base64.

```dart
final encodedData = base64Encode(
  utf8.encode(json),
);
```

La valeur obtenue est insérée dans la section `head` du document HTML.

```html
<meta
  name="tutisella-page-data"
  content="..."
>
```

Lorsque le client démarre, cette donnée est lue, les encodages sont décodés et elle est reconvertie en un objet Dart `Map`.

```dart
final data = jsonDecode(
  utf8.decode(
    base64Decode(encodedData),
  ),
);
```

Ainsi, le serveur et le client peuvent construire l'interface à partir des mêmes données de page.

### Base64 est-il sécurisé ?

**Base64 est une méthode d'encodage. Il n'offre aucune confidentialité cryptographique.**

Les données Base64 envoyées au navigateur peuvent être décodées très facilement.

L'utilisation suivante entraîne un grave problème de sécurité.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'mot-de-passe-secret',
    'privateApiKey': 'cle-secrete',
  },
);
```

Même si tu n'affiches que la valeur `username` dans `builder`, les autres champs sont tout de même inclus dans le document HTML.

C'est pourquoi tu ne dois envoyer que les champs dont le client a réellement besoin.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': user.username,
    'profileImage': user.profileImage,
  },
);
```

De plus, les données envoyées doivent pouvoir être sérialisées au format JSON.

## 10. Envoyer des requêtes au serveur avec Client.send

Après avoir visité la page, l'utilisateur peut avoir besoin de communiquer à nouveau avec le serveur.

Par exemple :

- Consulter l'état du stock d'un produit.
- Mettre à jour les informations de l'utilisateur.
- Ajouter un livre aux favoris.
- Effectuer la connexion d'un utilisateur.
- Récupérer des résultats de recherche.

Tutisella! propose trois méthodes principales pour ces opérations.

| Méthode | Environnement d'exécution | Rôle |
|---|---|---|
| `Client.send()` | Client | Envoie des données JSON au serveur. |
| `Server.read()` | Serveur | Valide la requête HTTP et lit les données. |
| `Server.reply()` | Serveur | Génère une réponse au format JSON. |

Le processus de communication se déroule comme suit.

```text
Client                             Serveur
   │                                  │
   │ Client.send()                    │
   │─────────────────────────────────►│
   │          HTTP POST               │
   │                                  │
   │                          Server.read()
   │                                  │
   │                          Traitements
   │                                  │
   │                         Server.reply()
   │◄─────────────────────────────────│
   │          Réponse JSON            │
   │                                  │
   ▼                                  ▼
Mettre à jour l'interface
```

### Client.send()

```dart
final result = await Client.send(
  '/api/books/find',
  {
    'id': '42',
  },
);
```

Cette opération envoie une requête HTTP `POST` vers la même origine.

Le corps de la requête est au format JSON.

```json
{
  "id": "42"
}
```

Tutisella! génère automatiquement les en-têtes HTTP requis.

```http
Content-Type: application/json; charset=utf-8
Accept: application/json
X-Tutisella-Request: 1
```

### Server.read()

La requête reçue par le serveur peut être lue dans `handle`.

```dart
final data = await Server.read(request);

if (data == null) return null;

final id = data['id'];
```

`Server.read()` renvoie `null` lorsque la validation échoue. Tutisella! prépare alors automatiquement la réponse d'erreur correspondante.

### Server.reply()

Cette méthode est utilisée pour renvoyer au client le résultat de l'opération effectuée sur le serveur.

```dart
return Server.reply({
  'success': true,
  'title': 'Çalıkuşu',
});
```

Côté client, une réponse réussie est obtenue sous la forme d'un `Map<String, dynamic>`.

```dart
if (result != null) {
  print(result['title']);
}
```

En cas de réponse HTTP en échec, d'erreur de connexion ou de réponse JSON invalide, `Client.send()` journalise l'erreur et renvoie `null`.

[Consulter le code source | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

[Consulter le code source | Server.read et Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

## 11. Exemple pratique : vérification du stock d'un livre

Imaginons que nous développions une application de vente de livres.

Le serveur conserve le titre, l'identifiant et la quantité totale en stock d'un livre dans l'entrepôt.

Nous voulons permettre à l'utilisateur de savoir si le livre est en stock ou non. Cependant, le nombre exact d'exemplaires présents dans l'entrepôt est une information interne à l'entreprise.

Examinons à travers cet exemple le partage de données entre le serveur et le client.

### Serveur | my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const book = (
  id: '42',
  title: 'Çalıkuşu',
  stock: 7,
);

Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}

Future<Response?> handleRequest(Request request) async {
  if (request.url.path.isEmpty) {
    if (request.method != 'GET' &&
        request.method != 'HEAD') {
      return Response(
        405,
        headers: {'Allow': 'GET, HEAD'},
      );
    }

    return Server.getPage(
      '/',
      data: {
        'id': book.id,
        'title': book.title,
      },
    );
  }

  if (request.url.path != 'api/stock') {
    return null;
  }

  final body = await Server.read(request);

  if (body == null) return null;

  final id = body['id'];

  if (id is! String || id.isEmpty) {
    return Server.reply(
      {'error': 'Identifiant de livre invalide.'},
      statusCode: 400,
    );
  }

  if (id != book.id) {
    return Server.reply(
      {'error': 'Livre introuvable.'},
      statusCode: 404,
    );
  }

  return Server.reply({
    'available': book.stock > 0,
  });
}
```

### Client | app.dart

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1(data['title'] as String),

      Block.button(
        text: 'Vérifier le stock',
        onClick: (details) async {
          final result = await Client.send(
            '/api/stock',
            {
              'id': data['id'],
            },
          );

          if (result == null) {
            State('status').setText(
              'Impossible de récupérer les informations de stock.',
            );

            return;
          }

          State('status').setText(
            result['available'] == true
                ? 'En stock.'
                : 'Rupture de stock.',
          );
        },
      ),

      Block.p(
        '',
        id: 'status',
      ),
    ],
  ),
];
```

### Analysons le flux de données

Lorsque l'utilisateur visite la page d'accueil, le serveur envoie les données de page suivantes.

```json
{
  "id": "42",
  "title": "Çalıkuşu"
}
```

Lorsque l'utilisateur clique sur le bouton de vérification du stock, le client envoie les données suivantes.

```json
{
  "id": "42"
}
```

Le serveur évalue la quantité en stock dont il dispose en interne.

```dart
book.stock > 0
```

Il envoie ensuite uniquement le résultat de l'opération au client.

```json
{
  "available": true
}
```

Dans cet exemple, nous avons établi une séparation volontaire entre les informations détenues par le serveur et celles auxquelles le client peut accéder.

| Information | Serveur | Client |
|---|---|---|
| Identifiant du livre | `42` | `42` |
| Titre du livre | Çalıkuşu | Çalıkuşu |
| Quantité en stock | `7` | Non envoyée |
| Disponibilité en stock | `true` | `true` |

Dans une application réelle, la variable `book` peut être remplacée par un enregistrement extrait d'une base de données. Le principe fondamental de la communication reste inchangé.

## 12. Comment stocker les informations sensibles ?

Lors du développement d'une application, tu peux avoir besoin d'informations confidentielles telles que les suivantes.

- Nom d'utilisateur et mot de passe de la base de données
- Clés d'API privées
- Identifiants d'accès aux services de messagerie
- Clés de systèmes de paiement
- Clés de signature et de chiffrement

Ces informations ne doivent jamais être incluses dans la compilation client.

### Utilisation incorrecte

```dart
// app.dart

const apiKey = 'PRIVATE_API_KEY';
```

Si cette valeur est utilisée dans une opération côté client, elle peut être incluse dans la sortie JavaScript.

Déclarer la variable comme privée ne résout pas non plus ce problème.

```dart
const _apiKey = 'PRIVATE_API_KEY';
```

Le caractère `_` en Dart impose une restriction d'accès au niveau de la bibliothèque. Il ne garantit pas la confidentialité d'une valeur dans une application compilée.

### Utiliser les variables d'environnement du serveur

Tu peux récupérer les informations sensibles depuis l'environnement d'exécution du serveur.

```dart
// server/configuration.dart

import 'dart:io';

class ServerConfig {
  static String? get apiKey {
    return Platform.environment['PRIVATE_API_KEY'];
  }
}
```

Tu ne dois utiliser ce fichier que côté serveur.

```dart
// my_app.dart

import 'server/configuration.dart';
```

Avant d'effectuer un appel à un service, tu peux vérifier la configuration requise.

```dart
final apiKey = ServerConfig.apiKey;

if (apiKey == null || apiKey.isEmpty) {
  return Server.reply(
    {'error': 'Service indisponible.'},
    statusCode: 503,
  );
}
```

Le client indique à son propre serveur l'opération qu'il souhaite effectuer. Le serveur communique avec le service externe en utilisant la clé privée nécessaire, puis renvoie au client uniquement le résultat pouvant être partagé.

```text
Navigateur
    │
    │ Demande d'opération
    ▼
Serveur Tutisella!
    │
    │ Clé d'API privée
    ▼
Service externe
    │
    │ Réponse du service
    ▼
Serveur Tutisella!
    │
    │ Résultat partageable
    ▼
Navigateur
```

[Dart | Platform.environment](https://api.dart.dev/dart-io/Platform/environment.html)

### Attention au répertoire Assets

Le répertoire `assets` d'un projet Tutisella! contient des ressources publiques destinées à être servies au navigateur.

```text
assets/
├── images/
├── fonts/
├── docs/
└── config.json
```

Par exemple, le fichier `config.json` est accessible à l'adresse suivante.

```text
http://localhost:8884/assets/config.json
```

Pour cette raison, tu ne dois pas stocker de fichiers de configuration privés, de sauvegardes de base de données, de fichiers `.env` ni de clés secrètes dans le répertoire `assets`.

Le fait de lire un fichier uniquement sur le serveur avec `Assets.readFile()` ou `Assets.readJson()` ne rend pas ce fichier privé.

## 13. Faire confiance aux données provenant du client

L'un des principes de sécurité essentiels dans la communication entre le serveur et le client est la validation de toutes les données provenant du client.

Imaginons que la requête suivante soit envoyée dans une application de commerce en ligne.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'price': 500,
    'quantity': 1,
  },
);
```

L'utilisateur peut modifier cette requête envoyée depuis le navigateur.

Un serveur qui accepte l'exactitude du prix en se fiant uniquement à la valeur transmise par le client risque d'effectuer des transactions avec des prix erronés.

Une approche plus appropriée consiste à faire en sorte que le client indique uniquement le produit qu'il souhaite acheter et la quantité.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'quantity': 1,
  },
);
```

Le serveur effectue ensuite lui-même les opérations suivantes.

1. Il vérifie l'identité de l'utilisateur.
2. Il recherche le produit concerné dans la base de données.
3. Il contrôle la validité de la quantité demandée.
4. Il récupère le prix actuel depuis une source de données fiable.
5. Il vérifie l'état du stock.
6. Il calcule le montant total.
7. Il vérifie les autorisations de l'utilisateur pour l'opération.
8. Il réalise la transaction lorsque toutes les conditions requises sont remplies.

Le même principe s'applique également aux rôles utilisateurs et aux droits d'accès.

```dart
if (isAdmin) {
  // Afficher le panneau d'administration
}
```

Masquer un bouton d'administration côté client ne signifie pas que l'opération serveur correspondante soit bloquée pour les utilisateurs non autorisés.

**La décision d'autorisation doit toujours être prise par le serveur.**

## 14. Contrôles de communication de Tutisella!

Dans Tutisella!, `Client.send()` et `Server.read()` fonctionnent selon des règles de communication précises.

| Contrôle | Comportement par défaut |
|---|---|
| Méthode HTTP | `POST` |
| Type de contenu | `application/json` |
| Corps de la requête | Objet JSON |
| Limite de taille de requête client | 1 MiB |
| Limite de taille de lecture serveur | 1 MiB |
| Délai d'attente client | 20 secondes |
| Délai d'attente de lecture serveur | 10 secondes |
| Origine de la requête client | Même origine |
| Redirections HTTP | Refusées par `Client.send()`. |

Certaines erreurs de validation côté serveur sont exprimées par les codes d'état HTTP suivants.

| Code HTTP | Description |
|---|---|
| `400` | JSON ou structure de données invalide |
| `403` | Origine de requête non autorisée ou en-tête de requête manquant |
| `404` | Opération correspondante introuvable |
| `405` | Méthode HTTP non prise en charge |
| `408` | Délai de lecture de la requête dépassé |
| `413` | Taille de la requête dépassant la limite |
| `415` | Type de contenu non pris en charge |
| `500` | Erreur serveur inattendue |

Ces contrôles encadrent le transfert de données et rejettent certaines requêtes invalides.

Toutefois, la présence de l'en-tête `X-Tutisella-Request` ou le fait que la requête respecte la structure JSON attendue ne prouve pas l'identité de l'utilisateur.

L'authentification, la gestion des sessions, les droits d'accès et les validations de données spécifiques à l'application doivent être mis en œuvre séparément.

## 15. Architecture de projet recommandée

À mesure que ton application Tutisella! grandit, organiser les codes serveur, client et partagés dans des répertoires distincts facilitera le processus de développement.

```text
my_app/
│
├── bin/
│   ├── my_app.dart
│   ├── app.dart
│   │
│   ├── server/
│   │   ├── configuration.dart
│   │   ├── database.dart
│   │   ├── handle.dart
│   │   ├── authentication.dart
│   │   └── services/
│   │       ├── book_service.dart
│   │       └── user_service.dart
│   │
│   ├── app/
│   │   ├── pages/
│   │   │   ├── home_page.dart
│   │   │   └── profile_page.dart
│   │   ├── components/
│   │   │   └── book_card.dart
│   │   └── services/
│   │       └── book_client.dart
│   │
│   └── shared/
│       └── models/
│           ├── book.dart
│           └── public_user.dart
│
├── assets/
│   ├── images/
│   ├── fonts/
│   └── docs/
│
├── build/
└── pubspec.yaml
```

Cette arborescence est une recommandation d'architecture. Tutisella! ne t'impose pas d'organiser tous les sous-répertoires de ton application exactement de cette manière.

L'essentiel est de gérer correctement les dépendances entre les fichiers.

```text
         Serveur             Client
            │                  │
            │                  │
            └───────┬──────────┘
                    ▼
              Code partagé
```

Le code partagé peut être utilisé à la fois par le serveur et par le client. Le code appartenant au client ne doit pas importer de dépendances propres au serveur.

## Résumé

Tutisella! te permet de développer des applications côté serveur et côté client dans le même langage de programmation. Néanmoins, une frontière de sécurité claire sépare ces deux environnements d'exécution.

Lors du développement d'une application Tutisella!, tu dois adopter les principes suivants.

1. N'oublie pas que le fichier `app.dart` est utilisé à la fois sur le serveur et sur le client.
2. Effectue les opérations propres au serveur dans le fichier d'entrée ou dans les modules serveur.
3. N'inclus aucune information confidentielle dans les dépendances du client.
4. Utilise le paramètre `sharedFiles` uniquement pour les fichiers que tu souhaites partager en toute connaissance de cause.
5. Considère que toutes les données transmises via `Server.getPage()` et `Server.reply()` peuvent être lues par l'utilisateur.
6. Valide côté serveur toutes les données provenant du client.
7. Effectue l'authentification et les décisions d'autorisation sur le serveur.
8. Ne conserve dans le répertoire `assets` que des fichiers pouvant être partagés.
9. N'inclus pas d'informations sensibles dans les messages d'erreur ni dans les journaux.
10. En environnement de production, assure la communication entre le client et le serveur via HTTPS.

## Code source

Si tu souhaites examiner plus en détail l'architecture serveur et client de Tutisella!, tu peux consulter les fichiers sources suivants.

| Source | Responsabilité |
|---|---|
| [initialize.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart) | Démarrage du serveur et gestion des requêtes HTTP |
| [compile.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart) | Compilation du code Dart en JavaScript |
| [compile_debug.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart) | Recompilation en mode développement |
| [dependency_check.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart) | Vérification des dépendances basée sur l'AST |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | Génération HTML et transfert des données de page |
| [client.dart](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart) | Initialisation du client et système de journalisation |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | Interface client et gestion du DOM |
| [server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart) | Lecture et réponse aux requêtes HTTP |
| [client_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart) | Envoi de données du navigateur vers le serveur |
| [tutisella.dart](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart) | Exportations conditionnelles spécifiques à la plateforme |

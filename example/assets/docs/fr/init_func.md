# Fonction d'initialisation

Le point d'entrée d'une application Dart est la fonction `main()`. Dans les applications Tutisella!, nous créons une instance de `Tutisella` dans cette fonction et appelons la méthode `init()`.

La méthode `init()` prend en charge de nombreuses opérations, allant de la configuration de l'application et de la compilation du code client jusqu'au démarrage du serveur HTTP et à la gestion des requêtes entrantes.

Dans cette section, nous allons examiner les paramètres de la méthode `init()` ainsi que les opérations effectuées lors du démarrage de l'application.

## 1. Démarrer l'application

La manière la plus simple de démarrer une application Tutisella! est la suivante.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(pages);
}
```

Dans cette utilisation, Tutisella! emploie les valeurs par défaut pour toutes les options de configuration.

Pendant le développement, nous vous recommandons généralement d'utiliser la configuration suivante.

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

`init()` est une méthode asynchrone qui renvoie `Future<void>`. Si vous souhaitez attendre la fin du processus d'initialisation, vous pouvez utiliser `await`.

```dart
Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

[Voir le code source | Classe Tutisella et méthode init](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Paramètres de init

La définition de la méthode `init()` dans le code source est la suivante.

```dart
Future<void> init(
  List<Page> Function() pages, {
  PrintLang systemLanguage = PrintLang.enEN,
  List<String> languages = const [],
  String? defaultLanguage,
  bool iWorkJustDesign = false,
  bool isDebugMode = false,
  List<String> sharedFiles = const [],
  Seo seo = const Seo(),
  Map<String, dynamic> manifestData = const {},
  bool generateDocker = true,
  String? dockerImage,
  FileUpload? fileUpload,
  int maxConcurrentRequests = 100,
  int maxQueuedRequests = 1000,
  Duration requestQueueTimeout = const Duration(seconds: 5),
  bool gzipEnabled = true,
  int gzipLevel = 6,
  int gzipMinSize = 1024,
  FutureOr<Response?> Function(Request request)? handle,
  Function(String e)? onClientError,
  Function(String log)? onClientLOG,
})
```

Seul le premier de ces paramètres est obligatoire. Les autres paramètres peuvent être configurés selon les besoins de l'application.

| Paramètre | Par défaut | Rôle |
|---|---|---|
| `pages` | Obligatoire | Fonction qui fournit les pages de l'application. |
| `systemLanguage` | `.enEN` | Définit la langue des messages système. |
| `languages` | `[]` | Langues prises en charge par l’application. Une liste vide désactive le routage multilingue. |
| `defaultLanguage` | `null` | Langue par défaut de l’application. Si elle est absente ou non prise en charge, la première langue de la liste est utilisée. |
| `iWorkJustDesign` | `false` | Ancienne option de configuration destinée à réutiliser la compilation précédente. |
| `isDebugMode` | `false` | Gère le mode de développement. |
| `sharedFiles` | `[]` | Définit les fichiers autorisés à être partagés entre le serveur et le client. |
| `seo` | `Seo()` | Définit la configuration SEO globale de l'application. |
| `manifestData` | `{}` | Personnalise le manifeste de l'application web. |
| `generateDocker` | `true` | Gère la génération des fichiers de configuration Docker. |
| `dockerImage` | `null` | Définit l'image Docker de base. |
| `fileUpload` | `null` | Configure le système de téléversement de fichiers. |
| `maxConcurrentRequests` | `100` | Définit le nombre maximal de requêtes pouvant être traitées simultanément. |
| `maxQueuedRequests` | `1000` | Définit le nombre maximal de requêtes pouvant attendre en file d'attente. |
| `requestQueueTimeout` | `5 secondes` | Définit la durée pendant laquelle une requête peut attendre en file d'attente. |
| `gzipEnabled` | `true` | Gère la compression Gzip. |
| `gzipLevel` | `6` | Définit le niveau de compression. |
| `gzipMinSize` | `1024` | Définit la taille minimale de réponse pour la compression, en octets. |
| `handle` | `null` | Utilisé pour traiter les requêtes HTTP entrantes. |
| `onClientError` | `null` | Capture les erreurs signalées par le client. |
| `onClientLOG` | `null` | Capture les autres journaux transmis par le client. |

## 3. La fonction pages

Le premier paramètre de la méthode `init()` possède le type suivant.

```dart
List<Page> Function() pages
```

Cette signature représente une fonction qui ne prend aucun paramètre et renvoie `List<Page>`.

Elle peut être définie dans `app.dart` comme suit.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      .h1('Accueil'),
    ],
  ),
  Page(
    path: '/about',
    builder: (data) => [
      .h1('À propos'),
    ],
  ),
];
```

Il y a un détail important auquel vous devez prêter attention ici.

```dart
Tutisella().init(pages);
```

L'utilisation ci-dessus est correcte.

```dart
Tutisella().init(pages());
```

Cette utilisation, en revanche, provoque une incompatibilité de type.

| Expression | Type |
|---|---|
| `pages` | `List<Page> Function()` |
| `pages()` | `List<Page>` |

L'expression `pages` représente la fonction elle-même, tandis que `pages()` représente la liste obtenue après l'exécution de cette fonction.

Tutisella! reçoit la fonction elle-même afin de pouvoir reconstruire la liste des pages chaque fois que cela est nécessaire.

Pour cette raison, vous devez éviter d'effectuer dans `pages()` des opérations que vous ne souhaitez exécuter qu'une seule fois, comme l'ouverture d'une connexion à une base de données ou la création d'un fichier.

De plus, lors de la compilation du code client, Tutisella! importe le fichier `app.dart` situé dans le répertoire du fichier d'entrée et utilise la fonction `pages` qu'il contient. Par conséquent, le nom et l'emplacement de ce fichier ainsi que le nom de la fonction sont importants.

[Dart | Fonctions et types de fonctions](https://dart.dev/language/functions)

[Voir le code source | Compilateur client](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

## 4. Modes développement et production

Tutisella! dispose de deux modes de fonctionnement principaux. Le paramètre `isDebugMode` détermine le mode utilisé.

### Mode développement

```dart
Tutisella().init(
  pages,
  isDebugMode: true,
);
```

Lorsque le mode développement est activé, Tutisella! surveille les modifications apportées aux fichiers Dart du projet.

Lorsqu'une modification est détectée, le code client est recompilé. Une fois la compilation réussie, le navigateur détecte la nouvelle version et actualise la page.

Ce mécanisme est appelé **Live Reload**.

Tutisella! vérifie les modifications de fichiers toutes les 500 millisecondes.

Pour que les modifications apportées à `handle` côté serveur, à la configuration de `init()` ou à tout autre code serveur soient prises en compte, vous devez redémarrer l'application.

### Mode production

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
);
```

Le mode production est le mode de fonctionnement par défaut. Le code client est compilé, les fichiers de déploiement sont préparés et, si l'option est activée, les pages statiques sont générées.

| Fonctionnalité | Mode développement | Mode production |
|---|---|---|
| `isDebugMode` | `true` | `false` |
| Adresse du serveur | `127.0.0.1` | `0.0.0.0` |
| Port | `8884` | `8884` |
| Compilation JavaScript | Oui | Oui |
| Recompilation automatique | Oui | Non |
| Live Reload | Oui | Non |
| Génération de pages statiques | Non | Optionnel |
| Génération de fichiers Docker | Non | Optionnel |
| `noindex` forcé | Oui | Non |

L'adresse `0.0.0.0` permet au serveur d'écouter sur toutes les interfaces réseau IPv4 disponibles. Par conséquent, en mode production, l'accessibilité de l'application sur le réseau dépend de votre pare-feu et de votre configuration réseau.

### iWorkJustDesign

```dart
iWorkJustDesign: true,
```

Ce paramètre existe toujours dans le code source actuel. Cependant, dans la version actuelle, la réutilisation de la compilation JavaScript précédente n'est pas autorisée pour des raisons de sécurité.

Même si ce paramètre est activé, une nouvelle compilation est effectuée en mode production.

[Voir le code source | DebugCompiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart)

## 5. Langue du système

`systemLanguage` détermine la langue dans laquelle sont affichés les messages système générés par Tutisella!.

```dart
Tutisella().init(
  pages,
  systemLanguage: PrintLang.trTR,
);
```

Les options de langue disponibles sont les suivantes.

| Valeur | Langue |
|---|---|
| `PrintLang.trTR` | Turc |
| `PrintLang.enEN` | Anglais |

Vous pouvez également utiliser la syntaxe abrégée contextuelle de Dart comme suit.

```dart
systemLanguage: .trTR,
```

Ce paramètre affecte les messages de compilation, les avertissements, les notifications d'erreur et les autres journaux système pris en charge.

Quant à la langue du contenu de votre site web, vous pouvez la définir à l'aide du paramètre `language` de la classe `Seo`.

## 6. Configuration SEO et Manifest

Tutisella! vous permet de définir via `init()` les informations SEO communes qui s'appliqueront à toutes les pages de l'application.

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteUrl: 'https://example.com',
    siteName: 'Ma bibliothèque',
    title: 'Ma bibliothèque',
    description: 'Ma collection personnelle de livres.',
    language: 'tr',
    locale: 'tr_TR',
    author: 'JeaFriday',
    favicon: '/assets/images/favicon.png',
    faviconType: 'image/png',
  ),
);
```

Les informations définies ici constituent la configuration SEO globale de l'application.

Si une page possède ses propres informations SEO, Tutisella! fusionne la configuration globale avec celle de la page. Les valeurs définies au niveau de la page sont prioritaires.

### Manifest

Le manifeste d'application web est un document JSON qui fournit aux navigateurs des informations telles que le nom de l'application, ses icônes, son adresse de démarrage et son mode d'affichage.

```dart
Tutisella().init(
  pages,
  manifestData: {
    'name': 'Ma bibliothèque',
    'short_name': 'Bibliothèque',
    'start_url': '/',
    'display': 'standalone',
    'background_color': '#FFFFFF',
    'theme_color': '#171717',
  },
);
```

Tutisella! génère les valeurs de base nécessaires au manifeste à partir de la configuration SEO. Les valeurs que vous fournissez dans `manifestData` écrasent les champs par défaut correspondants.

Lors de l'initialisation, les fichiers suivants sont créés automatiquement.

```text
build/
├── main.js
├── manifest.json
├── robots.txt
└── sitemap.xml
```

| Fichier | Rôle |
|---|---|
| `main.js` | Contient le code Dart compilé destiné à s'exécuter dans le navigateur. |
| `manifest.json` | Contient les informations du manifeste de l'application web. |
| `robots.txt` | Contient les règles destinées aux robots d'exploration des moteurs de recherche. |
| `sitemap.xml` | Contient les adresses des pages présentées aux moteurs de recherche. |

[Voir le code source | Configuration SEO](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

[Voir le code source | Génération des fichiers de déploiement](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/deployment_files.dart)

## 7. SharedFiles et vérification des dépendances

Dans les applications Tutisella!, le code Dart peut être utilisé dans deux environnements d'exécution différents.

- Le code Dart exécuté sur le serveur.
- Le code Dart compilé en JavaScript et exécuté dans le navigateur.

Les ressources auxquelles ces deux environnements peuvent accéder sont différentes. Par exemple, inclure une connexion à une base de données utilisée sur le serveur ou une clé API privée dans le code client peut provoquer un grave problème de sécurité.

Lors de la compilation, Tutisella! analyse les dépendances du serveur et du client pour détecter les partages de fichiers non autorisés.

Cependant, vous pouvez souhaiter utiliser certains fichiers dans les deux environnements.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   └── database.dart
└── shared/
    └── book.dart
```

Supposons par exemple que `book.dart` contienne un modèle de données que nous utiliserons à la fois côté serveur et côté client.

```dart
class Book {
  final String title;
  final String author;

  const Book({
    required this.title,
    required this.author,
  });
}
```

Nous pouvons autoriser explicitement le partage de ce fichier entre les deux environnements.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

Les chemins de fichiers sont résolus par rapport au répertoire contenant le fichier d'entrée de l'application.

Vous devez vous assurer que les fichiers ajoutés à `sharedFiles` sont adaptés à une exécution dans le navigateur et ne contiennent aucune information sensible.

[Voir le code source | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 8. File d'attente des requêtes et concurrence

Un serveur web peut recevoir un grand nombre de requêtes HTTP simultanément. Pour contrôler la consommation des ressources du serveur, Tutisella! intègre un mécanisme de file d'attente des requêtes.

```dart
Tutisella().init(
  pages,
  maxConcurrentRequests: 100,
  maxQueuedRequests: 1000,
  requestQueueTimeout: const Duration(seconds: 5),
);
```

Avec cette configuration, le serveur traite au maximum 100 requêtes simultanément.

Lorsque la capacité de traitement est atteinte, les nouvelles requêtes sont placées en file d'attente. Au maximum 1000 requêtes peuvent attendre dans la file.

Lorsque la file est pleine ou que le temps d'attente d'une requête dépasse 5 secondes, le serveur renvoie une réponse `503 Service Unavailable`.

```text
Requêtes HTTP entrantes
         │
         ▼
Capacité de traitement
         │
    ┌────┴────┐
    │         │
Disponible  Pleine
    │         │
    ▼         ▼
 Traiter  Mettre en file
              │
         ┌────┴────┐
         │         │
     Capacité   Délai expiré
     libérée    ou file pleine
         │         │
         ▼         ▼
     Traiter      503
```

`requestQueueTimeout` limite uniquement le temps passé dans la file d'attente. Il ne limite pas la durée totale d'exécution d'une requête dont le traitement a déjà commencé.

Vous pouvez ajuster ces valeurs en fonction de la capacité du processeur du serveur, de la quantité de mémoire disponible et des opérations effectuées par l'application.

[Voir le code source | RequestQueue](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/request_queue.dart)

## 9. Compression Gzip

Gzip est une méthode de compression utilisée pour réduire la taille des données transférées via HTTP.

Elle est activée par défaut dans Tutisella!.

```dart
Tutisella().init(
  pages,
  gzipEnabled: true,
  gzipLevel: 6,
  gzipMinSize: 1024,
);
```

| Paramètre | Description |
|---|---|
| `gzipEnabled` | Active ou désactive la compression. |
| `gzipLevel` | Définit le niveau de compression. |
| `gzipMinSize` | Définit la taille minimale d'une réponse pouvant être compressée. |

Les contenus tels que HTML, CSS, JavaScript, JSON, XML et SVG conviennent à la compression.

Avant de compresser une réponse, Tutisella! vérifie la prise en charge de Gzip par le navigateur, le type de contenu, la taille de la réponse et divers en-têtes HTTP.

Par exemple, dans la configuration par défaut, les réponses inférieures à 1024 octets ne sont pas compressées. Les requêtes contenant des cookies ou un en-tête d'autorisation sont également exclues de la compression.

[Voir le code source | GzipMiddleware](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/gzip.dart)

## 10. Requêtes HTTP et journaux client

Via `init()`, vous pouvez intercepter les requêtes entrantes sur le serveur ainsi que les journaux transmis par le client.

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    if (request.url.path == 'api/status') {
      return Server.reply({
        'online': true,
      });
    }

    return null;
  },
  onClientError: (error) {
    print('Erreur client : $error');
  },
  onClientLOG: (log) {
    print('Journal client : $log');
  },
);
```

### handle

Permet de traiter les requêtes HTTP entrantes au niveau de l'application. Grâce à cette fonction, vous pouvez générer des pages, renvoyer des réponses d'API et gérer l'autorisation des utilisateurs.

### onClientError

Permet de capturer les erreurs signalées au serveur via le système de journalisation client de Tutisella!.

### onClientLOG

Permet de capturer les journaux autres que les erreurs transmis au serveur par le client.

Vous pouvez utiliser ces fonctions pour créer votre propre système de journalisation ou connecter votre application à un service externe de suivi des erreurs.

## 11. Configuration Docker et du téléversement de fichiers

Tutisella! peut générer automatiquement les fichiers de configuration nécessaires pour exécuter l'application dans un environnement Docker.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
);
```

Lorsque les conditions appropriées sont réunies en mode production, les fichiers suivants sont créés.

```text
my_app/
├── .dockerignore
├── Dockerfile
└── docker-compose.yml
```

Tutisella! n'écrase pas les fichiers de configuration Docker existants.

Par défaut, une image Docker adaptée à la version du SDK Dart utilisée est sélectionnée. Si vous le souhaitez, vous pouvez définir vous-même l'image de base.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Si vous ne souhaitez pas que les fichiers Docker soient générés automatiquement, vous pouvez définir le paramètre `generateDocker` sur `false`.

### FileUpload

Le paramètre `fileUpload` sert à configurer le mécanisme intégré de téléversement et de distribution de fichiers de Tutisella!.

Sa valeur par défaut étant `null`, le système de téléversement de fichiers est désactivé au départ.

Ce paramètre accepte un objet `FileUpload`. Le répertoire de téléversement et les règles d'accès sont configurés via cette classe.

[Voir le code source | FileUpload](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/file_upload_server.dart)

## 12. Comment init fonctionne-t-il en arrière-plan ?

Lorsque nous appelons la méthode `Tutisella().init()`, une série d'opérations de préparation est exécutée.

Nous pouvons représenter ce processus de manière simplifiée comme suit.

```text
main()
  │
  └── Tutisella().init()
          │
          ├── Définir la langue du système
          ├── Valider les valeurs de configuration
          ├── Créer la file d'attente des requêtes
          ├── Préparer la configuration SEO
          ├── Préparer les ressources statiques
          ├── Initialiser le système de téléversement de fichiers
          ├── Générer l'identifiant de compilation
          ├── Vérifier les dépendances
          ├── Compiler le code client en JavaScript
          ├── Générer les fichiers de déploiement
          ├── Générer les pages statiques si nécessaire
          ├── Préparer les gestionnaires de requêtes HTTP
          ├── Configurer la gestion des sessions
          ├── Configurer la compression Gzip
          └── Démarrer le serveur HTTP
```

Une fois l'initialisation terminée avec succès, l'application commence à répondre sur le port `8884`.

Tutisella! fournit également une adresse intégrée de vérification de santé afin que vous puissiez contrôler si le serveur fonctionne.

```text
http://localhost:8884/_tutisella/health
```

Si le serveur fonctionne, une requête `GET` envoyée à cette adresse renvoie la réponse suivante.

```text
OK
```

Cette adresse peut être utilisée notamment dans les contrôles de santé Docker et dans les systèmes de supervision de serveur.

[Voir le code source | Algorithme d'initialisation de Tutisella!](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L24-L256)

## 13. Exemple de configuration d'initialisation

Rassemblons une partie des fonctionnalités que nous avons vues pour créer une configuration d'initialisation destinée à une application de bibliothèque.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

Future<void> main() async {
  await Tutisella().init(
    pages,

    // Configuration générale
    systemLanguage: .trTR,
    isDebugMode: true,

    // SEO
    seo: const Seo(
      siteName: 'Ma bibliothèque',
      title: 'Ma bibliothèque',
      description: 'Ma collection personnelle de livres.',
      language: 'tr',
      locale: 'tr_TR',
    ),

    // Manifest
    manifestData: {
      'name': 'Ma bibliothèque',
      'short_name': 'Bibliothèque',
      'theme_color': '#171717',
    },

    // Gestion des requêtes
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: const Duration(seconds: 5),

    // Compression
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,

    // Requêtes HTTP
    handle: (request) async {
      if (request.url.path == 'api/status' &&
          request.method == 'GET') {
        return Server.reply({
          'online': true,
        });
      }

      return null;
    },

    // Journaux client
    onClientError: (error) {
      print('Erreur client : $error');
    },
    onClientLOG: (log) {
      print('Journal client : $log');
    },
  );
}
```

Il n'est pas nécessaire de définir tous ces paramètres dans chaque application. Tutisella! fournit des valeurs par défaut pour les options non utilisées.

Lors du développement d'une petite application, vous pouvez commencer avec les paramètres `pages`, `isDebugMode` et `systemLanguage`, puis tirer parti des autres options de configuration à mesure que les besoins de votre application évoluent.

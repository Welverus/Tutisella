# Structure des pages

Dans une application web, les utilisateurs accèdent à différents contenus en visitant différentes adresses. La page d'accueil d'un site de commerce électronique, les détails d'un produit, le profil utilisateur et le panier en sont autant d'exemples.

Dans Tutisella!, chacune de ces pages est définie à l'aide de la classe `Page`. L'adresse, le contenu, l'apparence, le cycle de vie de la page ainsi que ses interactions avec le navigateur sont gérés via cette classe.

Dans cette section, nous allons examiner la structure de la classe `Page`, les paramètres qu'elle accepte et la manière dont les pages sont créées.

## 1. Définir une page

Sous sa forme la plus simple, une page peut être créée comme suit.

```dart
Page(
  path: '/',
  builder: (data) {
    return [
      Block.h1('Accueil'),
      Block.p('Bienvenue sur mon site web.'),
    ];
  },
)
```

Le seul paramètre obligatoire de la classe `Page` est la valeur `path`. Toutefois, pour pouvoir afficher du contenu, nous devons également définir la fonction `builder`.

Il est également possible de définir une page dans une fonction Dart distincte.

```dart
Page homePage() {
  return Page(
    path: '/',
    builder: (data) {
      return [
        .h1('Accueil'),
        .p('Bienvenue sur mon site web.'),
      ];
    },
  );
}
```

Ensuite, nous pouvons enregistrer la page que nous avons créée dans `app.dart`.

```dart
List<Page> pages() => [
  homePage(),
];
```

À mesure que votre projet grandit, définir chaque page dans un fichier séparé améliorera la lisibilité et la maintenabilité du code source.

```text
bin/
├── my_app.dart
├── app.dart
└── app/
    └── pages/
        ├── home_page.dart
        ├── about_page.dart
        └── contact_page.dart
```

Cette structure de répertoires est une recommandation. Tutisella! n'impose aucune contrainte quant aux sous-répertoires dans lesquels vous stockez vos pages.

## 2. Paramètres de Page

La classe `Page` propose divers paramètres pour gérer les différentes propriétés d'une page.

| Paramètre | Type | Description |
|---|---|---|
| `path` | `String` | Définit l'adresse de la page. |
| `builder` | `Function` | Construit l'interface de la page. |
| `decoration` | `Decoration?` | Définit les propriétés CSS du corps de la page. |
| `theme` | `TutisellaTheme?` | Définit le thème général de la page. |
| `isDarkTheme` | `bool?` | Gère les notifications du navigateur relatives au thème sombre. |
| `seo` | `Seo?` | Définit les informations SEO propres à la page. |
| `imports` | `List<Import>?` | Ajoute des ressources externes à la page. |
| `pageStarted` | `Function?` | S'exécute lorsque la page est initialisée côté client. |
| `pageClosed` | `Function?` | S'exécute lorsque la page actuelle est fermée lors d'une navigation interne à l'application. |
| `exportStatic` | `bool?` | Permet d'exporter la page de manière statique. |
| `cacheEnabled` | `bool` | Active le cache de la page. |
| `cacheDuration` | `Duration` | Définit la durée pendant laquelle la page peut être conservée en cache. |
| `preloadEnabled` | `bool` | Permet le préchargement de la page. |
| `windowEvents` | `Map<String, EventCallback>` | Définit les événements associés à la fenêtre du navigateur. |
| `documentEvents` | `Map<String, EventCallback>` | Définit les événements associés au document HTML. |

En plus de ces paramètres, de nombreux événements du navigateur peuvent être définis directement via la classe `Page`.

Vous pouvez consulter l'ensemble des paramètres et des valeurs par défaut de la classe dans le [code source de Page](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart).

## 3. Path et adresses de page

`path` détermine le chemin URL par lequel une page est accessible.

```dart
Page(
  path: '/about',
  builder: (data) => [
    .h1('À propos'),
  ],
)
```

Cette page est accessible dans l'environnement de développement à l'adresse `http://localhost:8884/about`.

Définissons plusieurs pages.

```dart
List<Page> pages() => [
  Page(
    path: '/',
    builder: (_) => [
      .h1('Accueil'),
    ],
  ),
  Page(
    path: '/about',
    builder: (_) => [
      .h1('À propos'),
    ],
  ),
  Page(
    path: '/contact',
    builder: (_) => [
      .h1('Contact'),
    ],
  ),
];
```

Tutisella! compare l'adresse de la requête entrante avec les pages enregistrées pour déterminer quelle page doit être générée.

| Adresse de la requête | Page à afficher |
|---|---|
| `/` | Accueil |
| `/about` | À propos |
| `/contact` | Contact |
| `/example` | 404 Page introuvable |

Lors de la définition des adresses de page, faites attention à la casse (majuscules et minuscules) ainsi qu'au caractère `/` à la fin de l'adresse. Dans le système de routage actuel, `/about` et `/about/` sont traités comme des adresses différentes.

### Adresses de page dynamiques

Imaginons qu'une application de vente de livres contienne des milliers de livres différents. Au lieu de définir une `Page` distincte pour chaque livre, nous pouvons utiliser une adresse variable.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      .h1('Détails du livre'),
      .p('Numéro du livre : $id'),
    ];
  },
)
```

L'expression `:id` dans l'adresse définit un paramètre dynamique.

| Adresse visitée | Valeur de `id` |
|---|---|
| `/books/1` | `1` |
| `/books/42` | `42` |
| `/books/abc` | `abc` |

Les paramètres d'adresse dynamiques sont transmis sous forme de `String`. Si vous attendez une valeur numérique, vous devez effectuer vous-même la conversion et la validation.

```dart
final id = int.tryParse(data['routeParams']['id']);
```

Vous pouvez également définir plusieurs paramètres dynamiques.

```dart
Page(
  path: '/categories/:category/books/:id',
  builder: (data) {
    final params = data['routeParams'];

    return [
      .h1('Catégorie : ${params['category']}'),
      .p('Livre : ${params['id']}'),
    ];
  },
)
```

Lorsque l'adresse `/categories/history/books/25` est visitée, `routeParams` contient les données suivantes.

```json
{
  "category": "history",
  "id": "25"
}
```

Tutisella! évalue d'abord les adresses fixes, puis les adresses dynamiques. Par conséquent, lorsque `/books/new` et `/books/:id` sont définis ensemble, une requête vers `/books/new` correspondra à la page fixe.

Ces opérations sont effectuées par les méthodes `isDynamic`, `matchPath()` et `find()` de la classe `Page`.

[Voir le code source | Algorithme de correspondance des pages](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/page.dart#L144-L186)

## 4. Fonction builder

`builder` est la fonction qui génère le contenu de la page à afficher à l'utilisateur.

Sa définition dans le code source est la suivante.

```dart
final List<Block> Function(Map<String, dynamic> data)? builder;
```

Nous pouvons tirer trois conclusions importantes de cette définition.

- `builder` prend un `Map<String, dynamic>` en paramètre.
- Il retourne une `List<Block>`.
- C'est une fonction synchrone.

Dans `builder`, vous pouvez utiliser les instructions conditionnelles, les boucles, les variables et les fonctions de Dart.

```dart
Page(
  path: '/books',
  builder: (data) {
    final books = [
      'Les Misérables',
      'Le Petit Prince',
      'Madame Bovary',
    ];

    return [
      .h1('Ma bibliothèque'),

      if (books.isEmpty)
        .p('Aucun livre pour le moment.'),

      for (final book in books)
        .p(book),
    ];
  },
)
```

Dans cet exemple, nous avons tiré parti des instructions `if` et `for` utilisables à l'intérieur des collections en Dart.

Lorsque nous ajoutons un nouveau livre à la liste et que l'interface est réévaluée, le nouveau livre apparaîtra automatiquement dans le contenu.

Pour plus d'informations sur ces fonctionnalités du langage, vous pouvez consulter la documentation [Dart Collections](https://dart.dev/language/collections).

### Quand builder s'exécute-t-il ?

La fonction `builder` peut être appelée plusieurs fois pendant la durée de vie de l'application.

Par exemple :

- Lorsque le serveur génère le document HTML initial,
- Lorsque le navigateur prépare l'interface côté client,
- Lorsqu'on appelle `setState()`,
- Lorsque les informations d'écran utilisées par la page changent,
- Lorsqu'une transition de page interne à l'application a lieu.

Pour cette raison, vous devez éviter d'effectuer dans `builder` des opérations que vous ne souhaitez pas voir répétées à chaque appel.

L'utilisation suivante en est un exemple.

```dart
builder: (data) {
  Client.send('/api/visit', {});

  return [
    .h1('Accueil'),
  ];
},
```

Cette approche peut entraîner la répétition de la même requête HTTP à chaque reconstruction de l'interface.

Pour les opérations client à exécution unique, vous pouvez privilégier `pageStarted`, et pour les actions déclenchées par l'utilisateur, les fonctions d'événements correspondantes.

## 5. Le paramètre data dans builder

Le paramètre `data` transmis à la fonction `builder` transporte les données nécessaires lors de la construction de la page.

Ces données peuvent être définies par le serveur.

Par exemple, supposons que le serveur génère la réponse suivante.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'age': 25,
    'isPremium': true,
  },
);
```

Nous pouvons utiliser ces données directement dans la page.

```dart
Page(
  path: '/profile',
  builder: (data) {
    final username = data['username'] as String? ?? 'Invité';
    final age = data['age'] as int?;
    final isPremium = data['isPremium'] == true;

    return [
      .h1(username),

      if (age != null)
        .p('Âge : $age'),

      if (isPremium)
        .strong('Membre Premium'),
    ];
  },
)
```

`Server.getPage()` doit être utilisé dans la fonction `handle` du serveur et l'adresse fournie doit correspondre à l'adresse de la requête.

Les données transmises doivent pouvoir être converties au format JSON.

### Comment les données sont-elles transmises au navigateur ?

Tutisella! convertit les données de page provenant du serveur au format JSON. Il les place ensuite dans un élément `meta` du document HTML en utilisant UTF-8 et Base64.

```html
<meta name="tutisella-page-data" content="...">
```

Le code JavaScript côté client lit ces données et les reconvertit en objets Dart. Ainsi, le serveur et le client peuvent utiliser les mêmes données initiales.

**Important pour la sécurité :** Base64 est une méthode d'encodage et n'assure aucune confidentialité. Toutes les informations que vous ajoutez dans `data` peuvent être lues par le navigateur. Même une valeur que vous n'affichez pas dans l'interface peut être présente dans le code source HTML.

Par conséquent, vous ne devez pas inclure de mots de passe, de clés API privées ou d'informations devant rester uniquement sur le serveur dans `data`.

Implémentations associées :

- [Préparation des données de page côté serveur](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)
- [Lecture des données de page côté client](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 6. Configurer l'apparence de la page

Tutisella! propose les paramètres `decoration` et `theme` pour gérer l'apparence d'une page.

### Decoration

Le `Decoration` fourni à la page définit les propriétés de style de l'élément `body` dans le document HTML.

```dart
Page(
  path: '/',
  decoration: Decoration(
    display: .flex,
    flexDirection: .column,
    alignItems: .center,
    justifyContent: .center,
    minHeight: .vh(100),
    backgroundColor: Color(0x171717),
    scrollBar: ScrollBar(visible: false),
  ),
  builder: (_) => [
    .h1('Bonjour le monde !'),
    .p('Je suis au centre de la page.'),
  ],
)
```

Dans cet exemple, les composants directement enfants de la page sont centrés horizontalement et verticalement.

### Theme

`TutisellaTheme` définit l'apparence générale des composants utilisés dans la page.

```dart
final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  surface: Color(0x171717),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

Nous pouvons utiliser le thème que nous avons créé sur plusieurs pages.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Accueil'),
  ],
)
```

La valeur par défaut du paramètre `isDarkTheme` est `true`. Ce paramètre contrôle l'envoi au navigateur des métadonnées relatives au schéma de couleurs sombre. Les couleurs du thème, quant à elles, sont configurées via `TutisellaTheme`.

[Voir le code source | TutisellaTheme](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/theme.dart)

## 7. Ressources externes et SEO

### Imports

Vous pouvez souhaiter utiliser des polices externes, des fichiers CSS ou des bibliothèques JavaScript dans une page.

Ces ressources peuvent être définies avec le paramètre `imports`.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono'),
    Import.css('/assets/styles.css'),
    Import.js('/assets/script.js'),
  ],
  builder: (_) => [
    .h1('Accueil'),
  ],
)
```

Tutisella! ajoute les ressources définies dans la section `head` du document HTML.

Les types de ressources pris en charge incluent `googleFont`, `localFont`, `css`, `js` et `favicon`.

[Voir le code source | Import](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/assets/import.dart)

### SEO

Chaque page peut disposer de ses propres informations pour les moteurs de recherche et les réseaux sociaux.

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'À propos',
    description: 'Informations sur notre équipe et nos travaux.',
    language: 'fr',
    keywords: [
      'Tutisella',
      'Dart',
      'Développement web',
    ],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('À propos'),
  ],
)
```

Tutisella! fusionne les paramètres SEO généraux définis dans `Tutisella().init()` avec les paramètres propres à la page.

Ainsi, vous n'avez pas besoin de redéfinir à chaque fois les informations communes à toutes les pages.

[Voir le code source | Seo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

## 8. Cycle de vie de la page

Le début de l'affichage d'une page et la fermeture de la page actuelle lorsque l'utilisateur passe à une autre page sont deux étapes importantes que l'application doit gérer.

Tutisella! propose les fonctions `pageStarted` et `pageClosed` pour ces opérations.

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('La page de profil a été initialisée.');
  },

  pageClosed: () {
    print('Vous avez quitté la page de profil.');
  },

  builder: (_) => [
    .h1('Profil'),
  ],
)
```

### pageStarted

Elle est exécutée une fois que l'interface côté client de la page a été préparée.

Elle peut être utilisée pour les opérations suivantes.

- Effectuer des requêtes HTTP.
- Lire des informations depuis la base de données locale.
- Démarrer une animation.
- Créer un minuteur.
- Mettre à jour l'état d'un composant spécifique.

```dart
Page(
  path: '/profile',

  pageStarted: () async {
    final result = await Client.send('/api/profile', {});

    if (result == null) {
      State('username').setText('Impossible de récupérer les informations.');
      return;
    }

    State('username').setText(
      result['username'] as String? ?? 'Invité',
    );
  },

  builder: (_) => [
    .h1('Profil'),
    .p('Chargement...', id: 'username'),
  ],
)
```

Dans cet exemple, un texte de chargement est affiché à l'utilisateur lors de la création initiale de la page. Lorsque la réponse du serveur est reçue, le contenu du composant concerné est mis à jour.

### pageClosed

Elle est exécutée lors de la sortie de la page actuelle pendant les transitions de page gérées par Tutisella! au sein de l'application.

Elle est particulièrement utile pour libérer les ressources que vous avez créées.

```dart
import 'dart:async';
import 'package:tutisella/tutisella.dart';

Timer? timer;

Page clockPage() {
  return Page(
    path: '/clock',

    pageStarted: () {
      timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) {
          State('clock').setText(
            DateTime.now().toString(),
          );
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (_) => [
      .h1('Horloge'),
      .p('Préparation...', id: 'clock'),
    ],
  );
}
```

Lorsque l'utilisateur passe à une autre page, le minuteur est arrêté. Ainsi, des opérations inutiles ne continuent pas d'être exécutées pour une page qui n'est plus affichée.

Lors de la fermeture de l'onglet du navigateur ou du rechargement complet de la page, l'exécution de la fonction `pageClosed` n'est pas garantie. Vous ne devez pas faire reposer les sauvegardes de données critiques uniquement sur cette fonction.

## 9. Événements de page

En plus des fonctions du cycle de vie, vous pouvez également écouter directement les événements générés par le navigateur.

```dart
Page(
  path: '/',

  onResize: (details) {
    print('Largeur de l\'écran : ${Page.info.width}');
  },

  onOnline: (details) {
    print('Connexion Internet établie.');
  },

  onOffline: (details) {
    print('Connexion Internet perdue.');
  },

  builder: (_) => [
    .h1('Accueil'),
  ],
)
```

Les événements de page fréquemment utilisés sont les suivants.

| Événement | Condition de déclenchement |
|---|---|
| `onLoad` | Lorsque le chargement de la page et des ressources associées est terminé |
| `onResize` | Lorsque la taille de la fenêtre du navigateur change |
| `onScroll` | Lorsque le document défile |
| `onFocus` | Lorsque la fenêtre du navigateur obtient le focus |
| `onBlur` | Lorsque la fenêtre du navigateur perd le focus |
| `onOnline` | Lorsque le navigateur passe en ligne |
| `onOffline` | Lorsque le navigateur passe hors ligne |
| `onVisibilityChange` | Lorsque l'état de visibilité du document change |
| `onHashChange` | Lorsque le fragment dans l'URL change |
| `onPopState` | Lorsque l'entrée active dans l'historique du navigateur change |
| `onBeforeUnload` | Lorsque le document est sur le point d'être fermé ou rechargé |

Pour des définitions d'événements plus spécifiques, vous pouvez utiliser les paramètres `windowEvents` et `documentEvents`.

Vous pouvez trouver des informations détaillées sur les principes de fonctionnement des événements du navigateur dans la documentation [MDN Web Events](https://developer.mozilla.org/en-US/docs/Web/Events).

## 10. Accéder aux informations de la page avec Page.info

`Page.info` est une propriété statique qui fournit des informations sur la page actuelle et l'environnement d'exécution.

Vous n'avez pas besoin de créer un nouvel objet `Page` pour accéder à cette propriété.

```dart
final info = Page.info;
```

Par exemple, nous pouvons modifier le contenu de la page en fonction de la largeur d'écran de l'utilisateur.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;

    return [
      .h1('Accueil'),

      if (info.isMobile)
        .p('Vue mobile'),

      if (info.isTablet)
        .p('Vue tablette'),

      if (info.isDesktop)
        .p('Vue bureau'),
    ];
  },
)
```

Tutisella! suit les informations d'écran lues à l'intérieur de `builder`. Lorsque l'une des valeurs concernées change, il déclenche la réévaluation de l'interface.

| Propriété | Description |
|---|---|
| `width`, `height` | Dimensions de la zone d'affichage du navigateur |
| `screenWidth`, `screenHeight` | Dimensions de l'écran |
| `isMobile` | Si la largeur est inférieure à 768 pixels |
| `isTablet` | Si la largeur est comprise entre 768 et 1024 pixels |
| `isDesktop` | Si la largeur est d'au moins 1024 pixels |
| `isBrowser` | Si le code s'exécute dans l'environnement du navigateur |
| `isDebugMode` | Si le mode développement est actif |
| `isStatic` | Si l'on se trouve sur une page générée statiquement |
| `path` | Chemin d'adresse de la page actuelle |
| `queryParameters` | Paramètres de requête URL |
| `seo` | Informations SEO de la page actuelle |

Côté serveur, comme les dimensions réelles de l'écran de l'utilisateur ne sont pas encore connues, les valeurs par défaut 1024×768 sont utilisées. Lorsque le navigateur démarre, les dimensions réelles sont obtenues.

`Page.info` utilise différentes implémentations selon la plateforme.

- [Classe PageInfo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info.dart)
- [Implémentation serveur](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_server.dart)
- [Implémentation navigateur](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_web.dart)

## 11. Cache et préchargement

Tutisella! propose un système de cache optionnel afin d'accélérer les transitions entre les pages.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (_) => [
    .h1('À propos'),
  ],
)
```

Les valeurs par défaut de ces propriétés sont les suivantes.

| Paramètre | Valeur par défaut |
|---|---|
| `cacheEnabled` | `false` |
| `preloadEnabled` | `false` |
| `cacheDuration` | 5 minutes |

### Cache

Lorsque le cache est activé, Tutisella! peut stocker les réponses de page appropriées dans la mémoire du client.

Pour les pages générées côté serveur, les mécanismes `ETag` et `If-None-Match` sont utilisés. Si le contenu n'a pas changé, le serveur peut retourner une réponse `304 Not Modified`.

Ainsi, la retransmission du même contenu HTML peut être évitée.

### Préchargement

Pour précharger une page que l'utilisateur est susceptible de visiter, la méthode suivante peut être utilisée.

```dart
Navigator.preloadPage('/about');
```

Pour que le préchargement fonctionne, les propriétés `cacheEnabled` et `preloadEnabled` de la page cible doivent toutes deux être activées.

Les pages utilisant le système de session ne sont pas mises en cache afin de protéger les données propres à l'utilisateur.

Vous pouvez consulter les détails de ce mécanisme dans les ressources suivantes.

- [Tutisella! Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [Réponses de cache serveur](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | HTTP Caching](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching)

## 12. Pages statiques

Les pages dont le contenu ne change pas fréquemment et qui peuvent être générées de la même manière pour chaque visiteur peuvent être exportées de façon statique.

```dart
Page(
  path: '/about',
  exportStatic: true,
  builder: (_) => [
    .h1('À propos'),
    .p('Informations sur notre équipe.'),
  ],
)
```

Lors de la compilation de production, cette page est exportée vers l'emplacement suivant.

```text
build/static/about/index.html
```

Les pages générées statiquement peuvent également prendre en charge les interactions utilisateur via JavaScript. Toutefois, pour les opérations effectuées côté serveur, un serveur actif séparé est nécessaire.

Les adresses dynamiques telles que `/products/:id` ne peuvent pas être exportées directement de manière statique. Lors de l'exportation statique, l'adresse de la page doit être déterminée à l'avance.

[Voir le code source | StaticExport](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/static_export.dart)

## 13. Que se passe-t-il lorsqu'une page est introuvable ?

Lorsque Tutisella! ne trouve aucune page correspondant à l'adresse visitée, il génère une page 404 par défaut.

Pour concevoir votre propre page d'erreur, vous pouvez définir une Page avec l'adresse `/404`.

```dart
Page notFoundPage() {
  return Page(
    path: '/404',
    seo: const Seo(
      title: 'Page introuvable',
      noIndex: true,
    ),
    builder: (_) => [
      .column(
        mainAlignment: .center,
        crossAlignment: .center,
        gap: .px(12),
        decoration: Decoration(
          minHeight: .vh(100),
        ),
        contents: [
          .h1('404'),
          .p('La page que vous recherchez est introuvable.'),
          .link('/', text: 'Retour à l\'accueil'),
        ],
      ),
    ],
  );
}
```

Il suffit d'ajouter cette page à la fonction `pages()` comme vos autres pages.

```dart
List<Page> pages() => [
  homePage(),
  aboutPage(),
  notFoundPage(),
];
```

Tutisella! utilise cette page pour les adresses non correspondantes et définit le code de statut HTTP sur `404`.

Concernant les adresses dynamiques, il existe un détail important. Lorsque la route `/books/:id` est définie, l'adresse `/books/999` constitue une correspondance de route valide. Toutefois, le framework ne peut pas savoir de lui-même si un livre portant le numéro 999 existe ou non dans la source de données.

Dans de tels cas, il incombe à l'application de vérifier l'existence de l'enregistrement côté serveur et de générer la réponse HTTP appropriée.
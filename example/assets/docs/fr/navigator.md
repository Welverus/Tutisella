# Naviguer avec Navigator !

Dans une application web, les utilisateurs doivent pouvoir se déplacer entre différentes pages. Afficher les détails d'un produit, accéder au tableau de bord après la connexion ou revenir à une page précédemment visitée en sont de bons exemples.

Dans Tutisella!, nous pouvons gérer les transitions entre les pages à l'aide de la classe `Navigator`.

En plus des transitions de page, `Navigator` prend également en charge la gestion de l'historique du navigateur, le préchargement des pages, la mise en cache et la conservation des positions de défilement.

## 1. Qu'est-ce que Navigator ?

`Navigator` est la classe de navigation côté client de Tutisella!.

Comme toutes ses méthodes sont définies de manière statique, tu n'as pas besoin de créer une instance de `Navigator`.

```dart
Navigator.goPage('/about');
```

Cette instruction permet à l'utilisateur d'accéder à l'adresse `/about`.

Par exemple, nous pouvons ouvrir la page de profil lorsqu'un bouton est cliqué.

```dart
Block.button(
  text: 'Voir mon profil',
  onClick: (details) {
    Navigator.goPage('/profile');
  },
)
```

Dans les conditions appropriées, Tutisella! peut générer la page cible sans recharger complètement le document HTML actuel. Il offre ainsi une expérience de navigation similaire à celle d'une SPA (Single Page Application) entre des pages disposant d'adresses indépendantes.

> `Navigator` s'exécute dans l'environnement du navigateur. Pour les redirections HTTP effectuées côté serveur, tu dois utiliser les classes `handle` et `Response`.

[Consulter le code source | Classe Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)

## 2. Méthodes et propriétés de Navigator

Toutes les méthodes et propriétés publiques offertes par la classe `Navigator` figurent dans le tableau ci-dessous.

| Méthode ou propriété | Type de retour | Rôle |
|---|---|---|
| `goPage(path)` | `Future<bool>` | Accède à l'adresse spécifiée. |
| `replacePage(path)` | `Future<bool>` | Remplace l'entrée actuelle de l'historique pour passer à une autre page. |
| `backPage()` | `void` | Recule dans l'historique du navigateur. |
| `forwardPage()` | `void` | Avance dans l'historique du navigateur. |
| `reloadPage()` | `Future<bool>` | Recharge la page actuelle avec son contenu à jour. |
| `preloadPage(path)` | `Future<bool>` | Tente de précharger la page cible. |
| `clearPageCache()` | `void` | Vide le cache des pages. |
| `isNavigating` | `bool` | Indique s'il existe une requête de navigation interne en cours. |
| `cacheCount` | `int` | Renvoie le nombre de pages valides actuellement présentes dans le cache. |

## 3. Changer de page avec GoPage

La méthode `goPage()` est utilisée pour naviguer vers l'adresse spécifiée.

Préparons une application simple composée de deux pages différentes.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Accueil'),

      Block.button(
        text: 'À propos',
        onClick: (details) {
          Navigator.goPage('/about');
        },
      ),
    ],
  ),

  Page(
    path: '/about',
    builder: (data) => [
      Block.h1('À propos'),

      Block.button(
        text: 'Retour à l\'accueil',
        onClick: (details) {
          Navigator.goPage('/');
        },
      ),
    ],
  ),
];
```

Lorsque l'utilisateur clique sur le bouton À propos, l'adresse du navigateur passe à `/about` et le contenu de la page correspondante s'affiche.

### Utilisation asynchrone

La méthode `goPage()` renvoie un `Future<bool>`.

```dart
Block.button(
  text: 'Aller sur mon profil',
  onClick: (details) async {
    final result = await Navigator.goPage('/profile');

    if (!result) {
      print('La transition de page n\'a pas pu être effectuée.');
    }
  },
)
```

Lorsque la requête de transition est annulée ou ne peut pas être traitée, la valeur `false` peut être renvoyée.

La valeur `true` indique que l'opération de navigation a été effectuée ou qu'elle a été déléguée au mécanisme de navigation standard du navigateur. Cela ne garantit pas nécessairement que le serveur cible ait renvoyé une réponse HTTP réussie.

### Naviguer vers des adresses externes

`goPage()` peut également être utilisé pour accéder à un autre site web.

```dart
Navigator.goPage(
  'https://github.com/Welverus/Tutisella',
);
```

Pour les adresses HTTP et HTTPS externes, le mécanisme de navigation standard du navigateur est utilisé.

## 4. ReplacePage et l'historique du navigateur

La principale différence entre les méthodes `goPage()` et `replacePage()` réside dans la façon dont elles gèrent l'historique du navigateur.

Imaginons qu'un utilisateur visite successivement les pages suivantes.

```text
Accueil → Connexion → Tableau de bord
```

Si, après une connexion réussie de l'utilisateur, nous exécutons l'instruction suivante :

```dart
Navigator.goPage('/dashboard');
```

L'historique du navigateur se présentera comme suit.

```text
/
└── /login
    └── /dashboard
```

Lorsque l'utilisateur appuiera sur le bouton retour du navigateur, il reviendra à l'adresse `/login`.

En revanche, après la connexion, nous pouvons utiliser la méthode suivante.

```dart
Navigator.replacePage('/dashboard');
```

Dans ce cas, l'entrée `/login` actuelle est remplacée par `/dashboard`.

```text
/
└── /dashboard
```

Lorsque l'utilisateur appuie sur le bouton retour, il revient à la page d'accueil.

| Utilisation | Comportement dans l'historique du navigateur |
|---|---|
| `goPage('/profile')` | Crée une nouvelle entrée lors du passage à une autre adresse. |
| `replacePage('/profile')` | Remplace l'entrée actuelle. |

`replacePage()` est particulièrement utile dans les situations suivantes.

- Passer au tableau de bord après une connexion réussie.
- Ouvrir la page de profil une fois l'inscription terminée.
- Quitter un écran de chargement temporaire.
- Éviter la création d'entrées inutiles dans l'historique lorsque les filtres de recherche changent.

Ces opérations sont effectuées via le mécanisme History API du navigateur.

- [MDN | History.pushState](https://developer.mozilla.org/en-US/docs/Web/API/History/pushState)
- [MDN | History.replaceState](https://developer.mozilla.org/en-US/docs/Web/API/History/replaceState)

## 5. Se déplacer dans l'historique du navigateur

### BackPage

Permet de revenir à l'entrée précédente dans l'historique du navigateur.

```dart
Block.button(
  text: 'Retour',
  onClick: (details) {
    Navigator.backPage();
  },
)
```

### ForwardPage

Permet d'avancer vers l'entrée suivante dans l'historique du navigateur.

```dart
Block.button(
  text: 'Avancer',
  onClick: (details) {
    Navigator.forwardPage();
  },
)
```

Imaginons que nous disposions de l'historique de navigation suivant.

```text
Accueil → Livres → Détails du livre
```

Si nous appelons `backPage()` depuis la page des détails du livre, nous revenons à la page des livres.

```text
Accueil → [Livres] → Détails du livre
```

Ensuite, si nous appelons `forwardPage()`, nous accédons à nouveau aux détails du livre.

```text
Accueil → Livres → [Détails du livre]
```

Ces méthodes utilisent l'historique propre au navigateur. Par conséquent, l'historique de l'utilisateur peut également contenir des sites web extérieurs à l'application.

Si tu veux t'assurer que l'utilisateur atteigne une page précise, tu dois indiquer explicitement son adresse via `goPage()` ou `replacePage()`.

## 6. Actualiser la page avec ReloadPage

Pour récupérer le contenu à jour de la page actuelle, tu peux utiliser la méthode `reloadPage()`.

```dart
Block.button(
  text: 'Actualiser',
  onClick: (details) async {
    await Navigator.reloadPage();
  },
)
```

Lors du rechargement de l'adresse actuelle, cette méthode n'utilise pas la copie présente dans le cache des pages de Tutisella! et n'ajoute pas de nouvelle entrée à l'historique du navigateur.

Elle est particulièrement utile lorsqu'il faut récupérer à nouveau des données modifiées côté serveur.

### Différence entre ReloadPage et setState

Les deux approches peuvent entraîner une modification du contenu affiché. Toutefois, leurs principes de fonctionnement sont différents.

| Fonctionnalité | `setState()` | `Navigator.reloadPage()` |
|---|---|---|
| Réévalue l'interface actuelle | Oui | Oui |
| Demande le contenu à jour au serveur | Non | Oui |
| Conserve l'adresse actuelle | Oui | Oui |
| Crée une nouvelle entrée d'historique | Non | Non |
| Exécute le cycle de vie de transition de page | Non | Oui lors d'une actualisation interne |

Par exemple, tu peux utiliser `setState()` lorsque tu modifies la valeur d'un compteur, et `reloadPage()` lorsque tu souhaites récupérer une liste de produits mise à jour sur le serveur.

## 7. Naviguer entre des pages dynamiques

Les adresses de pages dynamiques de Tutisella! sont prises en charge par `Navigator`.

Définissons une page de détails d'un livre.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      Block.h1('Détails du livre'),
      Block.p('Numéro du livre : $id'),
    ];
  },
)
```

Nous pouvons ensuite accéder à la page du livre souhaité.

```dart
Navigator.goPage('/books/42');
```

Dans ce cas, `routeParams` contient les données suivantes.

```json
{
  "id": "42"
}
```

Dans une véritable application, nous pouvons construire l'adresse à partir de variables.

```dart
Block bookButton(String id, String title) {
  return Block.button(
    text: title,
    onClick: (details) {
      Navigator.goPage('/books/${Uri.encodeComponent(id)}');
    },
  );
}
```

Nous pouvons utiliser la fonction que nous avons créée pour différents livres.

```dart
Page(
  path: '/books',
  builder: (data) => [
    bookButton('42', 'Çalıkuşu'),
    bookButton('43', 'İnce Memed'),
    bookButton('44', 'Kürk Mantolu Madonna'),
  ],
)
```

Ainsi, avec une seule définition dynamique de `Page`, nous pouvons naviguer entre les pages de différents livres.

### Paramètres de requête

Il est également possible d'envoyer des paramètres supplémentaires via l'URL lors de la navigation.

```dart
Navigator.goPage('/search?q=dart&page=2');
```

Lorsque tu construis une adresse à partir de valeurs saisies par l'utilisateur, tu peux utiliser la classe `Uri` de Dart.

```dart
final url = Uri(
  path: '/search',
  queryParameters: {
    'q': 'Programmation Dart',
    'page': '2',
  },
);

Navigator.goPage(url.toString());
```

La classe `Uri` effectue l'encodage URL nécessaire pour les espaces et les caractères spéciaux.

Côté serveur, tu peux accéder à ces paramètres dans `handle` via `request.url.queryParameters`.

## 8. Accéder à une section précise dans une page

La partie située après le caractère `#` dans une URL est appelée **fragment**.

En utilisant un fragment, nous pouvons atteindre un élément HTML précis à l'intérieur d'une page.

```dart
Page(
  path: '/article',
  builder: (data) => [
    Block.h1('Programmation Dart'),

    Block.button(
      text: 'Aller aux commentaires',
      onClick: (details) {
        Navigator.goPage('/article#comments');
      },
    ),

    Block.p('Contenu de l\'article...'),

    Block.h2(
      'Commentaires',
      id: 'comments',
    ),
  ],
)
```

Lorsque l'utilisateur clique sur le bouton, Tutisella! trouve l'élément portant l'identifiant `comments` et fait défiler la page jusqu'à le rendre visible.

Lorsque la seule différence entre l'adresse actuelle et l'adresse cible est le fragment, Tutisella! peut effectuer cette opération sans redemander le contenu HTML de la page.

```dart
Navigator.goPage('#comments');
```

Cette fonctionnalité est particulièrement utile sur les longues pages de documentation, dans les articles et dans les tables des matières.

## 9. Relation entre Block.link et Navigator

Tu n'as pas toujours besoin de définir un bouton et une fonction `onClick` pour passer à une page.

Tutisella! fournit pour cela un composant de lien prêt à l'emploi.

```dart
Block.link(
  '/about',
  text: 'À propos',
)
```

Ce composant génère un élément `a` côté HTML.

```html
<a href="/about" data-tutisella-navigate="1">
  À propos
</a>
```

L'attribut `data-tutisella-navigate` indique que le lien peut être géré par le système de navigation de Tutisella! lorsque les conditions sont réunies.

Lorsque l'utilisateur clique sur le lien, Tutisella! évalue l'adresse cible et, s'il existe une page interne correspondante dans l'application, effectue la transition via `Navigator.goPage()`.

### Utiliser le comportement standard du navigateur

Si tu veux qu'un lien soit géré directement par le navigateur, tu peux utiliser le paramètre `native`.

```dart
Block.link(
  '/about',
  text: 'À propos',
  native: true,
)
```

### Ouvrir dans un nouvel onglet

```dart
Block.link(
  'https://github.com/Welverus/Tutisella',
  text: 'Voir sur GitHub',
  target: '_blank',
)
```

Lorsque `target: '_blank'` est utilisé, Tutisella! ajoute également par défaut l'attribut `rel="noopener noreferrer"`.

### Créer un menu de navigation

Nous pouvons regrouper plusieurs liens à l'intérieur de `Block.nav()`.

```dart
Block.nav(
  label: 'Menu principal',
  contents: [
    Block.link('/', text: 'Accueil'),
    Block.link('/books', text: 'Livres'),
    Block.link('/about', text: 'À propos'),
    Block.link('/contact', text: 'Contact'),
  ],
)
```

Utiliser `Block.link()` pour les liens de page classiques préserve les fonctionnalités intégrées du navigateur, comme la copie du lien et l'ouverture dans un nouvel onglet.

En revanche, lorsque tu souhaites changer de page de manière programmatique à la suite d'une opération, tu peux utiliser les méthodes de `Navigator`.

[Consulter le code source | Navigation et Block.link](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 10. Cache des pages

Imaginons une application dans laquelle un utilisateur visite à plusieurs reprises les mêmes pages.

Transférer à nouveau le même contenu HTML à chaque transition peut augmenter le trafic réseau. Tutisella! propose un mécanisme de cache qui permet de réduire ce coût en conservant les contenus de page éligibles dans la mémoire du client.

Le comportement du cache peut être configuré séparément pour chaque page.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (data) => [
    Block.h1('À propos'),
    Block.p('Informations sur notre entreprise.'),
  ],
)
```

| Paramètre | Valeur par défaut | Rôle |
|---|---|---|
| `cacheEnabled` | `false` | Autorise la mise en cache de la page. |
| `cacheDuration` | 5 minutes | Définit la durée pendant laquelle la page peut être conservée en cache. |
| `preloadEnabled` | `false` | Autorise le préchargement de la page. |

### Comment fonctionne le cache ?

Pour les pages générées par le serveur et autorisées à être mises en cache, Tutisella! s'appuie sur le mécanisme `ETag` de HTTP.

Le serveur génère une valeur `ETag` à partir de l'empreinte SHA-256 du contenu HTML qu'il produit.

Lorsque l'utilisateur visite à nouveau la même page, le client envoie au serveur l'information de validation du contenu en cache.

```http
If-None-Match: "abc123"
```

Si le contenu n'a pas changé, le serveur peut répondre avec le code d'état suivant.

```http
304 Not Modified
```

Dans ce cas, le client utilise le contenu HTML qu'il avait précédemment enregistré.

Si le contenu a changé, le serveur envoie le document HTML à jour et le cache est renouvelé.

```text
Requête de page
     │
     ▼
Entrée présente dans le cache ?
     │
     ├── Non → Récupérer le contenu HTML
     │
     └── Oui → Valider auprès du serveur
                    │
                    ├── 304 → Utiliser le contenu en cache
                    │
                    └── 200 → Utiliser le nouveau contenu
```

Ainsi, l'activation du cache ne signifie pas toujours la suppression de la requête HTTP. Elle permet d'éviter le retransfert du même document HTML tout en vérifiant l'actualité du contenu.

### Connaître le nombre de pages dans le cache

```dart
final count = Navigator.cacheCount;

print('Il y a $count pages dans le cache.');
```

### Vider le cache

```dart
Navigator.clearPageCache();
```

Cette opération vide le cache de navigation de Tutisella! et annule les opérations de préchargement en cours.

L'historique du navigateur, les données IndexedDB et les autres espaces de stockage ne sont pas affectés par cette opération.

### Limites du cache

Dans l'implémentation actuelle de Navigator, certaines limites supérieures sont appliquées afin de maîtriser la consommation de mémoire.

| Caractéristique | Limite maximale |
|---|---|
| Nombre de pages en cache | 12 |
| Longueur totale du HTML | 2 097 152 caractères |
| Longueur HTML d'une seule page | 524 288 caractères |
| Durée de mise en cache | 30 minutes |
| Préchargements simultanés | 2 |

Les réponses du serveur utilisant des informations de session ainsi que les réponses comportant l'en-tête `Cache-Control: no-store` ne sont pas placées dans le cache de navigation.

- [Consulter le code source | Mécanisme de cache de Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [Consulter le code source | NavigationResponse](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | ETag](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/ETag)

## 11. Précharger les pages avec PreloadPage

Le préchargement, ou **preloading** en anglais, consiste à préparer le contenu d'une page que l'utilisateur est susceptible de visiter avant même qu'il ne s'y rende.

Imaginons qu'un utilisateur consultant une liste de livres ait de fortes chances d'accéder aux détails d'un livre.

Commençons par activer les fonctionnalités nécessaires sur la page cible.

```dart
Page(
  path: '/books/:id',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  builder: (data) {
    final id = data['routeParams']['id'];

    return [
      Block.h1('Détails du livre'),
      Block.p('Numéro du livre : $id'),
    ];
  },
)
```

Nous pouvons désormais tenter de précharger la page correspondante.

```dart
final result = await Navigator.preloadPage('/books/42');

if (result) {
  print('La page du livre est prête dans le cache.');
}
```

Cette opération ne modifie ni la page sur laquelle se trouve l'utilisateur ni l'historique du navigateur.

### Préchargement automatique avec les mouvements de la souris

Tutisella! prend en charge le préchargement automatique sur les liens `Block.link()` éligibles.

```dart
Block.link(
  '/books/42',
  text: 'Çalıkuşu',
)
```

Lorsque l'utilisateur place le curseur de la souris sur le lien, Tutisella! vérifie les paramètres de préchargement de la page cible.

Lorsque le pointeur reste sur le lien pendant environ 100 millisecondes, l'opération de préchargement peut être déclenchée.

Grâce à ce comportement, le contenu de la page cible commence à être préparé avant même que l'utilisateur ne clique sur le lien.

Pour que le préchargement fonctionne, les conditions suivantes doivent être remplies sur la page cible.

```dart
cacheEnabled: true,
preloadEnabled: true,
```

De plus, la durée de mise en cache doit être supérieure à zéro et la réponse du serveur doit pouvoir être mise en cache.

Précharger chaque lien peut générer un trafic réseau inutile. Il est plus efficace d'utiliser cette fonctionnalité sur les pages ayant une forte probabilité d'être visitées.

[Consulter le code source | Algorithme de préchargement](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L423-L470)

## 12. Contrôler l'état de transition avec IsNavigating

Lorsqu'une transition de page est en cours, tu peux vouloir empêcher l'utilisateur de déclencher une nouvelle transition.

La propriété `isNavigating` peut être utilisée à cette fin.

```dart
Block.button(
  text: 'Voir les livres',
  onClick: (details) async {
    if (Navigator.isNavigating) return;

    await Navigator.goPage('/books');
  },
)
```

Dans cet exemple, nous avons empêché le lancement d'une nouvelle opération lorsqu'une requête de navigation est déjà en cours.

Tutisella! gère également en interne les requêtes de navigation simultanées. Lorsqu'une nouvelle opération de navigation est lancée, une requête de transition interne précédente encore en cours peut être annulée.

Ce mécanisme permet d'éviter qu'une requête lancée plus tôt mais terminée tardivement n'écrase la dernière page choisie par l'utilisateur.

## 13. Cycle de vie des pages et navigation

Dans Tutisella!, nous pouvons utiliser deux fonctions importantes du cycle de vie appartenant à la classe `Page` lors des transitions de page.

- `pageStarted`
- `pageClosed`

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('La page de profil a démarré.');
  },

  pageClosed: () {
    print('Page de profil quittée.');
  },

  builder: (data) => [
    Block.h1('Profil'),
  ],
)
```

`pageStarted` est exécutée une fois que la page a été préparée côté client.

`pageClosed`, quant à elle, est exécutée lorsque l'utilisateur quitte la page actuelle lors d'un changement de page interne géré par Tutisella!.

Par exemple, nous pouvons créer un minuteur qui récupère des données à intervalles réguliers.

```dart
import 'dart:async';

import 'package:tutisella/tutisella.dart';

Timer? timer;

Page dashboardPage() {
  return Page(
    path: '/dashboard',

    pageStarted: () {
      timer?.cancel();

      timer = Timer.periodic(
        const Duration(seconds: 10),
        (_) {
          print('Vérification des données en cours.');
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (data) => [
      Block.h1('Tableau de bord'),
    ],
  );
}
```

Lorsque l'utilisateur accède au tableau de bord, le minuteur démarre. Lorsqu'il navigue vers une autre page via une transition interne à l'application, le minuteur est arrêté.

Dans des situations telles que la fermeture de l'onglet du navigateur ou la navigation vers un site web externe, l'exécution de la fonction `pageClosed` n'est pas garantie.

## 14. Comment fonctionne Navigator en arrière-plan ?

Lorsqu'une transition d'une page à une autre est effectuée dans Tutisella!, plusieurs opérations sont exécutées côté client.

Imaginons par exemple que nous appelions la méthode suivante.

```dart
await Navigator.goPage('/books/42');
```

Tutisella! évalue d'abord l'adresse cible ainsi que les pages enregistrées dans l'application.

Lorsqu'une page adaptée à une transition interne à l'application est trouvée, les opérations suivantes sont généralement exécutées.

```text
Navigator.goPage('/books/42')
           │
           ▼
   Valider l'adresse cible
           │
           ▼
   Trouver la page enregistrée
           │
           ▼
   Évaluer le cache
           │
           ▼
   Récupérer le contenu de la page
           │
           ▼
   Valider le document HTML
           │
           ▼
   Mettre à jour l'historique du navigateur
           │
           ▼
   Nettoyer l'état de la page précédente
           │
           ▼
       pageClosed()
           │
           ▼
   Insérer le nouveau contenu HTML
           │
           ▼
   Créer les liaisons Block et d'événements
           │
           ▼
   Ajuster la position de défilement
           │
           ▼
       pageStarted()
```

Pendant la transition, les écouteurs d'événements de la page précédente, les modifications temporaires de State, les fenêtres modales ouvertes, les notifications et les animations en cours sont nettoyés.

Lors de la création du nouveau contenu HTML de la page, le titre du document, les balises meta et les données de la page sont également mis à jour.

### Toutes les transitions ont-elles lieu à l'intérieur de l'application ?

Dans certaines situations, Tutisella! recourt au mécanisme standard de chargement de page du navigateur.

Par exemple :

- Si l'adresse cible ne correspond à aucune page enregistrée,
- Si la page cible appartient à une autre compilation de l'application,
- S'il existe des fichiers JavaScript ou de style incompatibles entre les pages,
- Si la structure de document HTML attendue ne peut pas être obtenue depuis le serveur,
- Si l'adresse cible appartient à un site web externe.

Ces vérifications permettent d'éviter qu'un document HTML incompatible avec l'application actuelle ne soit inséré dans l'interface en cours d'exécution.

### Conservation de la position de défilement

Imaginons que tu aies fait défiler une longue liste de livres jusqu'au milieu et que tu sois entré dans les détails d'un livre.

Revenir tout en haut de la liste lors du retour en arrière pourrait nuire à l'expérience utilisateur.

Tutisella! enregistre les positions de défilement horizontales et verticales associées aux entrées de l'historique du navigateur. Lors d'un retour en arrière ou d'une avancée dans l'historique, il tente de restaurer la position enregistrée.

Dans l'implémentation actuelle, les positions de défilement sont conservées pour un maximum de 50 entrées d'historique.

- [Consulter le code source | Algorithme de transition de page](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L559-L706)
- [Consulter le code source | Événements du navigateur et gestion de l'historique](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L728-L844)
- [MDN | Travailler avec l'API History](https://developer.mozilla.org/en-US/docs/Web/API/History_API/Working_with_the_History_API)

## Résumé

Lors de la mise en œuvre de la navigation dans Tutisella!, tu peux choisir la méthode adaptée à ton besoin.

| Opération à effectuer | Utilisation |
|---|---|
| Aller vers une autre page | `Navigator.goPage('/about')` |
| Remplacer l'entrée actuelle de l'historique | `Navigator.replacePage('/about')` |
| Reculer dans l'historique | `Navigator.backPage()` |
| Avancer dans l'historique | `Navigator.forwardPage()` |
| Actualiser la page actuelle | `Navigator.reloadPage()` |
| Précharger une page | `Navigator.preloadPage('/about')` |
| Vider le cache des pages | `Navigator.clearPageCache()` |
| Connaître l'état de navigation | `Navigator.isNavigating` |
| Connaître le nombre de pages en cache | `Navigator.cacheCount` |
| Aller à un élément HTML précis | `Navigator.goPage('#comments')` |
| Créer un lien standard | `Block.link('/about')` |
| Utiliser la navigation native du navigateur | `Block.link('/about', native: true)` |

La classe `Navigator` gère la navigation interne à l'application en combinant la structure de page générée côté serveur de Tutisella! avec les mécanismes d'historique, de cache et de DOM du navigateur.
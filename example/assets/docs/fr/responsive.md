# Design réactif

Lorsqu'une application web est conçue uniquement pour un grand écran d'ordinateur, les utilisateurs sur téléphone ou tablette se retrouvent face à des textes qui débordent et à des menus cassés.

Tutisella! propose à la fois l'unité de mesure `pxResponsive` et la structure réactive `Page.info` pour que tu puisses gérer la taille de l'appareil sans écrire de requêtes média CSS supplémentaires.

## 1. Comment les points de rupture d'écran sont-ils définis ?

Tutisella! examine la largeur du navigateur (`window.innerWidth`) et classe le type d'appareil en trois groupes.

| Propriété | Condition (navigateur) | Valeur par défaut serveur |
|---|---|---|
| `Page.info.isMobile` | `width < 768` | `false` |
| `Page.info.isTablet` | `width >= 768` et `width < 1024` | `false` |
| `Page.info.isDesktop` | `width >= 1024` | `true` |

Par ailleurs, les informations d'orientation et de tactile peuvent également être lues.

```dart
final info = Page.info;
if (info.isPortrait) {
  print('Écran vertical : ${info.width}x${info.height}');
}
```

## 2. Mesure réactive en une ligne avec pxResponsive

Toutes les classes CSS basées sur les pixels comme `Margin`, `Padding`, `Width`, `Height`, `FontSize` et `Gap` prennent en charge le constructeur `.pxResponsive(...)`.

```dart
Block.column(
  decoration: Decoration(
    width: .pxResponsive(
      isDesktop: 960,
      isTablet: 680,
      isMobile: 340,
    ),
    padding: .pxResponsive(
      isDesktop: 32,
      isMobile: 16,
    ),
    gap: .pxResponsive(
      isDesktop: 24,
      isTablet: 16,
      isMobile: 12,
    ),
  ),
  contents: [
    .h1(
      'Titre réactif',
      decoration: Decoration(
        fontSize: .pxResponsive(isDesktop: 48, isTablet: 36, isMobile: 26),
      ),
    ),
    .p('Les dimensions sont automatiquement mises à jour lorsque la taille de l\'écran change.'),
  ],
)
```

### Ordre d'héritage des valeurs

Tu n'es pas obligé de fournir les trois paramètres. Si aucune valeur n'est donnée pour un appareil, Tutisella! utilise une autre valeur selon un ordre de priorité défini, et renvoie `0` si aucune n'est fournie.

| Appareil actif | Ordre de recherche |
|---|---|
| Mobile (`isMobile`) | `isMobile` -> `isTablet` -> `isDesktop` -> `0` |
| Tablette (`isTablet`) | `isTablet` -> `isMobile` -> `isDesktop` -> `0` |
| Bureau (`isDesktop`) | `isDesktop` -> `isTablet` -> `isMobile` -> `0` |

Par exemple, si tu ne fournis que `isDesktop: 32` et `isMobile: 16`, sur tablette `isTablet` est d'abord recherché ; comme il est vide, il prend la valeur de `isMobile` (`16`). Si tu ne fournis que `isMobile: 12`, la valeur `12` est utilisée sur tous les appareils.

## 3. Modifier la disposition avec Page.info

Tu peux modifier non seulement les dimensions, mais aussi directement la structure des composants selon la largeur de l'écran. Disposer les cartes côte à côte (`row`) sur ordinateur et les empiler l'une sous l'autre (`column`) sur mobile en est l'exemple le plus courant.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;
    final items = [
      _kart('Installation rapide'),
      _kart('Langage unique Dart'),
      _kart('SEO automatique'),
    ];
    if (info.isMobile) {
      return [
        .column(gap: .px(12), contents: items),
      ];
    }
    return [
      .row(mainAlignment: .center, gap: .px(20), contents: items),
    ];
  },
)
```

> Dès que `Page.info` est lu dans `builder`, Tutisella! enregistre cette dépendance. Lorsque la fenêtre du navigateur est redimensionnée (`resize` ou `orientationchange`), la page est automatiquement redessinée.

## 4. Toutes les propriétés Page.info disponibles

| Propriété | Type | Description |
|---|---|---|
| `width` / `height` | `int` | Largeur et hauteur de la zone d'affichage en pixels. |
| `screenWidth` / `screenHeight` | `int` | Largeur et hauteur de l'écran physique de l'appareil. |
| `devicePixelRatio` | `double` | Ratio de densité de pixels de l'écran. |
| `isMobile` / `isTablet` / `isDesktop` | `bool` | Classe d'appareil selon la largeur de l'écran. |
| `isLandscape` / `isPortrait` | `bool` | Orientation horizontale ou verticale de l'écran. |
| `isTouch` | `bool` | Indique si l'appareil prend en charge la saisie tactile. |
| `prefersDarkMode` | `bool` | Préférence de l'utilisateur pour le mode sombre. |
| `prefersReducedMotion` | `bool` | Préférence de mouvement réduit. |
| `isOnline` / `isVisible` / `isFocused` | `bool` | Connexion réseau, visibilité de l'onglet et état du focus. |

## 5. Comportement serveur et client

Lors de la génération de la première réponse HTML sur le serveur, la largeur réelle de l'écran du navigateur n'est pas encore connue. C'est pourquoi, côté serveur, `Page.info` fonctionne avec des valeurs par défaut (`width: 1024`, `height: 768`, `isDesktop: true`).

Lorsque la page s'ouvre dans le navigateur, le client mesure la largeur réelle de l'écran. Si la taille du navigateur diffère du premier rendu, l'interface est rapidement mise à jour.

> Utiliser des mesures flexibles comme `.percent(90)`, `maxWidth: .px(500)` ou `.pxResponsive(...)` au lieu d'effectuer de grands calculs fixes en pixels sur le serveur réduit au minimum le saut visuel à l'ouverture initiale.

## 6. Erreurs fréquentes

**J'ai réduit la fenêtre, mais `Page.info.isMobile` n'a pas changé.**
Au lieu de stocker la valeur `Page.info` dans une variable globale en dehors de la page, lis-la fraîchement à l'intérieur de la fonction `builder` ou `schema`.

**L'interface mobile n'est pas dessinée côté serveur.**
Comme la largeur d'écran est inconnue lors de la requête serveur, le premier HTML est toujours généré avec les paramètres par défaut du bureau ; une fois chargé, le client passe à la taille réelle de l'appareil.

**Je n'ai pas pu passer une valeur en pourcentage dans `pxResponsive`.**
`pxResponsive` est conçu uniquement pour les valeurs en pixels. Pour les pourcentages ou les unités de fenêtre, utilise `.percent(...)`, `.vw(...)` ou l'approche `Page.info.isMobile ? .percent(90) : .px(500)`.

## Résumé

| Besoin | Utiliser |
|---|---|
| Donner une mesure en pixels selon l'appareil | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| Dessiner une arborescence de blocs différente sur mobile | `if (Page.info.isMobile)` |
| Obtenir la largeur en temps réel | `Page.info.width` |
| Vérifier le mode sombre du système | `Page.info.prefersDarkMode` |
| Vérifier la sensibilité au mouvement | `Page.info.prefersReducedMotion` |
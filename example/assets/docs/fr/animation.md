# Classe d'animation

Lorsque les utilisateurs remarquent qu'une interface change, une transition fluide plutôt qu'un changement brusque offre une expérience à la fois agréable et claire. Un menu qui s'ouvre, une alerte qui disparaît ou une carte qui glisse en sont de bons exemples.

Tutisella! utilise le système d'animation natif du navigateur pour ce type de mouvements. Aucune bibliothèque supplémentaire n'est nécessaire. L'ensemble du système d'animation repose sur deux couches.

| Couche | Quand l'utiliser ? |
|---|---|
| Blocs animés | Lorsque vous souhaitez que l'interface effectue une transition fluide quand une valeur change. |
| Fonction `animate()` | Lorsque vous souhaitez animer un bloc image par image manuellement. |

Les deux couches utilisent la classe `Motion`. Découvrons-la d'abord.

> Les effets de particules et la physique sont expliqués dans la section [Programmation de jeux](/docs/game). Cette page se concentre sur les animations d'interface.

## 1. La classe Motion

`Motion` détermine la durée d'un mouvement ainsi que la manière dont il accélère et ralentit.

```dart
const Motion(
  duration: Duration(milliseconds: 300),
  easing: 'ease-in-out',
)
```

| Paramètre | Type | Description |
|---|---|---|
| `duration` | `Duration` | Durée du mouvement. La valeur par défaut est de 300 millisecondes. |
| `easing` | `String` | Courbe d'accélération. Peut être n'importe quelle courbe CSS. |

### Mouvements prédéfinis

Dans la plupart des cas, vous n'avez pas besoin d'écrire la courbe vous-même.

| Mouvement | Durée | Description |
|---|---|---|
| `Motion()` | 300 ms | Transition polyvalente, douce au début et à la fin. |
| `Motion.linear()` | 300 ms | Progresse à vitesse constante. |
| `Motion.smooth()` | 300 ms | Identique à `Motion()`. |
| `Motion.fast()` | 200 ms | Démarre rapidement, se termine en douceur. |
| `Motion.easeIn()` | 300 ms | Démarre lentement. |
| `Motion.easeOut()` | 300 ms | Se termine lentement. |
| `Motion.spring()` | environ 700 ms | S'arrête en oscillant légèrement comme un ressort. |
| `Motion.elastic()` | environ 700 ms | Mouvement de ressort marqué. |
| `Motion.bounce()` | environ 750 ms | S'arrête en rebondissant. |

Vous pouvez modifier la durée des mouvements prédéfinis.

```dart
Motion.fast(duration: Duration(milliseconds: 120))
```

### Ressort, élasticité et rebond

Ces trois mouvements prennent une vitesse et une intensité au lieu d'une durée.

```dart
Motion.spring(speed: 1.5, bounce: 0.5)
Motion.elastic(speed: 1)
Motion.bounce(speed: 1, strength: 0.8)
```

| Paramètre | Plage | Description |
|---|---|---|
| `speed` | 0.1 à 10 | Plus la valeur est élevée, plus le mouvement est court. |
| `bounce` | 0 à 1 | Détermine l'amplitude d'oscillation du ressort. |
| `strength` | 0 à 1 | Détermine la force du rebond. |

Les valeurs en dehors de la plage sont automatiquement bornées.

### Écrire votre propre courbe

Vous pouvez fournir directement une courbe CSS.

```dart
Motion.custom(
  easing: 'cubic-bezier(0.2, 0, 0, 1)',
  duration: Duration(milliseconds: 400),
)
```

Vous pouvez également définir la courbe sous forme de fonction Dart. `Motion.sampled` échantillonne votre fonction à intervalles réguliers et la convertit en une courbe compréhensible par le navigateur.

```dart
Motion.sampled(
  duration: Duration(milliseconds: 500),
  curve: (t) => t * t,
)
```

`t` représente la progression du mouvement. Il prend une valeur comprise entre 0 et 1. Le paramètre `samples` définit le nombre d'échantillons. La valeur par défaut est 48 et reste comprise entre 2 et 120.

## 2. Blocs animés

C'est la méthode la plus simple. Vous modifiez une valeur et Tutisella! se charge de la transition.

```dart
import 'package:tutisella/tutisella.dart';

bool visible = true;

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(16),
          contents: [
            .animatedOpacity(
              opacity: visible ? 1 : 0,
              motion: Motion.smooth(),
              content: .h1('Bonjour !'),
            ),
            .button(
              text: 'Afficher / Masquer',
              onClick: (details) {
                visible = !visible;
                setState();
              },
            ),
          ],
        ),
      ];
    },
  ),
];
```

Lorsque l'utilisateur clique sur le bouton, la valeur de `visible` change et `setState()` réévalue l'interface. Le titre ne disparaît pas brusquement : il s'estompe progressivement pendant 300 millisecondes.

Les blocs animés enveloppent leur contenu dans un `div` et définissent une transition sur la propriété CSS correspondante. Vous pouvez donc placer n'importe quel autre bloc à l'intérieur.

### Paramètres communs

Tous les blocs animés partagent des paramètres communs.

| Paramètre | Description |
|---|---|
| `id` | Identifiant du bloc. Facultatif. |
| `content` | Contenu à animer. Obligatoire. |
| `motion` | Durée et courbe de la transition. La valeur par défaut est `Motion()`. |

### Liste des blocs

| Bloc | Propriété modifiée | Paramètres spécifiques |
|---|---|---|
| `animatedOpacity` | Opacité | `opacity` (entre 0 et 1) |
| `animatedScale` | Échelle | `scale`, `origin` |
| `animatedRotation` | Rotation | `turns` (nombre de tours complets), `origin` |
| `animatedSlide` | Glissement | `x`, `y` (en pixels) |
| `animatedPadding` | Marge intérieure | `padding`, `top`, `right`, `bottom`, `left` |
| `animatedContainer` | Plusieurs propriétés CSS | `decoration`, `properties` |
| `animatedPositioned` | Position et taille | `left`, `right`, `top`, `bottom`, `width`, `height` |
| `animatedAlign` | Alignement | `x`, `y` (entre -1 et 1), `decoration` |
| `animatedSwitcher` | Changement de contenu | `switchKey` |
| `animatedSize` | Taille | `animateWidth` |
| `animatedCrossFade` | Transition entre deux contenus | `showSecond`, `first`, `second` |

Voici quelques exemples.

```dart
.animatedScale(
  scale: hovered ? 1.2 : 1,
  motion: Motion.spring(),
  content: .p('Agrandis-moi'),
)
```

```dart
.animatedRotation(
  turns: opened ? 0.5 : 0,
  content: .span('▼'),
)
```

```dart
.animatedSlide(
  x: 0,
  y: shown ? 0 : 40,
  motion: Motion.easeOut(),
  content: .p('Arrive par le bas'),
)
```

La valeur de `turns` correspond au nombre de tours complets. 0.5 signifie un demi-tour, soit 180 degrés.

### animatedContainer

Ce bloc reçoit un `Decoration` et applique une transition fluide aux propriétés CSS qui changent.

```dart
.animatedContainer(
  decoration: Decoration(
    width: .px(selected ? 200 : 100),
    height: .px(100),
    backgroundColor: selected ? Colors.turquoise : Color(0x444444),
  ),
  motion: Motion.smooth(),
  content: .p('Boîte'),
)
```

Par défaut, la largeur, la hauteur, les couleurs, la bordure, l'ombre, les marges, l'opacité et les propriétés de transformation sont suivies. Si vous ne souhaitez suivre que certaines propriétés, utilisez le paramètre `properties`.

```dart
.animatedContainer(
  properties: ['background-color'],
  decoration: Decoration(
    backgroundColor: active ? Colors.turquoise : Color(0x444444),
  ),
  content: .p('Transition de couleur uniquement'),
)
```

### animatedAlign

Les valeurs de `x` et `y` sont comprises entre -1 et 1. `(-1, -1)` correspond au coin supérieur gauche, `(0, 0)` au centre et `(1, 1)` au coin inférieur droit.

```dart
.animatedAlign(
  x: right ? 1 : -1,
  y: 0,
  decoration: Decoration(
    width: .px(300),
    height: .px(80),
  ),
  content: .p('Point'),
)
```

## 3. Animer les changements de contenu

Certaines transitions ne se résument pas à une seule valeur. Trois blocs dédiés existent pour ces cas.

### animatedSwitcher

Le contenu se renouvelle en douceur lorsque `switchKey` change.

```dart
.animatedSwitcher(
  switchKey: 'sayfa-$pageIndex',
  motion: Motion.fast(),
  content: .p('Page $pageIndex'),
)
```

Tant que la clé reste identique, l'animation ne se déclenche pas même si le contenu change. Générez la clé à partir d'une valeur qui identifie le contenu.

### animatedSize

Lorsque le contenu s'allonge ou se raccourcit, la taille ne saute pas brusquement mais s'adapte en douceur. Par défaut, seule la hauteur est animée.

```dart
.animatedSize(
  motion: Motion.smooth(),
  animateWidth: false,
  content: .column(
    contents: [
      .p('Titre'),
      if (expanded) .p('La description détaillée apparaît ici.'),
    ],
  ),
)
```

### animatedCrossFade

L'un des deux contenus s'estompe pendant que l'autre apparaît. Les deux partagent le même espace.

```dart
.animatedCrossFade(
  showSecond: loggedIn,
  first: .p('Se connecter'),
  second: .p('Bienvenue !'),
  motion: Motion.smooth(),
)
```

Le contenu masqué ne peut pas être cliqué et reste également invisible pour les lecteurs d'écran.

## 4. Animation image par image avec animate()

Les blocs animés assurent une transition entre deux états. Pour des mouvements plus complexes, utilisez la fonction `animate()`. Par exemple, une boîte qui vibre ou une carte qui glisse à l'écran.

`animate()` retrouve un bloc grâce à son identifiant (`id`). Vous devez donc attribuer un `id` au bloc que vous souhaitez animer.

```dart
.column(
  contents: [
    .p('Secoue-moi', id: 'kutu'),
    .button(
      text: 'Secouer',
      onClick: (details) {
        animate(
          'kutu',
          motion: Motion(duration: Duration(milliseconds: 400)),
          frames: [
            MotionFrame(styles: {'transform': 'translateX(0)'}),
            MotionFrame(styles: {'transform': 'translateX(-12px)'}),
            MotionFrame(styles: {'transform': 'translateX(12px)'}),
            MotionFrame(styles: {'transform': 'translateX(0)'}),
          ],
        );
      },
    ),
  ],
)
```

Ici, il n'est pas nécessaire d'appeler `setState()`. `animate()` ne reconstruit pas l'interface : elle anime directement l'élément existant dans le navigateur.

### MotionFrame

Chaque image clé définit les valeurs CSS à cet instant précis.

| Paramètre | Type | Description |
|---|---|---|
| `styles` | `Map<String, String>` | Propriétés CSS et leurs valeurs. Obligatoire. |
| `offset` | `double?` | Position de l'image clé dans le mouvement. 0 correspond au début, 1 à la fin. |
| `easing` | `String?` | Courbe du segment suivant cette image clé. |

Si `offset` n'est pas fourni, les images clés sont réparties à intervalles réguliers. Vous devez fournir au moins deux images clés, sinon l'animation ne démarrera pas.

```dart
frames: [
  MotionFrame(offset: 0, styles: {'opacity': '0'}),
  MotionFrame(offset: 0.8, styles: {'opacity': '1'}),
  MotionFrame(offset: 1, styles: {'opacity': '1'}),
]
```

### Paramètres de animate()

| Paramètre | Par défaut | Description |
|---|---|---|
| `id` | obligatoire | Identifiant du bloc à animer. |
| `frames` | obligatoire | Liste de `MotionFrame`. |
| `motion` | `Motion()` | Durée et courbe. |
| `delay` | zéro | Délai d'attente avant le démarrage. |
| `repeat` | `1` | Nombre de répétitions. `0` signifie une répétition infinie. |
| `direction` | `normal` | Direction du mouvement. |
| `keepEnd` | `false` | Si `true`, l'élément reste sur la dernière image clé à la fin du mouvement. |
| `respectReducedMotion` | `true` | Ignore l'animation si l'utilisateur préfère réduire les animations. |

### Direction

| Valeur | Signification |
|---|---|
| `MotionDirection.normal` | Du début à la fin. |
| `MotionDirection.reverse` | De la fin au début. |
| `MotionDirection.alternate` | Aller et retour en alternance. |
| `MotionDirection.alternateReverse` | D'abord le retour, puis l'aller. |

Une boîte qui respire indéfiniment s'écrit ainsi.

```dart
animate(
  'kutu',
  motion: Motion.smooth(duration: Duration(seconds: 1)),
  repeat: 0,
  direction: .alternate,
  frames: [
    MotionFrame(styles: {'scale': '1'}),
    MotionFrame(styles: {'scale': '1.1'}),
  ],
);
```

### Rester sur la dernière image clé à la fin

Par défaut, une fois le mouvement terminé, l'élément revient à son état initial. Si vous souhaitez qu'il reste dans son état final, utilisez `keepEnd: true`.

```dart
animate(
  'kart',
  keepEnd: true,
  frames: [
    MotionFrame(styles: {'opacity': '0', 'translate': '0 24px'}),
    MotionFrame(styles: {'opacity': '1', 'translate': '0 0'}),
  ],
);
```

### Nouvelle animation sur un même bloc

Lorsqu'un nouvel appel à `animate()` cible un bloc, l'animation précédente sur ce bloc est annulée. Deux animations n'entrent jamais en conflit simultanément.

## 5. Contrôle avec MotionPlayer

`animate()` renvoie un `MotionPlayer`. Vous pouvez le conserver pour piloter l'animation. Comme la fonction renvoie un `Future`, il faut l'attendre avec `await`.

```dart
MotionPlayer? oyuncu;

.button(
  text: 'Démarrer',
  onClick: (details) async {
    oyuncu = await animate('kutu', frames: kareler, repeat: 0);
  },
),
.button(
  text: 'Pause',
  onClick: (details) => oyuncu?.pause(),
),
```

| Membre | Description |
|---|---|
| `finished` | `Future<bool>` complété à la fin de l'animation. Renvoie `true` en cas de fin normale, `false` en cas d'annulation. |
| `isPlaying` | Indique si l'animation est en cours de lecture. |
| `pause()` | Met l'animation en pause. |
| `resume()` | Reprend la lecture là où elle s'est arrêtée. |
| `reverse()` | Inverse le sens de lecture. |
| `cancel()` | Annule l'animation. L'élément revient à son état initial. |
| `finish()` | Passe immédiatement à la dernière image clé. |
| `seek(zaman)` | Se positionne à l'instant indiqué. |
| `setSpeed(hız)` | Modifie la vitesse de lecture. 1 correspond à la vitesse normale, 2 au double. |

Si vous souhaitez exécuter une action à la fin d'une animation, il suffit d'attendre `finished`.

```dart
final oyuncu = await animate('kutu', frames: kareler);
final bitti = await oyuncu?.finished ?? false;
if (bitti) {
  print('Animation terminée.');
}
```

### Arrêter un seul bloc

```dart
stopAnimation('kutu');
stopAllAnimations();
```

`stopAnimation` annule l'animation d'un bloc précis, tandis que `stopAllAnimations` annule toutes les animations de la page.

## 6. Suivre une courbe avec MotionPath

`MotionPath.quadratic` génère des images clés prêtes à l'emploi pour décrire une trajectoire courbe entre un point de départ et un point d'arrivée. Le point de contrôle détermine dans quelle direction la courbe s'incline.

```dart
animate(
  'top',
  motion: Motion.easeOut(duration: Duration(milliseconds: 800)),
  frames: MotionPath.quadratic(
    startX: 0,
    startY: 0,
    controlX: 120,
    controlY: -160,
    endX: 240,
    endY: 0,
  ),
);
```

Les coordonnées sont exprimées en pixels et calculées par rapport à la position du bloc. Le paramètre `samples` permet de définir le nombre d'images clés de la courbe. La valeur par défaut est 32 et reste comprise entre 2 et 120.

## 7. Animations séquentielles et parallèles avec MotionTimeline

`MotionTimeline` permet d'orchestrer plusieurs animations de manière ordonnée. Chaque étape est une fonction qui lance une animation.

### Séquentiel

```dart
final zaman = MotionTimeline([
  () => animate('a', frames: [
    MotionFrame(styles: {'opacity': '0'}),
    MotionFrame(styles: {'opacity': '1'}),
  ]),
  () => animate('b', frames: [
    MotionFrame(styles: {'opacity': '0'}),
    MotionFrame(styles: {'opacity': '1'}),
  ]),
]);
await zaman.play();
```

`b` démarre une fois que `a` est terminé.

### Parallèle

```dart
await zaman.play(parallel: true);
```

Toutes les étapes démarrent en même temps.

`play()` renvoie un `Future<bool>`. Si toutes les étapes se terminent sans interruption, elle renvoie `true`. Si l'une d'elles est annulée ou introuvable, elle renvoie `false`. Si vous rappelez `play()` alors que la chronologie est déjà en cours d'exécution, elle renvoie immédiatement `false`.

| Membre | Description |
|---|---|
| `play({parallel})` | Démarre la chronologie. |
| `pause()` | Met en pause les étapes en cours. |
| `resume()` | Reprend les étapes mises en pause. |
| `cancel()` | Annule la chronologie ainsi que les étapes en cours. |

## 8. Préférence de réduction des animations

Certains utilisateurs activent l'option « réduire les animations » dans leur système d'exploitation lorsqu'ils sont gênés par les contenus en mouvement. Tutisella! respecte cette préférence.

- Les appels à `animate()` s'appliquent instantanément, sans durée ni délai, lorsque cette option est activée.
- Les transitions de `animatedSwitcher` et `animatedSize` sont ignorées.

Si une animation véhicule une information importante et doit être visible dans tous les cas, vous pouvez définir `respectReducedMotion: false`. Ne le faites toutefois que lorsque cela est réellement nécessaire.

## 9. Serveur et client

Les animations s'exécutent dans le navigateur.

- Les valeurs initiales des blocs animés sont générées côté serveur au format HTML.
- `animate()`, `stopAnimation()` et `stopAllAnimations()` ne font rien côté serveur. `animate()` renvoie `null` sur le serveur.

Appelez donc `animate()` dans les gestionnaires d'événements ou dans `pageStarted`. Si vous l'appelez lors de la construction de la page, c'est-à-dire dans `builder`, rien ne se produira car l'élément n'existe pas encore dans le navigateur.

```dart
Page(
  path: '/',
  pageStarted: () {
    animate(
      'baslik',
      frames: [
        MotionFrame(styles: {'opacity': '0', 'translate': '0 16px'}),
        MotionFrame(styles: {'opacity': '1', 'translate': '0 0'}),
      ],
    );
  },
  builder: (data) => [
    .h1('Bienvenue', id: 'baslik'),
  ],
)
```

## 10. Erreurs fréquentes

**L'animation ne se lance pas du tout.**
Assurez-vous que la valeur `id` passée à `animate()` correspond exactement à l'`id` du bloc. Un identifiant introuvable ne provoque pas d'erreur, il renvoie simplement `null`.

**Aucune transition n'est visible sur le bloc animé.**
Vérifiez que vous appelez bien `setState()` après avoir modifié la valeur. Assurez-vous également de modifier le bon paramètre, par exemple `opacity` pour `animatedOpacity` ou `scale` pour `animatedScale`.

**L'élément revient à son état initial à la fin de l'animation.**
Utilisez `keepEnd: true`.

**J'ai fourni une seule image clé et l'animation n'a pas démarré.**
Il faut au moins deux `MotionFrame`.

**Le mouvement est trop brusque.**
Essayez `Motion.smooth()` ou `Motion.easeOut()` à la place de `Motion.spring()`. Une durée comprise entre 200 et 400 millisecondes suffit pour la plupart des interfaces.

**Les animations n'apparaissent pas chez certains utilisateurs.**
L'option de réduction des animations est peut-être activée dans le système d'exploitation de l'utilisateur. C'est le comportement attendu.
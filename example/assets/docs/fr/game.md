# Programmation de jeux

Avec Tutisella!, vous pouvez développer des jeux 2D par navigateur en plus des sites web et des interfaces utilisateur.

Tutisella! propose divers mécanismes dont vous pouvez avoir besoin lors du développement de jeux, tels qu'une surface de dessin, une boucle de jeu, des contrôles clavier, la prise en charge des écrans tactiles, des calculs physiques, la détection de collisions et des effets de particules.

Dans cette section, nous allons examiner le fonctionnement de ces mécanismes et développer un jeu jouable en utilisant ce que nous avons appris.

## 1. L'architecture de jeu de Tutisella!

Lors du développement d'un jeu web, nous avons besoin d'un modèle de fonctionnement différent de celui des interfaces utilisateur classiques.

Dans une application web normale, l'interface est généralement mise à jour à la suite d'une interaction utilisateur ou d'un changement de données. Dans un jeu, en revanche, les positions, les états physiques et les visuels des objets sont évalués en continu.

Le système de jeu de Tutisella! fournit les structures suivantes pour effectuer ces opérations.

| Classe ou fonction | Rôle |
|---|---|
| `Block.gameSurface()` | Crée la surface de jeu. |
| `startGame()` | Démarre la boucle de jeu. |
| `GameLoop` | Gère la boucle de jeu et les entrées utilisateur. |
| `GameCanvas` | Effectue les opérations de dessin en deux dimensions. |
| `PhysicsWorld` | Gère la simulation physique. |
| `PhysicsBody` | Représente les objets physiques du jeu. |
| `PhysicsCollision` | Contient les informations de collision. |
| `ParticleEmitter` | Crée des effets de particules. |
| `getGame()` | Accède à une boucle de jeu démarrée. |
| `stopGame()` | Arrête le jeu spécifié. |
| `stopAllGames()` | Arrête toutes les boucles de jeu. |

Ces structures sont incluses dans le package Tutisella!. Vous n'avez pas besoin d'installer une bibliothèque de jeu supplémentaire pour développer un jeu 2D de base.

## 2. Créer une surface de jeu

Tout d'abord, nous devons créer une zone où notre jeu sera affiché.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
)
```

La méthode `gameSurface()` crée un élément HTML `canvas` dans le navigateur.

Canvas est un élément HTML sur lequel nous pouvons dessiner de manière programmatique via JavaScript.

| Paramètre | Type | Par défaut | Description |
|---|---|---|---|
| `id` | `String` | Obligatoire | Définit l'identifiant de la surface de jeu. |
| `width` | `int` | `800` | Définit la largeur de la zone de dessin. |
| `height` | `int` | `600` | Définit la hauteur de la zone de dessin. |
| `decoration` | `Decoration?` | `null` | Configure l'apparence CSS de la surface de jeu. |

Comme pour les autres structures Block, vous pouvez également personnaliser l'apparence de la surface de jeu.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
  decoration: Decoration(
    borderRadius: .px(16),
  ),
)
```

Tutisella! applique par défaut les propriétés CSS suivantes à la surface de jeu.

```css
display: block;
max-width: 100%;
height: auto;
touch-action: none;
```

Ces propriétés aident la surface de jeu à s'adapter aux écrans étroits et à gérer les interactions tactiles.

### Système de coordonnées

Sur le Canvas, le point d'origine du système de coordonnées est le coin supérieur gauche.

```text
(0, 0) ──────────────────────► X
   │
   │
   │           (400, 300)
   │                ●
   │
   │
   ▼
   Y                       (800, 600)
```

- Lorsque la valeur `x` augmente, l'objet se déplace vers la droite.
- Lorsque la valeur `x` diminue, l'objet se déplace vers la gauche.
- Lorsque la valeur `y` augmente, l'objet se déplace vers le bas.
- Lorsque la valeur `y` diminue, l'objet se déplace vers le haut.

Le centre d'une surface de jeu de dimensions 800 × 600 est la coordonnée `(400, 300)`.

[Voir le code source | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

[MDN | Canvas API](https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API)

## 3. Démarrer notre premier jeu

Après avoir créé la surface de jeu, nous pouvons démarrer la boucle de jeu avec la fonction `startGame()`.

Vous pouvez utiliser l'exemple suivant dans `app.dart`.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: () {
      startGame(
        'my-game',

        update: (game, delta) {
          // Logique du jeu
        },

        draw: (game) {
          final canvas = game.canvas;

          canvas.clear('#171717');

          canvas.circle(
            400,
            300,
            40,
            color: '#40E0D0',
          );
        },
      );
    },

    builder: (data) => [
      Block.gameSurface(
        id: 'my-game',
        width: 800,
        height: 600,
      ),
    ],
  ),
];
```

Lorsque vous exécutez cet exemple, vous verrez un cercle turquoise au centre d'un arrière-plan sombre.

Remarquez que nous appelons ici la fonction `startGame()` à l'intérieur de `pageStarted`.

Le système de jeu a besoin de l'élément Canvas dans le navigateur. Comme `pageStarted` s'exécute une fois la page préparée côté client, c'est l'endroit approprié pour démarrer la boucle de jeu.

Étant donné que la fonction `builder` peut être exécutée plusieurs fois, vous ne devez pas démarrer la boucle de jeu directement à l'intérieur de `builder`.

## 4. Comment fonctionne la boucle de jeu ?

L'un des concepts fondamentaux de la programmation de jeux est le **Game Loop**, soit la **boucle de jeu** en français.

Tant qu'un jeu est en cours d'exécution, les opérations suivantes sont généralement répétées.

```text
Le jeu démarre
       │
       ▼
Lire les entrées utilisateur
       │
       ▼
Mettre à jour la logique du jeu
       │
       ▼
Effectuer les calculs physiques
       │
       ▼
Évaluer les collisions
       │
       ▼
Dessiner l'image
       │
       └──────► Répéter la boucle
```

Tutisella! organise ces opérations via deux fonctions principales.

```dart
startGame(
  'my-game',
  update: (game, delta) {},
  draw: (game) {},
);
```

### Update

La fonction `update` est responsable de la mise à jour de l'état du jeu.

À l'intérieur de cette fonction, vous pouvez effectuer les opérations suivantes.

- Déplacer le joueur.
- Évaluer les entrées clavier et tactiles.
- Mettre à jour les positions des ennemis.
- Faire avancer la simulation physique.
- Calculer le score et les vies.
- Vérifier les conditions de victoire ou de défaite du jeu.

### Draw

La fonction `draw` est responsable du dessin de l'état actuel du jeu.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.circle(
    playerX,
    playerY,
    20,
    color: '#FFFFFF',
  );
},
```

Si le Canvas n'est pas effacé avant chaque dessin, les objets dessinés dans les images précédentes peuvent rester sur la surface.

Dans certains effets visuels, ce comportement peut être utilisé intentionnellement.

### Paramètres de StartGame

```dart
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
})
```

| Paramètre | Description |
|---|---|
| `id` | Identifiant de la surface de jeu. |
| `update` | Fonction qui met à jour la logique du jeu. |
| `draw` | Fonction qui génère l'image du jeu. |
| `updatesPerSecond` | Nombre cible de mises à jour logiques par seconde. |
| `maxStepsPerFrame` | Nombre maximal de mises à jour pouvant être effectuées dans une seule image. |

La valeur `updatesPerSecond` doit être comprise entre 1 et 240, et `maxStepsPerFrame` entre 1 et 30.

Lorsqu'une configuration invalide est utilisée ou que l'élément Canvas est introuvable, `startGame()` peut renvoyer `null`.

[Voir le code source | Boucle de jeu](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart)

## 5. Delta Time et FPS

L'une des erreurs courantes en programmation de jeux consiste à lier directement la quantité de mouvement au nombre d'images affichées.

Examinons le code suivant.

```dart
double playerX = 0;

draw: (game) {
  playerX += 5;
},
```

Le joueur se déplacera de 5 unités à chaque image dessinée.

| FPS | Distance parcourue en une seconde |
|---|---|
| 30 FPS | 150 unités |
| 60 FPS | 300 unités |
| 120 FPS | 600 unités |

Dans ce cas, le jeu s'exécutera à des vitesses différentes sur des appareils ayant des taux de rafraîchissement différents.

Pour résoudre ce problème, nous pouvons utiliser des calculs de mouvement basés sur le temps.

```dart
double playerX = 0;
double speed = 300;

update: (game, delta) {
  playerX += speed * delta;
},
```

La relation mathématique que nous utilisons ici est très simple.

```text
Distance = Vitesse × Temps
```

La variable `speed` représente la distance que nous voulons parcourir par seconde, et `delta` représente la durée de l'étape de mise à jour en secondes.

### Pas de temps fixe dans Tutisella!

Tutisella! utilise l'approche du **Fixed Timestep**, c'est-à-dire le pas de temps fixe, dans sa boucle de jeu.

Dans la configuration par défaut, 120 mises à jour logiques par seconde sont ciblées.

```text
delta = 1 / 120

delta ≈ 0.008333 seconde
```

Plusieurs opérations `update` peuvent être effectuées dans une même image affichée.

```text
Affichage à 60 FPS
120 mises à jour/seconde

Image 1 → Update → Update → Draw
Image 2 → Update → Update → Draw
Image 3 → Update → Update → Draw
```

Cette illustration représente des conditions de synchronisation idéales. Le nombre réel de mises à jour dépend de la planification du navigateur et des performances du système.

Tutisella! limite la durée traitée et le nombre de mises à jour par image afin d'éviter que les mises à jour accumulées lors de longs retards ne s'exécutent de manière incontrôlée.

La planification des images est effectuée via le mécanisme `requestAnimationFrame()` du navigateur.

[Voir le code source | Algorithme à pas de temps fixe](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L255-L283)

[MDN | requestAnimationFrame](https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame)

## 6. La classe GameLoop

Le paramètre `game` que nous utilisons dans les fonctions `update` et `draw` est un objet `GameLoop`.

```dart
update: (GameLoop game, double delta) {
  // ...
},
```

À travers cet objet, nous pouvons accéder à l'état d'exécution du jeu, aux informations temporelles et aux entrées utilisateur.

| Propriété | Type | Description |
|---|---|---|
| `canvas` | `GameCanvas` | Surface de dessin du jeu. |
| `isRunning` | `bool` | État d'exécution de la boucle de jeu. |
| `fps` | `double` | Estimation lissée du taux d'images par seconde. |
| `elapsed` | `double` | Temps total écoulé dans la simulation. |
| `delta` | `double` | Temps écoulé entre les dernières images affichées. |
| `pointerX` | `double` | Coordonnée horizontale du pointeur. |
| `pointerY` | `double` | Coordonnée verticale du pointeur. |
| `pointerDown` | `bool` | État d'appui du pointeur. |
| `keyDown()` | `bool` | Indique si la touche spécifiée est enfoncée. |

Par exemple, nous pouvons afficher les informations de FPS et de durée à l'écran.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.text(
    'FPS : ${game.fps.toStringAsFixed(0)}',
    20,
    30,
  );

  canvas.text(
    'Temps : ${game.elapsed.toStringAsFixed(1)}',
    20,
    60,
  );
},
```

> Le paramètre `delta` passé à la fonction `update` et `game.delta` représentent des valeurs différentes. Pour les calculs de mouvement et de physique, vous devez utiliser le pas de temps fixe passé à la fonction `update`.

[Voir le code source | GameLoop et GameCanvas](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart)

## 7. Dessiner avec GameCanvas

`GameCanvas` est la classe de Tutisella! qui effectue les opérations de dessin en deux dimensions.

```dart
final canvas = game.canvas;
```

### Effacer l'arrière-plan

```dart
canvas.clear('#171717');
```

Vous pouvez également effacer la surface sans fournir de couleur.

```dart
canvas.clear();
```

### Dessiner un rectangle

```dart
canvas.rectangle(
  100,
  150,
  200,
  80,
  color: '#2196F3',
);
```

Les paramètres représentent respectivement `x`, `y`, la largeur et la hauteur.

Lors du dessin d'un rectangle, les coordonnées indiquent le coin supérieur gauche.

### Dessiner un cercle

```dart
canvas.circle(
  400,
  300,
  50,
  color: '#FF9800',
);
```

Les paramètres représentent respectivement les coordonnées du centre et le rayon.

### Dessiner une ligne

```dart
canvas.line(
  100,
  100,
  500,
  300,
  color: '#FFFFFF',
  width: 4,
);
```

Les deux premières valeurs indiquent le point de départ et les deux autres le point d'arrivée.

### Dessiner du texte

```dart
canvas.text(
  'Score : 150',
  20,
  40,
  color: '#FFFFFF',
  font: 'bold 24px Arial',
);
```

### Lire les dimensions de la surface de dessin

```dart
final width = canvas.width;
final height = canvas.height;
```

Ainsi, vous pouvez positionner vos dessins sans dépendre d'une résolution spécifique.

```dart
canvas.circle(
  canvas.width / 2,
  canvas.height / 2,
  30,
  color: '#40E0D0',
);
```

### Opérations de transformation

GameCanvas prend également en charge les méthodes de transformation suivantes.

| Méthode | Rôle |
|---|---|
| `save()` | Enregistre l'état actuel de dessin. |
| `restore()` | Restaure l'état de dessin enregistré. |
| `translate(x, y)` | Déplace le point d'origine du système de coordonnées. |
| `rotate(radians)` | Fait pivoter le système de coordonnées en radians. |
| `scale(x, y)` | Met à l'échelle le système de coordonnées. |
| `opacity(value)` | Définit la transparence des dessins. |

Par exemple, créons un carré qui tourne en continu.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.save();

  canvas.translate(
    canvas.width / 2,
    canvas.height / 2,
  );

  canvas.rotate(game.elapsed);

  canvas.rectangle(
    -40,
    -40,
    80,
    80,
    color: '#40E0D0',
  );

  canvas.restore();
},
```

En utilisant `save()` et `restore()`, nous avons évité que les opérations de transformation n'affectent les dessins effectués par la suite.

## 8. Contrôles clavier

Pour déplacer un personnage dans un jeu via le clavier, nous pouvons utiliser la méthode `keyDown()`.

```dart
double playerX = 400;
double playerY = 300;

const speed = 250.0;
```

Modifions la position du joueur dans `update`.

```dart
update: (game, delta) {
  if (game.keyDown('ArrowLeft')) {
    playerX -= speed * delta;
  }

  if (game.keyDown('ArrowRight')) {
    playerX += speed * delta;
  }

  if (game.keyDown('ArrowUp')) {
    playerY -= speed * delta;
  }

  if (game.keyDown('ArrowDown')) {
    playerY += speed * delta;
  }
},
```

Ensuite, dessinons le joueur.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.circle(
    playerX,
    playerY,
    20,
    color: '#40E0D0',
  );
},
```

Tutisella! suit les entrées clavier via les valeurs `KeyboardEvent.code` du navigateur.

| Touche | Code utilisé |
|---|---|
| A | `KeyA` |
| D | `KeyD` |
| W | `KeyW` |
| S | `KeyS` |
| Espace | `Space` |
| Entrée | `Enter` |
| Échap | `Escape` |
| Flèche gauche | `ArrowLeft` |
| Flèche droite | `ArrowRight` |
| Flèche haut | `ArrowUp` |
| Flèche bas | `ArrowDown` |

Les événements clavier sont liés à la surface de jeu. Par conséquent, l'élément Canvas doit avoir le focus pour pouvoir utiliser les contrôles clavier.

Cliquer ou toucher la surface de jeu lui donne automatiquement le focus.

Si vous le souhaitez, vous pouvez également donner le focus de manière programmatique.

```dart
State('my-game').focus();
```

### Garder le joueur dans la zone de jeu

Pour empêcher le joueur de sortir de l'écran, nous pouvons utiliser la méthode `clamp()` de Dart.

```dart
const radius = 20.0;

playerX = playerX.clamp(
  radius,
  game.canvas.width - radius,
).toDouble();

playerY = playerY.clamp(
  radius,
  game.canvas.height - radius,
).toDouble();
```

Ainsi, l'ensemble du joueur est maintenu à l'intérieur des limites de la surface de jeu.

## 9. Contrôles souris et écran tactile

Tutisella! gère les périphériques de pointage tels que la souris, l'écran tactile et le stylet via le mécanisme Pointer Events.

```dart
update: (game, delta) {
  if (game.pointerDown) {
    playerX = game.pointerX;
    playerY = game.pointerY;
  }
},
```

Dans cet exemple, le joueur est déplacé aux coordonnées correspondantes lorsque l'utilisateur appuie sur le bouton de la souris ou touche l'écran.

| Propriété | Description |
|---|---|
| `pointerX` | Position horizontale du pointeur sur la surface de jeu |
| `pointerY` | Position verticale du pointeur sur la surface de jeu |
| `pointerDown` | Indique si le pointeur est enfoncé |

Tutisella! convertit les coordonnées du pointeur vers la résolution de dessin réelle du Canvas.

Par exemple, imaginons qu'une surface de jeu d'une largeur de 800 pixels soit affichée avec une largeur de 400 pixels en CSS.

Lorsque l'utilisateur touche le centre horizontal de la zone affichée, la valeur `pointerX` est d'environ `400`.

Ainsi, vous n'avez pas besoin d'effectuer séparément la conversion des coordonnées pour différentes tailles d'écran.

[Voir le code source | Gestion du clavier et du pointeur](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L167-L253)

## 10. Système physique

Tutisella! propose un système physique capable d'effectuer des calculs de mouvement, de gravité, de friction, de rebond et de collision entre des objets de jeu en deux dimensions.

Deux classes principales se trouvent au cœur de ce système.

- `PhysicsWorld`
- `PhysicsBody`

### PhysicsWorld

`PhysicsWorld` représente l'environnement de simulation dans lequel se trouvent les objets physiques.

```dart
final world = PhysicsWorld(
  gravityX: 0,
  gravityY: 980,
  collisionIterations: 3,
);
```

| Paramètre | Par défaut | Description |
|---|---|---|
| `gravityX` | `0` | Accélération horizontale de la gravité |
| `gravityY` | `980` | Accélération verticale de la gravité |
| `collisionIterations` | `3` | Nombre d'itérations de résolution des collisions |
| `onCollision` | `null` | Fonction appelée lorsqu'une collision se produit |

### PhysicsBody

`PhysicsBody` représente un objet participant à la simulation physique.

Créons un objet rectangulaire.

```dart
final player = PhysicsBody(
  id: 'player',
  x: 200,
  y: 100,
  width: 50,
  height: 80,
  mass: 1,
);
```

Pour créer un objet circulaire, nous pouvons utiliser le constructeur `PhysicsBody.circle()`.

```dart
final ball = PhysicsBody.circle(
  id: 'ball',
  x: 400,
  y: 100,
  radius: 25,
  bounce: 0.8,
);
```

Dans les objets physiques, les valeurs `x` et `y` représentent le centre de l'objet. Ce détail est particulièrement important lors du dessin de rectangles.

### Propriétés de l'objet physique

| Propriété | Description |
|---|---|
| `x`, `y` | Coordonnées du centre de l'objet |
| `width`, `height` | Dimensions de l'objet |
| `velocityX`, `velocityY` | Vitesse horizontale et verticale |
| `accelerationX`, `accelerationY` | Accélération horizontale et verticale |
| `mass` | Masse de l'objet |
| `gravity` | Multiplicateur déterminant l'effet de la gravité sur l'objet |
| `bounce` | Coefficient de rebond après collision |
| `friction` | Coefficient de friction lors du contact |
| `drag` | Résistance au mouvement |
| `fixed` | Empêche l'objet d'être déplacé par les calculs physiques. |
| `solid` | Gère l'application d'une réponse physique aux collisions. |
| `speed` | Norme de la vitesse instantanée de l'objet |
| `left`, `right` | Limites horizontales de l'objet |
| `top`, `bottom` | Limites verticales de l'objet |

### Ajouter des objets au monde physique

```dart
world.add(player);
world.add(ball);
```

Pour effectuer les mises à jour physiques des objets, vous devez appeler la méthode `step()` dans la boucle de jeu.

```dart
update: (game, delta) {
  world.step(delta);
},
```

Pour afficher les objets physiques, nous pouvons utiliser la méthode `GameCanvas.body()`.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.body(
    player,
    color: '#2196F3',
  );

  canvas.body(
    ball,
    color: '#FF9800',
  );
},
```

Le système physique calcule les positions des objets. La fonction de dessin détermine avec quelles couleurs et de quelle manière ces objets seront affichés.

## 11. Gravité et collision

Créons une simulation physique simple.

Notre objectif est de créer une balle qui tombe vers le bas sous l'effet de la gravité et rebondit lorsqu'elle touche le sol.

```dart
void startSimulation() {
  final world = PhysicsWorld(
    gravityY: 980,
  );

  final ball = PhysicsBody.circle(
    x: 400,
    y: 100,
    radius: 30,
    bounce: 0.85,
    velocityX: 150,
  );

  world.add(ball);

  world.addBounds(
    width: 800,
    height: 600,
    bounce: 1,
  );

  startGame(
    'my-game',

    update: (game, delta) {
      world.step(delta);
    },

    draw: (game) {
      final canvas = game.canvas;

      canvas.clear('#171717');

      canvas.body(
        ball,
        color: '#FF9800',
      );
    },
  );
}
```

Nous pouvons appeler cette fonction au démarrage de la page.

```dart
Page(
  path: '/',
  pageStarted: startSimulation,
  builder: (data) => [
    Block.gameSurface(
      id: 'my-game',
      width: 800,
      height: 600,
    ),
  ],
)
```

La méthode `addBounds()` ajoute quatre objets limites fixes autour du monde physique.

```text
┌──────────────────────────┐
│                          │
│          ●               │
│          ↓               │
│          ↓               │
│                          │
│                          │
└──────────────────────────┘
```

Lorsque la balle atteint le sol, le système physique détecte la collision et met à jour sa vitesse en fonction du coefficient de rebond.

### Écouter les collisions

```dart
final world = PhysicsWorld(
  onCollision: (collision) {
    print(collision.first.id);
    print(collision.second.id);
  },
);
```

L'objet `PhysicsCollision` contient les informations suivantes.

| Propriété | Description |
|---|---|
| `first` | Premier objet participant à la collision |
| `second` | Deuxième objet participant à la collision |
| `normalX` | Composante horizontale de la normale de contact |
| `normalY` | Composante verticale de la normale de contact |
| `depth` | Quantité de pénétration des objets l'un dans l'autre |

Le système physique de Tutisella! prend en charge les paires de formes suivantes.

- Rectangle - Rectangle
- Cercle - Cercle
- Cercle - Rectangle

Le système physique actuel fonctionne avec des rectangles alignés sur les axes. Il ne calcule pas les collisions physiques des polygones pivotés.

### Différence entre Solid et Fixed

```dart
final platform = PhysicsBody(
  x: 400,
  y: 550,
  width: 300,
  height: 30,
  fixed: true,
);
```

`fixed: true` nous permet de créer une plateforme qui ne bouge pas sous l'effet des forces physiques.

```dart
final coin = PhysicsBody.circle(
  x: 300,
  y: 200,
  radius: 15,
  gravity: 0,
  solid: false,
);
```

Lorsque `solid: false` est utilisé, le contact peut être détecté, mais les objets sont empêchés de se repousser physiquement l'un l'autre.

Cette propriété est utile pour créer des objets à collecter, des points de contrôle et des zones de déclenchement.

> Les objets qui restent en contact peuvent générer des notifications de collision sur plusieurs étapes physiques. Lors du calcul du score, vous devez éviter de compter le même objet plusieurs fois de suite.

[Voir le code source | Système physique](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart)

[MDN | Détection de collisions 2D](https://developer.mozilla.org/en-US/docs/Games/Techniques/2D_collision_detection)

## 12. Contrôler les objets physiques

La classe `PhysicsBody` propose diverses méthodes pour gérer les objets de manière programmatique.

### Changer la position de l'objet

```dart
player.moveTo(400, 300);
```

### Donner une vitesse à l'objet

```dart
player.setVelocity(200, 0);
```

### Ajouter à la vitesse actuelle

```dart
player.push(0, -350);
```

Cette opération crée un changement soudain de vitesse vers le haut. Par exemple, elle peut être utilisée pour le saut d'un personnage.

### Appliquer une force

```dart
player.applyForce(500, 0);
```

`applyForce()` convertit la force appliquée en accélération en fonction de la masse de l'objet.

```text
Accélération = Force / Masse
```

Le système physique réinitialise les valeurs d'accélération accumulées après chaque opération `step()`. Si vous souhaitez appliquer une force continue, vous devez répéter l'opération correspondante dans `update`.

### Arrêter l'objet

```dart
player.stop();
```

Cette opération réinitialise la vitesse et les accélérations actuelles. Si la gravité est activée, l'objet peut se remettre en mouvement à l'étape physique suivante.

### Trouver l'objet à un point précis

```dart
final selected = world.bodyAt(
  game.pointerX,
  game.pointerY,
);
```

Vous pouvez également vérifier si un objet contient une coordonnée spécifique.

```dart
if (player.contains(game.pointerX, game.pointerY)) {
  print('Le pointeur est sur le joueur.');
}
```

## 13. Effets de particules avec ParticleEmitter

Dans les jeux, les systèmes de particules sont utilisés pour créer des effets visuels tels que des explosions, des étincelles, des confettis et d'autres effets similaires.

Tutisella! propose la classe `ParticleEmitter` à cet effet.

```dart
final particles = ParticleEmitter(
  capacity: 1000,
);
```

`capacity` détermine le nombre maximal de particules pouvant être actives simultanément.

### Créer des particules

```dart
particles.emit(
  x: 400,
  y: 300,
  count: 50,
  speed: 200,
  spread: 360,
  gravity: 100,
  lifetime: 1.5,
  size: 5,
  colors: [
    '#FF9800',
    '#FFEB3B',
    '#FFFFFF',
  ],
);
```

| Paramètre | Description |
|---|---|
| `x`, `y` | Position de départ des particules |
| `count` | Nombre de particules à créer |
| `speed` | Valeur maximale de la vitesse initiale |
| `direction` | Direction de dispersion, en degrés |
| `spread` | Angle de dispersion, en degrés |
| `gravity` | Accélération verticale |
| `lifetime` | Valeur maximale de la durée de vie des particules en secondes |
| `size` | Valeur maximale de la taille des particules |
| `colors` | Couleurs pouvant être utilisées |

Pour que les particules puissent se déplacer et être affichées, vous devez appeler les méthodes `update` et `draw`.

```dart
startGame(
  'my-game',

  update: (game, delta) {
    particles.update(delta);
  },

  draw: (game) {
    game.canvas.clear('#171717');

    particles.draw(game.canvas);
  },
);
```

### Effet d'explosion prêt à l'emploi

```dart
particles.explosion(
  400,
  300,
  count: 100,
);
```

### Effet de confettis prêt à l'emploi

```dart
particles.confetti(
  400,
  300,
  count: 80,
);
```

### Nettoyer les particules

```dart
particles.clear();
```

Tutisella! stocke les particules dont la durée de vie est terminée dans un pool d'objets afin de pouvoir les réutiliser plus tard.

Cette approche est appelée **Object Pooling** et aide à réduire le coût mémoire dû à la création continue de nouveaux objets.

[Voir le code source | ParticleEmitter](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart)

## 14. Mettre en pause et gérer le jeu

Vous pouvez accéder à une boucle de jeu démarrée avec la fonction `getGame()`.

```dart
final game = getGame('my-game');
```

Si aucun jeu possédant cet identifiant n'est trouvé, `null` est renvoyé.

### Mettre en pause

```dart
game?.pause();
```

### Reprendre

```dart
game?.resume();
```

### Arrêter complètement

```dart
game?.stop();
```

Vous pouvez également l'arrêter via l'identifiant du jeu.

```dart
stopGame('my-game');
```

### Arrêter tous les jeux

```dart
stopAllGames();
```

Un jeu mis en pause avec `pause()` peut être repris avec `resume()`. `stop()` met quant à lui fin à la boucle de jeu et supprime les écouteurs d'événements associés. Pour redémarrer un jeu arrêté, `startGame()` doit être appelé.

Nous pouvons lier ces opérations à des composants Block classiques.

```dart
Block.button(
  text: 'Pause',
  onClick: (_) {
    getGame('my-game')?.pause();
  },
)
```

```dart
Block.button(
  text: 'Reprendre',
  onClick: (_) {
    getGame('my-game')?.resume();

    State('my-game').focus();
  },
)
```

Tutisella! arrête la boucle précédente lorsqu'un nouveau jeu est démarré avec le même identifiant de jeu.

De plus, il nettoie automatiquement les boucles de jeu existantes lors des transitions de page dans l'application.

## 15. Exemple pratique : Chasse à la lumière

Développons un petit jeu en utilisant les fonctionnalités que nous avons apprises jusqu'à présent.

Les règles de notre jeu seront les suivantes.

- Le joueur contrôle la plateforme en bas de l'écran.
- Il essaie d'attraper les sphères lumineuses qui tombent d'en haut.
- Chaque sphère attrapée rapporte un point.
- Chaque sphère manquée fait perdre une vie.
- À mesure que le score augmente, la vitesse initiale des sphères augmente.
- Le joueur dispose de trois vies.
- Un effet de particules est créé à chaque capture réussie.

Vous pouvez utiliser le code suivant directement dans `app.dart`.

```dart
import 'dart:math';

import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: startRound,

    builder: (_) => [
      Block.h1('Chasse à la lumière'),

      Block.p(
        'Déplacez-vous avec les flèches ou faites '
        'glisser votre doigt sur l\'écran.',
      ),

      Block.gameSurface(
        id: 'arena',
        width: 640,
        height: 360,
      ),

      Block.button(
        text: 'Réinitialiser',
        onClick: (_) => startRound(),
      ),
    ],
  ),
];

void startRound() {
  final random = Random();

  final sparks = ParticleEmitter(
    capacity: 100,
  );

  var score = 0;
  var lives = 3;
  var started = false;

  final paddle = PhysicsBody(
    x: 320,
    y: 326,
    width: 100,
    height: 16,
    fixed: true,
  );

  final light = PhysicsBody.circle(
    x: 320,
    y: 56,
    radius: 12,
    velocityY: 60,
    solid: false,
  );

  void drop() {
    light.moveTo(
      16 + random.nextDouble() * 608,
      56,
    );

    light.velocityY = 60.0 + min(score, 10) * 8;
  }

  final world = PhysicsWorld(
    gravityY: 160,

    onCollision: (_) {
      score++;

      sparks.emit(
        x: light.x,
        y: light.y,
        count: 16,
        direction: -90,
        spread: 140,
        lifetime: 0.4,
        colors: const [
          '#FFD166',
          '#FFFFFF',
        ],
      );

      drop();
    },
  )
    ..add(paddle)
    ..add(light);

  startGame(
    'arena',

    update: (game, dt) {
      if (lives == 0) return;

      if (!started) {
        started =
            game.pointerDown || game.keyDown('Space');

        return;
      }

      if (game.keyDown('ArrowLeft')) {
        paddle.x -= 520 * dt;
      }

      if (game.keyDown('ArrowRight')) {
        paddle.x += 520 * dt;
      }

      if (game.pointerDown) {
        paddle.x = game.pointerX;
      }

      paddle.x = paddle.x
          .clamp(50.0, 590.0)
          .toDouble();

      world.step(dt);

      sparks.update(dt);

      if (light.top > game.canvas.height) {
        lives--;

        drop();
      }
    },

    draw: (game) {
      final canvas = game.canvas;

      canvas.clear('#101A32');

      canvas.text(
        'Score : $score',
        20,
        28,
      );

      canvas.text(
        'Vies : $lives',
        550,
        28,
      );

      if (lives == 0) {
        canvas.text(
          'Partie terminée ! Score : $score',
          215,
          180,
          font: '22px sans-serif',
        );

        game.pause();

        return;
      }

      if (!started) {
        canvas.text(
          'Touchez ou appuyez sur Espace pour démarrer.',
          150,
          180,
        );
      }

      canvas.body(
        paddle,
        color: '#54E4CF',
      );

      canvas.circle(
        light.x,
        light.y,
        19,
        color: '#FFD16633',
      );

      canvas.body(
        light,
        color: '#FFD166',
      );

      sparks.draw(canvas);
    },
  );
}
```

### Principe de fonctionnement du jeu

La plateforme contrôlée par le joueur est définie avec `fixed: true`.

```dart
final paddle = PhysicsBody(
  x: 320,
  y: 326,
  width: 100,
  height: 16,
  fixed: true,
);
```

Ainsi, la plateforme n'est pas affectée par la gravité. Nous modifions nous-mêmes sa position selon les entrées clavier et du pointeur.

Pour la sphère lumineuse, `solid: false` a été utilisé.

```dart
solid: false,
```

Cette propriété nous permet de détecter le contact entre la sphère et la plateforme tout en empêchant un rebond physique.

Comme il n'y a que deux objets dans le monde physique, chaque collision qui se produit signifie une capture réussie.

```dart
onCollision: (_) {
  score++;

  drop();
},
```

Avec la fonction `drop()`, nous déplaçons la sphère vers une nouvelle position de départ.

```dart
light.moveTo(
  16 + random.nextDouble() * 608,
  56,
);
```

À mesure que le joueur gagne des points, nous augmentons la vitesse initiale de la sphère.

```dart
light.velocityY = 60.0 + min(score, 10) * 8;
```

Ce calcul donne les valeurs de vitesse suivantes.

| Score | Vitesse initiale |
|---|---|
| 0 | 60 |
| 1 | 68 |
| 5 | 100 |
| 10 | 140 |
| 20 | 140 |

La fonction `min()` limite l'augmentation de la vitesse. Nous évitons ainsi que le jeu ne devienne trop rapide pour être contrôlé dans les étapes avancées.

Enfin, lorsque toute la sphère passe sous la zone de jeu, nous réduisons le nombre de vies du joueur.

```dart
if (light.top > game.canvas.height) {
  lives--;

  drop();
}
```

Lorsque le nombre de vies atteint zéro, le message de fin de partie est dessiné et la boucle de jeu est mise en pause.

Le bouton Réinitialiser rappelle la fonction `startRound()` pour créer un nouvel état de jeu.

## 16. Performance lors du développement de jeux

Dans les jeux en temps réel, des centaines de calculs et d'opérations de dessin peuvent être effectués en une seconde.

C'est pourquoi certaines opérations qui ont un faible coût dans les applications web normales peuvent causer d'importants problèmes de performance dans la boucle de jeu.

### Évitez de créer de nouveaux objets à chaque image

L'utilisation suivante crée un nouvel objet à chaque étape de mise à jour.

```dart
update: (game, delta) {
  final player = PhysicsBody(
    x: 100,
    y: 100,
  );
},
```

Il est préférable de créer l'objet en dehors de la boucle de jeu et de mettre à jour ses valeurs existantes.

```dart
final player = PhysicsBody(
  x: 100,
  y: 100,
);

startGame(
  'my-game',

  update: (game, delta) {
    player.x += 100 * delta;
  },

  draw: (game) {
    game.canvas.clear('#171717');
    game.canvas.body(player);
  },
);
```

### N'appelez pas setState à chaque image

```dart
update: (game, delta) {
  setState();
},
```

Cette utilisation peut provoquer la réévaluation inutile de toute la page.

Vous devez dessiner les objets qui changent constamment dans le jeu via `GameCanvas`.

Les informations telles que le score ou l'inventaire présentes dans des composants Block normaux ne doivent être mises à jour que lorsque leurs valeurs changent.

### Limitez les calculs physiques

À mesure que le nombre d'objets ajoutés au monde physique augmente, le coût des calculs de collision peut également augmenter.

Lors de la détermination des candidats à la collision, Tutisella! trie les objets selon leurs limites horizontales et élimine à un stade précoce certaines paires d'objets qui ne peuvent pas entrer en collision.

Néanmoins, il est important de retirer du monde physique les objets qui ne sont plus utilisés.

```dart
world.remove(enemy);
```

Pour supprimer tous les objets, vous pouvez utiliser la méthode suivante.

```dart
world.clear();
```

### Définissez la fréquence de mise à jour selon vos besoins

```dart
startGame(
  'my-game',
  updatesPerSecond: 60,
  maxStepsPerFrame: 5,

  update: (game, delta) {
    world.step(delta);
  },

  draw: (game) {
    // Dessins
  },
);
```

Une fréquence de mise à jour plus élevée peut améliorer la simulation physique des objets se déplaçant rapidement. En contrepartie, le coût processeur augmente.

L'implémentation actuelle de `PhysicsWorld.step()` dans Tutisella! évalue une seule étape physique à au plus `1 / 30` seconde. Vous devez tenir compte de cette limite lors de la définition de la fréquence de mise à jour dans les jeux basés sur la physique.

### Partager l'état du jeu avec le serveur

Si vous développez un jeu en ligne ou un tableau des scores, n'oubliez pas que les scores envoyés depuis le client peuvent être modifiés par l'utilisateur.

```dart
await Client.send(
  '/api/game/score',
  {
    'score': score,
  },
);
```

Cette requête transmet uniquement au serveur le score déclaré par le client. Elle ne prouve pas que le score a réellement été obtenu conformément aux règles du jeu.

Dans les jeux compétitifs, vous devez mettre en place des mécanismes supplémentaires côté serveur pour vérifier de manière fiable les règles critiques du jeu, les scores et les récompenses.

## 17. Codes sources

Le système de jeu de Tutisella! se trouve principalement dans le répertoire `lib/src/utils/animation/`.

| Fichier source | Responsabilité |
|---|---|
| [game_surface.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart) | Création de l'élément HTML Canvas |
| [game_types.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart) | GameLoop, GameCanvas et types d'événements |
| [game_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart) | Boucle de jeu, dessin et entrées utilisateur |
| [physics.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart) | Simulation physique et calculs de collision |
| [particles.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart) | Système de particules et pool d'objets |
| [animation_server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animation_server.dart) | Équivalents de jeu et d'animation côté serveur |

## Résumé

Lors du développement d'un jeu avec Tutisella!, vous pouvez suivre globalement l'organisation de travail suivante.

1. Créez une surface de jeu avec `Block.gameSurface()`.
2. Préparez les objets du jeu dans `pageStarted`.
3. Démarrez la boucle de jeu avec `startGame()`.
4. Évaluez les entrées utilisateur et la logique du jeu dans `update`.
5. Si vous utilisez la physique, faites avancer la simulation avec `PhysicsWorld.step()`.
6. Dessinez le monde du jeu via `GameCanvas` dans `draw`.
7. Créez des effets visuels avec `ParticleEmitter` si nécessaire.
8. Gérez la boucle de jeu avec les méthodes `pause()`, `resume()` et `stop()`.

En utilisant ces mécanismes, vous pouvez développer des jeux de plateforme, des jeux de réflexes, des casse-têtes basés sur la physique, des simulations éducatives et divers jeux 2D par navigateur.
# Spieleentwicklung

In Tutisella! kannst du neben Websites und Benutzeroberflächen auch zweidimensionale Browserspiele entwickeln.

Tutisella! bietet verschiedene Mechanismen, die du bei der Spieleentwicklung benötigen kannst, wie Zeichenfläche, Spielschleife, Tastatursteuerung, Touchscreen-Unterstützung, Physikberechnungen, Kollisionserkennung und Partikeleffekte.

In diesem Abschnitt untersuchen wir, wie diese Mechanismen funktionieren, und entwickeln mithilfe des Gelernten ein spielbares Spiel.

## 1. Die Spielarchitektur von Tutisella!

Bei der Entwicklung eines Webspiels benötigen wir ein anderes Arbeitsmodell als bei herkömmlichen Benutzeroberflächen.

In einer normalen Webanwendung wird die Oberfläche meist als Reaktion auf eine Benutzerinteraktion oder eine Datenänderung aktualisiert. In einem Spiel hingegen werden die Positionen, physikalischen Zustände und Darstellungen der Objekte kontinuierlich ausgewertet.

Das Spielsystem von Tutisella! stellt für diese Aufgaben die folgenden Strukturen bereit.

| Klasse oder Funktion | Aufgabe |
|---|---|
| `Block.gameSurface()` | Erstellt die Spielfläche. |
| `startGame()` | Startet die Spielschleife. |
| `GameLoop` | Verwaltet die Spielschleife und Benutzereingaben. |
| `GameCanvas` | Führt zweidimensionale Zeichenoperationen aus. |
| `PhysicsWorld` | Verwaltet die Physiksimulation. |
| `PhysicsBody` | Repräsentiert physikalische Spielobjekte. |
| `PhysicsCollision` | Enthält Kollisionsinformationen. |
| `ParticleEmitter` | Erzeugt Partikeleffekte. |
| `getGame()` | Greift auf eine gestartete Spielschleife zu. |
| `stopGame()` | Stoppt das angegebene Spiel. |
| `stopAllGames()` | Stoppt alle Spielschleifen. |

Diese Strukturen sind direkt im Tutisella!-Paket enthalten. Um ein einfaches zweidimensionales Spiel zu entwickeln, musst du keine zusätzliche Spielebibliothek installieren.

## 2. Eine Spielfläche erstellen

Zuerst müssen wir einen Bereich erstellen, in dem unser Spiel angezeigt wird.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
)
```

Die Methode `gameSurface()` erzeugt im Browser ein HTML-`canvas`-Element.

Canvas ist ein HTML-Element, auf dem wir programmatisch über JavaScript zeichnen können.

| Parameter | Typ | Standard | Beschreibung |
|---|---|---|---|
| `id` | `String` | Erforderlich | Legt die Kennung der Spielfläche fest. |
| `width` | `int` | `800` | Legt die Breite der Zeichenfläche fest. |
| `height` | `int` | `600` | Legt die Höhe der Zeichenfläche fest. |
| `decoration` | `Decoration?` | `null` | Passt das CSS-Erscheinungsbild der Spielfläche an. |

Wie bei anderen Block-Strukturen kannst du auch das Aussehen der Spielfläche anpassen.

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

Tutisella! wendet standardmäßig die folgenden CSS-Eigenschaften auf die Spielfläche an.

```css
display: block;
max-width: 100%;
height: auto;
touch-action: none;
```

Diese Eigenschaften helfen der Spielfläche, sich an schmale Bildschirme anzupassen, und unterstützen die Verwaltung von Touch-Interaktionen.

### Koordinatensystem

Auf dem Canvas befindet sich der Ursprung des Koordinatensystems in der oberen linken Ecke.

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

- Wenn der `x`-Wert steigt, bewegt sich das Objekt nach rechts.
- Wenn der `x`-Wert sinkt, bewegt sich das Objekt nach links.
- Wenn der `y`-Wert steigt, bewegt sich das Objekt nach unten.
- Wenn der `y`-Wert sinkt, bewegt sich das Objekt nach oben.

Der Mittelpunkt einer Spielfläche mit den Maßen 800 × 600 liegt bei den Koordinaten `(400, 300)`.

[Quellcode ansehen | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

[MDN | Canvas API](https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API)

## 3. Unser erstes Spiel starten

Nachdem wir die Spielfläche erstellt haben, können wir mit der Funktion `startGame()` die Spielschleife starten.

Du kannst das folgende Beispiel in `app.dart` verwenden.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: () {
      startGame(
        'my-game',

        update: (game, delta) {
          // Spiellogik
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

Wenn du dieses Beispiel ausführst, siehst du einen türkisfarbenen Kreis in der Mitte eines dunklen Hintergrunds.

Beachte hier, dass wir die Funktion `startGame()` innerhalb von `pageStarted` aufrufen.

Das Spielsystem benötigt das Canvas-Element im Browser. Da `pageStarted` ausgeführt wird, nachdem die Seite auf der Client-Seite vorbereitet wurde, ist dies ein geeigneter Zeitpunkt, um die Spielschleife zu starten.

Da die Funktion `builder` mehrfach ausgeführt werden kann, solltest du die Spielschleife nicht direkt innerhalb von `builder` starten.

## 4. Wie funktioniert die Spielschleife?

Eines der grundlegenden Konzepte der Spieleprogrammierung ist der **Game Loop**, auf Deutsch die **Spielschleife**.

Solange ein Spiel läuft, werden in der Regel die folgenden Schritte wiederholt.

```text
Spiel wird gestartet
       │
       ▼
Benutzereingaben lesen
       │
       ▼
Spiellogik aktualisieren
       │
       ▼
Physikberechnungen durchführen
       │
       ▼
Kollisionen auswerten
       │
       ▼
Bild zeichnen
       │
       └──────► Schleife wiederholen
```

Tutisella! organisiert diese Abläufe über zwei grundlegende Funktionen.

```dart
startGame(
  'my-game',
  update: (game, delta) {},
  draw: (game) {},
);
```

### Update

Die Funktion `update` ist für die Aktualisierung des Spielzustands verantwortlich.

Innerhalb dieser Funktion kannst du die folgenden Aufgaben ausführen.

- Bewegung des Spielers.
- Auswertung von Tastatur- und Touch-Eingaben.
- Aktualisierung der Positionen von Gegnern.
- Fortschreiben der Physiksimulation.
- Berechnung von Punkten und Leben.
- Überprüfung der Sieg- oder Niederlagebedingungen des Spiels.

### Draw

Die Funktion `draw` ist für das Zeichnen des aktuellen Spielzustands verantwortlich.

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

Wenn das Canvas nicht vor jedem Zeichnen geleert wird, können Objekte aus vorherigen Frames auf der Fläche sichtbar bleiben.

Bei bestimmten visuellen Effekten kann dieses Verhalten bewusst genutzt werden.

### StartGame-Parameter

```dart
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
})
```

| Parameter | Beschreibung |
|---|---|
| `id` | Kennung der Spielfläche. |
| `update` | Funktion, die die Spiellogik aktualisiert. |
| `draw` | Funktion, die das Spielbild zeichnet. |
| `updatesPerSecond` | Angestrebte Anzahl logischer Aktualisierungen pro Sekunde. |
| `maxStepsPerFrame` | Maximale Anzahl von Aktualisierungen, die in einem Bildframe durchgeführt werden dürfen. |

Der Wert von `updatesPerSecond` muss zwischen 1 und 240 liegen, der Wert von `maxStepsPerFrame` zwischen 1 und 30.

Bei einer ungültigen Konfiguration oder wenn das Canvas-Element nicht gefunden wird, kann `startGame()` `null` zurückgeben.

[Quellcode ansehen | Spielschleife](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart)

## 5. Delta Time und FPS

Ein häufiger Fehler in der Spieleprogrammierung besteht darin, die Bewegungsmenge direkt an die Anzahl der angezeigten Frames zu koppeln.

Sehen wir uns den folgenden Code an.

```dart
double playerX = 0;

draw: (game) {
  playerX += 5;
},
```

Der Spieler bewegt sich in jedem gezeichneten Frame um 5 Einheiten.

| FPS | In einer Sekunde zurückgelegte Strecke |
|---|---|
| 30 FPS | 150 Einheiten |
| 60 FPS | 300 Einheiten |
| 120 FPS | 600 Einheiten |

In diesem Fall läuft das Spiel auf Geräten mit unterschiedlichen Bildwiederholraten unterschiedlich schnell.

Um dieses Problem zu lösen, können wir zeitbasierte Bewegungsberechnungen verwenden.

```dart
double playerX = 0;
double speed = 300;

update: (game, delta) {
  playerX += speed * delta;
},
```

Der mathematische Zusammenhang, den wir hier nutzen, ist recht einfach.

```text
Strecke = Geschwindigkeit × Zeit
```

Die Variable `speed` steht für die Strecke, die pro Sekunde zurückgelegt werden soll, und `delta` für die Dauer des Aktualisierungsschritts in Sekunden.

### Fester Zeitschritt in Tutisella!

Tutisella! verwendet in der Spielschleife den Ansatz eines **Fixed Timestep**, also eines festen Zeitschritts.

In der Standardkonfiguration werden 120 logische Aktualisierungen pro Sekunde angestrebt.

```text
delta = 1 / 120

delta ≈ 0.008333 Sekunden
```

In einem einzigen Bildframe können mehrere `update`-Durchläufe stattfinden.

```text
60 FPS Darstellung
120 Aktualisierungen/Sekunde

Frame 1 → Update → Update → Draw
Frame 2 → Update → Update → Draw
Frame 3 → Update → Update → Draw
```

Diese Darstellung zeigt ideale Timing-Bedingungen. Die tatsächliche Anzahl der Aktualisierungen hängt vom Timing des Browsers und der Systemleistung ab.

Tutisella! begrenzt die pro Frame verarbeitete Zeitspanne sowie die Anzahl der Aktualisierungen, um bei längeren Verzögerungen ein unkontrolliertes Aufstauen von Updates zu verhindern.

Die zeitliche Planung der Bildframes erfolgt über den `requestAnimationFrame()`-Mechanismus des Browsers.

[Quellcode ansehen | Algorithmus für festen Zeitschritt](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L255-L283)

[MDN | requestAnimationFrame](https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame)

## 6. Die Klasse GameLoop

Der Parameter `game`, den wir in den Funktionen `update` und `draw` verwenden, ist ein `GameLoop`-Objekt.

```dart
update: (GameLoop game, double delta) {
  // ...
},
```

Über dieses Objekt können wir auf den Laufstatus des Spiels, Zeitinformationen und Benutzereingaben zugreifen.

| Eigenschaft | Typ | Beschreibung |
|---|---|---|
| `canvas` | `GameCanvas` | Zeichenfläche des Spiels. |
| `isRunning` | `bool` | Laufstatus der Spielschleife. |
| `fps` | `double` | Geglättete Schätzung der Bildrate. |
| `elapsed` | `double` | Gesamte vergangene Zeit in der Simulation. |
| `delta` | `double` | Vergangene Zeit zwischen den letzten Bildframes. |
| `pointerX` | `double` | Horizontale Koordinate des Zeigers. |
| `pointerY` | `double` | Vertikale Koordinate des Zeigers. |
| `pointerDown` | `bool` | Ob der Zeiger gedrückt ist. |
| `keyDown()` | `bool` | Ob die angegebene Taste gedrückt ist. |

Zum Beispiel können wir die FPS- und Zeitinformationen des Spiels auf dem Bildschirm anzeigen.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.text(
    'FPS: ${game.fps.toStringAsFixed(0)}',
    20,
    30,
  );

  canvas.text(
    'Zeit: ${game.elapsed.toStringAsFixed(1)}',
    20,
    60,
  );
},
```

> Das an die Funktion `update` übergebene `delta` und `game.delta` stehen für unterschiedliche Werte. Für Bewegungs- und Physikberechnungen solltest du den festen Zeitschritt verwenden, der der Funktion `update` übergeben wird.

[Quellcode ansehen | GameLoop und GameCanvas](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart)

## 7. Zeichnen mit GameCanvas

`GameCanvas` ist die Klasse von Tutisella!, die zweidimensionale Zeichenoperationen durchführt.

```dart
final canvas = game.canvas;
```

### Hintergrund leeren

```dart
canvas.clear('#171717');
```

Du kannst die Fläche auch ohne Angabe einer Farbe leeren.

```dart
canvas.clear();
```

### Rechteck zeichnen

```dart
canvas.rectangle(
  100,
  150,
  200,
  80,
  color: '#2196F3',
);
```

Die Parameter stehen der Reihe nach für `x`, `y`, Breite und Höhe.

Beim Zeichnen eines Rechtecks geben die Koordinaten die obere linke Ecke an.

### Kreis zeichnen

```dart
canvas.circle(
  400,
  300,
  50,
  color: '#FF9800',
);
```

Die Parameter stehen der Reihe nach für die Mittelpunktskoordinaten und den Radius.

### Linie zeichnen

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

Die ersten beiden Werte geben den Startpunkt an, die anderen beiden den Endpunkt.

### Text zeichnen

```dart
canvas.text(
  'Punkte: 150',
  20,
  40,
  color: '#FFFFFF',
  font: 'bold 24px Arial',
);
```

### Abmessungen der Zeichenfläche auslesen

```dart
final width = canvas.width;
final height = canvas.height;
```

So kannst du deine Zeichnungen unabhängig von einer festen Auflösung positionieren.

```dart
canvas.circle(
  canvas.width / 2,
  canvas.height / 2,
  30,
  color: '#40E0D0',
);
```

### Transformationsoperationen

GameCanvas unterstützt auch die folgenden Transformationsmethoden.

| Methode | Aufgabe |
|---|---|
| `save()` | Speichert den aktuellen Zeichenzustand. |
| `restore()` | Stellt den gespeicherten Zeichenzustand wieder her. |
| `translate(x, y)` | Verschiebt den Ursprung des Koordinatensystems. |
| `rotate(radians)` | Dreht das Koordinatensystem im Bogenmaß. |
| `scale(x, y)` | Skaliert das Koordinatensystem. |
| `opacity(value)` | Legt die Transparenz der Zeichnungen fest. |

Erstellen wir zum Beispiel ein Quadrat, das sich kontinuierlich dreht.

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

Durch die Verwendung von `save()` und `restore()` verhindern wir, dass die Transformationen nachfolgende Zeichnungen beeinflussen.

## 8. Tastatursteuerung

Um eine Spielfigur über die Tastatur zu bewegen, können wir die Methode `keyDown()` nutzen.

```dart
double playerX = 400;
double playerY = 300;

const speed = 250.0;
```

Ändern wir die Position des Spielers innerhalb von `update`.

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

Anschließend zeichnen wir den Spieler.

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

Tutisella! verfolgt Tastatureingaben über die `KeyboardEvent.code`-Werte des Browsers.

| Taste | Verwendeter Code |
|---|---|
| A | `KeyA` |
| D | `KeyD` |
| W | `KeyW` |
| S | `KeyS` |
| Leertaste | `Space` |
| Enter | `Enter` |
| Escape | `Escape` |
| Pfeil links | `ArrowLeft` |
| Pfeil rechts | `ArrowRight` |
| Pfeil hoch | `ArrowUp` |
| Pfeil runter | `ArrowDown` |

Tastaturereignisse werden an die Spielfläche gebunden. Daher muss das Canvas-Element fokussiert sein, um die Tastatursteuerung nutzen zu können.

Ein Klick oder Tippen auf die Spielfläche fokussiert sie automatisch.

Wenn du möchtest, kannst du den Fokus auch programmatisch setzen.

```dart
State('my-game').focus();
```

### Den Spieler im Spielfeld halten

Um zu verhindern, dass der Spieler den Bildschirm verlässt, können wir die Dart-Methode `clamp()` verwenden.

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

So bleibt der Spieler vollständig innerhalb der Grenzen der Spielfläche.

## 9. Maus- und Touchscreen-Steuerung

Tutisella! verwaltet Zeigegeräte wie Maus, Touchscreen und Eingabestift über den Pointer-Events-Mechanismus.

```dart
update: (game, delta) {
  if (game.pointerDown) {
    playerX = game.pointerX;
    playerY = game.pointerY;
  }
},
```

In diesem Beispiel wird der Spieler an die jeweilige Koordinate verschoben, sobald der Benutzer die Maustaste drückt oder den Bildschirm berührt.

| Eigenschaft | Beschreibung |
|---|---|
| `pointerX` | Horizontale Position des Zeigers auf der Spielfläche |
| `pointerY` | Vertikale Position des Zeigers auf der Spielfläche |
| `pointerDown` | Ob der Zeiger gedrückt ist |

Tutisella! rechnet Zeigerkoordinaten in die tatsächliche Zeichenauflösung des Canvas um.

Stellen wir uns zum Beispiel vor, dass eine 800 Pixel breite Spielfläche per CSS mit einer Breite von 400 Pixeln dargestellt wird.

Wenn der Benutzer die horizontale Mitte des dargestellten Bereichs berührt, beträgt der Wert von `pointerX` ungefähr `400`.

Dadurch musst du bei unterschiedlichen Bildschirmgrößen keine eigene Koordinatenumrechnung durchführen.

[Quellcode ansehen | Tastatur- und Zeigerverwaltung](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L167-L253)

## 10. Physiksystem

Tutisella! bietet ein Physiksystem, das Berechnungen für Bewegung, Schwerkraft, Reibung, Abprallen und Kollisionen zwischen zweidimensionalen Spielobjekten durchführen kann.

Im Zentrum dieses Systems stehen zwei grundlegende Klassen.

- `PhysicsWorld`
- `PhysicsBody`

### PhysicsWorld

`PhysicsWorld` repräsentiert die Simulationsumgebung, in der sich die physikalischen Objekte befinden.

```dart
final world = PhysicsWorld(
  gravityX: 0,
  gravityY: 980,
  collisionIterations: 3,
);
```

| Parameter | Standard | Beschreibung |
|---|---|---|
| `gravityX` | `0` | Horizontale Gravitationsbeschleunigung |
| `gravityY` | `980` | Vertikale Gravitationsbeschleunigung |
| `collisionIterations` | `3` | Anzahl der Wiederholungen bei der Kollisionsauflösung |
| `onCollision` | `null` | Funktion, die bei einer Kollision aufgerufen wird |

### PhysicsBody

`PhysicsBody` repräsentiert ein Objekt, das an der Physiksimulation teilnimmt.

Erstellen wir ein rechteckiges Objekt.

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

Um ein kreisförmiges Objekt zu erstellen, können wir den Konstruktor `PhysicsBody.circle()` verwenden.

```dart
final ball = PhysicsBody.circle(
  id: 'ball',
  x: 400,
  y: 100,
  radius: 25,
  bounce: 0.8,
);
```

Bei Physikobjekten stehen `x` und `y` für den Mittelpunkt des Objekts. Dieses Detail ist besonders beim Zeichnen von Rechtecken wichtig.

### Eigenschaften eines Physikobjekts

| Eigenschaft | Beschreibung |
|---|---|
| `x`, `y` | Mittelpunktskoordinaten des Objekts |
| `width`, `height` | Abmessungen des Objekts |
| `velocityX`, `velocityY` | Horizontale und vertikale Geschwindigkeit |
| `accelerationX`, `accelerationY` | Horizontale und vertikale Beschleunigung |
| `mass` | Masse des Objekts |
| `gravity` | Faktor, der den Einfluss der Schwerkraft auf das Objekt bestimmt |
| `bounce` | Abprallkoeffizient nach einer Kollision |
| `friction` | Reibungskoeffizient bei Kontakt |
| `drag` | Bewegungswiderstand |
| `fixed` | Verhindert, dass das Objekt durch Physikberechnungen bewegt wird. |
| `solid` | Steuert, ob bei Kollisionen eine physikalische Reaktion angewendet wird. |
| `speed` | Aktueller Geschwindigkeitsbetrag des Objekts |
| `left`, `right` | Horizontale Grenzen des Objekts |
| `top`, `bottom` | Vertikale Grenzen des Objekts |

### Objekte zur Physikwelt hinzufügen

```dart
world.add(player);
world.add(ball);
```

Um die physikalischen Aktualisierungen der Objekte durchzuführen, musst du in der Spielschleife die Methode `step()` aufrufen.

```dart
update: (game, delta) {
  world.step(delta);
},
```

Um Physikobjekte darzustellen, können wir die Methode `GameCanvas.body()` nutzen.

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

Das Physiksystem berechnet die Positionen der Objekte. Mit welchen Farben und wie diese Objekte dargestellt werden, bestimmt hingegen die Zeichenfunktion.

## 11. Schwerkraft und Kollision

Erstellen wir eine einfache Physiksimulation.

Unser Ziel ist es, einen Ball zu erstellen, der unter dem Einfluss der Schwerkraft nach unten fällt und beim Aufprall auf den Boden abprallt.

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

Wir können diese Funktion aufrufen, wenn die Seite gestartet wird.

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

Die Methode `addBounds()` fügt um die Physikwelt herum vier feste Begrenzungsobjekte hinzu.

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

Wenn der Ball den Boden erreicht, erkennt das Physiksystem die Kollision und aktualisiert seine Geschwindigkeit gemäß dem Abprallkoeffizienten.

### Auf Kollisionen reagieren

```dart
final world = PhysicsWorld(
  onCollision: (collision) {
    print(collision.first.id);
    print(collision.second.id);
  },
);
```

Das `PhysicsCollision`-Objekt enthält die folgenden Informationen.

| Eigenschaft | Beschreibung |
|---|---|
| `first` | Das erste an der Kollision beteiligte Objekt |
| `second` | Das zweite an der Kollision beteiligte Objekt |
| `normalX` | Horizontale Komponente der Kontaktnormale |
| `normalY` | Vertikale Komponente der Kontaktnormale |
| `depth` | Eindringtiefe der Objekte ineinander |

Das Physiksystem von Tutisella! unterstützt die folgenden Formkombinationen.

- Rechteck - Rechteck
- Kreis - Kreis
- Kreis - Rechteck

Das aktuelle Physiksystem arbeitet mit achsenparallelen Rechtecken. Physikalische Kollisionen von gedrehten Polygonen werden nicht berechnet.

### Unterschied zwischen Solid und Fixed

```dart
final platform = PhysicsBody(
  x: 400,
  y: 550,
  width: 300,
  height: 30,
  fixed: true,
);
```

Mit `fixed: true` können wir eine Plattform erstellen, die sich durch physikalische Kräfte nicht bewegt.

```dart
final coin = PhysicsBody.circle(
  x: 300,
  y: 200,
  radius: 15,
  gravity: 0,
  solid: false,
);
```

Wenn `solid: false` verwendet wird, kann ein Kontakt erkannt werden, aber es wird verhindert, dass sich die Objekte physikalisch voneinander abstoßen.

Diese Eigenschaft ist nützlich, um Sammelobjekte, Kontrollpunkte und Auslösebereiche zu erstellen.

> Objekte, die miteinander in Kontakt bleiben, können in mehreren Physikschritten Kollisionsmeldungen erzeugen. Bei der Punktevergabe solltest du verhindern, dass dasselbe Objekt mehrfach gezählt wird.

[Quellcode ansehen | Physiksystem](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart)

[MDN | Zweidimensionale Kollisionserkennung](https://developer.mozilla.org/en-US/docs/Games/Techniques/2D_collision_detection)

## 12. Physikobjekte steuern

Die Klasse `PhysicsBody` bietet verschiedene Methoden, um Objekte programmatisch zu verwalten.

### Position eines Objekts ändern

```dart
player.moveTo(400, 300);
```

### Dem Objekt eine Geschwindigkeit geben

```dart
player.setVelocity(200, 0);
```

### Zur aktuellen Geschwindigkeit hinzufügen

```dart
player.push(0, -350);
```

Dieser Vorgang erzeugt eine plötzliche Geschwindigkeitsänderung nach oben. Er kann beispielsweise für das Springen einer Spielfigur genutzt werden.

### Kraft anwenden

```dart
player.applyForce(500, 0);
```

`applyForce()` wandelt die angewandte Kraft anhand der Masse des Objekts in eine Beschleunigung um.

```text
Beschleunigung = Kraft / Masse
```

Das Physiksystem setzt die angesammelten Beschleunigungswerte nach jedem `step()`-Aufruf zurück. Wenn du eine kontinuierliche Kraft anwenden möchtest, musst du den entsprechenden Aufruf innerhalb von `update` wiederholen.

### Objekt anhalten

```dart
player.stop();
```

Dieser Vorgang setzt die aktuelle Geschwindigkeit und Beschleunigung auf null zurück. Wenn die Schwerkraft aktiv ist, kann sich das Objekt im nächsten Physikschritt wieder bewegen.

### Ein Objekt an einem bestimmten Punkt finden

```dart
final selected = world.bodyAt(
  game.pointerX,
  game.pointerY,
);
```

Du kannst auch prüfen, ob ein Objekt eine bestimmte Koordinate enthält.

```dart
if (player.contains(game.pointerX, game.pointerY)) {
  print('Der Zeiger befindet sich über dem Spieler.');
}
```

## 13. Partikeleffekte mit ParticleEmitter

Um in Spielen visuelle Effekte wie Explosionen, Funken, Konfetti und Ähnliches zu erzeugen, werden Partikelsysteme verwendet.

Tutisella! stellt zu diesem Zweck die Klasse `ParticleEmitter` bereit.

```dart
final particles = ParticleEmitter(
  capacity: 1000,
);
```

`capacity` legt die maximale Anzahl an Partikeln fest, die gleichzeitig aktiv sein können.

### Partikel erzeugen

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

| Parameter | Beschreibung |
|---|---|
| `x`, `y` | Startposition der Partikel |
| `count` | Anzahl der zu erzeugenden Partikel |
| `speed` | Maximalwert der Anfangsgeschwindigkeit |
| `direction` | Ausbreitungsrichtung in Grad |
| `spread` | Streuungswinkel in Grad |
| `gravity` | Vertikale Beschleunigung |
| `lifetime` | Maximalwert der Partikellebensdauer in Sekunden |
| `size` | Maximalwert der Partikelgröße |
| `colors` | Verwendbare Farben |

Damit sich die Partikel bewegen und angezeigt werden können, musst du die Methoden `update` und `draw` aufrufen.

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

### Vorgefertigter Explosionseffekt

```dart
particles.explosion(
  400,
  300,
  count: 100,
);
```

### Vorgefertigter Konfetti-Effekt

```dart
particles.confetti(
  400,
  300,
  count: 80,
);
```

### Partikel löschen

```dart
particles.clear();
```

Tutisella! speichert Partikel, deren Lebensdauer abgelaufen ist, in einem Objektpool, um sie später wiederzuverwenden.

Dieser Ansatz wird als **Object Pooling** bezeichnet und hilft, die Speicherkosten zu reduzieren, die durch das ständige Erstellen neuer Objekte entstehen würden.

[Quellcode ansehen | ParticleEmitter](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart)

## 14. Spiel pausieren und verwalten

Auf eine gestartete Spielschleife kannst du mit der Funktion `getGame()` zugreifen.

```dart
final game = getGame('my-game');
```

Wenn kein Spiel mit der entsprechenden Kennung gefunden wird, wird `null` zurückgegeben.

### Pausieren

```dart
game?.pause();
```

### Fortsetzen

```dart
game?.resume();
```

### Vollständig stoppen

```dart
game?.stop();
```

Alternativ kannst du das Spiel auch über seine Kennung stoppen.

```dart
stopGame('my-game');
```

### Alle Spiele stoppen

```dart
stopAllGames();
```

Ein mit `pause()` pausiertes Spiel kann mit `resume()` fortgesetzt werden. `stop()` hingegen beendet die Spielschleife und entfernt die zugehörigen Ereignis-Listener. Um ein gestopptes Spiel erneut zu starten, muss `startGame()` aufgerufen werden.

Wir können diese Aktionen mit normalen Block-Komponenten verknüpfen.

```dart
Block.button(
  text: 'Pausieren',
  onClick: (_) {
    getGame('my-game')?.pause();
  },
)
```

```dart
Block.button(
  text: 'Fortsetzen',
  onClick: (_) {
    getGame('my-game')?.resume();

    State('my-game').focus();
  },
)
```

Tutisella! stoppt eine vorherige Spielschleife automatisch, wenn mit derselben Spielkennung ein neues Spiel gestartet wird.

Außerdem bereinigt es laufende Spielschleifen automatisch bei Seitenwechseln innerhalb der Anwendung.

## 15. Praktisches Beispiel: Lichtjagd

Entwickeln wir ein kleines Spiel, indem wir die bisher gelernten Funktionen nutzen.

Die Regeln unseres Spiels lauten wie folgt.

- Der Spieler steuert die Plattform am unteren Bildschirmrand.
- Er versucht, die von oben herabfallenden Lichtkugeln aufzufangen.
- Jede gefangene Kugel bringt einen Punkt ein.
- Jede verpasste Kugel kostet ein Leben.
- Mit steigender Punktzahl erhöht sich die Anfangsgeschwindigkeit der Kugeln.
- Der Spieler hat drei Leben.
- Bei jedem erfolgreichen Fang wird ein Partikeleffekt erzeugt.

Du kannst den folgenden Code direkt in `app.dart` verwenden.

```dart
import 'dart:math';

import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: startRound,

    builder: (_) => [
      Block.h1('Lichtjagd'),

      Block.p(
        'Bewege dich mit den Pfeiltasten oder streiche '
        'mit dem Finger über den Bildschirm.',
      ),

      Block.gameSurface(
        id: 'arena',
        width: 640,
        height: 360,
      ),

      Block.button(
        text: 'Zurücksetzen',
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
        'Punkte: $score',
        20,
        28,
      );

      canvas.text(
        'Leben: $lives',
        550,
        28,
      );

      if (lives == 0) {
        canvas.text(
          'Spiel vorbei! Punkte: $score',
          215,
          180,
          font: '22px sans-serif',
        );

        game.pause();

        return;
      }

      if (!started) {
        canvas.text(
          'Zum Starten tippen oder Leertaste drücken.',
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

### Funktionsprinzip des Spiels

Die vom Spieler gesteuerte Plattform ist mit `fixed: true` definiert.

```dart
final paddle = PhysicsBody(
  x: 320,
  y: 326,
  width: 100,
  height: 16,
  fixed: true,
);
```

Dadurch wird die Plattform nicht von der Schwerkraft beeinflusst. Wir ändern ihre Position selbst anhand der Tastatur- und Zeigereingaben.

Bei der Lichtkugel wurde `solid: false` verwendet.

```dart
solid: false,
```

Diese Eigenschaft ermöglicht es uns, den Kontakt zwischen Kugel und Plattform zu erkennen, verhindert jedoch ein physikalisches Abprallen.

Da sich in der Physikwelt nur zwei Objekte befinden, bedeutet jede auftretende Kollision einen erfolgreichen Fang.

```dart
onCollision: (_) {
  score++;

  drop();
},
```

Mit der Funktion `drop()` verschieben wir die Kugel an eine neue Startposition.

```dart
light.moveTo(
  16 + random.nextDouble() * 608,
  56,
);
```

Mit zunehmender Punktzahl des Spielers erhöhen wir die Anfangsgeschwindigkeit der Kugel.

```dart
light.velocityY = 60.0 + min(score, 10) * 8;
```

Aus dieser Berechnung ergeben sich die folgenden Geschwindigkeitswerte.

| Punkte | Anfangsgeschwindigkeit |
|---|---|
| 0 | 60 |
| 1 | 68 |
| 5 | 100 |
| 10 | 140 |
| 20 | 140 |

Die Funktion `min()` begrenzt die Geschwindigkeitserhöhung. So verhindern wir, dass das Spiel im späteren Verlauf unkontrollierbar schnell wird.

Schließlich verringern wir die Anzahl der Leben des Spielers, wenn die Kugel das Spielfeld vollständig nach unten verlässt.

```dart
if (light.top > game.canvas.height) {
  lives--;

  drop();
}
```

Erreicht die Anzahl der Leben null, wird die Game-Over-Nachricht gezeichnet und die Spielschleife pausiert.

Die Schaltfläche zum Zurücksetzen ruft die Funktion `startRound()` erneut auf und erzeugt einen neuen Spielzustand.

## 16. Leistung bei der Spieleentwicklung

In Echtzeitspielen können innerhalb einer Sekunde Hunderte von Berechnungen und Zeichenoperationen durchgeführt werden.

Daher können manche Vorgänge, die in normalen Webanwendungen nur geringe Kosten verursachen, innerhalb der Spielschleife zu erheblichen Leistungsproblemen führen.

### Vermeide das Erstellen neuer Objekte in jedem Frame

Die folgende Verwendung erstellt bei jedem Aktualisierungsschritt ein neues Objekt.

```dart
update: (game, delta) {
  final player = PhysicsBody(
    x: 100,
    y: 100,
  );
},
```

Es ist besser, das Objekt außerhalb der Spielschleife zu erstellen und seine aktuellen Werte zu aktualisieren.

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

### Rufe setState nicht in jedem Frame auf

```dart
update: (game, delta) {
  setState();
},
```

Diese Verwendung kann dazu führen, dass die gesamte Seite unnötig neu ausgewertet wird.

Sich ständig verändernde Objekte im Spiel solltest du über `GameCanvas` zeichnen.

Informationen in normalen Block-Komponenten wie Punktzahl oder Inventar kannst du hingegen nur dann aktualisieren, wenn sich ihre Werte ändern.

### Begrenze Physikberechnungen

Mit steigender Anzahl der zur Physikwelt hinzugefügten Objekte können auch die Kosten für Kollisionsberechnungen zunehmen.

Tutisella! sortiert die Objekte bei der Bestimmung von Kollisionskandidaten nach ihren horizontalen Grenzen und schließt bestimmte Objektpaare, die nicht miteinander kollidieren können, bereits frühzeitig aus.

Dennoch ist es wichtig, nicht mehr benötigte Objekte aus der Physikwelt zu entfernen.

```dart
world.remove(enemy);
```

Um alle Objekte zu entfernen, kannst du die folgende Methode verwenden.

```dart
world.clear();
```

### Lege die Aktualisierungsrate nach Bedarf fest

```dart
startGame(
  'my-game',
  updatesPerSecond: 60,
  maxStepsPerFrame: 5,

  update: (game, delta) {
    world.step(delta);
  },

  draw: (game) {
    // Zeichenoperationen
  },
);
```

Eine höhere Aktualisierungsrate kann die Physiksimulation sich schnell bewegender Objekte verbessern. Im Gegenzug steigt die Prozessorlast.

Die aktuelle Implementierung von `PhysicsWorld.step()` in Tutisella! wertet einen einzelnen Physikschritt mit maximal `1 / 30` Sekunde aus. Bei physikbasierten Spielen solltest du diese Grenze beim Festlegen der Aktualisierungsrate berücksichtigen.

### Spielzustand mit dem Server teilen

Wenn du ein Onlinespiel oder eine Bestenliste entwickelst, denke daran, dass vom Client gesendete Punktestände vom Benutzer manipuliert werden können.

```dart
await Client.send(
  '/api/game/score',
  {
    'score': score,
  },
);
```

Diese Anfrage übermittelt dem Server lediglich den vom Client gemeldeten Punktestand. Sie beweist nicht, dass die Punkte tatsächlich regelkonform erspielt wurden.

In kompetitiven Spielen solltest du serverseitig zusätzliche Mechanismen einrichten, um kritische Spielregeln, Punktestände und Belohnungen zuverlässig zu überprüfen.

## 17. Quellcodes

Das Spielsystem von Tutisella! befindet sich hauptsächlich im Verzeichnis `lib/src/utils/animation/`.

| Quelldatei | Zuständigkeit |
|---|---|
| [game_surface.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart) | Erstellung des HTML-Canvas-Elements |
| [game_types.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart) | GameLoop, GameCanvas und Ereignistypen |
| [game_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart) | Spielschleife, Zeichnen und Benutzereingaben |
| [physics.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart) | Physiksimulation und Kollisionsberechnungen |
| [particles.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart) | Partikelsystem und Objektpool |
| [animation_server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animation_server.dart) | Spiel- und Animationsentsprechungen in der Serverumgebung |

## Zusammenfassung

Wenn du ein Spiel mit Tutisella! entwickelst, kannst du grundsätzlich dem folgenden Arbeitsablauf folgen.

1. Erstelle mit `Block.gameSurface()` eine Spielfläche.
2. Bereite die Spielobjekte innerhalb von `pageStarted` vor.
3. Starte die Spielschleife mit `startGame()`.
4. Werte Benutzereingaben und Spiellogik innerhalb von `update` aus.
5. Wenn du Physik verwendest, schreite die Simulation mit `PhysicsWorld.step()` voran.
6. Zeichne die Spielwelt innerhalb von `draw` über `GameCanvas`.
7. Erzeuge bei Bedarf visuelle Effekte mit `ParticleEmitter`.
8. Verwalte die Spielschleife mit den Methoden `pause()`, `resume()` und `stop()`.

Mit diesen Mechanismen kannst du Plattformspiele, Reaktionsspiele, physikbasierte Rätsel, Lernsimulationen und verschiedene zweidimensionale Browserspiele entwickeln.
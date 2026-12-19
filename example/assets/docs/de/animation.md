# Animationsklasse

Wenn Nutzer bemerken, dass sich eine Benutzeroberfläche verändert, sorgt ein sanfter Übergang statt einer abrupten Änderung für ein angenehmes und verständliches Erlebnis. Ein sich öffnendes Menü, eine verschwindende Benachrichtigung oder eine hereingleitende Karte sind gute Beispiele dafür.

Tutisella! nutzt für solche Bewegungen das eigene Animationssystem des Browsers. Eine zusätzliche Bibliothek ist nicht erforderlich. Das gesamte Animationssystem besteht aus zwei Ebenen.

| Ebene | Wann verwenden? |
|---|---|
| Animierte Blöcke | Wenn die Benutzeroberfläche sanft übergehen soll, sobald sich ein Wert ändert. |
| `animate()` Funktion | Wenn du einen Block Bild für Bild selbst bewegen möchtest. |

Beide Ebenen verwenden die Klasse `Motion`. Schauen wir sie uns zuerst an.

> Partikeleffekte und Physik werden im Abschnitt [Spieleprogrammierung](/docs/game) erklärt. Diese Seite konzentriert sich auf Animationen der Benutzeroberfläche.

## 1. Die Klasse Motion

`Motion` bestimmt, wie lange eine Bewegung dauert und wie sie beschleunigt und abbremst.

```dart
const Motion(
  duration: Duration(milliseconds: 300),
  easing: 'ease-in-out',
)
```

| Parameter | Typ | Beschreibung |
|---|---|---|
| `duration` | `Duration` | Dauer der Bewegung. Standard ist 300 Millisekunden. |
| `easing` | `String` | Beschleunigungskurve. Kann jede beliebige CSS-Kurve sein. |

### Vorgefertigte Bewegungen

In den meisten Fällen musst du die Kurve nicht selbst schreiben.

| Bewegung | Dauer | Beschreibung |
|---|---|---|
| `Motion()` | 300 ms | Allzweck-Übergang, sanft am Anfang und am Ende. |
| `Motion.linear()` | 300 ms | Bewegt sich mit konstanter Geschwindigkeit. |
| `Motion.smooth()` | 300 ms | Entspricht `Motion()`. |
| `Motion.fast()` | 200 ms | Startet schnell und endet sanft. |
| `Motion.easeIn()` | 300 ms | Startet langsam. |
| `Motion.easeOut()` | 300 ms | Endet langsam. |
| `Motion.spring()` | ca. 700 ms | Schwingt leicht wie eine Feder und kommt zur Ruhe. |
| `Motion.elastic()` | ca. 700 ms | Eine starke Federbewegung. |
| `Motion.bounce()` | ca. 750 ms | Hüpft aus und kommt zur Ruhe. |

Du kannst die Dauer der vorgefertigten Bewegungen anpassen.

```dart
Motion.fast(duration: Duration(milliseconds: 120))
```

### Feder, Elastizität und Hüpfen

Diese drei Bewegungen erhalten statt einer Dauer Werte für Geschwindigkeit und Stärke.

```dart
Motion.spring(speed: 1.5, bounce: 0.5)
Motion.elastic(speed: 1)
Motion.bounce(speed: 1, strength: 0.8)
```

| Parameter | Bereich | Beschreibung |
|---|---|---|
| `speed` | 0.1 bis 10 | Je größer der Wert, desto kürzer die Bewegung. |
| `bounce` | 0 bis 1 | Bestimmt, wie stark die Feder nachschwingt. |
| `strength` | 0 bis 1 | Bestimmt die Intensität des Hüpfens. |

Werte außerhalb des Bereichs werden automatisch begrenzt.

### Eigene Kurve schreiben

Du kannst eine CSS-Kurve direkt angeben.

```dart
Motion.custom(
  easing: 'cubic-bezier(0.2, 0, 0, 1)',
  duration: Duration(milliseconds: 400),
)
```

Du kannst die Kurve auch als Dart-Funktion definieren. `Motion.sampled` misst deine Funktion in bestimmten Abständen und wandelt sie in eine für den Browser verständliche Kurve um.

```dart
Motion.sampled(
  duration: Duration(milliseconds: 500),
  curve: (t) => t * t,
)
```

`t` ist der Fortschritt der Bewegung und nimmt Werte zwischen 0 und 1 an. Der Parameter `samples` bestimmt die Anzahl der Messpunkte. Der Standardwert ist 48 und wird zwischen 2 und 120 gehalten.

## 2. Animierte Blöcke

Dies ist die einfachste Methode. Du änderst einen Wert und Tutisella! übernimmt den Übergang selbst.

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
              content: .h1('Hallo!'),
            ),
            .button(
              text: 'Anzeigen / Ausblenden',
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

Beim Klicken auf die Schaltfläche ändert sich der Wert von `visible` und `setState()` wertet die Benutzeroberfläche neu aus. Die Überschrift verschwindet nicht plötzlich, sondern blendet 300 Millisekunden lang aus.

Animierte Blöcke umschließen ihren Inhalt mit einem `div` und definieren einen Übergang für die jeweilige CSS-Eigenschaft. Daher kannst du jeden beliebigen anderen Block in diese Blöcke einsetzen.

### Gemeinsame Parameter

Alle animierten Blöcke verfügen über gemeinsame Parameter.

| Parameter | Beschreibung |
|---|---|
| `id` | Kennung des Blocks. Optional. |
| `content` | Der Inhalt, der animiert werden soll. Erforderlich. |
| `motion` | Dauer und Kurve des Übergangs. Standardwert ist `Motion()`. |

### Liste der Blöcke

| Block | Geänderte Eigenschaft | Spezielle Parameter |
|---|---|---|
| `animatedOpacity` | Deckkraft | `opacity` (zwischen 0 und 1) |
| `animatedScale` | Skalierung | `scale`, `origin` |
| `animatedRotation` | Drehung | `turns` (Anzahl voller Umdrehungen), `origin` |
| `animatedSlide` | Verschiebung | `x`, `y` (Pixel) |
| `animatedPadding` | Innenabstand | `padding`, `top`, `right`, `bottom`, `left` |
| `animatedContainer` | Mehrere CSS-Eigenschaften | `decoration`, `properties` |
| `animatedPositioned` | Position und Größe | `left`, `right`, `top`, `bottom`, `width`, `height` |
| `animatedAlign` | Ausrichtung | `x`, `y` (zwischen -1 und 1), `decoration` |
| `animatedSwitcher` | Inhaltswechsel | `switchKey` |
| `animatedSize` | Größe | `animateWidth` |
| `animatedCrossFade` | Übergang zwischen zwei Inhalten | `showSecond`, `first`, `second` |

Einige Beispiele.

```dart
.animatedScale(
  scale: hovered ? 1.2 : 1,
  motion: Motion.spring(),
  content: .p('Vergrößere mich'),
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
  content: .p('Kommt von unten'),
)
```

Der Wert `turns` gibt die Anzahl der vollen Umdrehungen an. 0.5 bedeutet eine halbe Drehung, also 180 Grad.

### animatedContainer

Dieser Block erhält ein `Decoration` und animiert geänderte CSS-Eigenschaften sanft.

```dart
.animatedContainer(
  decoration: Decoration(
    width: .px(selected ? 200 : 100),
    height: .px(100),
    backgroundColor: selected ? Colors.turquoise : Color(0x444444),
  ),
  motion: Motion.smooth(),
  content: .p('Box'),
)
```

Standardmäßig werden Breite, Höhe, Farben, Rahmen, Schatten, Abstände, Deckkraft und Transformationen überwacht. Wenn du nur bestimmte Eigenschaften überwachen möchtest, verwende den Parameter `properties`.

```dart
.animatedContainer(
  properties: ['background-color'],
  decoration: Decoration(
    backgroundColor: active ? Colors.turquoise : Color(0x444444),
  ),
  content: .p('Nur Farbübergang'),
)
```

### animatedAlign

Die Werte `x` und `y` liegen zwischen -1 und 1. `(-1, -1)` ist die obere linke Ecke, `(0, 0)` die Mitte und `(1, 1)` die untere rechte Ecke.

```dart
.animatedAlign(
  x: right ? 1 : -1,
  y: 0,
  decoration: Decoration(
    width: .px(300),
    height: .px(80),
  ),
  content: .p('Punkt'),
)
```

## 3. Inhaltswechsel animieren

Manche Übergänge bestehen nicht nur aus einem einzelnen Wert. Dafür gibt es drei spezielle Blöcke.

### animatedSwitcher

Der Inhalt wird sanft erneuert, sobald sich `switchKey` ändert.

```dart
.animatedSwitcher(
  switchKey: 'sayfa-$pageIndex',
  motion: Motion.fast(),
  content: .p('Seite $pageIndex'),
)
```

Solange der Schlüssel gleich bleibt, wird keine Animation abgespielt, selbst wenn sich der Inhalt ändert. Erzeuge den Schlüssel aus einem Wert, der den Inhalt eindeutig beschreibt.

### animatedSize

Wenn der Inhalt länger oder kürzer wird, springt die Größe nicht abrupt, sondern passt sich sanft an. Standardmäßig wird nur die Höhe animiert.

```dart
.animatedSize(
  motion: Motion.smooth(),
  animateWidth: false,
  content: .column(
    contents: [
      .p('Überschrift'),
      if (expanded) .p('Ausführliche Beschreibung erscheint hier.'),
    ],
  ),
)
```

### animatedCrossFade

Während einer von zwei Inhalten verblasst, erscheint der andere. Beide teilen sich denselben Platz.

```dart
.animatedCrossFade(
  showSecond: loggedIn,
  first: .p('Anmelden'),
  second: .p('Willkommen!'),
  motion: Motion.smooth(),
)
```

Der ausgeblendete Inhalt ist nicht anklickbar und wird auch vor Screenreadern verborgen.

## 4. Bild-für-Bild-Bewegung mit animate()

Animierte Blöcke wechseln zwischen zwei Zuständen. Für komplexere Bewegungen verwendest du die Funktion `animate()`. Zum Beispiel eine wackelnde Box oder eine Karte, die sanft auf den Bildschirm gleitet.

`animate()` findet einen Block über seine Kennung (`id`). Deshalb musst du dem Block, den du bewegen möchtest, eine `id` geben.

```dart
.column(
  contents: [
    .p('Schüttle mich', id: 'kutu'),
    .button(
      text: 'Schütteln',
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

Hier musst du `setState()` nicht aufrufen. `animate()` baut die Benutzeroberfläche nicht neu auf, sondern bewegt das vorhandene Element direkt im Browser.

### MotionFrame

Jedes Einzelbild definiert die CSS-Werte zu diesem Zeitpunkt.

| Parameter | Typ | Beschreibung |
|---|---|---|
| `styles` | `Map<String, String>` | CSS-Eigenschaften und Werte. Erforderlich. |
| `offset` | `double?` | Position des Einzelbilds in der Bewegung. 0 ist der Anfang, 1 das Ende. |
| `easing` | `String?` | Kurve für den Abschnitt nach diesem Einzelbild. |

Wenn kein `offset` angegeben wird, werden die Einzelbilder gleichmäßig verteilt. Du musst mindestens zwei Einzelbilder angeben. Bei weniger startet die Animation nicht.

```dart
frames: [
  MotionFrame(offset: 0, styles: {'opacity': '0'}),
  MotionFrame(offset: 0.8, styles: {'opacity': '1'}),
  MotionFrame(offset: 1, styles: {'opacity': '1'}),
]
```

### Parameter von animate()

| Parameter | Standard | Beschreibung |
|---|---|---|
| `id` | erforderlich | Kennung des zu bewegenden Blocks. |
| `frames` | erforderlich | Liste von `MotionFrame`. |
| `motion` | `Motion()` | Dauer und Kurve. |
| `delay` | null | Wartezeit vor dem Start. |
| `repeat` | `1` | Anzahl der Wiederholungen. `0` bedeutet endlose Wiederholung. |
| `direction` | `normal` | Richtung der Bewegung. |
| `keepEnd` | `false` | Wenn `true`, bleibt das Element nach dem Ende im letzten Einzelbild. |
| `respectReducedMotion` | `true` | Überspringt die Animation, wenn der Nutzer Bewegungen reduzieren möchte. |

### Richtung

| Wert | Bedeutung |
|---|---|
| `MotionDirection.normal` | Von Anfang bis Ende. |
| `MotionDirection.reverse` | Vom Ende zum Anfang. |
| `MotionDirection.alternate` | Abwechselnd vorwärts und rückwärts. |
| `MotionDirection.alternateReverse` | Zuerst rückwärts, dann vorwärts. |

Eine Box, die unendlich atmet, wird so geschrieben.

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

### Nach der Bewegung im letzten Einzelbild bleiben

Standardmäßig kehrt das Element nach Abschluss der Bewegung in seinen ursprünglichen Zustand zurück. Wenn es im Endzustand bleiben soll, verwende `keepEnd: true`.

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

### Neue Animation für denselben Block

Wenn `animate()` erneut für einen Block aufgerufen wird, wird die vorherige Animation auf diesem Block abgebrochen. Zwei Animationen kollidieren nie gleichzeitig.

## 5. Steuerung mit MotionPlayer

`animate()` gibt einen `MotionPlayer` zurück. Diesen kannst du speichern und die Animation darüber steuern. Da die Funktion ein `Future` zurückgibt, wird mit `await` gewartet.

```dart
MotionPlayer? oyuncu;

.button(
  text: 'Starten',
  onClick: (details) async {
    oyuncu = await animate('kutu', frames: kareler, repeat: 0);
  },
),
.button(
  text: 'Pausieren',
  onClick: (details) => oyuncu?.pause(),
),
```

| Mitglied | Beschreibung |
|---|---|
| `finished` | Ein `Future<bool>`, das nach Ende der Animation abgeschlossen wird. Gibt bei normalem Ende `true` zurück, bei Abbruch `false`. |
| `isPlaying` | Läuft die Animation gerade? |
| `pause()` | Pausiert die Animation. |
| `resume()` | Setzt ab der pausierten Stelle fort. |
| `reverse()` | Kehrt die Richtung um. |
| `cancel()` | Bricht die Animation ab. Das Element kehrt in seinen Ausgangszustand zurück. |
| `finish()` | Springt sofort zum letzten Einzelbild. |
| `seek(zaman)` | Springt zum angegebenen Zeitpunkt. |
| `setSpeed(hız)` | Ändert die Abspielgeschwindigkeit. 1 ist normal, 2 ist doppelt so schnell. |

Wenn du nach dem Ende einer Animation etwas ausführen möchtest, reicht es aus, auf `finished` zu warten.

```dart
final oyuncu = await animate('kutu', frames: kareler);
final bitti = await oyuncu?.finished ?? false;
if (bitti) {
  print('Animation abgeschlossen.');
}
```

### Einzelnen Block stoppen

```dart
stopAnimation('kutu');
stopAllAnimations();
```

`stopAnimation` bricht alle Animationen eines Blocks ab, `stopAllAnimations` alle Animationen auf der Seite.

## 6. Bewegung auf einer Kurve mit MotionPath

`MotionPath.quadratic` erzeugt fertige Einzelbilder für einen geschwungenen Pfad zwischen Start- und Endpunkt. Der Kontrollpunkt bestimmt, in welche Richtung sich die Kurve biegt.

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

Die Koordinaten sind in Pixeln angegeben und werden relativ zur Position des Blocks berechnet. Mit `samples` kannst du die Anzahl der Einzelbilder der Kurve festlegen. Der Standardwert ist 32 und wird zwischen 2 und 120 gehalten.

## 7. Sequenzielle und gleichzeitige Bewegung mit MotionTimeline

Um mehrere Animationen geordnet auszuführen, wird `MotionTimeline` verwendet. Jeder Schritt ist eine Funktion, die eine Animation startet.

### Sequenziell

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

Sobald `a` beendet ist, startet `b`.

### Gleichzeitig

```dart
await zaman.play(parallel: true);
```

Alle Schritte starten gleichzeitig.

`play()` gibt ein `Future<bool>` zurück. Wenn alle Schritte ohne Unterbrechung abgeschlossen werden, liefert es `true`. Wird einer abgebrochen oder nicht gefunden, liefert es `false`. Wenn du `play()` erneut aufrufst, während die Zeitleiste bereits läuft, gibt es sofort `false` zurück.

| Mitglied | Beschreibung |
|---|---|
| `play({parallel})` | Startet die Zeitleiste. |
| `pause()` | Pausiert laufende Schritte. |
| `resume()` | Setzt pausierte Schritte fort. |
| `cancel()` | Bricht die Zeitleiste und laufende Schritte ab. |

## 8. Einstellung für reduzierte Bewegung

Manche Nutzer aktivieren in ihrem Betriebssystem die Einstellung „Bewegung reduzieren“, weil sie sich durch bewegte Inhalte gestört fühlen. Tutisella! respektiert diese Einstellung.

- Aufrufe von `animate()` werden bei aktivierter Einstellung ohne Dauer und ohne Verzögerung in einem Schritt angewendet.
- Übergänge von `animatedSwitcher` und `animatedSize` werden übersprungen.

Wenn eine Animation Informationen vermittelt und in jedem Fall sichtbar sein muss, kannst du `respectReducedMotion: false` übergeben. Tue dies jedoch nur, wenn es wirklich notwendig ist.

## 9. Server und Client

Animationen laufen im Browser.

- Die Startwerte animierter Blöcke werden auf dem Server als HTML erzeugt.
- `animate()`, `stopAnimation()` und `stopAllAnimations()` tun auf dem Server nichts. `animate()` gibt auf dem Server `null` zurück.

Rufe die Funktion `animate()` daher in Ereignisfunktionen oder innerhalb von `pageStarted` auf. Wenn du sie beim Erstellen der Seite, also innerhalb von `builder`, aufrufst, passiert nichts, da das Element noch nicht im Browser vorhanden ist.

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
    .h1('Willkommen', id: 'baslik'),
  ],
)
```

## 10. Häufige Fehler

**Die Animation wird überhaupt nicht abgespielt.**
Stelle sicher, dass der in `animate()` angegebene Wert `id` mit der `id` des Blocks übereinstimmt. Eine nicht gefundene Kennung löst keinen Fehler aus, sondern gibt nur `null` zurück.

**Beim animierten Block ist kein Übergang sichtbar.**
Stelle sicher, dass du nach der Änderung des Werts `setState()` aufrufst. Prüfe außerdem, ob der richtige Parameter geändert wurde, etwa `opacity` für `animatedOpacity` oder `scale` für `animatedScale`.

**Nach dem Ende der Animation kehrt das Element in den Ausgangszustand zurück.**
Verwende `keepEnd: true`.

**Ich habe nur ein Einzelbild angegeben und die Animation ist nicht gestartet.**
Es werden mindestens zwei `MotionFrame` benötigt.

**Die Bewegung ist zu abrupt.**
Probiere `Motion.smooth()` oder `Motion.easeOut()` statt `Motion.spring()`. Eine Dauer zwischen 200 und 400 Millisekunden reicht für die meisten Benutzeroberflächen aus.

**Die Animationen sind bei manchen Nutzern überhaupt nicht sichtbar.**
Möglicherweise ist im Betriebssystem des Nutzers die Einstellung für reduzierte Bewegung aktiviert. Dies ist das erwartete Verhalten.

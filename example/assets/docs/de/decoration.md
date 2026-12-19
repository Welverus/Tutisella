# Stil und Decoration

Bei einer Seite oder einem Block ist nicht nur entscheidend, was angezeigt wird, sondern auch, wie es auf dem Bildschirm aussieht. Rohe CSS-Texte für jedes Element zu schreiben führt schnell zu Tippfehlern und hebelt die Typprüfung aus.

Tutisella! bietet dafür eine typisierte und vorhersehbare `Decoration`-Klasse. Von der Breite bis zum Schatten und von den Farben bis zur Bildlaufleiste kannst du alle CSS-Eigenschaften direkt in Dart mit Autovervollständigung schreiben.

## 1. Wie wird Decoration angewendet?

`Decoration` kann sowohl in der Klasse `Page` als auch in allen `Block`-Komponenten verwendet werden.

```dart
Block.column(
  decoration: Decoration(
    width: .px(360),
    padding: .px(20),
    backgroundColor: Color(0x171717),
    border: .of(width: 1, color: Color(0x262626)),
    borderRadius: .px(12),
  ),
  contents: [
    .h2('Hervorgehobene Karte'),
    .p('Alle Stileigenschaften werden typisiert definiert.'),
  ],
)
```

> Bei Verwendung der Punkt-Kurzschreibweise (`.px`, `.of`, `.center`) erkennt Dart den erwarteten CSS-Typ automatisch anhand des Parameters.

### Grundlegende Stilmethoden

| Methode | Rückgabewert | Beschreibung |
|---|---|---|
| `copyWith(...)` | `Decoration` | Ändert die angegebenen Felder und erzeugt eine neue Kopie. |
| `merge(other)` | `Decoration` | Führt zwei `Decoration`-Objekte zusammen und aktualisiert dabei überschneidende rohe Regeln. |
| `toMap()` | `Map<String, String>` | Gibt die erzeugten CSS-Eigenschaften als Schlüssel-Wert-Map zurück. |
| `toCss()` | `String` | Erzeugt einen kombinierten CSS-Text für das Inline-Attribut `style`. |

## 2. Maß- und Abstandseinheiten

Alle Felder wie Breite, Höhe, Außenabstand und Schriftgröße verfügen über eine eigene typisierte Werteklasse und bieten gemeinsame Maß-Konstruktoren.

```dart
Decoration(
  width: .percent(100),
  maxWidth: .px(960),
  minHeight: .vh(60),
  padding: .symmetric(vertical: 16, horizontal: 24),
  margin: .only(top: 12, bottom: 24),
  gap: .rem(1.5),
)
```

### Wichtigste unterstützte Einheiten

| Konstruktor | CSS-Entsprechung | Einsatzbereich |
|---|---|---|
| `.px(16)` | `16px` | Fester Pixelwert |
| `.pxResponsive(...)` | `16px` | Geräteabhängig angepasster Pixelwert |
| `.percent(50)` | `50%` | Prozentualer Anteil bezogen auf den Container |
| `.vw(80)` / `.vh(100)` | `80vw` / `100vh` | Breite und Höhe des Darstellungsbereichs |
| `.dvw(100)` / `.dvh(100)` | `100dvw` / `100dvh` | Dynamische Einheiten für den mobilen Darstellungsbereich |
| `.em(1.2)` / `.rem(1)` | `1.2em` / `1rem` | Von der Schriftgröße abhängige Maße |
| `.ch(60)` / `.pt(12)` | `60ch` / `12pt` | Zeichenbreite und Punkt-Einheit |

Für vierseitige Felder wie `Margin` und `Padding` stehen außerdem die Kurzformen `.symmetric(vertical: ..., horizontal: ...)` und `.only(top: ..., right: ..., bottom: ..., left: ...)` zur Verfügung.

## 3. Farben (Color und Colors)

Die Klasse `Color` ist direkt mit allen Eigenschaften kompatibel, die Farben akzeptieren, wie Hintergrund, Text, Rahmen, Schatten und Linien.

```dart
Decoration(
  color: Colors.turquoise,
  backgroundColor: Color(0x0A0A0A),
  borderColor: Color.rgba(255, 255, 255, 0.12),
)
```

### Möglichkeiten zur Erstellung von Color

| Verwendung | Beschreibung |
|---|---|
| `Color(0x0A0A0A)` | Erzeugt eine Farbe aus einem 24-Bit-Ganzzahl-Hexwert. |
| `Color.fromHex('#00D2D3')` | Liest einen Hex-Code als Text (3, 4, 6 oder 8 Stellen). |
| `Color.rgb(0, 210, 211)` | Erzeugt eine Farbe über Rot-, Grün- und Blaukanal (zwischen 0 und 255). |
| `Color.rgba(0, 210, 211, 0.5)` | Erstellt eine Farbe mit Transparenz (`0.0` bis `1.0`). |
| `Color.fromARGB(255, 0, 210, 211)` | Verwendet das klassische 0-255-Ganzzahlformat mit Alphakanal. |
| `Color.hsl(180, 100, 41)` | Erzeugt eine Farbe über Farbton-, Sättigungs- und Helligkeitswerte. |
| `Colors.turquoise` | Wählt aus standardisierten benannten CSS-Farbkonstanten. |

> Wenn ein ungültiger Hex-Code oder ein Kanalwert außerhalb des gültigen Bereichs übergeben wird, wirft Tutisella! keinen Fehler, sondern schreibt eine Warnung ins Protokoll und gibt sicherheitshalber `Colors.transparent` zurück.

## 4. Farbverläufe (Gradient)

Um mehrfarbige Übergänge für Hintergründe oder Texte zu erstellen, wird der Parameter `gradient` verwendet.

```dart
Decoration(
  gradient: Gradient.linear(
    [Colors.turquoise, Color(0x3B82F6)],
    angle: 135,
  ),
)
```

| Konstruktor | Beschreibung |
|---|---|
| `Gradient.linear(colors, {angle = 180})` | Erzeugt einen linearen Farbverlauf im angegebenen Winkel. |
| `Gradient.radial(colors)` | Erzeugt einen kreisförmigen Farbverlauf von der Mitte nach außen. |
| `Gradient.conic(colors, {angle = 0})` | Erzeugt einen konischen Verlauf im Uhrzeigersinn. |

`Gradient` erfordert mindestens zwei Farben. Wird nur eine Farbe angegeben oder ist die Liste leer, wird eine Warnung ausgegeben und der Farbverlauf deaktiviert. Bei Anwendung auf Bilder (`img`) wirkt er als Filterebene, deren Intensität über `imageOpacity` angepasst werden kann.

## 5. Rahmen, Schatten, Unschärfe und Bewegung

Häufig für Karten, Popups und interaktive Schaltflächen genutzte zusammengesetzte Eigenschaften sind ebenfalls typisiert.

```dart
Decoration(
  border: .of(width: 2, style: .solid, color: Colors.turquoise),
  borderRadius: .px(16),
  boxShadow: .combine([
    .offset(x: 0, y: 12, blur: 28, color: Color.rgba(0, 0, 0, 0.35)),
  ]),
  backdropFilter: .blur(12),
  transform: .rotate(-2),
  transition: .seconds(0.25),
)
```

| Eigenschaft | Häufig genutzter Helfer | Beschreibung |
|---|---|---|
| `border` | `Border.of(width:, style:, color:)` | Definiert Stärke, Linienstil und Farbe in einer Zeile. |
| `boxShadow` | `BoxShadow.offset(...)` / `.combine([...])` | Definiert einzelne oder mehrere Box-Schatten. |
| `backdropFilter` | `BackdropFilter.blur(10)` | Zeichnet den Hintergrund weich oder passt die Helligkeit an. |
| `transform` | `Transform.rotate`, `.translateX`, `.translateY` | Dreht oder verschiebt das Element. |
| `transition` | `Transition.seconds(0.2)` / `.easeInOut` | Sorgt für sanfte Übergänge bei Zustandsänderungen. |

## 6. Benutzerdefinierte Bildlaufleiste (ScrollBar)

Mit `scrollBar` kannst du die Bildlaufleiste einer Seite oder eines scrollbaren Blocks ausblenden oder farblich an dein Theme anpassen.

```dart
Decoration(
  overflowY: .scroll,
  scrollBar: ScrollBar(
    visible: true,
    width: .px(8),
    color: Color(0x404040),
    hoverColor: Colors.turquoise,
    backgroundColor: Color(0x121212),
    borderRadius: .px(8),
  ),
)
```

Um die Bildlaufleiste vollständig auszublenden, genügt `ScrollBar(visible: false)`.

## 7. Rohe CSS-Regeln (raw)

Wenn du eine neue oder browserspezifische CSS-Regel hinzufügen möchtest, für die du noch keinen speziellen Konstruktor nutzen willst, kannst du die Map `raw` verwenden.

```dart
Decoration(
  padding: .px(16),
  raw: {
    'aspect-ratio': '16 / 9',
    'scroll-snap-align': 'start',
  },
)
```

Die in `raw` eingetragenen Regeln werden dem endgültigen Inline-Stil hinzugefügt. Wenn du regelmäßig genutzte Stile jedoch möglichst über typisierte Parameter definierst, erkennst du Fehler frühzeitig.

## 8. Häufige Fehler

**Ich habe einen numerischen Maßwert direkt angegeben, aber er wurde nicht akzeptiert.**
Statt `width: 100` musst du Konstruktoren verwenden, die die Maßeinheit angeben, wie `width: .px(100)` oder `width: .percent(100)`.

**Ich habe für `margin` einen negativen Wert angegeben, aber `padding` akzeptiert ihn nicht.**
Gemäß dem CSS-Standard darf `margin` negative Werte annehmen, während Felder wie `padding`, `width` und `height` auf mindestens `0` begrenzt sind. Wenn du einen negativen Wert angibst, gibt Tutisella! eine Warnung aus und verwendet `0`.

**Der Farbverlauf oder Schatten ist nicht sichtbar.**
Stelle sicher, dass du für `Gradient` mindestens 2 Farben angibst und bei `BoxShadow` die Werte für Unschärfe (`blur`) oder Position (`x`, `y`) einen sinnvollen Wert ungleich `0` haben.

**Ich habe mit `copyWith` das Feld `raw` hinzugefügt, aber die alten Regeln wurden gelöscht.**
`copyWith` ersetzt die alte `raw`-Map durch die neu übergebene. Um die rohen Regeln zweier `Decoration`-Objekte ohne Verlust zu kombinieren, verwende die Methode `merge()`.

## Zusammenfassung

| Bedarf | Verwenden |
|---|---|
| Größe und Abstände definieren | `.px()`, `.percent()`, `.vw()`, `.vh()`, `.symmetric()`, `.only()` |
| Pixelwert abhängig vom Bildschirm angeben | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| Farbe definieren | `Color(...)`, `Color.rgba(...)`, `Colors` |
| Mehrfarbigen Hintergrund hinzufügen | `Gradient.linear`, `Gradient.radial`, `Gradient.conic` |
| Rahmen und Schatten setzen | `Border.of(...)`, `BoxShadow.offset(...)` |
| Bildlaufleiste ausblenden | `ScrollBar(visible: false)` |
| Nicht unterstütztes rohes CSS schreiben | `Decoration(raw: {...})` |

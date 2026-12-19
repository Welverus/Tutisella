# Responsives Design

Wenn eine Webanwendung nur für breite Computerbildschirme gestaltet wird, stoßen Smartphone- oder Tablet-Nutzer auf überlaufende Texte und fehlerhafte Menüs.

Tutisella! bietet die Maßeinheit `pxResponsive` zusammen mit dem reaktiven Objekt `Page.info`, damit du die Gerätegröße ohne zusätzliche CSS-Media-Queries verwalten kannst.

## 1. Wie werden Bildschirm-Breakpoints bestimmt?

Tutisella! teilt den Gerätetyp anhand der Browserbreite (`window.innerWidth`) in drei Gruppen ein.

| Eigenschaft | Bedingung (Browser) | Server-Standardwert |
|---|---|---|
| `Page.info.isMobile` | `width < 768` | `false` |
| `Page.info.isTablet` | `width >= 768` und `width < 1024` | `false` |
| `Page.info.isDesktop` | `width >= 1024` | `true` |

Darüber hinaus können auch Ausrichtungs- und Touch-Informationen ausgelesen werden.

```dart
final info = Page.info;
if (info.isPortrait) {
  print('Hochformat: ${info.width}x${info.height}');
}
```

## 2. Responsive Maße in einer Zeile mit pxResponsive

Alle pixelbasierten CSS-Klassen wie `Margin`, `Padding`, `Width`, `Height`, `FontSize` und `Gap` unterstützen den Konstruktor `.pxResponsive(...)`.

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
      'Responsiver Titel',
      decoration: Decoration(
        fontSize: .pxResponsive(isDesktop: 48, isTablet: 36, isMobile: 26),
      ),
    ),
    .p('Bei Änderung der Bildschirmgröße werden die Maße automatisch aktualisiert.'),
  ],
)
```

### Reihenfolge der Wertübernahme

Du musst nicht alle drei Parameter angeben. Fehlt der Wert für ein Gerät, verwendet Tutisella! einen anderen Wert gemäß einer festgelegten Prioritätsreihenfolge; ist keiner angegeben, wird `0` zurückgegeben.

| Aktives Gerät | Suchreihenfolge |
|---|---|
| Mobil (`isMobile`) | `isMobile` -> `isTablet` -> `isDesktop` -> `0` |
| Tablet (`isTablet`) | `isTablet` -> `isMobile` -> `isDesktop` -> `0` |
| Desktop (`isDesktop`) | `isDesktop` -> `isTablet` -> `isMobile` -> `0` |

Wenn du zum Beispiel nur `isDesktop: 32` und `isMobile: 16` angibst, wird auf dem Tablet zuerst `isTablet` gesucht; da dieser leer ist, übernimmt es den Wert von `isMobile` (`16`). Wenn du nur `isMobile: 12` angibst, wird auf allen Geräten `12` verwendet.

## 3. Das Layout mit Page.info ändern

Du kannst nicht nur Maße, sondern auch direkt die Komponentenstruktur an die Bildschirmbreite anpassen. Karten, die auf dem Desktop nebeneinander (`row`) liegen, auf Mobilgeräten untereinander (`column`) anzuordnen, ist das häufigste Beispiel dafür.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;
    final items = [
      _kart('Schnelle Einrichtung'),
      _kart('Eine Sprache: Dart'),
      _kart('Automatisches SEO'),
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

> Sobald `Page.info` innerhalb von `builder` gelesen wird, registriert Tutisella! diese Abhängigkeit. Wenn das Browserfenster neu skaliert wird (`resize` oder `orientationchange`), wird die Seite automatisch neu gerendert.

## 4. Alle verfügbaren Eigenschaften von Page.info

| Eigenschaft | Typ | Beschreibung |
|---|---|---|
| `width` / `height` | `int` | Breite und Höhe des Viewports in Pixeln. |
| `screenWidth` / `screenHeight` | `int` | Breite und Höhe des physischen Gerätebildschirms. |
| `devicePixelRatio` | `double` | Pixeldichteverhältnis des Bildschirms. |
| `isMobile` / `isTablet` / `isDesktop` | `bool` | Geräteklasse anhand der Bildschirmbreite. |
| `isLandscape` / `isPortrait` | `bool` | Querformat- oder Hochformatausrichtung des Bildschirms. |
| `isTouch` | `bool` | Ob das Gerät Touch-Eingaben unterstützt. |
| `prefersDarkMode` | `bool` | Dunkelmodus-Präferenz des Benutzers. |
| `prefersReducedMotion` | `bool` | Präferenz für reduzierte Bewegung. |
| `isOnline` / `isVisible` / `isFocused` | `bool` | Netzwerkverbindung, Tab-Sichtbarkeit und Fokusstatus. |

## 5. Verhalten auf Server und Client

Während die erste HTML-Antwort auf dem Server erzeugt wird, ist die tatsächliche Bildschirmbreite des Browsers noch nicht bekannt. Daher arbeitet `Page.info` auf dem Server mit Standardwerten (`width: 1024`, `height: 768`, `isDesktop: true`).

Wenn die Seite im Browser geöffnet wird, misst der Client die tatsächliche Bildschirmbreite. Weicht die Browsergröße vom ersten Render ab, wird die Oberfläche umgehend aktualisiert.

> Anstatt auf dem Server feste große Pixelwerte zu berechnen, minimieren flexible Maße wie `.percent(90)`, `maxWidth: .px(500)` oder `.pxResponsive(...)` Layout-Sprünge beim ersten Laden.

## 6. Häufige Fehler

**Ich habe das Fenster verkleinert, aber `Page.info.isMobile` hat sich nicht geändert.**
Speichere den Wert von `Page.info` nicht in einer globalen Variable außerhalb der Seite, sondern lies ihn frisch innerhalb der Funktion `builder` oder `schema`.

**Auf dem Server wird nicht die mobile Oberfläche gerendert.**
Da die Bildschirmbreite während der Serveranfrage unbekannt ist, wird das erste HTML immer mit dem Desktop-Standard erzeugt; sobald der Client geladen ist, wechselt er zur tatsächlichen Gerätegröße.

**Ich konnte keinen Prozentwert an `pxResponsive` übergeben.**
`pxResponsive` ist ausschließlich für Pixelwerte konzipiert. Für Prozent- oder Viewport-Einheiten verwende `.percent(...)`, `.vw(...)` oder den Ansatz `Page.info.isMobile ? .percent(90) : .px(500)`.

## Zusammenfassung

| Bedarf | Verwendung |
|---|---|
| Pixelmaß je nach Gerät angeben | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| Auf Mobilgeräten einen anderen Blockbaum rendern | `if (Page.info.isMobile)` |
| Aktuelle Breite in Echtzeit abrufen | `Page.info.width` |
| System-Dunkelmodus prüfen | `Page.info.prefersDarkMode` |
| Bewegungssensitivität prüfen | `Page.info.prefersReducedMotion` |

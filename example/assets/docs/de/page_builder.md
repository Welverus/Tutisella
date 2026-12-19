# Seitenstruktur

In einer Webanwendung rufen Nutzer verschiedene Adressen auf, um unterschiedliche Inhalte zu erreichen. Die Startseite eines Onlineshops, Produktdetails, das Nutzerprofil und der Warenkorb sind typische Beispiele dafür.

In Tutisella! wird jede dieser Seiten mit der Klasse `Page` definiert. Die Adresse, der Inhalt, das Erscheinungsbild, der Lebenszyklus und die Interaktionen der Seite mit dem Browser werden über diese Klasse verwaltet.

In diesem Abschnitt betrachten wir den Aufbau der Klasse `Page`, ihre verfügbaren Parameter und die Erstellung von Seiten.

## 1. Eine Seite definieren

In ihrer einfachsten Form lässt sich eine Seite wie folgt erstellen.

```dart
Page(
  path: '/',
  builder: (data) {
    return [
      Block.h1('Startseite'),
      Block.p('Willkommen auf meiner Website.'),
    ];
  },
)
```

Der einzige Pflichtparameter der Klasse `Page` ist der Wert `path`. Um jedoch Inhalte darstellen zu können, müssen wir auch die Funktion `builder` definieren.

Es ist auch möglich, eine Seite in einer separaten Dart-Funktion zu definieren.

```dart
Page homePage() {
  return Page(
    path: '/',
    builder: (data) {
      return [
        .h1('Startseite'),
        .p('Willkommen auf meiner Website.'),
      ];
    },
  );
}
```

Anschließend können wir die erstellte Seite in `app.dart` registrieren.

```dart
List<Page> pages() => [
  homePage(),
];
```

Wenn dein Projekt wächst, verbessert die Definition jeder Seite in einer eigenen Datei die Lesbarkeit und Wartbarkeit des Quellcodes.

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

Diese Verzeichnisstruktur ist eine Empfehlung. Tutisella! schreibt nicht vor, in welchen Unterverzeichnissen du deine Seiten ablegst.

## 2. Page-Parameter

Die Klasse `Page` bietet verschiedene Parameter, um unterschiedliche Eigenschaften einer Seite zu verwalten.

| Parameter | Typ | Beschreibung |
|---|---|---|
| `path` | `String` | Legt die Adresse der Seite fest. |
| `builder` | `Function` | Erstellt die Benutzeroberfläche der Seite. |
| `decoration` | `Decoration?` | Legt die CSS-Eigenschaften des Seitenkörpers fest. |
| `theme` | `TutisellaTheme?` | Bestimmt das allgemeine Theme der Seite. |
| `isDarkTheme` | `bool?` | Steuert Browser-Hinweise zum dunklen Theme. |
| `seo` | `Seo?` | Definiert seitenspezifische SEO-Informationen. |
| `imports` | `List<Import>?` | Fügt der Seite externe Ressourcen hinzu. |
| `pageStarted` | `Function?` | Wird ausgeführt, wenn die Seite clientseitig gestartet wird. |
| `pageClosed` | `Function?` | Wird ausgeführt, wenn die aktuelle Seite bei einem In-App-Seitenwechsel geschlossen wird. |
| `exportStatic` | `bool?` | Ermöglicht den statischen Export der Seite. |
| `cacheEnabled` | `bool` | Aktiviert den Seiten-Cache. |
| `cacheDuration` | `Duration` | Legt die Dauer fest, für die die Seite im Cache gehalten werden darf. |
| `preloadEnabled` | `bool` | Ermöglicht das Vorabladen der Seite. |
| `windowEvents` | `Map<String, EventCallback>` | Definiert Ereignisse des Browser-Fensters. |
| `documentEvents` | `Map<String, EventCallback>` | Definiert Ereignisse des HTML-Dokuments. |

Zusätzlich zu diesen Parametern lassen sich zahlreiche Browser-Ereignisse direkt über die Klasse `Page` definieren.

Alle Parameter und Standardwerte der Klasse kannst du im [Page-Quellcode](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) einsehen.

## 3. Path und Seitenadressen

`path` legt fest, über welchen URL-Pfad eine Seite erreichbar ist.

```dart
Page(
  path: '/about',
  builder: (data) => [
    .h1('Über uns'),
  ],
)
```

In der Entwicklungsumgebung ist diese Seite unter `http://localhost:8884/about` erreichbar.

Definieren wir mehrere Seiten.

```dart
List<Page> pages() => [
  Page(
    path: '/',
    builder: (_) => [
      .h1('Startseite'),
    ],
  ),
  Page(
    path: '/about',
    builder: (_) => [
      .h1('Über uns'),
    ],
  ),
  Page(
    path: '/contact',
    builder: (_) => [
      .h1('Kontakt'),
    ],
  ),
];
```

Tutisella! vergleicht die Adresse der eingehenden Anfrage mit den registrierten Seiten und bestimmt so, welche Seite erstellt wird.

| Anfrageadresse | Angezeigte Seite |
|---|---|
| `/` | Startseite |
| `/about` | Über uns |
| `/contact` | Kontakt |
| `/example` | 404 Seite nicht gefunden |

Achte beim Definieren von Seitenadressen auf Groß- und Kleinschreibung sowie auf ein abschließendes `/` am Ende der Adresse. Im aktuellen Routing-System werden `/about` und `/about/` als unterschiedliche Adressen behandelt.

### Dynamische Seitenadressen

Stellen wir uns eine Buchverkaufs-Anwendung mit Tausenden verschiedenen Büchern vor. Anstatt für jedes Buch eine eigene `Page` zu definieren, können wir eine variable Adresse verwenden.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      .h1('Buchdetails'),
      .p('Buchnummer: $id'),
    ];
  },
)
```

Der Ausdruck `:id` in der Adresse definiert einen dynamischen Parameter.

| Aufgerufene Adresse | Wert von `id` |
|---|---|
| `/books/1` | `1` |
| `/books/42` | `42` |
| `/books/abc` | `abc` |

Dynamische Adressparameter werden als Typ `String` übergeben. Wenn du einen numerischen Wert erwartest, musst du Umwandlung und Validierung selbst durchführen.

```dart
final id = int.tryParse(data['routeParams']['id']);
```

Du kannst auch mehrere dynamische Parameter definieren.

```dart
Page(
  path: '/categories/:category/books/:id',
  builder: (data) {
    final params = data['routeParams'];

    return [
      .h1('Kategorie: ${params['category']}'),
      .p('Buch: ${params['id']}'),
    ];
  },
)
```

Beim Aufruf der Adresse `/categories/history/books/25` enthält `routeParams` die folgenden Daten.

```json
{
  "category": "history",
  "id": "25"
}
```

Tutisella! prüft zuerst feste Adressen und danach dynamische Adressen. Wenn also `/books/new` und `/books/:id` gemeinsam definiert sind, trifft eine Anfrage an `/books/new` auf die feste Seite zu.

Diese Vorgänge werden von den Methoden `isDynamic`, `matchPath()` und `find()` in der Klasse `Page` ausgeführt.

[Quellcode ansehen | Algorithmus zur Seitenzuordnung](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/page.dart#L144-L186)

## 4. Die Builder-Funktion

`builder` ist die Funktion, die den Inhalt der Seite erzeugt, der dem Nutzer angezeigt wird.

Ihre Definition im Quellcode lautet wie folgt.

```dart
final List<Block> Function(Map<String, dynamic> data)? builder;
```

Aus dieser Definition lassen sich drei wichtige Schlussfolgerungen ziehen.

- `builder` erhält als Parameter eine `Map<String, dynamic>`.
- Sie gibt eine `List<Block>` zurück.
- Es ist eine synchron arbeitende Funktion.

Innerhalb des Builders kannst du die Bedingungen, Schleifen, Variablen und Funktionen von Dart verwenden.

```dart
Page(
  path: '/books',
  builder: (data) {
    final books = [
      'Çalıkuşu',
      'Kürk Mantolu Madonna',
      'İnce Memed',
    ];

    return [
      .h1('Meine Bibliothek'),

      if (books.isEmpty)
        .p('Es sind noch keine Bücher vorhanden.'),

      for (final book in books)
        .p(book),
    ];
  },
)
```

In diesem Beispiel haben wir die Ausdrücke `if` und `for` genutzt, die in Dart innerhalb von Collections verwendet werden können.

Wenn wir der Liste ein neues Buch hinzufügen und die Oberfläche neu ausgewertet wird, erscheint auch das neue Buch automatisch im Inhalt.

Weitere Informationen zu diesen Sprachfunktionen findest du in der Dokumentation zu [Dart Collections](https://dart.dev/language/collections).

### Wann wird der Builder ausgeführt?

Die Funktion `builder` kann während der Laufzeit der Anwendung mehrfach aufgerufen werden.

Zum Beispiel:

- Wenn der Server das erste HTML-Dokument erstellt,
- Wenn der Browser die clientseitige Oberfläche vorbereitet,
- Wenn `setState()` aufgerufen wird,
- Wenn sich von der Seite genutzte Bildschirminformationen ändern,
- Wenn ein In-App-Seitenwechsel stattfindet.

Deshalb solltest du es vermeiden, innerhalb von `builder` Vorgänge auszuführen, die nicht bei jedem Aufruf wiederholt werden sollen.

Die folgende Verwendung ist ein Beispiel dafür.

```dart
builder: (data) {
  Client.send('/api/visit', {});

  return [
    .h1('Startseite'),
  ];
},
```

Dieser Ansatz kann dazu führen, dass dieselbe HTTP-Anfrage bei jeder Neuerstellung der Oberfläche wiederholt wird.

Für einmalige clientseitige Aktionen empfiehlt sich `pageStarted` und für vom Nutzer ausgelöste Aktionen die jeweiligen Ereignisfunktionen.

## 5. Der Parameter data im Builder

Das an die Funktion `builder` übergebene `data` enthält die Daten, die bei der Erstellung der Seite benötigt werden.

Diese Daten können vom Server festgelegt werden.

Nehmen wir zum Beispiel an, der Server erstellt die folgende Antwort.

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

Diese Daten können wir direkt innerhalb der Seite verwenden.

```dart
Page(
  path: '/profile',
  builder: (data) {
    final username = data['username'] as String? ?? 'Gast';
    final age = data['age'] as int?;
    final isPremium = data['isPremium'] == true;

    return [
      .h1(username),

      if (age != null)
        .p('Alter: $age'),

      if (isPremium)
        .strong('Premium-Mitglied'),
    ];
  },
)
```

`Server.getPage()` muss innerhalb der Funktion `handle` des Servers verwendet werden, und die angegebene Adresse muss mit der Anfrageadresse übereinstimmen.

Die übertragenen Daten müssen in das JSON-Format umwandelbar sein.

### Wie werden Daten an den Browser übertragen?

Tutisella! wandelt die vom Server kommenden Seitendaten in das JSON-Format um. Anschließend platziert es sie mithilfe von UTF-8 und Base64 in einem `meta`-Element im HTML-Dokument.

```html
<meta name="tutisella-page-data" content="...">
```

Der clientseitige JavaScript-Code liest diese Daten aus und wandelt sie wieder in Dart-Objekte um. So können Server und Client dieselben Startdaten verwenden.

**Wichtig für die Sicherheit:** Base64 ist ein Kodierungsverfahren und bietet keine Vertraulichkeit. Alle Informationen, die du zu `data` hinzufügst, können vom Browser ausgelesen werden. Auch ein Wert, den du nicht in der Oberfläche anzeigst, kann im HTML-Quelltext enthalten sein.

Daher solltest du keine Passwörter, privaten API-Schlüssel oder Informationen, die ausschließlich auf dem Server bleiben müssen, zu `data` hinzufügen.

Zugehörige Implementierungen:

- [Serverseitige Aufbereitung der Seitendaten](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)
- [Clientseitiges Auslesen der Seitendaten](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 6. Das Erscheinungsbild der Seite konfigurieren

Tutisella! bietet die Parameter `decoration` und `theme`, um das Erscheinungsbild einer Seite zu steuern.

### Decoration

Die der Seite übergebene `Decoration` legt die Stileigenschaften des `body`-Elements im HTML-Dokument fest.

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
    .h1('Hallo Welt!'),
    .p('Ich bin in der Mitte der Seite.'),
  ],
)
```

In diesem Beispiel sind die direkten Kindkomponenten der Seite horizontal und vertikal zentriert.

### Theme

`TutisellaTheme` bestimmt das allgemeine Erscheinungsbild der innerhalb der Seite verwendeten Komponenten.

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

Das erstellte Theme können wir auf mehreren Seiten verwenden.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Startseite'),
  ],
)
```

Der Standardwert des Parameters `isDarkTheme` ist auf `true` festgelegt. Dieser Parameter steuert das Senden von Metadaten zum dunklen Farbschema an den Browser. Die Theme-Farben wiederum werden über `TutisellaTheme` konfiguriert.

[Quellcode ansehen | TutisellaTheme](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/theme.dart)

## 7. Externe Ressourcen und SEO

### Imports

Möglicherweise möchtest du auf einer Seite externe Schriftarten, CSS-Dateien oder JavaScript-Bibliotheken verwenden.

Diese Ressourcen lassen sich über den Parameter `imports` definieren.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono'),
    Import.css('/assets/styles.css'),
    Import.js('/assets/script.js'),
  ],
  builder: (_) => [
    .h1('Startseite'),
  ],
)
```

Tutisella! fügt die definierten Ressourcen in den `head`-Bereich des HTML-Dokuments ein.

Zu den unterstützten Ressourcentypen gehören `googleFont`, `localFont`, `css`, `js` und `favicon`.

[Quellcode ansehen | Import](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/assets/import.dart)

### SEO

Jede Seite kann über eigene Informationen für Suchmaschinen und soziale Medien verfügen.

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'Über uns',
    description: 'Informationen über unser Team und unsere Arbeit.',
    language: 'tr',
    keywords: [
      'Tutisella',
      'Dart',
      'Webentwicklung',
    ],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Über uns'),
  ],
)
```

Tutisella! führt die in `Tutisella().init()` definierten globalen SEO-Einstellungen mit den seitenspezifischen Einstellungen zusammen.

So musst du Informationen, die für alle Seiten gemeinsam gelten, nicht jedes Mal neu definieren.

[Quellcode ansehen | Seo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

## 8. Lebenszyklus einer Seite

Der Beginn der Anzeige einer Seite und das Schließen der aktuellen Seite, wenn der Nutzer zu einer anderen Seite wechselt, sind zwei wichtige Phasen, die die Anwendung verwalten muss.

Tutisella! bietet für diese Vorgänge die Funktionen `pageStarted` und `pageClosed`.

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('Profilseite gestartet.');
  },

  pageClosed: () {
    print('Profilseite verlassen.');
  },

  builder: (_) => [
    .h1('Profil'),
  ],
)
```

### pageStarted

Wird ausgeführt, nachdem die clientseitige Oberfläche der Seite vorbereitet wurde.

Sie kann für folgende Vorgänge verwendet werden.

- HTTP-Anfragen ausführen.
- Informationen aus der lokalen Datenbank lesen.
- Eine Animation starten.
- Einen Timer erstellen.
- Den Zustand einer bestimmten Komponente aktualisieren.

```dart
Page(
  path: '/profile',

  pageStarted: () async {
    final result = await Client.send('/api/profile', {});

    if (result == null) {
      State('username').setText('Informationen konnten nicht geladen werden.');
      return;
    }

    State('username').setText(
      result['username'] as String? ?? 'Gast',
    );
  },

  builder: (_) => [
    .h1('Profil'),
    .p('Wird geladen...', id: 'username'),
  ],
)
```

In diesem Beispiel wird dem Nutzer bei der ersten Erstellung der Seite ein Ladetext angezeigt. Sobald die Serverantwort eintrifft, wird der Inhalt der entsprechenden Komponente aktualisiert.

### pageClosed

Wird bei von Tutisella! verwalteten In-App-Seitenwechseln ausgeführt, wenn die aktuelle Seite verlassen wird.

Sie ist besonders nützlich, um von dir erstellte Ressourcen wieder freizugeben.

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
      .h1('Uhr'),
      .p('Wird vorbereitet...', id: 'clock'),
    ],
  );
}
```

Wenn der Nutzer auf eine andere Seite wechselt, wird der Timer gestoppt. So werden für eine Seite, die nicht mehr angezeigt wird, keine unnötigen Vorgänge weiter ausgeführt.

Beim Schließen des Browser-Tabs oder beim vollständigen Neuladen der Seite ist die Ausführung der Funktion `pageClosed` nicht garantiert. Kritische Datenspeicherungen solltest du nicht allein von dieser Funktion abhängig machen.

## 9. Seitenereignisse

Neben den Lebenszyklus-Funktionen kannst du auch direkt auf vom Browser erzeugte Ereignisse reagieren.

```dart
Page(
  path: '/',

  onResize: (details) {
    print('Bildschirmbreite: ${Page.info.width}');
  },

  onOnline: (details) {
    print('Internetverbindung hergestellt.');
  },

  onOffline: (details) {
    print('Internetverbindung unterbrochen.');
  },

  builder: (_) => [
    .h1('Startseite'),
  ],
)
```

Häufig verwendete Seitenereignisse sind die folgenden.

| Ereignis | Auslösebedingung |
|---|---|
| `onLoad` | Wenn das Laden der Seite und der zugehörigen Ressourcen abgeschlossen ist |
| `onResize` | Wenn sich die Größe des Browser-Fensters ändert |
| `onScroll` | Wenn das Dokument gescrollt wird |
| `onFocus` | Wenn das Browser-Fenster den Fokus erhält |
| `onBlur` | Wenn das Browser-Fenster den Fokus verliert |
| `onOnline` | Wenn der Browser in den Online-Zustand wechselt |
| `onOffline` | Wenn der Browser in den Offline-Zustand wechselt |
| `onVisibilityChange` | Wenn sich der Sichtbarkeitsstatus des Dokuments ändert |
| `onHashChange` | Wenn sich das Fragment innerhalb der URL ändert |
| `onPopState` | Wenn sich der aktive Eintrag in der Browser-Historie ändert |
| `onBeforeUnload` | Kurz bevor das Dokument geschlossen oder neu geladen wird |

Für speziellere Ereignisdefinitionen kannst du die Parameter `windowEvents` und `documentEvents` verwenden.

Ausführliche Informationen zur Funktionsweise von Browser-Ereignissen findest du in der Dokumentation zu [MDN Web Events](https://developer.mozilla.org/en-US/docs/Web/Events).

## 10. Mit Page.info auf Seiteninformationen zugreifen

`Page.info` ist eine statische Eigenschaft, die Informationen über die aktuelle Seite und die Laufzeitumgebung bereitstellt.

Um auf diese Eigenschaft zuzugreifen, musst du kein neues `Page`-Objekt erstellen.

```dart
final info = Page.info;
```

Beispielsweise können wir den Inhalt der Seite abhängig von der Bildschirmbreite des Nutzers ändern.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;

    return [
      .h1('Startseite'),

      if (info.isMobile)
        .p('Mobile Ansicht'),

      if (info.isTablet)
        .p('Tablet-Ansicht'),

      if (info.isDesktop)
        .p('Desktop-Ansicht'),
    ];
  },
)
```

Tutisella! verfolgt die innerhalb von `builder` gelesenen Bildschirminformationen. Ändert sich einer der betreffenden Werte, sorgt es für eine erneute Auswertung der Oberfläche.

| Eigenschaft | Beschreibung |
|---|---|
| `width`, `height` | Abmessungen des Browser-Ansichtsbereichs |
| `screenWidth`, `screenHeight` | Bildschirmabmessungen |
| `isMobile` | Wenn die Breite kleiner als 768 Pixel ist |
| `isTablet` | Wenn die Breite zwischen 768 und 1024 Pixeln liegt |
| `isDesktop` | Wenn die Breite mindestens 1024 Pixel beträgt |
| `isBrowser` | Wenn der Code in der Browser-Umgebung ausgeführt wird |
| `isDebugMode` | Wenn der Entwicklungsmodus aktiv ist |
| `isStatic` | Wenn es sich um eine statisch erstellte Seite handelt |
| `path` | Adresspfad der aktuellen Seite |
| `queryParameters` | URL-Abfrageparameter |
| `seo` | SEO-Informationen der aktuellen Seite |

Da auf der Serverseite die tatsächlichen Bildschirmmaße des Nutzers noch nicht bekannt sind, werden standardmäßig die Werte 1024×768 verwendet. Sobald der Browser zu arbeiten beginnt, werden die tatsächlichen Maße ermittelt.

`Page.info` verwendet je nach Plattform unterschiedliche Implementierungen.

- [Klasse PageInfo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info.dart)
- [Server-Implementierung](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_server.dart)
- [Browser-Implementierung](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_web.dart)

## 11. Caching und Vorabladen

Tutisella! bietet ein optionales Caching-System, um Wechsel zwischen Seiten zu beschleunigen.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (_) => [
    .h1('Über uns'),
  ],
)
```

Die Standardwerte dieser Eigenschaften lauten wie folgt.

| Parameter | Standardwert |
|---|---|
| `cacheEnabled` | `false` |
| `preloadEnabled` | `false` |
| `cacheDuration` | 5 Minuten |

### Cache

Wenn Caching aktiviert ist, kann Tutisella! geeignete Seitenantworten im Speicher des Clients ablegen.

Für serverseitig erstellte Seiten werden die Mechanismen `ETag` und `If-None-Match` genutzt. Hat sich der Inhalt nicht geändert, kann der Server die Antwort `304 Not Modified` zurückgeben.

So lässt sich die erneute Übertragung desselben HTML-Inhalts vermeiden.

### Vorabladen

Um eine Seite vorab zu laden, die der Nutzer voraussichtlich besuchen wird, kann folgende Methode verwendet werden.

```dart
Navigator.preloadPage('/about');
```

Damit das Vorabladen funktioniert, müssen bei der Zielseite sowohl `cacheEnabled` als auch `preloadEnabled` aktiviert sein.

Seiten, die das Sitzungssystem verwenden, werden zum Schutz benutzerspezifischer Daten nicht im Cache gespeichert.

Einzelheiten zu diesem Mechanismus kannst du in den folgenden Quellen einsehen.

- [Tutisella! Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [Server-Cache-Antworten](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | HTTP Caching](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching)

## 12. Statische Seiten

Seiten, deren Inhalt sich nicht häufig ändert und die für jeden Besucher gleich erstellt werden können, lassen sich statisch exportieren.

```dart
Page(
  path: '/about',
  exportStatic: true,
  builder: (_) => [
    .h1('Über uns'),
    .p('Informationen über unser Team.'),
  ],
)
```

Während des Produktions-Builds wird diese Seite an den folgenden Speicherort exportiert.

```text
build/static/about/index.html
```

Auch statisch erstellte Seiten können Nutzerinteraktionen über JavaScript unterstützen. Für serverseitig ausgeführte Vorgänge wird jedoch ein separat laufender Server benötigt.

Dynamische Adressen wie `/products/:id` können nicht direkt statisch exportiert werden. Beim statischen Export muss die Adresse der Seite im Voraus feststehen.

[Quellcode ansehen | StaticExport](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/static_export.dart)

## 13. Was passiert, wenn eine Seite nicht gefunden wird?

Wenn Tutisella! keine Seite findet, die zur aufgerufenen Adresse passt, erstellt es eine standardmäßige 404-Seite.

Um deine eigene Fehlerseite zu gestalten, kannst du eine Page mit der Adresse `/404` definieren.

```dart
Page notFoundPage() {
  return Page(
    path: '/404',
    seo: const Seo(
      title: 'Seite nicht gefunden',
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
          .p('Die gesuchte Seite wurde nicht gefunden.'),
          .link('/', text: 'Zurück zur Startseite'),
        ],
      ),
    ],
  );
}
```

Es genügt, diese Seite wie deine anderen Seiten zur Funktion `pages()` hinzuzufügen.

```dart
List<Page> pages() => [
  homePage(),
  aboutPage(),
  notFoundPage(),
];
```

Tutisella! verwendet diese Seite für nicht übereinstimmende Adressen und setzt den HTTP-Statuscode auf `404`.

Bei dynamischen Adressen gibt es jedoch ein wichtiges Detail. Wenn die Route `/books/:id` definiert ist, stellt die Adresse `/books/999` einen gültigen Routentreffer dar. Ob in der Datenquelle ein Buch mit der Nummer 999 existiert, kann das Framework jedoch nicht von selbst wissen.

In solchen Fällen liegt es in der Verantwortung der Anwendung, die Existenz des Datensatzes serverseitig zu prüfen und die passende HTTP-Antwort zu erzeugen.
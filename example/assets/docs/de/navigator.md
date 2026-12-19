# Navigation mit Navigator!

In einer Webanwendung müssen sich Benutzer zwischen verschiedenen Seiten bewegen können. Beispiele hierfür sind das Anzeigen von Produktdetails, der Wechsel zum Benutzerbereich nach der Anmeldung oder die Rückkehr zu einer zuvor besuchten Seite.

In Tutisella! können wir Übergänge zwischen Seiten mit der Klasse `Navigator` verwalten.

Neben Seitenübergängen übernimmt `Navigator` auch Aufgaben wie die Verwaltung des Browserverlaufs, das Vorabladen von Seiten, das Caching und das Beibehalten von Scrollpositionen.

## 1. Was ist Navigator?

`Navigator` ist die clientseitig arbeitende Navigationsklasse von Tutisella!.

Da alle Methoden statisch definiert sind, musst du kein `Navigator`-Objekt erstellen.

```dart
Navigator.goPage('/about');
```

Dieser Ausdruck sorgt dafür, dass der Benutzer zur Adresse `/about` navigiert.

Beispielsweise können wir beim Klicken auf eine Schaltfläche die Profilseite öffnen.

```dart
Block.button(
  text: 'Mein Profil anzeigen',
  onClick: (details) {
    Navigator.goPage('/profile');
  },
)
```

Tutisella! kann unter geeigneten Bedingungen die Zielseite erstellen, ohne das aktuelle HTML-Dokument vollständig neu zu laden. Dadurch bietet es zwischen Seiten mit eigenständigen Adressen ein SPA-ähnliches (Single Page Application) Navigationserlebnis.

> `Navigator` läuft in der Browserumgebung. Für serverseitig ausgeführte HTTP-Weiterleitungen solltest du die Klassen `handle` und `Response` nutzen.

[Quellcode ansehen | Klasse Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)

## 2. Methoden und Eigenschaften von Navigator

Alle öffentlichen Methoden und Eigenschaften der Klasse `Navigator` sind in der folgenden Tabelle aufgeführt.

| Methode oder Eigenschaft | Rückgabetyp | Aufgabe |
|---|---|---|
| `goPage(path)` | `Future<bool>` | Navigiert zur angegebenen Adresse. |
| `replacePage(path)` | `Future<bool>` | Ersetzt den aktuellen Verlaufseintrag und wechselt zu einer anderen Seite. |
| `backPage()` | `void` | Geht im Browserverlauf zurück. |
| `forwardPage()` | `void` | Geht im Browserverlauf vorwärts. |
| `reloadPage()` | `Future<bool>` | Lädt die aktuelle Seite mit ihrem aktuellen Inhalt neu. |
| `preloadPage(path)` | `Future<bool>` | Versucht, die Zielseite vorab zu laden. |
| `clearPageCache()` | `void` | Leert den Seitencache. |
| `isNavigating` | `bool` | Gibt an, ob gerade eine In-App-Navigationsanfrage läuft. |
| `cacheCount` | `int` | Gibt die Anzahl der aktuell im Cache gespeicherten Seiten zurück. |

## 3. Seitenwechsel mit GoPage

Die Methode `goPage()` wird verwendet, um zur angegebenen Adresse zu wechseln.

Erstellen wir eine einfache Anwendung mit zwei verschiedenen Seiten.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Startseite'),

      Block.button(
        text: 'Über uns',
        onClick: (details) {
          Navigator.goPage('/about');
        },
      ),
    ],
  ),

  Page(
    path: '/about',
    builder: (data) => [
      Block.h1('Über uns'),

      Block.button(
        text: 'Zurück zur Startseite',
        onClick: (details) {
          Navigator.goPage('/');
        },
      ),
    ],
  ),
];
```

Wenn der Benutzer auf die Schaltfläche "Über uns" klickt, ändert sich die Adresse im Browser zu `/about` und der Inhalt der entsprechenden Seite wird angezeigt.

### Asynchrone Verwendung

Die Methode `goPage()` gibt ein `Future<bool>` zurück.

```dart
Block.button(
  text: 'Zu meinem Profil',
  onClick: (details) async {
    final result = await Navigator.goPage('/profile');

    if (!result) {
      print('Seitenübergang konnte nicht durchgeführt werden.');
    }
  },
)
```

Wenn die Übergangsanfrage abgebrochen wird oder nicht verarbeitet werden kann, kann `false` zurückgegeben werden.

Der Wert `true` gibt an, dass der Navigationsvorgang durchgeführt oder an den Standard-Navigationsmechanismus des Browsers übergeben wurde. Er garantiert nicht zwingend, dass der Zielserver eine erfolgreiche HTTP-Antwort geliefert hat.

### Zu externen Adressen navigieren

`goPage()` kann auch verwendet werden, um zu einer anderen Website zu navigieren.

```dart
Navigator.goPage(
  'https://github.com/Welverus/Tutisella',
);
```

Bei externen HTTP- und HTTPS-Adressen wird der Standard-Navigationsmechanismus des Browsers verwendet.

## 4. ReplacePage und der Browserverlauf

Der Hauptunterschied zwischen den Methoden `goPage()` und `replacePage()` liegt darin, wie sie den Browserverlauf verwalten.

Nehmen wir an, ein Benutzer besucht nacheinander die folgenden Seiten.

```text
Startseite → Anmelden → Benutzerbereich
```

Wenn wir nach einer erfolgreichen Anmeldung des Benutzers folgende Aktion ausführen:

```dart
Navigator.goPage('/dashboard');
```

Sieht der Browserverlauf wie folgt aus.

```text
/
└── /login
    └── /dashboard
```

Wenn der Benutzer auf die Zurück-Schaltfläche des Browsers drückt, kehrt er zur Adresse `/login` zurück.

Stattdessen können wir nach dem Anmeldevorgang die folgende Methode verwenden.

```dart
Navigator.replacePage('/dashboard');
```

In diesem Fall wird der aktuelle Eintrag `/login` durch `/dashboard` ersetzt.

```text
/
└── /dashboard
```

Wenn der Benutzer auf die Zurück-Schaltfläche drückt, kehrt er zur Startseite zurück.

| Verwendung | Verhalten im Browserverlauf |
|---|---|
| `goPage('/profile')` | Erstellt beim Wechsel zu einer anderen Adresse einen neuen Eintrag. |
| `replacePage('/profile')` | Ersetzt den aktuellen Eintrag. |

`replacePage()` ist besonders in folgenden Situationen nützlich.

- Wechsel zum Benutzerbereich nach einer erfolgreichen Anmeldung.
- Öffnen der Profilseite nach Abschluss einer Registrierung.
- Verlassen eines temporären Ladebildschirms.
- Vermeidung unnötiger Verlaufseinträge bei Änderungen von Suchfiltern.

Diese Vorgänge werden über den History-API-Mechanismus des Browsers ausgeführt.

- [MDN | History.pushState](https://developer.mozilla.org/en-US/docs/Web/API/History/pushState)
- [MDN | History.replaceState](https://developer.mozilla.org/en-US/docs/Web/API/History/replaceState)

## 5. Im Browserverlauf navigieren

### BackPage

Wird verwendet, um zum vorherigen Eintrag im Browserverlauf zurückzukehren.

```dart
Block.button(
  text: 'Zurück',
  onClick: (details) {
    Navigator.backPage();
  },
)
```

### ForwardPage

Wird verwendet, um zum nächsten Eintrag im Browserverlauf vorwärtszugehen.

```dart
Block.button(
  text: 'Vorwärts',
  onClick: (details) {
    Navigator.forwardPage();
  },
)
```

Nehmen wir an, wir haben den folgenden Navigationsverlauf.

```text
Startseite → Bücher → Buchdetails
```

Wenn wir uns auf der Buchdetailseite befinden und `backPage()` aufrufen, kehren wir zur Bücher-Seite zurück.

```text
Startseite → [Bücher] → Buchdetails
```

Rufen wir anschließend `forwardPage()` auf, gelangen wir wieder zu den Buchdetails.

```text
Startseite → Bücher → [Buchdetails]
```

Diese Methoden nutzen den eigenen Verlauf des Browsers. Daher können sich im Verlauf des Benutzers auch Websites außerhalb der Anwendung befinden.

Wenn du sicherstellen möchtest, dass der Benutzer genau zu einer bestimmten Seite gelangt, solltest du die entsprechende Adresse explizit über `goPage()` oder `replacePage()` angeben.

## 6. Seite mit ReloadPage aktualisieren

Um den aktuellen Inhalt der derzeit angezeigten Seite abzurufen, kannst du die Methode `reloadPage()` verwenden.

```dart
Block.button(
  text: 'Aktualisieren',
  onClick: (details) async {
    await Navigator.reloadPage();
  },
)
```

Diese Methode verwendet beim Neuladen der aktuellen Adresse nicht die vorhandene Kopie im Seitencache von Tutisella! und fügt dem Browserverlauf keinen neuen Eintrag hinzu.

Dies ist besonders nützlich, wenn serverseitig geänderte Daten neu abgerufen werden müssen.

### Unterschied zwischen ReloadPage und setState

Beide Methoden können zu einer Änderung des angezeigten Inhalts führen. Ihre Funktionsweisen unterscheiden sich jedoch.

| Eigenschaft | `setState()` | `Navigator.reloadPage()` |
|---|---|---|
| Wertet die aktuelle Oberfläche neu aus | Ja | Ja |
| Fordert aktuellen Seiteninhalt vom Server an | Nein | Ja |
| Behält die aktuelle Adresse bei | Ja | Ja |
| Erstellt einen neuen Verlaufseintrag | Nein | Nein |
| Führt den Lebenszyklus des Seitenübergangs aus | Nein | Ja, bei In-App-Aktualisierung |

Wenn du beispielsweise einen Zählerwert änderst, kannst du `setState()` verwenden; wenn du eine auf dem Server aktualisierte Produktliste neu abrufen möchtest, kannst du `reloadPage()` nutzen.

## 7. Zwischen dynamischen Seiten navigieren

Dynamische Seitenadressen von Tutisella! werden von `Navigator` unterstützt.

Definieren wir eine Buchdetailseite.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      Block.h1('Buchdetails'),
      Block.p('Buchnummer: $id'),
    ];
  },
)
```

Anschließend können wir zur Seite des gewünschten Buches wechseln.

```dart
Navigator.goPage('/books/42');
```

In diesem Fall enthält `routeParams` folgende Daten.

```json
{
  "id": "42"
}
```

In einer realen Anwendung können wir die Adresse aus Variablen zusammensetzen.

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

Die erstellte Funktion können wir für verschiedene Bücher verwenden.

```dart
Page(
  path: '/books',
  builder: (data) => [
    bookButton('42', 'Faust'),
    bookButton('43', 'Die Verwandlung'),
    bookButton('44', 'Die Madonna im Pelzmantel'),
  ],
)
```

So können wir mit einer einzigen dynamischen `Page`-Definition zwischen den Seiten verschiedener Bücher wechseln.

### Query-Parameter

Während der Navigation können auch zusätzliche Parameter über die URL gesendet werden.

```dart
Navigator.goPage('/search?q=dart&page=2');
```

Wenn du eine Adresse aus Benutzereingaben erstellst, kannst du die Klasse `Uri` von Dart nutzen.

```dart
final url = Uri(
  path: '/search',
  queryParameters: {
    'q': 'Dart-Programmierung',
    'page': '2',
  },
);

Navigator.goPage(url.toString());
```

Die Klasse `Uri` übernimmt die erforderliche URL-Kodierung für Leerzeichen und Sonderzeichen.

Serverseitig kannst du innerhalb von `handle` über `request.url.queryParameters` auf diese Parameter zugreifen.

## 8. Zu einem bestimmten Bereich innerhalb einer Seite springen

Der Teil einer URL, der nach dem Zeichen `#` steht, wird als **Fragment** bezeichnet.

Mithilfe eines Fragments können wir auf ein bestimmtes HTML-Element innerhalb einer Seite springen.

```dart
Page(
  path: '/article',
  builder: (data) => [
    Block.h1('Dart-Programmierung'),

    Block.button(
      text: 'Zu den Kommentaren',
      onClick: (details) {
        Navigator.goPage('/article#comments');
      },
    ),

    Block.p('Artikelinhalt...'),

    Block.h2(
      'Kommentare',
      id: 'comments',
    ),
  ],
)
```

Wenn der Benutzer auf die Schaltfläche klickt, sucht Tutisella! das Element mit der ID `comments` und scrollt es in den sichtbaren Bereich.

Wenn der einzige Unterschied zwischen der aktuellen Adresse und der Zieladresse das Fragment ist, kann Tutisella! diesen Vorgang ausführen, ohne den HTML-Inhalt der Seite erneut anzufordern.

```dart
Navigator.goPage('#comments');
```

Diese Funktion ist besonders auf langen Dokumentationsseiten, in Artikeln und bei Inhaltsverzeichnissen nützlich.

## 9. Zusammenhang zwischen Block.link und Navigator

Um zu einer Seite zu wechseln, musst du nicht immer eine Schaltfläche und eine `onClick`-Funktion definieren.

Tutisella! bietet hierfür eine fertige Link-Komponente.

```dart
Block.link(
  '/about',
  text: 'Über uns',
)
```

Diese Komponente erzeugt auf HTML-Seite ein `a`-Element.

```html
<a href="/about" data-tutisella-navigate="1">
  Über uns
</a>
```

Das Attribut `data-tutisella-navigate` gibt an, dass der Link unter geeigneten Bedingungen vom Navigationssystem von Tutisella! verwaltet werden kann.

Wenn der Benutzer auf den Link klickt, wertet Tutisella! die Zieladresse aus und führt, sofern eine passende In-App-Seite vorhanden ist, den Übergang über `Navigator.goPage()` aus.

### Standardverhalten des Browsers verwenden

Wenn ein Link direkt vom Browser verwaltet werden soll, kannst du den Parameter `native` verwenden.

```dart
Block.link(
  '/about',
  text: 'Über uns',
  native: true,
)
```

### In einem neuen Tab öffnen

```dart
Block.link(
  'https://github.com/Welverus/Tutisella',
  text: 'Auf GitHub ansehen',
  target: '_blank',
)
```

Bei Verwendung von `target: '_blank'` fügt Tutisella! standardmäßig auch das Attribut `rel="noopener noreferrer"` hinzu.

### Navigationsmenü erstellen

Mehrere Links können wir in `Block.nav()` gruppieren.

```dart
Block.nav(
  label: 'Hauptmenü',
  contents: [
    Block.link('/', text: 'Startseite'),
    Block.link('/books', text: 'Bücher'),
    Block.link('/about', text: 'Über uns'),
    Block.link('/contact', text: 'Kontakt'),
  ],
)
```

Die Verwendung von `Block.link()` für normale Seitenlinks bewahrt integrierte Browserfunktionen wie das Kopieren von Links oder das Öffnen in einem neuen Tab.

Wenn du hingegen infolge einer Aktion programmatisch die Seite wechseln möchtest, kannst du die Methoden von `Navigator` nutzen.

[Quellcode ansehen | Navigation und Block.link](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 10. Seitencache

Stellen wir uns eine Anwendung vor, in der ein Benutzer immer wieder dieselben Seiten besucht.

Die erneute Übertragung desselben HTML-Inhalts bei jedem Übergang kann den Netzwerkverkehr erhöhen. Tutisella! bietet einen Cache-Mechanismus, der diesen Aufwand verringern kann, indem geeignete Seiteninhalte im Speicher des Clients abgelegt werden.

Das Cache-Verhalten kann für jede Seite einzeln konfiguriert werden.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (data) => [
    Block.h1('Über uns'),
    Block.p('Unsere Unternehmensinformationen.'),
  ],
)
```

| Parameter | Standardwert | Aufgabe |
|---|---|---|
| `cacheEnabled` | `false` | Erlaubt das Zwischenspeichern der Seite. |
| `cacheDuration` | 5 Minuten | Legt fest, wie lange die Seite im Cache gehalten werden darf. |
| `preloadEnabled` | `false` | Erlaubt das Vorabladen der Seite. |

### Wie funktioniert der Cache?

Bei serverseitig generierten Seiten, deren Zwischenspeicherung erlaubt ist, nutzt Tutisella! den `ETag`-Mechanismus von HTTP.

Der Server erzeugt aus dem SHA-256-Hash des generierten HTML-Inhalts einen `ETag`-Wert.

Wenn der Benutzer dieselbe Seite erneut besucht, sendet der Client die Prüfinformation des zwischengespeicherten Inhalts an den Server.

```http
If-None-Match: "abc123"
```

Wenn sich der Inhalt nicht geändert hat, kann der Server mit folgendem Statuscode antworten.

```http
304 Not Modified
```

In diesem Fall verwendet der Client den zuvor gespeicherten HTML-Inhalt.

Hat sich der Inhalt geändert, sendet der Server das aktuelle HTML-Dokument und der Cache wird aktualisiert.

```text
Seitenanfrage
     │
     ▼
Eintrag im Cache vorhanden?
     │
     ├── Nein → HTML-Inhalt abrufen
     │
     └── Ja → Auf dem Server prüfen
                    │
                    ├── 304 → Inhalt aus dem Cache verwenden
                    │
                    └── 200 → Neuen Inhalt verwenden
```

Ein aktivierter Cache bedeutet daher nicht immer, dass die HTTP-Anfrage entfällt. Während die Aktualität des Inhalts geprüft wird, lässt sich jedoch die erneute Übertragung desselben HTML-Dokuments vermeiden.

### Anzahl der Seiten im Cache abfragen

```dart
final count = Navigator.cacheCount;

print('Im Cache befinden sich $count Seiten.');
```

### Cache leeren

```dart
Navigator.clearPageCache();
```

Dieser Vorgang leert den Navigationscache von Tutisella! und bricht laufende Vorabladevorgänge ab.

Der Browserverlauf, IndexedDB-Daten und andere Speicherbereiche bleiben davon unberührt.

### Cache-Limits

In der aktuellen Implementierung von Navigator gibt es einige Obergrenzen, um den Speicherverbrauch zu begrenzen.

| Eigenschaft | Obergrenze |
|---|---|
| Anzahl der Seiten im Cache | 12 |
| Gesamte HTML-Länge | 2.097.152 Zeichen |
| HTML-Länge einer einzelnen Seite | 524.288 Zeichen |
| Cache-Dauer | 30 Minuten |
| Gleichzeitige Vorabladevorgänge | 2 |

Serverantworten, die Sitzungsinformationen verwenden, sowie Antworten mit dem Header `Cache-Control: no-store` werden nicht in den Navigationscache aufgenommen.

- [Quellcode ansehen | Navigator-Cache-Mechanismus](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [Quellcode ansehen | NavigationResponse](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | ETag](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/ETag)

## 11. Seiten mit PreloadPage vorabladen

Vorabladen oder auf Englisch **Preloading** ist das Vorbereiten des Inhalts einer Seite, die der Benutzer wahrscheinlich besuchen wird, noch bevor er zu dieser Seite wechselt.

Nehmen wir an, dass ein Benutzer, der eine Bücherliste betrachtet, mit hoher Wahrscheinlichkeit zu den Buchdetails navigiert.

Aktivieren wir zunächst die erforderlichen Eigenschaften auf der Zielseite.

```dart
Page(
  path: '/books/:id',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  builder: (data) {
    final id = data['routeParams']['id'];

    return [
      Block.h1('Buchdetails'),
      Block.p('Buchnummer: $id'),
    ];
  },
)
```

Nun können wir versuchen, die entsprechende Seite vorab zu laden.

```dart
final result = await Navigator.preloadPage('/books/42');

if (result) {
  print('Buchseite ist im Cache bereit.');
}
```

Dieser Vorgang ändert weder die aktuelle Seite des Benutzers noch den Browserverlauf.

### Automatisches Vorabladen bei Mausbewegungen

Tutisella! bietet bei geeigneten `Block.link()`-Links eine automatische Vorablade-Unterstützung.

```dart
Block.link(
  '/books/42',
  text: 'Faust',
)
```

Wenn der Benutzer den Mauszeiger über den Link bewegt, prüft Tutisella! die Vorablade-Einstellungen der Zielseite.

Bleibt der Mauszeiger etwa 100 Millisekunden über dem Link, kann der Vorabladevorgang gestartet werden.

Durch dieses Verhalten beginnt die Vorbereitung des Inhalts der Zielseite, noch bevor der Benutzer auf den Link klickt.

Damit das Vorabladen funktioniert, müssen auf der Zielseite folgende Bedingungen erfüllt sein.

```dart
cacheEnabled: true,
preloadEnabled: true,
```

Außerdem muss die Cache-Dauer größer als null sein und die Serverantwort muss sich für das Caching eignen.

Das Vorabladen jedes einzelnen Links kann zu unnötigem Netzwerkverkehr führen. Es ist effizienter, diese Funktion bei Seiten zu nutzen, die mit hoher Wahrscheinlichkeit besucht werden.

[Quellcode ansehen | Vorablade-Algorithmus](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L423-L470)

## 12. Übergangsstatus mit IsNavigating prüfen

Während ein Seitenübergang läuft, möchtest du möglicherweise verhindern, dass der Benutzer einen neuen Übergang startet.

Zu diesem Zweck kann die Eigenschaft `isNavigating` verwendet werden.

```dart
Block.button(
  text: 'Bücher anzeigen',
  onClick: (details) async {
    if (Navigator.isNavigating) return;

    await Navigator.goPage('/books');
  },
)
```

In diesem Beispiel haben wir verhindert, dass ein neuer Vorgang gestartet wird, solange eine Navigationsanfrage läuft.

Tutisella! verwaltet auch intern gleichzeitige Navigationsanfragen. Wird ein neuer Navigationsvorgang gestartet, kann eine vorherige, noch laufende In-App-Übergangsanfrage abgebrochen werden.

Dieser Mechanismus hilft zu verhindern, dass eine früher gestartete, aber spät abgeschlossene Anfrage die zuletzt vom Benutzer gewählte Seite überschreibt.

## 13. Seitenlebenszyklus und Navigation

In Tutisella! können wir bei Seitenübergängen zwei wichtige Lebenszyklusfunktionen der Klasse `Page` nutzen.

- `pageStarted`
- `pageClosed`

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('Profilseite wurde gestartet.');
  },

  pageClosed: () {
    print('Profilseite wurde verlassen.');
  },

  builder: (data) => [
    Block.h1('Profil'),
  ],
)
```

`pageStarted` wird ausgeführt, nachdem die Seite auf Clientseite vorbereitet wurde.

`pageClosed` wird hingegen ausgeführt, wenn bei einem von Tutisella! verwalteten In-App-Seitenwechsel die aktuelle Seite verlassen wird.

Beispielsweise können wir einen Timer erstellen, der in bestimmten Abständen Daten abruft.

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
          print('Daten werden überprüft.');
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (data) => [
      Block.h1('Dashboard'),
    ],
  );
}
```

Wenn der Benutzer das Dashboard öffnet, wird der Timer gestartet. Beim Wechsel zu einer anderen Seite über einen In-App-Übergang wird der Timer gestoppt.

In Fällen wie dem Schließen des Browser-Tabs oder dem Wechsel zu einer externen Website wird die Ausführung von `pageClosed` nicht garantiert.

## 14. Wie funktioniert Navigator im Hintergrund?

Wenn in Tutisella! ein Übergang von einer Seite zur nächsten durchgeführt wird, laufen auf der Clientseite verschiedene Vorgänge ab.

Nehmen wir an, wir rufen folgende Methode auf.

```dart
await Navigator.goPage('/books/42');
```

Tutisella! wertet zunächst die Zieladresse und die in der Anwendung registrierten Seiten aus.

Wird eine für einen In-App-Übergang geeignete Seite gefunden, werden im Allgemeinen die folgenden Schritte ausgeführt.

```text
Navigator.goPage('/books/42')
           │
           ▼
   Zieladresse prüfen
           │
           ▼
   Registrierte Seite finden
           │
           ▼
   Cache auswerten
           │
           ▼
   Seiteninhalt abrufen
           │
           ▼
   HTML-Dokument prüfen
           │
           ▼
   Browserverlauf aktualisieren
           │
           ▼
   Zustand der vorherigen Seite bereinigen
           │
           ▼
       pageClosed()
           │
           ▼
   Neuen HTML-Inhalt einfügen
           │
           ▼
   Block- und Ereignisbindungen erstellen
           │
           ▼
   Scrollposition setzen
           │
           ▼
       pageStarted()
```

Während des Übergangs werden Ereignis-Listener der vorherigen Seite, temporäre State-Änderungen, geöffnete Modalfenster, Benachrichtigungen und laufende Animationen bereinigt.

Beim Erstellen des HTML-Inhalts der neuen Seite werden auch Dokumenttitel, Meta-Tags und Seitendaten aktualisiert.

### Findet jeder Übergang innerhalb der Anwendung statt?

Tutisella! greift in bestimmten Fällen auf den Standard-Seitenlademechanismus des Browsers zurück.

Zum Beispiel:

- Wenn die Zieladresse mit keiner registrierten Seite übereinstimmt,
- Wenn die Zielseite zu einem anderen Anwendungsbuild gehört,
- Wenn zwischen den Seiten inkompatible JavaScript- oder Stil-Dateien vorhanden sind,
- Wenn vom Server nicht die erwartete HTML-Dokumentstruktur empfangen wird,
- Wenn die Zieladresse zu einer externen Website gehört.

Diese Prüfungen helfen zu verhindern, dass ein mit der aktuellen Anwendung inkompatibles HTML-Dokument in die laufende Oberfläche eingefügt wird.

### Beibehalten der Scrollposition

Nehmen wir an, du hast bis zur Mitte einer langen Bücherliste gescrollt und die Details eines Buches geöffnet.

Bei der Rückkehr wieder ganz am Anfang der Liste zu starten, kann die Benutzererfahrung beeinträchtigen.

Tutisella! speichert die horizontalen und vertikalen Scrollpositionen der Einträge im Browserverlauf. Wenn über den Verlauf vor- oder zurücknavigiert wird, versucht es, die gespeicherte Position wiederherzustellen.

In der aktuellen Implementierung werden die Scrollpositionen für maximal 50 Verlaufseinträge gespeichert.

- [Quellcode ansehen | Seitenübergangs-Algorithmus](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L559-L706)
- [Quellcode ansehen | Browserereignisse und Verlaufsverwaltung](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L728-L844)
- [MDN | Mit der History API arbeiten](https://developer.mozilla.org/en-US/docs/Web/API/History_API/Working_with_the_History_API)

## Zusammenfassung

Bei der Umsetzung von Navigationsvorgängen in Tutisella! kannst du die Methode wählen, die zu deinen Anforderungen passt.

| Gewünschte Aktion | Verwendung |
|---|---|
| Zu einer anderen Seite navigieren | `Navigator.goPage('/about')` |
| Aktuellen Verlaufseintrag ersetzen | `Navigator.replacePage('/about')` |
| Im Verlauf zurückgehen | `Navigator.backPage()` |
| Im Verlauf vorwärtsgehen | `Navigator.forwardPage()` |
| Aktuelle Seite aktualisieren | `Navigator.reloadPage()` |
| Eine Seite vorabladen | `Navigator.preloadPage('/about')` |
| Seitencache leeren | `Navigator.clearPageCache()` |
| Navigationsstatus abfragen | `Navigator.isNavigating` |
| Anzahl der Seiten im Cache abfragen | `Navigator.cacheCount` |
| Zu einem bestimmten HTML-Element springen | `Navigator.goPage('#comments')` |
| Einen Standardlink erstellen | `Block.link('/about')` |
| Natürliche Navigation des Browsers nutzen | `Block.link('/about', native: true)` |

Die Klasse `Navigator` verbindet die serverseitig generierte Seitenstruktur von Tutisella! mit dem Verlauf, dem Cache und den DOM-Mechanismen des Browsers und steuert so die In-App-Navigation.
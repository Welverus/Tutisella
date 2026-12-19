# Schnellstart

Willkommen bei der Schnellstartanleitung von Tutisella!. In diesem Abschnitt richtest du deine Entwicklungsumgebung ein, erstellst deine erste Webanwendung und lernst die grundlegenden Funktionsprinzipien von Tutisella! kennen.

Im Verlauf dieser Anleitung erstellen wir eine einfache Webseite, gestalten ihr Erscheinungsbild und entwickeln einen Zähler, der auf Benutzerinteraktionen reagiert.

## 1. Voraussetzungen

Um Tutisella! zu verwenden, genügt es, wenn das [Dart SDK](https://dart.dev/get-dart) auf deinem Computer installiert ist. Du musst weder Flutter noch Node.js oder eine zusätzliche Webentwicklungsumgebung installieren.

Prüfe vor dem Start die Dart-Version im Terminal.

```bash
dart --version
```

Für Tutisella! musst du mindestens die Dart-Version 3.14.2 verwenden.

Falls du mit der Programmiersprache Dart noch nicht vertraut bist, empfehlen wir dir einen Blick in die Dokumentation [Einführung in Dart](https://dart.dev/language).

## 2. Dein erstes Projekt erstellen

Öffne das Terminal und führe die folgenden Befehle nacheinander aus.

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
```

Mit diesen Befehlen haben wir nacheinander:

1. Ein neues Dart-Projekt namens `my_app` erstellt.
2. In das Verzeichnis des erstellten Projekts gewechselt.
3. Das Paket Tutisella! zu den Projektabhängigkeiten hinzugefügt.

Vielleicht ist dir aufgefallen, dass wir trotz der Entwicklung einer Webanwendung die Vorlage `console` verwendet haben. Der Grund dafür ist, dass unsere Anwendung über einen Dart-HTTP-Server gestartet wird. Die Erzeugung der vom Browser benötigten HTML-, CSS- und JavaScript-Ausgaben übernimmt Tutisella!.

Um mehr über die Projekterstellung und Paketverwaltung in Dart zu erfahren, kannst du die Dokumentationen zu [dart create](https://dart.dev/tools/dart-create) und [dart pub add](https://dart.dev/tools/pub/cmd/pub-add) lesen.

## 3. Projektstruktur vorbereiten

Im Verzeichnis `bin` des Projekts siehst du, dass eine Datei namens `my_app.dart` erstellt wurde. Erstelle im selben Verzeichnis eine neue Datei namens `app.dart`.

In diesem Schritt verwenden wir folgende Dateien.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
└── pubspec.yaml
```

| Datei | Aufgabe |
|---|---|
| `my_app.dart` | Ist der Einstiegspunkt der Anwendung. Hier wird der Server gestartet. |
| `app.dart` | Ist die Datei, in der die Seiten und die Benutzeroberfläche definiert werden. |
| `pubspec.yaml` | Enthält Projektinformationen, SDK-Anforderungen und Abhängigkeiten. |

Beim Kompilieren des clientseitigen Codes sucht Tutisella! im Verzeichnis der Einstiegsdatei nach der Datei `app.dart`. Daher sind Name und Speicherort der Datei wichtig.

## 4. Den Server konfigurieren

Ersetze den aktuellen Inhalt der Datei `bin/my_app.dart` durch den folgenden Code.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

In Dart-Anwendungen ist die Funktion `main()` der Punkt, an dem das Programm startet. Hier erstellen wir ein `Tutisella`-Objekt und starten die Anwendung mit der Methode `init()`.

Sehen wir uns die verwendeten Parameter an.

| Parameter | Beschreibung |
|---|---|
| `pages` | Die Funktion, die die in der Anwendung vorhandenen Seiten zurückgibt. |
| `isDebugMode` | Aktiviert den Entwicklungsmodus. |
| `systemLanguage` | Legt die Sprache der vom Framework erzeugten Systemmeldungen fest. |

Hier haben wir die Funktion `pages` noch nicht definiert. Im nächsten Schritt werden wir diese Funktion erstellen.

## 5. Deine erste Seite erstellen

Füge den folgenden Code in die Datei `bin/app.dart` ein.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.h1('Hallo Welt!'),
        Block.p('Willkommen bei meiner ersten Tutisella-App.'),
      ];
    },
  ),
];
```

In diesem Beispiel begegnen uns drei grundlegende Konzepte von Tutisella!.

### Page

`Page` repräsentiert eine Webseite. Eigenschaften wie Adresse, Inhalt, Theme, SEO-Informationen und Lebenszyklus der Seite werden über diese Klasse verwaltet.

Der Ausdruck `path: '/'` gibt an, dass die erstellte Seite unter der Stamm-URL der Anwendung angezeigt wird.

### Builder

`builder` ist die Funktion, die den Inhalt der Seite erzeugt. Sie erhält die an die Seite übergebenen Daten als Parameter und gibt eine `List<Block>` zurück.

Tutisella! führt diese Funktion aus, wenn die Seite erstellt oder neu ausgewertet werden muss.

### Block

`Block` ist der grundlegende Baustein, aus dem die Benutzeroberfläche besteht. Überschriften, Absätze, Schaltflächen, Bilder und Layout-Elemente sind jeweils Block-Objekte.

Zum Beispiel entspricht der folgende Dart-Code:

```dart
Block.h1('Hallo Welt!')
```

auf der HTML-Seite im Wesentlichen folgender Struktur.

```html
<h1>Hallo Welt!</h1>
```

Tutisella! generiert außerdem automatisch die für die Verwaltung der Komponenten erforderlichen ID- und Stilinformationen.

## 6. Die Anwendung ausführen

Führe im Stammverzeichnis des Projekts den folgenden Befehl aus.

```bash
dart run bin/my_app.dart
```

Beim ersten Start überprüft Tutisella! die Abhängigkeiten, kompiliert den Client-Code nach JavaScript und startet den HTTP-Server.

Sobald die Vorgänge abgeschlossen sind, rufe in deinem Browser [http://localhost:8884](http://localhost:8884) auf.

Du solltest nun die erstellte Überschrift und den Absatz sehen können.

Solange der Entwicklungsmodus aktiv ist, überwacht Tutisella! Änderungen an den Dart-Dateien. Wenn der Client-Code erfolgreich neu kompiliert wurde, wird die Seite im Browser aktualisiert. Damit Änderungen auf Serverseite wirksam werden, musst du die Anwendung möglicherweise neu starten.

## 7. Die Oberfläche gestalten

Beim Erstellen einer Webseite müssen wir das Aussehen der Komponenten und ihre Positionierung zueinander festlegen.

In Tutisella! werden für das Layout Block-Methoden wie `Row`, `Column` und `Grid` verwendet, während für visuelle Eigenschaften die Klasse `Decoration` zum Einsatz kommt.

Aktualisieren wir unsere Datei `app.dart` wie folgt.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          decoration: Decoration(
            minHeight: .vh(100),
            backgroundColor: Color(0x171717),
          ),
          contents: [
            Block.h1(
              'Hallo Welt!',
              decoration: Decoration(
                color: Colors.turquoise,
                fontSize: .px(36),
              ),
            ),
            Block.p(
              'Meine erste Tutisella-App.',
              decoration: Decoration(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ];
    },
  ),
];
```

In diesem Beispiel haben wir die Komponenten mithilfe von `Block.column()` vertikal angeordnet.

- `mainAlignment` bestimmt die Ausrichtung entlang der Hauptachse.
- `crossAlignment` bestimmt die Ausrichtung entlang der Querachse.
- `gap` bestimmt den Abstand zwischen den Komponenten.
- `contents` enthält die untergeordneten Komponenten.
- `decoration` definiert die visuellen Eigenschaften der Komponente.

Der Ausdruck `.px(12)` steht für 12 Pixel, und `.vh(100)` steht für die gesamte Höhe des sichtbaren Browserbereichs.

Das Layout-System von Tutisella! nutzt CSS-Eigenschaften. Um das Layout-Verhalten besser zu verstehen, ist es hilfreich, sich über [CSS Flexbox](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_flexible_box_layout/Basic_concepts_of_flexbox) und [CSS-Längeneinheiten](https://developer.mozilla.org/en-US/docs/Web/CSS/length) zu informieren.

## 8. Benutzerinteraktion und Zustandsverwaltung

Erstellen wir nun einen einfachen Zähler, dessen Wert jedes Mal erhöht wird, wenn ein Benutzer auf eine Schaltfläche klickt.

Ersetze den Inhalt der Datei `app.dart` durch den folgenden Code.

```dart
import 'package:tutisella/tutisella.dart';

int counter = 0;

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          decoration: Decoration(
            minHeight: .vh(100),
          ),
          contents: [
            .h1('Zähler'),
            .p('Aktueller Wert: $counter'),
            .button(
              text: 'Erhöhen',
              onClick: (details) {
                counter++;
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

Bei jedem Klick auf die Schaltfläche laufen die folgenden Schritte ab.

1. Der Browser erzeugt ein Klick-Ereignis.
2. Die Funktion `onClick` wird ausgeführt.
3. Der Wert der Variable `counter` wird um eins erhöht.
4. `setState()` sorgt dafür, dass die Oberfläche neu ausgewertet wird.
5. Tutisella! wendet die erforderlichen Änderungen auf die HTML-Elemente im Browser an.

Während dieser Vorgänge ist weder ein vollständiges Neuladen der Seite noch eine neue HTTP-Anfrage an den Server erforderlich.

Da der Zählerwert im Speicher des Browsers gehalten wird, wird er beim vollständigen Neuladen der Seite auf seinen Ausgangswert zurückgesetzt.

### Warum schreiben wir kein Block mehr?

Im letzten Beispiel ist dir vielleicht aufgefallen, dass wir statt `Block.column()` einfach `.column()` und statt `Block.h1()` einfach `.h1()` verwendet haben.

Diese Schreibweise ist dank der Dart-Funktion [Dot Shorthands](https://dart.dev/language/dot-shorthands) möglich. Wenn Dart den erwarteten Datentyp aus dem Kontext ableiten kann, muss der Klassenname nicht erneut geschrieben werden.

Daher liefern die beiden folgenden Ausdrücke dasselbe Ergebnis.

```dart
Block title = Block.h1('Hallo!');
```

```dart
Block title = .h1('Hallo!');
```

## 9. Wie arbeitet Tutisella! im Hintergrund?

Bisher haben wir ausschließlich durch das Schreiben von Dart-Code sowohl einen HTTP-Server als auch eine interaktive Weboberfläche erstellt.

Damit dies möglich ist, wertet Tutisella! die Anwendung in zwei verschiedenen Laufzeitumgebungen aus.

### Serverseite

Wenn der Browser eine Seite anfordert, sucht der Server das entsprechende `Page`-Objekt. Er führt die Funktion `builder` der Seite aus, um den Block-Baum zu erstellen, und wandelt diesen Baum in eine HTML- und CSS-Ausgabe um.

Dieser Ansatz wird als [Server-Side Rendering (SSR)](https://web.dev/articles/rendering-on-the-web) bezeichnet.

### Clientseite

Tutisella! kompiliert den Dart-Code, der im Browser ausgeführt werden muss, nach JavaScript. Der Browser führt diesen Code aus und verwaltet so Benutzerinteraktionen, Zustandsänderungen und Seitenübergänge.

Wenn eine Änderung an der Oberfläche stattfindet, vergleicht Tutisella! die aktuelle DOM-Struktur mit der neu erzeugten Struktur und führt die erforderlichen Aktualisierungen durch.

Aufgrund dieser Architektur müssen die in `app.dart` verwendeten Bibliotheken sowohl mit der Server- als auch mit der Browserumgebung kompatibel sein. Datenbankverbindungen, private Schlüssel und serverspezifische Operationen sollten auf der Serverseite gehalten werden.
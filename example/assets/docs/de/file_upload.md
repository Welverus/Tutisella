# Datei-Upload

Das Entgegennehmen und Speichern von Bildern, Dokumenten oder anderen Dateien vom Gerät eines Nutzers auf dem Server erfordert besondere Aufmerksamkeit hinsichtlich der Sicherheit. Dateigröße, Dateiendung sowie die Berechtigungen zum Hochladen und Herunterladen müssen unbedingt überprüft werden.

Tutisella! teilt den Datei-Upload-Prozess in zwei Teile auf.

| Teil | Wo läuft er? | Was macht er? |
|---|---|---|
| `FileUpload` | Server | Wendet Regeln an, prüft Berechtigungen und speichert Dateien auf der Festplatte. |
| `pickFile()` | Client (Browser) | Lässt den Nutzer eine Datei auswählen, lädt sie auf den Server hoch und gibt die Datei-URL zurück. |

> Wenn du eine Datei nur im Arbeitsspeicher des Browsers lesen möchtest, ohne sie an den Server zu senden, verwende die Funktionen `showFilePicker`, `showFilesPicker` und `showImagePicker` im Abschnitt [Picker](/docs/pickers).

## 1. FileUpload auf dem Server einrichten

Um Datei-Uploads zu aktivieren, musst du ein `FileUpload`-Objekt an `Tutisella().init()` übergeben.

```dart
import 'package:tutisella/tutisella.dart';

void main(List<String> arguments) {
  final uploads = FileUpload(
    directory: '.uploads',
    allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    maxFileSize: 5 * 1024 * 1024,
    onAuthorize: (request) {
      return true;
    },
    onApprove: (request, file) {
      return UploadApproval(
        access: .public,
        data: {'uploadedBy': 'guest'},
      );
    },
  );

  Tutisella().init(
    pages,
    fileUpload: uploads,
  );
}
```

Beim Starten des Servers wird `uploads` automatisch eingerichtet und stellt den Endpunkt `POST /_tutisella/upload` für Uploads sowie `GET /_tutisella/files/<id>` für Downloads bereit.

> `FileUpload` darf sich nur im Servercode (`main`) befinden. Es sollte nicht im Clientcode platziert werden, in dem Seiten und Ereignisse geschrieben werden.

### FileUpload-Parameter

| Parameter | Standard | Beschreibung |
|---|---|---|
| `onAuthorize` | erforderlich | Bestimmt sofort bei Eingehen der Anfrage, ob der Upload erlaubt ist. |
| `onApprove` | erforderlich | Genehmigt oder lehnt die dauerhafte Speicherung ab, nachdem die Datei temporär eingelesen wurde. |
| `onAccess` | `null` | Prüfung der Download-Berechtigung für bedingte (`conditional`) Dateien. |
| `directory` | `'.uploads'` | Verzeichnis, in dem die Dateien gespeichert werden. |
| `origin` | `null` | Erwarteter Origin (`https://ornek.com`). Wenn leer, wird der Origin der Anfrage verwendet. |
| `maxFileSize` | 20 MB | Maximale Größe einer einzelnen Datei in Bytes. |
| `maxTotalSize` | 1 GB | Gesamtgrößenlimit aller hochgeladenen Dateien in Bytes. |
| `maxFiles` | `10000` | Maximale Anzahl speicherbarer Dateien. |
| `maxConcurrentUploads` | `4` | Maximale Anzahl gleichzeitig verarbeiteter Uploads. |
| `uploadTimeout` | 120 Sekunden | Timeout-Dauer für die Upload-Anfrage. |
| `allowedExtensions` | `[]` | Erlaubte Dateiendungen. Wenn leer, werden alle nicht blockierten Endungen akzeptiert. |
| `blockedExtensions` | `FileRules.defaultBlocked` | Liste der blockierten Dateiendungen. |

Der Pfad `directory` darf nicht innerhalb oder oberhalb von `assets` oder öffentlichen Dateiverzeichnissen liegen. Bei einem Konflikt startet der Server nicht.

## 2. Dreistufiger Sicherheitsablauf

Jeder Upload und jeder Zugriff durchläuft drei Prüfungen.

### 1) onAuthorize

Wird ausgeführt, sobald der Browser die Upload-Anfrage sendet und noch bevor der Dateiinhalt gelesen wird. Hier kannst du Sitzungen, Cookies oder Header prüfen. Wenn du `false` zurückgibst, wird die Anfrage sofort mit `403` abgelehnt.

```dart
onAuthorize: (request) {
  final token = request.headers['authorization'];
  return token != null && token.isNotEmpty;
},
```

### 2) onApprove

Wird ausgeführt, nachdem die Datei in den temporären Bereich geladen wurde. Du erhältst ein `UploadCandidate`-Objekt.

| Mitglied | Typ | Beschreibung |
|---|---|---|
| `name` | `String` | Dateiname. |
| `size` | `int` | Dateigröße in Bytes. |
| `mimeType` | `String` | Aus dem Dateiinhalt erkannter Typ. |
| `extension` | `String` | Dateiendung in Kleinbuchstaben. |
| `read()` | `Stream<List<int>>` | Liest den Inhalt der Datei als Stream. |

Gib `UploadApproval` zurück, um zuzustimmen, oder `null`, um abzulehnen.

```dart
onApprove: (request, file) {
  if (!file.mimeType.startsWith('image/')) {
    return null;
  }
  return UploadApproval(
    access: .conditional,
    data: {'originalName': file.name},
  );
},
```

Die Map `data` in `UploadApproval` wird zusammen mit der Datei als Metadaten gespeichert.

### 3) onAccess

Prüft den Zugriff, wenn eine Datei heruntergeladen oder angezeigt wird.

`UploadApproval` bietet zwei Zugriffsmodi:

| Zugriff | Verhalten |
|---|---|
| `FileAccess.public` | Jeder, der die Datei-URL kennt, kann auf die Datei zugreifen. |
| `FileAccess.conditional` | Standardmodus. Beim Download wird `onAccess` aufgerufen. |

> `UploadApproval` verwendet standardmäßig `FileAccess.conditional`. Wenn die Datei direkt öffentlich zugänglich sein soll, gib `access: .public` an; definiere andernfalls unbedingt `onAccess`. Wenn `onAccess` nicht definiert ist, wird der Zugriff auf bedingte Dateien verweigert.

```dart
onAccess: (request, file) {
  return file.data['owner'] == 'ali';
},
```

## 3. Dateiregeln (FileRules)

`FileRules` bietet einen integrierten Schutz für Dateinamen und Dateiendungen.

- Die Liste `FileRules.defaultBlocked` blockiert standardmäßig ausführbare Dateien und Paketdateien (`exe`, `apk`, `msi`, `bat`, `sh`, `ps1`, `jar`, `dll` usw.).
- Ein Dateiname darf nicht leer sein, nicht länger als 200 Zeichen sein, nicht mit einem Punkt enden und kein `/` oder `\` enthalten.
- Tutisella! prüft die ersten Bytes des Dateiinhalts und lehnt auch versteckte ausführbare Dateien ab.
- Bei Bildern (`png`, `jpeg`, `gif`, `webp`) bestimmt es den tatsächlichen Inhaltstyp selbst anhand der Dateibytes.

## 4. Verwendung von pickFile() auf dem Client

Um dem Nutzer zu ermöglichen, im Browser eine Datei auszuwählen und an den Server zu senden, wird `pickFile()` aufgerufen.

```dart
String? uploadedUrl;

Page(
  path: '/',
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .button(
          text: 'Bild hochladen',
          onClick: (details) async {
            final url = await pickFile(
              allowedExtensions: ['png', 'jpg', 'webp'],
              maxFileSize: 5 * 1024 * 1024,
            );
            if (url == null) {
              showErrorToast('Datei konnte nicht hochgeladen werden.');
              return;
            }
            uploadedUrl = url;
            setState();
          },
        ),
        if (uploadedUrl != null)
          .image(uploadedUrl!, width: 240),
      ],
    ),
  ],
)
```

Bei erfolgreichem Upload gibt `pickFile()` eine URL im Format `/_tutisella/files/<32-zeichen-id>` zurück. Wenn der Nutzer die Auswahl abbricht, gegen eine Regel verstößt oder der Server ablehnt, wird `null` zurückgegeben.

### pickFile-Parameter

| Parameter | Standard | Beschreibung |
|---|---|---|
| `allowedExtensions` | `[]` | Im Dateiauswahldialog erlaubte Endungen. |
| `blockedExtensions` | `FileRules.defaultBlocked` | Endungen, die nicht ausgewählt werden können. |
| `maxFileSize` | `null` | Clientseitiges maximales Größenlimit in Bytes. |
| `timeout` | 150 Sekunden | Timeout-Dauer für die Upload-Anfrage. |

Die clientseitigen Prüfungen `allowedExtensions` und `maxFileSize` geben dem Nutzer schnelles Feedback. Die eigentliche Sicherheitsgrenze sind immer die `FileUpload`-Einstellungen auf dem Server.

## 5. Hochgeladene Dateien auf dem Server verwalten

Über das `FileUpload`-Objekt kannst du auf dem Server gespeicherte Dateien lesen, erstellen oder löschen.

```dart
final file = uploads.get(url);
if (file != null) {
  print('${file.name} - ${file.size} Bytes');
}
```

### Eigenschaften von UploadedFile

| Mitglied | Typ | Beschreibung |
|---|---|---|
| `id` | `String` | Eindeutige Kennung mit 32 Zeichen. |
| `url` | `String` | Zugriffsadresse `/_tutisella/files/<id>`. |
| `name` | `String` | Ursprünglicher Dateiname. |
| `extension` | `String` | Dateiendung in Kleinbuchstaben. |
| `size` | `int` | Größe in Bytes. |
| `mimeType` | `String` | Verifizierter Inhaltstyp. |
| `createdAt` | `DateTime` | Zeitpunkt des Uploads. |
| `access` | `FileAccess` | Zugriffsart (`public` oder `conditional`). |
| `data` | `Map<String, dynamic>` | In `onApprove` gespeicherte Metadaten. |

### Verwaltungsmethoden

Viele Methoden akzeptieren sowohl eine einzelne `id` als auch die vollständige `url` (`/_tutisella/files/<id>`).

| Methode | Beschreibung |
|---|---|
| `get(idOrUrl)` | Gibt die gespeicherten `UploadedFile`-Informationen zurück. |
| `getAll()` | Gibt eine Liste aller Dateien zurück. |
| `exists(idOrUrl)` | Prüft, ob die Datei existiert. |
| `getSize(idOrUrl)` | Gibt die Größe einer einzelnen Datei in Bytes zurück. |
| `getTotalSize()` | Gibt den insgesamt belegten Speicherplatz in Bytes zurück. |
| `getCount()` | Gibt die Anzahl der gespeicherten Dateien zurück. |
| `openRead(idOrUrl)` | Öffnet den Dateiinhalt als `Stream<List<int>>`. |
| `create(name:, bytes:, approval:)` | Speichert direkt vom Server aus eine neue Datei. |
| `remove(idOrUrl)` | Löscht die Datei von der Festplatte und aus den Einträgen. |
| `removeWhere(condition)` | Löscht Dateien, die die Bedingung erfüllen, und gibt die Anzahl gelöschter Dateien zurück. |
| `removeAll()` | Löscht alle hochgeladenen Dateien. |

Um beispielsweise Dateien zu bereinigen, die älter als 30 Tage sind:

```dart
final sinir = DateTime.now().subtract(Duration(days: 30));
await uploads.removeWhere((file) => file.createdAt.isBefore(sinir));
```

## 6. Häufige Fehler

**Die Datei wurde hochgeladen, aber beim Aufrufen des Bildes oder der URL erhalte ich `403`.**
`UploadApproval()` verwendet standardmäßig `access: .conditional`. Wenn die Datei öffentlich zugänglich sein soll, gib `access: .public` an; soll sie eingeschränkt sein, definiere `onAccess` in `FileUpload`.

**Ich habe mit `pickFile()` eine Datei ausgewählt, aber es wurde `null` zurückgegeben.**
Dafür kann es einen der folgenden Gründe geben:
- Der Nutzer hat den Dateidialog abgebrochen.
- Die Dateiendung liegt außerhalb von `allowedExtensions` oder ist in `blockedExtensions` enthalten.
- Die Größe überschreitet das Limit von `maxFileSize`.
- Auf dem Server wurde `fileUpload` nicht definiert oder `onAuthorize` / `onApprove` hat abgelehnt.

**Ich habe gleichzeitig `allowedExtensions` und `blockedExtensions` angegeben, und der Auswahldialog hat sich nicht geöffnet.**
Wenn alle von dir erlaubten Dateiendungen gleichzeitig auf der Blockierliste stehen, bleibt kein auswählbarer Typ übrig und `pickFile()` gibt sofort `null` zurück.

**Ich habe den Ordner `.uploads` innerhalb von `assets/` abgelegt, und der Server ist nicht gestartet.**
Aus Sicherheitsgründen darf sich das Upload-Verzeichnis nicht mit dem öffentlichen Ordner `assets` überschneiden. Verwende einen separaten Ordnernamen wie `.uploads`.

## Zusammenfassung

| Bedarf | Verwenden |
|---|---|
| Upload-System auf dem Server aktivieren | `Tutisella().init(pages, fileUpload: FileUpload(...))` |
| Festlegen, wer hochladen darf | `onAuthorize` |
| Datei prüfen und Zugriffsart wählen | `onApprove` und `UploadApproval` |
| Bedingte Download-Berechtigung erteilen | `onAccess` |
| Datei im Browser auswählen und hochladen | `pickFile()` |
| Datei nur im Browser lesen | `showFilePicker()`, `showImagePicker()` |
| Gespeicherte Dateien lesen oder löschen | `get`, `openRead`, `remove`, `removeWhere` |
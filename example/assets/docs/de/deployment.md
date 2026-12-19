# Bereitstellung

Während der Entwicklung möchtest du deine Seiten schnell testen; bei der Veröffentlichung stehen dagegen Geschwindigkeit, Sicherheit, Komprimierung, Überlastschutz und Portabilität im Vordergrund.

Tutisella! trennt Entwicklungs- und Produktionsmodus über die Parameter von `Tutisella().init()` und bereitet Kompilierung, statischen Export, Komprimierung, Request-Queue und Docker-Dateien selbstständig vor.

## 1. Entwicklungs- und Produktionsmodus (isDebugMode)

Standardmäßig hat `isDebugMode` den Wert `false`. Die wichtigsten Unterschiede zwischen den beiden Modi sind:

| Eigenschaft | `isDebugMode: true` | `isDebugMode: false` |
|---|---|---|
| Überwachte Adresse | `127.0.0.1:8884` | `0.0.0.0:8884` |
| Client-Kompilierung | Überwacht Änderungen, Live-Reload | Erzeugt vollständig optimiertes JS (`build/main.js`) |
| `robots.txt` | Sperrt jedes Crawling (`Disallow: /`) | Wird gemäß `Seo`-Regeln erzeugt |
| `/sitemap.xml` | Gibt `404` zurück | Wird ausgeliefert, wenn `siteUrl` gesetzt ist |
| `Session`-Cookies | Laufen über HTTP | Mit `Secure` und `__Host-` geschützt |
| Docker-Erzeugung | Wird nicht erstellt | Wird erstellt, wenn `generateDocker: true` |
| Statischer Export | Wird nicht erstellt | Seiten mit `exportStatic: true` werden erzeugt |

> Wenn die Umgebungsvariable `TUTISELLA_CONTAINER=1` definiert ist, wechselt Tutisella! automatisch in den Produktionsmodus, selbst wenn im Code `isDebugMode: true` steht.

## 2. Beispiel für den Produktionsstart

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: false,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Meine App',
      language: 'tr',
    ),
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: Duration(seconds: 5),
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,
    generateDocker: true,
  );
}
```

Der Server läuft in beiden Modi auf Port `8884` und bietet eine von der Warteschlange unabhängige Health-Check-Adresse: `GET /_tutisella/health` (Antwort: `200 OK`).

## 3. Kompilierung und sharedFiles

Wenn `Tutisella().init()` im Produktionsmodus startet, wird der Code in `app.dart` nach JavaScript kompiliert und in die Datei `build/main.js` geschrieben.

Vor der Kompilierung führt Tutisella! eine Abhängigkeitsprüfung durch. Wenn du ein serverspezifisches Paket (wie `dart:io`, `shelf` oder einen Datenbanktreiber) mit clientseitigen Seiten verknüpfst, wird die Kompilierung aus Sicherheitsgründen gestoppt.

Wenn du Hilfsdateien hast, die sowohl vom Server als auch vom Client gemeinsam genutzt werden müssen, musst du diese über `sharedFiles` angeben.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

Pfade werden relativ zum Verzeichnis der Einstiegsdatei aufgelöst. Bei `bin/my_app.dart` als Einstieg wird die Datei `bin/app/shared/models.dart` mit `app/shared/models.dart` angegeben.

## 4. Statischer Export (build/static)

Für serverlose Hosting-Umgebungen (CDN oder statische Dateiserver) kannst du deine Seiten vorab als HTML erzeugen lassen. Dafür genügt es, auf den jeweiligen Seiten `exportStatic: true` anzugeben.

```dart
Page(
  path: '/about',
  exportStatic: true,
  seo: const Seo(
    title: 'Über uns',
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Über uns'),
  ],
)
```

Beim Start des Servers im Produktionsmodus (`isDebugMode: false`) wird automatisch der Ordner `build/static/` erstellt und mit folgenden Inhalten befüllt:

- `index.html` für jede ausgewählte Seite (z. B. `/about/index.html`)
- `main.js`, `manifest.json`, `robots.txt`, `sitemap.xml`
- Die Ordner `assets/` und `/_tutisella/assets/`

### Einschränkungen

- Dynamische Routen wie `/docs/:id` können nicht statisch exportiert werden.
- Seitenpfade, die mit `/assets` oder `/_tutisella` beginnen, können nicht statisch exportiert werden.
- Auf statischen Seiten funktionieren serverbasiertes `handle`, `Session`, `Client.send()` und `FileUpload` nicht; Interaktionen im Browser (`setState`, `State`, Animationen, `Navigator`) funktionieren jedoch weiterhin.

Den erzeugten Ordner `build/static` kannst du direkt auf jeden statischen Hosting-Dienst hochladen.

## 5. Bereitstellung mit Docker

Wenn `isDebugMode: false` und `generateDocker: true` (Standard) gesetzt sind, erstellt Tutisella! im Projektstammverzeichnis automatisch diese drei Dateien:

- `.dockerignore`
- `Dockerfile`
- `docker-compose.yml`

> Wenn diese Dateien bereits vorhanden sind, überschreibt Tutisella! sie nicht; deine eigenen Anpassungen bleiben erhalten.

Die automatisch erstellte `Dockerfile`:
- Verwendet standardmäßig das zur installierten Dart-SDK-Version passende Image `dart:<sdk>-sdk` (du kannst es bei Bedarf über `dockerImage` ändern).
- Setzt die Umgebungsvariable `TUTISELLA_CONTAINER=1`.
- Führt die Anwendung unter dem Nicht-Root-Benutzer `tutisella` aus und gibt Port `8884` frei.

Die automatisch erstellte `docker-compose.yml`:
- Definiert Port `8884` bereit zur Freigabe nach außen (`expose`).
- Bindet den Upload-Ordner an ein persistentes `uploads`-Volume (`volume`), sofern du `FileUpload` verwendet hast.
- Führt über die Adresse `/_tutisella/health` automatisch Health-Checks durch.

```bash
docker compose up -d --build
```

Wenn du einen eigenen Reverse-Proxy (Nginx, Caddy usw.) nutzt, kannst du auf Port `8884` weiterleiten oder ihn direkt freigeben, indem du in `docker-compose.yml` die Zeile `ports: ["8884:8884"]` hinzufügst.

### Regeln für benutzerdefinierte Images und Upload-Verzeichnisse

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Für die automatische Docker-Erzeugung muss sich deine Startdatei innerhalb des Projektordners befinden. Außerdem darf der Pfad `FileUpload.directory` nicht innerhalb von Systemordnern wie `bin`, `lib`, `assets` oder `build` liegen.

## 6. Komprimierung (Gzip)

Tutisella! komprimiert Antworten automatisch, um den Netzwerkverkehr zu reduzieren und Seiten schneller zu laden.

| Parameter | Standard | Beschreibung |
|---|---|---|
| `gzipEnabled` | `true` | Aktiviert oder deaktiviert die Komprimierung. |
| `gzipLevel` | `6` | Komprimierungsstufe. |
| `gzipMinSize` | `1024` | Antworten, die kleiner als diese Bytegröße sind, werden nicht komprimiert. |

Aus Sicherheits- und Kompatibilitätsgründen werden Antworten mit den Headern `cookie`, `set-cookie`, `authorization` oder `range` sowie `HEAD`-Anfragen nicht komprimiert.

## 7. Request-Queue

Um ein Abstürzen des Servers bei plötzlichen Lastspitzen zu verhindern, durchlaufen eingehende Anfragen eine Warteschlangen-Schicht.

| Parameter | Standard | Beschreibung |
|---|---|---|
| `maxConcurrentRequests` | `100` | Maximale Anzahl gleichzeitig verarbeiteter Anfragen. |
| `maxQueuedRequests` | `1000` | Maximale Anzahl an Anfragen, die in der Warteschlange warten können. |
| `requestQueueTimeout` | `5 Sekunden` | Maximale Wartezeit einer Anfrage in der Warteschlange. |

Wenn die Warteschlange voll ist oder die Wartezeit überschritten wird, erhält der Client den Statuscode `503` und den Header `Retry-After: 1`. Wird einer dieser drei Werte ungültig angegeben (z. B. `maxConcurrentRequests < 1`), startet der Server nicht.

## 8. Checkliste vor dem Go-Live

- Setze `isDebugMode` auf `false` (oder verwende `TUTISELLA_CONTAINER=1`).
- Definiere im globalen `Seo` eine gültige `siteUrl`.
- Wenn du `FileUpload` nutzt, überprüfe `origin` und die Zugriffskontrollen (`onAuthorize`, `onApprove`, `onAccess`).
- Betreibe die Anwendung hinter einem Reverse-Proxy mit HTTPS (insbesondere für `Session` und `__Host-`-Cookies).

## 9. Häufige Fehler

**Ich habe den Server gestartet, kann aber von außen nicht darauf zugreifen.**
Möglicherweise ist `isDebugMode: true` noch aktiv. Im Entwicklungsmodus lauscht der Server nur auf `127.0.0.1`. Setze für die Produktion `isDebugMode: false`.

**Ich habe Änderungen an den Docker-Dateien vorgenommen, werden sie beim Neustart zurückgesetzt?**
Nein. `DeploymentFiles` erstellt eine Datei nur dann, wenn sie nicht existiert. Vorhandene `.dockerignore`-, `Dockerfile`- oder `docker-compose.yml`-Dateien werden nicht angerührt.

**Der Ordner `build/static` wurde nicht erstellt.**
Stelle sicher, dass `isDebugMode: false` gesetzt ist und mindestens eine Seite `exportStatic: true` hat.

**Beim Kompilieren von `app.dart` erhalte ich einen Abhängigkeitsfehler.**
Eine servereigene Datei oder ein Server-Paket ist auf die Client-Seite gelangt. Halte serverspezifischen Code in einer separaten Datei und füge gemeinsame Datenmodelle der Liste `sharedFiles` hinzu.

## Zusammenfassung

| Bedarf | Verwenden |
|---|---|
| In den Produktionsmodus wechseln | `isDebugMode: false` |
| Gemeinsame Dateien in die Kompilierung aufnehmen | `sharedFiles: [...]` |
| Statische HTML-Ausgabe erzeugen | `exportStatic: true` auf der Seite |
| Docker-Dateien erzeugen | `generateDocker: true`, `dockerImage` |
| Antwortkomprimierung | `gzipEnabled`, `gzipLevel`, `gzipMinSize` |
| Traffic- und Lastschutz | `maxConcurrentRequests`, `maxQueuedRequests`, `requestQueueTimeout` |
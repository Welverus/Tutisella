# SEO und Manifest

Damit eine Website in Suchmaschinen mit dem richtigen Titel erscheint, beim Teilen in sozialen Medien Bild und Zusammenfassung liefert und wie eine App auf Geräten hinzugefügt werden kann, werden Metadaten und Konfigurationsdateien benötigt.

Tutisella! erzeugt und stellt all dies automatisch über die Klasse `Seo` und `manifestData` bereit.

| Ausgabe | Wo verwaltet? | Wozu dient es? |
|---|---|---|
| HTML-Meta-Tags | `Seo` | Titel, Beschreibung, Suchmaschinenregeln, Social-Media-Karten. |
| `manifest.json` | `Seo` und `manifestData` | App-Informationen für Browser und Mobilgeräte. |
| `robots.txt` | `Seo` | Welche Adressen Suchmaschinen-Crawler besuchen dürfen. |
| `sitemap.xml` | `Seo` und `Page` | Liste der Seiten, die an Suchmaschinen gemeldet werden sollen. |

## 1. Globales und seitenbasiertes SEO

Die gemeinsamen Informationen der Anwendung definierst du in `Tutisella().init()`, die seitenspezifischen Informationen jeweils in `Page`.

```dart
void main(List<String> arguments) {
  Tutisella().init(
    pages,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Meine Website',
      language: 'tr',
      locale: 'tr_TR',
      author: 'Team',
      themeColor: '#171717',
      favicon: '/assets/favicon.png',
      faviconType: 'image/png',
    ),
  );
}
```

Ein auf einer Seite definiertes `Seo` überschreibt die globalen Einstellungen (wird zusammengeführt).

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'Über uns',
    description: 'Informationen über unser Team und unsere Projekte.',
    keywords: ['Tutisella', 'Dart', 'Web'],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Über uns'),
  ],
)
```

> Es ist sehr wichtig, `siteUrl` im globalen `Seo` zu definieren. Absolute Adressen (`canonical`, `og:image`, `sitemap.xml`) werden über dieses Feld aufgelöst.

### Zusammenführungsverhalten

Wenn du auf einer Seite nur `title` oder `description` änderst, setzt Tutisella! alte `ogTitle`- oder `ogDescription`-Werte aus den globalen Einstellungen zurück. So bleibt die Social-Media-Karte nicht beim alten Seitentitel hängen. Wenn du einer Seite einen eigenen `ogTitle` geben möchtest, kannst du ihn direkt definieren.

## 2. Grundlegende Meta-Tags und Symbole

| Parameter | Beschreibung |
|---|---|
| `siteUrl` | Hauptadresse der Website (`https://ornek.com`). |
| `siteName` | Allgemeiner Name der Website. |
| `title` | Titel für Browser-Tab und Suchergebnis. |
| `description` | Seitenbeschreibung. |
| `language` | HTML-Attribut `lang` (`tr`, `en` usw.). |
| `locale` | Open-Graph-Sprach- und Regionscode (`tr_TR`). |
| `keywords` | Liste der Schlüsselwörter. |
| `canonical` | Primäre Adresse der Seite. Wenn nicht angegeben, wird sie aus `siteUrl` und dem Seitenpfad erzeugt. |
| `author`, `publisher`, `copyright` | Angaben zu Autor, Herausgeber und Urheberrecht. |
| `applicationName`, `themeColor` | Anwendungsname und Theme-Farbe. |
| `favicon`, `faviconType`, `faviconSizes` | Hauptsymbol der Website. |
| `favicons` | Mehrere Symbole nach Größe (`{'32x32': '/assets/icon-32.png'}`). |
| `appleTouchIcon`, `maskIcon`, `maskIconColor` | Symboleinstellungen für Apple und Safari. |
| `alternateLanguages` | Seiten in anderen Sprachen (`{'en': '/en/about'}`). |
| `meta` | Zusätzliche benutzerdefinierte Meta-Tags (`Map<String, String>`). |

## 3. Social-Media-Karten (Open Graph und Twitter)

Du kannst Titel, Beschreibung und Bild festlegen, die beim Teilen eines Links angezeigt werden.

```dart
Page(
  path: '/blog/merhaba',
  seo: const Seo(
    title: 'Hallo Tutisella!',
    description: 'Webentwicklung von Grund auf mit Dart.',
    ogType: 'article',
    ogImage: '/assets/kapak.png',
    ogImageAlt: 'Titelbild',
    ogImageWidth: 1200,
    ogImageHeight: 630,
    twitterCard: 'summary_large_image',
    twitterSite: '@welverus',
  ),
  builder: (_) => [
    .h1('Hallo Tutisella!'),
  ],
)
```

Wenn `ogTitle` nicht angegeben ist, wird `title` verwendet; wenn `ogDescription` nicht angegeben ist, wird `description` verwendet. Wenn `twitterImage` nicht angegeben ist, wird `ogImage` verwendet.

Um benutzerdefinierte Schlüssel hinzuzufügen, gibt es außerdem die Maps `openGraph` und `twitter`.

## 4. Suchmaschinen-Verifizierung und JSON-LD

### Website-Verifizierung

Du kannst die Eigentumsbestätigungscodes von Suchmaschinen direkt angeben.

| Parameter | Erzeugtes Tag |
|---|---|
| `googleVerification` | `google-site-verification` |
| `bingVerification` | `msvalidate.01` |
| `yandexVerification` | `yandex-verification` |
| `facebookVerification` | `facebook-domain-verification` |
| `pinterestVerification` | `p:domain_verify` |

### Strukturierte Daten (jsonLd)

Um Suchmaschinen strukturierte Daten wie Artikel, Produkte oder Organisationen bereitzustellen, wird die Liste `jsonLd` verwendet.

```dart
Page(
  path: '/',
  seo: const Seo(
    jsonLd: [
      {
        '@context': 'https://schema.org',
        '@type': 'WebSite',
        'name': 'Tutisella!',
        'url': 'https://ornek.com',
      },
    ],
  ),
  builder: (_) => [
    .h1('Startseite'),
  ],
)
```

Tutisella! wandelt diese Map sicher in ein `<script type="application/ld+json">`-Tag um.

## 5. Crawling-Regeln und robots.txt

### Regeln auf Seitenebene

Du kannst steuern, ob eine Seite in Suchmaschinen indexiert wird oder ob Links verfolgt werden.

| Parameter | Beschreibung |
|---|---|
| `noIndex` | Bei `true` wird die Seite nicht in Suchergebnissen angezeigt. |
| `noFollow` | Bei `true` wird den Links auf der Seite nicht gefolgt. |
| `noArchive` | Verhindert das Zwischenspeichern im Cache. |
| `noSnippet` | Verhindert die Anzeige eines Textausschnitts in den Suchergebnissen. |
| `noTranslate` | Verhindert Übersetzungsvorschläge. |
| `noImageIndex` | Verhindert die Indexierung der Bilder auf der Seite. |
| `maxSnippet`, `maxVideoPreview`, `maxImagePreview` | Größenbeschränkungen für die Vorschau. |
| `botRules` | Spezielle Regeln für bestimmte Bots (`{'googlebot': 'noindex'}`). |

### Die Datei robots.txt

Beim Start wird die Datei `build/robots.txt` erzeugt und unter `/robots.txt` ausgeliefert.

```dart
seo: const Seo(
  siteUrl: 'https://ornek.com',
  robotsAllow: ['/'],
  robotsDisallow: ['/admin', '/private'],
),
```

Wenn `isDebugMode: true` aktiv ist, sperrt Tutisella! automatisch das gesamte Crawling (`Disallow: /`) und fügt allen Seiten `noindex` hinzu, damit Entwicklungswebsites nicht in Suchmaschinen gelangen. Dasselbe gilt für nicht gefundene Seiten (`/404`).

## 6. Sitemap (sitemap.xml)

Tutisella! durchsucht Seiten mit fest definiertem Pfad und erzeugt die Datei `build/sitemap.xml`. Damit eine Seite in die Sitemap aufgenommen wird, müssen diese drei Bedingungen erfüllt sein.

1. Im globalen `Seo` muss eine gültige `siteUrl` definiert sein.
2. In den `Seo`-Einstellungen der Seite muss `includeInSitemap: true` gesetzt sein.
3. Die Seite darf kein `noIndex: true` haben und der Seitenpfad darf nicht dynamisch sein (wie `/docs/:id`).

```dart
Page(
  path: '/pricing',
  seo: Seo(
    title: 'Preise',
    includeInSitemap: true,
    lastModified: DateTime.utc(2026, 12, 18),
  ),
  builder: (_) => [
    .h1('Preise'),
  ],
)
```

> Wenn `isDebugMode: true` gesetzt oder `siteUrl` nicht definiert ist, gibt die Anfrage `/sitemap.xml` den Status `404` zurück.

## 7. Web-App-Manifest (manifest.json)

Tutisella! erzeugt beim Start die Datei `build/manifest.json` und fügt den Seiten standardmäßig das Tag `<link rel="manifest" href="/manifest.json">` hinzu.

Grundlegende Felder (`name`, `short_name`, `description`, `lang`, `theme_color`, `icons`) werden automatisch aus den `Seo`-Einstellungen übernommen. Felder, die du hinzufügen oder ändern möchtest, kannst du über die Map `manifestData` in `Tutisella().init()` übergeben.

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteName: 'Meine Bibliothek',
    language: 'tr',
    themeColor: '#171717',
    favicon: '/assets/icon.png',
    faviconSizes: '512x512',
    faviconType: 'image/png',
  ),
  manifestData: {
    'short_name': 'Bibliothek',
    'display': 'standalone',
    'background_color': '#0A0A0A',
    'start_url': '/',
  },
);
```

Werte, die du in `manifestData` angibst, überschreiben die automatisch erzeugten Felder.

## 8. Häufige Fehler

**Beim Aufruf von `/sitemap.xml` erhalte ich 404.**
Das kann zwei Ursachen haben: Entweder ist `isDebugMode: true` aktiv oder `siteUrl` wurde im globalen `Seo` nicht definiert. Überprüfe beides.

**Meine Seite erscheint nicht in `sitemap.xml`.**
Stelle sicher, dass im `seo`-Feld der Seite `includeInSitemap: true` angegeben ist. Außerdem werden dynamische Routen wie `/docs/:id` nicht automatisch hinzugefügt.

**In `robots.txt` steht ständig `Disallow: /`.**
Du befindest dich im Entwicklungsmodus (`isDebugMode: true`). Setze für den Produktivbetrieb `isDebugMode: false`.

**Beim Teilen in sozialen Medien erscheint kein Bild.**
Damit die Adresse von `ogImage` im Format `https://...` aufgelöst werden kann, muss im globalen `Seo` eine `siteUrl` definiert sein.

## Zusammenfassung

| Bedarf | Verwenden |
|---|---|
| Websiteweite Meta-Einstellungen | `Tutisella().init(pages, seo: Seo(...))` |
| Seitenspezifischer Titel und Beschreibung | `Page(seo: Seo(...))` |
| Social-Media-Karten zum Teilen | `ogImage`, `ogTitle`, `twitterCard` |
| Vor Suchmaschinen verbergen | `noIndex: true`, `noFollow: true` |
| `robots.txt`-Regeln | `robotsAllow`, `robotsDisallow` |
| `sitemap.xml`-Eintrag | `siteUrl` + `includeInSitemap: true` |
| `manifest.json` anpassen | `Tutisella().init(..., manifestData: {...})` |

# Multi-Language (Lang)

When you want to offer your application in multiple languages, copying text directly into every page makes maintenance difficult. You also need to set up separate page paths for each language, redirect based on the browser language, and update the sitemap (`sitemap.xml`).

Tutisella! unifies this entire workflow into a single system using JSON dictionaries under `assets/lang/`, automatic language-prefixed routes, and the `Lang` class.

## 1. Preparing language files

Inside the `assets/lang/` folder at the project root, create a JSON file for each language code you support.

For example, `assets/lang/tr.json`:

```json
{
  "nav_home": "Ana Sayfa",
  "nav_docs": "Dökümanlar",
  "welcome_user": "Hoş geldin, {name}!"
}
```

And `assets/lang/en.json`:

```json
{
  "nav_home": "Home",
  "nav_docs": "Documentation",
  "welcome_user": "Welcome, {name}!"
}
```

File names must match lowercase language codes (`tr.json`, `en.json`, `de.json`).

## 2. Enabling languages in `init()`

To enable languages, pass the `languages` and `defaultLanguage` parameters into `Tutisella().init`.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    systemLanguage: .trTR,
    defaultLanguage: 'tr',
    languages: ['tr', 'en', 'de'],
  );
}
```

| Parameter | Type | Description |
|---|---|---|
| `languages` | `List<String>` | List of supported language codes. If empty, multi-language support is disabled. |
| `defaultLanguage` | `String?` | Default fallback language code. If omitted, the first item in the list is selected. |
| `systemLanguage` | `PrintLang` | Sets the language of Tutisella! server and compiler console logs. |

### `systemLanguage` (`PrintLang`) options

The following languages are built in for developer console output: `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 3. Reading text and switching languages (`Lang`)

When reading text inside pages and schemas, use `Lang.get` instead of hardcoded strings.

```dart
.h1(Lang.get('nav_home'))
.p(Lang.get('welcome_user', {'name': 'Ada'}))
```

If the requested key is not found in the active language file, Tutisella! first checks the `defaultLanguage` dictionary, and if it is not there either, it returns the key itself. This prevents blank screens caused by missing translations.

### Available `Lang` members

| Member | Type | Description |
|---|---|---|
| `Lang.current` | `String` | The currently active language code (such as `"tr"`, `"en"`). |
| `Lang.defaultCode` | `String` | The default language code defined as the fallback. |
| `Lang.supported` | `List<String>` | List of defined supported language codes. |
| `Lang.get(key, [params])` | `String` | Reads the translation from the dictionary and fills in `{param}` placeholders. |
| `Lang.set(code)` | `Future<bool>` | Changes the active language in the browser and navigates to the corresponding language URL. |

To switch languages from a button or selector in the browser, simply call `Lang.set`:

```dart
.button(
  text: 'English',
  onClick: (details) async {
    await Lang.set('en');
  },
)
```

`Lang.set` preserves the current page path and updates only the leading language prefix (for example, moving from `/tr/docs` to `/en/docs`).

## 4. URL routing, `handle`, and SEO

When the `languages` list is defined, Tutisella! automatically handles the following:

- **Automatic redirection:** When a user visits `/` or `/docs` without a language prefix, the browser's `Accept-Language` header is checked; the first matching language (or `defaultLanguage` if none match) is selected and the user is redirected to `/tr` or `/en/docs`.
- **`handle` compatibility:** On the server side, the leading language prefix is stripped from the URL before `handle` is called. That means for a `/tr/docs/theme` request, `request.url.pathSegments` inside `handle` arrives directly as `['docs', 'theme']`, so you do not need separate `if/switch` branches for each language.
- **SEO and `sitemap.xml`:** The HTML document's `lang` attribute is set to the active language, and `sitemap.xml` output is automatically generated for every page across all languages.

## 5. Server and client

`Lang.get`, `Lang.current`, `Lang.defaultCode`, and `Lang.supported` work identically on both the server and the browser. The active language dictionary is safely passed from the server to the page.

`Lang.set`, however, works only in the browser. If called on the server, it logs a warning and returns `false`.

## 6. Common mistakes

**I created `assets/lang/en.json`, but translations do not show up.**
Make sure you added `'en'` to the `languages: ['tr', 'en']` list in `Tutisella().init`, and that the JSON file is a valid JSON object (`{...}`).

**`Lang.get('merhaba')` only displays `'merhaba'` on screen.**
This means the key could not be found in either the active language file or the default language file. Check the spelling of the key in the JSON file.

**I tried to match `/tr/docs` inside `handle`, but it did not work.**
Tutisella! automatically strips the language prefix before `handle`. You should match routing via `/docs` without the language code.

**`{name}` was not replaced in parameterized text.**
Make sure the key you pass in `Lang.get('welcome_user', {'name': 'Ada'})` matches the name inside the curly braces in the JSON file character for character.

## Summary

| Need | Use |
|---|---|
| Store dictionary files | `assets/lang/<code>.json` |
| Enable multi-language support | `Tutisella().init(..., languages:, defaultLanguage:)` |
| Choose console log language | `systemLanguage: .trTR` |
| Read translated text | `Lang.get('key', {'param': value})` |
| Change the active language | `await Lang.set('en')` |
| Check active and supported languages | `Lang.current`, `Lang.supported` |

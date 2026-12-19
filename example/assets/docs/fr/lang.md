# Multilingue (Lang)

Lorsque tu souhaites proposer ton application en plusieurs langues, copier les textes un par un dans les pages rend la maintenance difficile. De plus, il faut configurer des URL distinctes pour chaque langue, rediriger selon la langue du navigateur et mettre à jour le plan du site (`sitemap.xml`).

Tutisella! réunit tout ce processus dans un seul système grâce aux dictionnaires JSON sous `assets/lang/`, aux routes préfixées automatiquement par la langue et à la classe `Lang`.

## 1. Préparer les fichiers de langue

Dans le dossier `assets/lang/` à la racine du projet, crée un fichier JSON pour chaque code de langue pris en charge.

Par exemple `assets/lang/tr.json` :

```json
{
  "nav_home": "Ana Sayfa",
  "nav_docs": "Dökümanlar",
  "welcome_user": "Hoş geldin, {name}!"
}
```

Et `assets/lang/en.json` :

```json
{
  "nav_home": "Home",
  "nav_docs": "Documentation",
  "welcome_user": "Welcome, {name}!"
}
```

Les noms de fichiers doivent correspondre aux codes de langue en minuscules (`tr.json`, `en.json`, `de.json`).

## 2. Activer les langues dans `init()`

Pour activer les langues, passe les paramètres `languages` et `defaultLanguage` à `Tutisella().init`.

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

| Paramètre | Type | Description |
|---|---|---|
| `languages` | `List<String>` | Liste des codes de langue pris en charge. Si elle est vide, le multilingue est désactivé. |
| `defaultLanguage` | `String?` | Code de langue de secours par défaut. S'il n'est pas fourni, le premier élément de la liste est sélectionné. |
| `systemLanguage` | `PrintLang` | Définit la langue des journaux de la console du serveur et du compilateur Tutisella!. |

### Options de `systemLanguage` (`PrintLang`)

Les langues suivantes sont prises en charge nativement pour les sorties de console développeur : `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 3. Lire les textes et changer de langue (`Lang`)

Lors de la lecture de textes dans les pages et les schémas, utilise `Lang.get` au lieu de chaînes fixes.

```dart
.h1(Lang.get('nav_home'))
.p(Lang.get('welcome_user', {'name': 'Ada'}))
```

Si la clé demandée est introuvable dans le fichier de la langue active, Tutisella! cherche d'abord dans le dictionnaire `defaultLanguage`, et si elle n'y est pas non plus, renvoie la clé elle-même. Ainsi, aucune page vide n'apparaît à cause d'une traduction manquante.

### Membres `Lang` disponibles

| Membre | Type | Description |
|---|---|---|
| `Lang.current` | `String` | Code de la langue actuellement active (comme `"tr"`, `"en"`). |
| `Lang.defaultCode` | `String` | Code de langue par défaut défini en secours. |
| `Lang.supported` | `List<String>` | Liste des codes de langue pris en charge définis. |
| `Lang.get(key, [params])` | `String` | Lit la traduction dans le dictionnaire et remplit les champs `{param}`. |
| `Lang.set(code)` | `Future<bool>` | Change la langue active dans le navigateur et navigue vers l'adresse de la langue correspondante. |

Pour changer de langue dans le navigateur avec un bouton ou un sélecteur, il suffit d'appeler `Lang.set` :

```dart
.button(
  text: 'English',
  onClick: (details) async {
    await Lang.set('en');
  },
)
```

`Lang.set` conserve le chemin de la page actuelle et met uniquement à jour le préfixe de langue au début (par exemple, il passe de `/tr/docs` à `/en/docs`).

## 4. Redirection d'adresse, `handle` et SEO

Lorsque la liste `languages` est définie, Tutisella! effectue automatiquement les opérations suivantes :

- **Redirection automatique :** Lorsqu'un utilisateur arrive sur `/` ou `/docs` sans préfixe de langue, l'en-tête `Accept-Language` du navigateur est consulté ; la première langue correspondante (ou `defaultLanguage` à défaut) est sélectionnée pour rediriger vers `/tr` ou `/en/docs`.
- **Compatibilité `handle` :** Côté serveur, avant l'appel à `handle`, le préfixe de langue au début est retiré de l'adresse. Ainsi, pour une requête `/tr/docs/theme`, la valeur `request.url.pathSegments` dans `handle` arrive directement sous la forme `['docs', 'theme']` ; tu n'as pas besoin d'écrire de `if/switch` distinct pour chaque langue.
- **SEO et `sitemap.xml` :** L'attribut `lang` du document HTML est défini sur la langue active et la sortie `sitemap.xml` est générée automatiquement pour chaque page dans toutes les langues.

## 5. Serveur et client

`Lang.get`, `Lang.current`, `Lang.defaultCode` et `Lang.supported` fonctionnent de la même manière sur le serveur et dans le navigateur. Le dictionnaire de la langue active est transmis en toute sécurité à la page par le serveur.

`Lang.set`, en revanche, ne fonctionne que dans le navigateur. S'il est appelé sur le serveur, il écrit un journal d'avertissement et renvoie `false`.

## 6. Erreurs fréquentes

**J'ai créé `assets/lang/en.json`, mais les traductions n'apparaissent pas.**
Assure-toi d'avoir ajouté le code `'en'` à la liste `languages: ['tr', 'en']` dans `Tutisella().init` et que le fichier JSON est un objet JSON valide (`{...}`).

**`Lang.get('merhaba')` n'affiche que `'merhaba'` à l'écran.**
Cela signifie que la clé est introuvable à la fois dans le fichier de la langue active et dans le fichier de la langue par défaut. Vérifie l'orthographe de la clé dans le fichier JSON.

**J'ai essayé d'intercepter `/tr/docs` dans `handle`, mais cela n'a pas fonctionné.**
Tutisella! retire automatiquement le préfixe de langue avant `handle`. Tu dois vérifier le routage via `/docs` sans le code de langue.

**Dans le texte paramétré, `{name}` n'a pas été remplacé.**
Assure-toi que la clé fournie dans `Lang.get('welcome_user', {'name': 'Ada'})` correspond exactement au nom entre accolades dans le fichier JSON.

## Résumé

| Besoin | Utiliser |
|---|---|
| Stocker les fichiers de dictionnaire | `assets/lang/<code>.json` |
| Activer le multilingue | `Tutisella().init(..., languages:, defaultLanguage:)` |
| Choisir la langue des journaux de console | `systemLanguage: .trTR` |
| Lire un texte traduit | `Lang.get('anahtar', {'param': deger})` |
| Changer la langue active | `await Lang.set('en')` |
| Connaître les langues actives et prises en charge | `Lang.current`, `Lang.supported` |
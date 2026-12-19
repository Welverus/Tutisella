# Tutisella! pour l'IA

Bonjour ! Si l'on vous a demandé de développer une application web avec Tutisella!, vous êtes au bon endroit. Ce guide de synthèse a été préparé pour vous permettre de voir rapidement toutes les fonctionnalités du framework sur une seule page.

## 1. Qu'est-ce que Tutisella! et installation

Tutisella! est un framework web full-stack entièrement écrit en Dart, qui fonctionne à la fois côté serveur et côté navigateur. Il génère du HTML/CSS sur le serveur et compile le code Dart client en JavaScript. Il ne nécessite ni Flutter, ni Node.js, ni de SDK séparé (Dart SDK `3.14.2`+ suffit).

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
dart run bin/my_app.dart
```

Structure de projet recommandée :

```text
my_app/
├── assets/
│   ├── docs/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── app/
    │   ├── pages/
    │   ├── schemas/
    │   └── constants/
    └── server/
        └── handles/
```

Import général : `import 'package:tutisella/tutisella.dart';` (n'importez pas directement ce qui se trouve sous `src/`). `app.dart` doit se trouver dans le même répertoire que le fichier d'entrée. L'adresse par défaut est `http://localhost:8884`.

## 2. Démarrage (`Tutisella().init`)

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

Future<void> main() => Tutisella().init(
  pages,
  isDebugMode: true,
  systemLanguage: .trTR,
  defaultLanguage: 'tr',
  languages: ['tr', 'en'],
  sharedFiles: ['app/constants/shared.dart'],
  seo: const Seo(title: 'Mon application', description: 'Description', language: 'tr'),
  handle: (request) async => null,
);
```

- Passez la fonction `pages` à `init()`, et non le résultat de `pages()`.
- `isDebugMode: true` : surveillance des fichiers toutes les 500 ms, recompilation automatique, rechargement en direct via `/_tutisella/version` et `noindex` pour les moteurs de recherche.
- `isDebugMode: false` (ou `TUTISELLA_CONTAINER=1`) : mode production.
- Autres paramètres importants : `fileUpload`, `generateDocker`, `gzip`, file d'attente des requêtes (`RequestQueue`), `onClientLOG`, `onClientError`.

## 3. `Page` et `Block`

Chaque page est un objet `Page` et chaque élément d'interface est un objet `Block`. Lorsque le contexte est `Block`, le raccourci par point de Dart (`.h1()`, `.column()`) peut être utilisé.

```dart
Page homePage() => Page(
  path: '/',
  exportStatic: true,
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  pageStarted: () {},
  pageClosed: () {},
  builder: (data) => [
    .column(
      mainAlignment: .center,
      crossAlignment: .center,
      gap: .px(12),
      contents: [
        .h1('Bienvenue !'),
        .p('Tutisella Framework'),
        .button(text: 'Continuer', onClick: (_) => Navigator.goPage('/about')),
      ],
    ),
  ],
);
```

Principaux composants :

| Catégorie | Composants |
|---|---|
| Mise en page | `.row`, `.column`, `.stack`, `.positioned`, `.wrap`, `.grid`, `.center`, `.spacer`, `.sizedBox` |
| Texte | `.h1`–`.h6`, `.p`, `.span`, `.strong`, `.code`, `.pre`, `.rich`, `.markdown` |
| Média | `.image`, `.video`, `.audio`, `.icon`, `.svg`, `.canvas`, `.iframe` |
| Formulaire | `.form`, `.inputText`, `.password`, `.email`, `.checkbox`, `.select`, `.textarea` |
| Bouton | `.button`, `.submit`, `.reset` |
| Liste et tableau | `.ordered`, `.unordered`, `.item`, `.listView`, `.table`, `.tableRow`, `.tableCell`, `.tableHeader` |
| Navigation | `.link`, `.nav`, `.download` |

Pour une balise personnalisée, utilisez `Block(tag: 'section', id: 'hero', contents: [...])`, et pour des éléments réutilisables, écrivez des fonctions Dart retournant `Block` ou `List<Block>`.

## 4. `Decoration`, `TutisellaTheme` et design réactif

Avec `Decoration`, les règles CSS sont définies sous forme d'objets Dart :

```dart
Decoration(
  width: .pxResponsive(isDesktop: 960, isTablet: 680, isMobile: 340),
  padding: .pxResponsive(isDesktop: 24, isMobile: 12),
  backgroundColor: Color(0x171717),
  color: Colors.white,
  borderRadius: .px(12),
  cursor: .pointer,
  raw: {'user-select': 'none'},
)
```

- Unités de mesure : `.px()`, `.percent()`, `.vw()`, `.vh()` et `.pxResponsive(isDesktop: ..., isTablet: ..., isMobile: ...)` sur les classes basées sur les pixels.
- Outils de style avancés : `Colors`, `Gradient`, `ScrollBar`, `boxShadow`, `backdropFilter`, `transition`, `transform`, `copyWith()`, `merge()`.
- Thème global de la page : passez l'objet `TutisellaTheme(background: ..., primary: ..., surface: ..., textColor: ..., colorScheme: .dark)` au paramètre `Page.theme`.
- Points de rupture `Page.info` : `isMobile` (`<768`), `isTablet` (`768..1023`), `isDesktop` (`>=1024`). Également disponibles : `width`, `height`, `isPortrait`, `isBrowser`, `isDebugMode`, `isStatic`, `path`, `queryParameters`, `prefersDarkMode`, `seo`. La valeur par défaut côté serveur est `1024x768`.

## 5. `Attributes` et événements

Les attributs HTML et les événements sont fournis via `attributes: Attributes(...)` ou directement en tant que paramètres (`onClick`, `onInput`, etc.) sur les blocs qui les prennent en charge :

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Nom d\'utilisateur',
  attributes: Attributes(
    onMouseEnter: HtmlOnMouseEnter((_) => print('Survolé')),
  ),
  onInput: (details) => print(details.value),
)
```

`value`, `checked`, `key`, `clientX`, `clientY`, `target`, `currentTarget` et `preventDefault()` sont accessibles via `EventDetails`.

## 6. Gestion d'état (`setState` et `State`)

- `setState()` : appelé sans paramètres ; après modification des variables Dart, réévalue l'arborescence de la page et met à jour les nœuds DOM modifiés.
- `State(id)` : gère directement un composant unique doté d'un ID fixe : `setText()`, `setValue()`, `getValue()`, `getText()`, `setVisible()`, `setDecoration()`, `setAttributes()`, `setContents()`, `setBlock()`, `setChecked()`, `setEnabled()`, `addContent()`, `removeContent()`, `getWidth()`, `getHeight()`, `focus()`, `blur()`, `remove()`, `reset()`.

## 7. Routage et `handle`

Ajoutez les pages à la liste `pages()`. Les routes dynamiques (`/product/:id` -> `data['routeParams']['id']`) sont évaluées après les routes statiques.

- Navigation : `Navigator.goPage()`, `replacePage()`, `backPage()`, `forwardPage()`, `reloadPage()`, `preloadPage()`, `clearPageCache()` et `.link()`.
- `handle(request)` : utilisé sur le serveur pour retourner une API personnalisée ou une réponse de page dynamique. Retournez `null` pour poursuivre le flux normal.
- `Server.getPage('/product/123', data: {...})` : utilisé uniquement dans `handle` ; l'adresse fournie doit correspondre à l'adresse de la requête. Comme `data` est envoyé au navigateur, n'y placez aucune information sensible.

## 8. Communication serveur-client et sécurité

```dart
final result = await Client.send('/api/hello', {'name': 'JeaFriday'});
```

Côté serveur, `Server.read(request)` (qui vérifie la méthode, l'origine, le type de contenu, la taille et le délai d'attente) et `Server.reply({...})` sont utilisés. `TransferException` est disponible pour les erreurs de transfert de données.

Sécurité et isolation :

- `DependencyCheck` : analyse les arbres de dépendances serveur et client via l'AST ; si `dart:io`, `dart:isolate`, `dart:ffi`, `shelf` ou des modules serveur sont détectés dans `app.dart`, la compilation est annulée.
- Les fichiers partagés de constantes ou de modèles purs sont spécifiés via `sharedFiles`.
- `Assets.readFile` / `Assets.readJson` lisent uniquement sous `assets/` ; les chemins contenant `..`, `.`, `\` ou `:` sont rejetés.

## 9. Multilingue (`Lang`)

- Les fichiers `assets/lang/<langue>.json` (`tr.json`, `en.json`...) contiennent un dictionnaire clé-valeur (les espaces réservés `{name}` sont pris en charge).
- Lorsque `languages` et `defaultLanguage` sont fournis dans `init()`, les adresses reçoivent automatiquement le préfixe `/<langue>/...`, la racine `/` redirige vers la langue par défaut et `sitemap.xml` est généré pour chaque langue.
- Côté client et serveur : `Lang.current`, `Lang.defaultCode`, `Lang.supported`, `Lang.get('key')`, `Lang.set('en')`.
- Langue de la console (`systemLanguage`) : `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 10. Ressources, importations, Markdown et code

- `Assets.get('logo.png')`, `await Assets.readFile('...')`, `await Assets.readJson('...')`.
- `Page.imports` : `Import.googleFont('Ubuntu Mono')`, `Import.css('/assets/style.css')`, `Import.js('/assets/script.js')`.
- `Block.markdown(text)` et `Block.code(source, decoration: Decoration(highlightLanguage: 'dart'))`.

## 11. Session et stockage

- `Session` basée sur les cookies côté serveur : `Session.setSession()`, `Session.getSession()`, `Session.removeSession()` (effectuez une vérification côté serveur pour l'autorisation).
- `TutisellaDB('my_app')` basée sur IndexedDB dans le navigateur : `add()`, `get()`, `getBox()`, `contains()`, `remove()`, `removeBox()`, `clear()`.

## 12. Systèmes prêts à l'emploi, téléversement de fichiers et icônes

| Besoin | API |
|---|---|
| Notification | `showToast`, `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Boîte de dialogue et modale | `showDialog`, `closeDialog`, `showModal`, `modalButton`, `closeModal` |
| Presse-papiers | `Clipboard.copy`, `Clipboard.paste`, `Clipboard.clear` |
| Sélecteurs | `showColorPicker`, `showDatePicker`, `showTimePicker`, `showDateTimePicker`, `showDateRangePicker`, `showNumberPicker`, `showItemPicker`, `showMultiItemPicker`, `showDurationPicker`, `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| Téléversement de fichiers | `pickFile`, `FileUpload` (`onAuthorize`, `onApprove`, `onAccess`), `FileRules` |
| Icônes | `Block.icon`, `Icons`, `IconWeight` |

## 13. Animation et moteur de jeu

- Blocs de transition : `animatedOpacity`, `animatedScale`, `animatedRotation`, `animatedSlide`, `animatedContainer`, et `Motion` pour le comportement.
- Chronologie : `animate()`, `MotionFrame`, `MotionTimeline`.
- Jeu 2D : `gameSurface()`, `startGame()`, `GameLoop`, `PhysicsWorld`, `PhysicsBody`, `ParticleEmitter`.

## 14. SEO, déploiement et débogage

- `Seo` : titre, description, URL canonique, favicon, Open Graph, cartes Twitter, robots et JSON-LD (`Tutisella().init()` au niveau global, `Page` par page).
- Sorties : `robots.txt`, `sitemap.xml`, `manifest.json`, export statique (`exportStatic: true` -> `build/static/`, routes statiques uniquement), Docker (`generateDocker`), contrôle de santé (`/_tutisella/health`).
- Débogage : les `print()` et les erreurs dans le navigateur sont transmis au terminal du serveur (`[CLIENT]`) via `/_tutisella/log` ; ils peuvent être interceptés avec `onClientLOG` et `onClientError`.

## 15. Architecture interne et règles critiques pour les IA

- **Flux :** Serveur (`Shelf` -> `RequestQueue` -> `SessionMiddleware` -> `Server.dispatch` -> `Page.find` -> `Block.toHTML`, `Zone` Dart pour l'isolation des requêtes) et Client (`DependencyCheck` -> `Dart->JS` -> `initClient` -> `initReactiveClient` -> diff DOM).
- N'utilisez pas de widgets Flutter (`BuildContext`, `StatelessWidget`, `StatefulWidget`).
- N'ajoutez pas `dart:io` ni de code spécifique au serveur dans `app.dart`.
- `Page.builder` est synchrone ; n'y utilisez pas `await`, de requêtes HTTP continues ou de minuteurs (effectuez le chargement de données dans `handle`, `pageStarted` ou les événements).
- `setState()` est sans paramètres ; attribuez un ID fixe unique pour `State`.
- Ne stockez pas de données spécifiques à l'utilisateur dans des variables globales du serveur.
- Ne touchez pas aux routes `/_tutisella/` ni au fichier `main.js` généré.
- N'inventez pas une API que vous ne connaissez pas ; vérifiez les signatures et validez le code avec `dart analyze`.

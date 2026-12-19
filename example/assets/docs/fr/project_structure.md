# Structure des grands projets

Dans de petits essais sur une seule page, il est facile de garder tout le code dans `app.dart`. Cependant, lorsque le projet grandit et que des dizaines de pages, des menus supérieurs récurrents, des pieds de page et des routes serveur s'ajoutent, un fichier unique devient vite complexe.

Tutisella! te permet de diviser ton projet en dossiers propres sans rompre la frontière entre le serveur et le client.

## 1. Structure de dossiers recommandée

Dans un projet Tutisella! qui grandit, le code côté serveur, les pages d'interface, les schémas communs et les constantes doivent être séparés les uns des autres.

```text
my_app/
├── assets/
│   ├── docs/
│   ├── images/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── constants/
    │   ├── langs.dart
    │   └── route_names.dart
    ├── server/
    │   └── handles/
    │       └── docs.dart
    └── app/
        ├── pages/
        │   ├── home_page.dart
        │   └── docs_page.dart
        └── schemas/
            ├── top_bar.dart
            └── bottom_bar.dart
```

## 2. Fichiers d'entrée et d'enregistrement

### `my_app.dart`

Il contient uniquement la configuration du serveur, la liste des langues, les redirections `handle` et l'appel `Tutisella().init(...)`. Aucun code de dessin de page ou de bloc ne s'y trouve.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'constants/langs.dart';
import 'server/handles/docs.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    defaultLanguage: 'tr',
    languages: langs,
    handle: (request) async {
      final parts = request.url.pathSegments;
      if (parts.firstOrNull == 'docs' && parts.length == 2) {
        return handleDocs(request);
      }
      return null;
    },
  );
}
```

### `app.dart`

Il exporte la définition du thème et la liste des pages. C'est le fichier central où toutes les pages sont regroupées dans une seule fonction `pages()`.

```dart
import 'package:tutisella/tutisella.dart';

import 'app/pages/docs_page.dart';
import 'app/pages/home_page.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
);

List<Page> pages() => [
  homePage(),
  docsPage(),
];
```

## 3. Composants réutilisables avec les schémas (`schemas`)

Tu peux écrire les menus supérieurs, pieds de page, cartes ou fenêtres modales qui apparaissent sur plusieurs pages sous forme de petites fonctions dans `app/schemas/`.

```dart
import 'package:tutisella/tutisella.dart';

Block topBar({required int activePage}) {
  return .row(
    mainAlignment: .spaceBetween,
    decoration: Decoration(
      width: .percent(100),
      padding: .symmetric(vertical: 14, horizontal: 24),
    ),
    contents: [
      .h2('Tutisella!'),
      .row(
        gap: .px(16),
        contents: [
          .link('/', text: Lang.get('nav_home')),
          .link('/docs', text: Lang.get('nav_docs')),
        ],
      ),
    ],
  );
}
```

Pour l'utiliser dans une page, il te suffit d'appeler la fonction. Quant aux schémas qui renvoient plusieurs blocs, tu peux les ajouter avec l'opérateur de décomposition sous la forme `...bottomBar()`.

## 4. Pages (`pages`) et gestionnaires (`handles`)

Chaque page est écrite dans son propre fichier sous forme d'une fonction renvoyant une `Page`.

- Les fichiers dans `app/pages/` sont aussi compilés pour le navigateur. Par conséquent, ils ne doivent jamais contenir `dart:io`, de pilote de base de données ni de clé API secrète.
- Les fichiers dans `server/handles/` sont importés uniquement par `my_app.dart`. Les requêtes de base de données, les lectures `Assets.readFile(...)` ou les vérifications `Session` s'effectuent ici et le résultat est envoyé à la page via `Server.getPage(path, data: ...)`.

## 5. Constantes et fichiers partagés

Les listes de constantes pures dont le serveur et le client ont tous deux besoin (comme `langs.dart`) peuvent être placées dans un dossier `constants/` séparé.

Cependant, si un même fichier est importé à la fois par `my_app.dart` (ou `server/`) et par `app.dart` (ou `app/`), l'audit de sécurité l'arrête en tant que fichier en conflit. Si tu as vraiment un fichier de constantes sûr que les deux côtés doivent lire, tu dois le déclarer explicitement avec `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: ['constants/langs.dart'],
);
```

## 6. Erreurs fréquentes

**J'ai importé par erreur un fichier sous `server/` depuis un fichier de page.**
Le compilateur arrête la compilation pour éviter toute fuite vers le client. Établis le flux de données entre le gestionnaire serveur et la page avec `Server.getPage(..., data: ...)` ou `Client.send(...)`, et non avec `import`.

**J'ai utilisé `Page.info` dans un schéma, mais il ne s'est pas mis à jour lorsque l'écran s'est agrandi.**
Définis le schéma comme une fonction et fais lire la valeur de `Page.info` de manière fraîche lors de l'appel au `builder` de la page.

**J'ai déplacé le fichier `app.dart` dans un autre dossier et le projet ne démarre pas.**
Tutisella! recherche le fichier `app.dart` à côté du point d'entrée lors de la compilation. Tu peux diviser les sous-pages en autant de dossiers que tu veux, mais le fichier `app.dart` doit rester à côté du fichier d'entrée principal.

## Résumé

| Dossier / Fichier | Rôle | Où s'exécute-t-il ? |
|---|---|---|
| `bin/my_app.dart` | Démarrage du serveur et interception des routes | Serveur uniquement |
| `bin/server/handles/` | Logique métier, préparation des données, autorisation | Serveur uniquement |
| `bin/app.dart` | Thème et point d'enregistrement de `pages()` | Serveur et client |
| `bin/app/pages/` | Définitions des pages | Serveur et client |
| `bin/app/schemas/` | Éléments d'interface communs | Serveur et client |
| `bin/constants/` | Valeurs constantes (`sharedFiles` peut être nécessaire) | Selon les besoins |

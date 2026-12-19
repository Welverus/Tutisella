# Exemple de projet

Dans cette section, nous allons créer à partir de zéro une petite application web réelle de **Carnet de Notes**, l'exécuter en mode développement, puis la mettre en production.

Notre application disposera des fonctionnalités suivantes :

- Lister les notes sur la page d'accueil, ajouter une nouvelle note et supprimer une note
- Une page de détail dédiée pour chaque note avec l'adresse `/note/:id` et copie dans le presse-papiers
- Une page À propos prête pour l'exportation statique à l'adresse `/about`
- Thème partagé, barre supérieure, notifications (`Toast`) et déploiement avec Docker

## 1. Création du projet

Ouvre le terminal, crée un nouveau projet Dart et ajoute le paquet `tutisella`.

```bash
dart create -t console my_notes
cd my_notes
dart pub add tutisella
```

L'arborescence de fichiers visée est la suivante :

```text
my_notes/
├── bin/
│   ├── my_notes.dart
│   ├── app.dart
│   └── app/
│       ├── components/
│       │   └── header.dart
│       └── pages/
│           ├── home_page.dart
│           ├── note_detail_page.dart
│           └── about_page.dart
└── pubspec.yaml
```

## 2. Création de la barre supérieure commune

Écrivons d'abord la barre de navigation supérieure que nous utiliserons sur toutes les pages. Crée le fichier `bin/app/components/header.dart`.

```dart
import 'package:tutisella/tutisella.dart';

Block appHeader() {
  return .nav(
    label: 'Navigation principale',
    decoration: Decoration(
      width: .percent(100),
      padding: .px(16),
      backgroundColor: Color(0x171717),
      borderRadius: .px(12),
    ),
    contents: [
      .row(
        mainAlignment: .spaceBetween,
        crossAlignment: .center,
        contents: [
          .link(
            '/',
            contents: [
              .row(
                gap: .px(8),
                crossAlignment: .center,
                contents: [
                  .icon(Icons.note, size: 22, color: Colors.turquoise),
                  .strong('Mon Carnet de Notes'),
                ],
              ),
            ],
          ),
          .row(
            gap: .px(16),
            contents: [
              .link('/', text: 'Notes'),
              .link('/about', text: 'À propos'),
            ],
          ),
        ],
      ),
    ],
  );
}
```

## 3. Écriture de la page d'accueil

Sur la page d'accueil, nous allons lister les notes provenant du serveur. L'utilisateur pourra ajouter une nouvelle note via un formulaire ou supprimer une note. Crée le fichier `bin/app/pages/home_page.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

List<Map<String, dynamic>>? localNotes;

Page homePage() {
  return Page(
    path: '/',
    seo: const Seo(
      title: 'Mon Carnet de Notes',
      description: 'Carnet de notes simple réalisé avec Tutisella.',
      includeInSitemap: true,
    ),
    builder: (data) {
      final serverNotes = (data['notes'] as List?)
              ?.map((e) => Map<String, dynamic>.from(e as Map))
              .toList() ??
          <Map<String, dynamic>>[];
      final notes = localNotes ?? serverNotes;
      return [
        .center(
          content: .column(
            gap: .px(20),
            decoration: Decoration(
              width: .percent(100),
              maxWidth: .px(640),
              padding: .px(24),
            ),
            contents: [
              appHeader(),
              .h1('Mes Notes'),
              .form(
                onSubmit: (details) async {
                  details.preventDefault();
                  final title = State('note-title').getValue()?.trim() ?? '';
                  final body = State('note-body').getValue()?.trim() ?? '';
                  if (title.isEmpty) {
                    showWarningToast('Le titre de la note ne peut pas être vide.');
                    State('note-title').focus();
                    return;
                  }
                  final response = await Client.send('/api/notes/add', {
                    'title': title,
                    'body': body,
                  });
                  if (response == null || response['ok'] != true) {
                    showErrorToast('Impossible d\'ajouter la note.');
                    return;
                  }
                  localNotes = (response['notes'] as List)
                      .map((e) => Map<String, dynamic>.from(e as Map))
                      .toList();
                  State('note-title').setValue('');
                  State('note-body').setValue('');
                  setState();
                  showSuccessToast('Note ajoutée.');
                },
                contents: [
                  .column(
                    gap: .px(10),
                    decoration: Decoration(
                      padding: .px(16),
                      backgroundColor: Color(0x171717),
                      borderRadius: .px(12),
                    ),
                    contents: [
                      .formLabel('Titre', forId: 'note-title'),
                      .inputText(
                        id: 'note-title',
                        placeholder: 'Exemple : Liste de courses',
                        isRequired: true,
                      ),
                      .formLabel('Contenu', forId: 'note-body'),
                      .textarea(
                        id: 'note-body',
                        placeholder: 'Écrivez les détails ici...',
                        rows: 3,
                      ),
                      .submit('Ajouter la note'),
                    ],
                  ),
                ],
              ),
              if (notes.isEmpty)
                .p('Aucune note n\'a encore été ajoutée.')
              else
                .column(
                  gap: .px(10),
                  contents: [
                    for (final note in notes)
                      .row(
                        id: 'note-${note['id']}',
                        mainAlignment: .spaceBetween,
                        crossAlignment: .center,
                        decoration: Decoration(
                          padding: .px(14),
                          backgroundColor: Color(0x171717),
                          borderRadius: .px(10),
                        ),
                        contents: [
                          .link(
                            '/note/${note['id']}',
                            text: note['title'].toString(),
                          ),
                          .button(
                            decoration: Decoration(
                              backgroundColor: Color(0x262626),
                            ),
                            contents: [
                              .icon(Icons.trash, size: 16),
                            ],
                            onClick: (details) async {
                              final response = await Client.send(
                                '/api/notes/delete',
                                {'id': note['id']},
                              );
                              if (response != null && response['ok'] == true) {
                                localNotes = (response['notes'] as List)
                                    .map((e) => Map<String, dynamic>.from(e as Map))
                                    .toList();
                                setState();
                                showInfoToast('Note supprimée.');
                              }
                            },
                          ),
                        ],
                      ),
                  ],
                ),
            ],
          ),
        ),
      ];
    },
  );
}
```

## 4. Écriture des pages Détail et À propos

Écrivons la page `/note/:id` qui s'ouvrira lorsqu'on clique sur une note. Crée le fichier `bin/app/pages/note_detail_page.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page noteDetailPage() {
  return Page(
    path: '/note/:id',
    seo: const Seo(
      title: 'Détail de la note',
    ),
    builder: (data) {
      final note = data['note'] as Map<String, dynamic>?;
      if (note == null) {
        return [
          .center(
            content: .column(
              gap: .px(16),
              decoration: Decoration(padding: .px(24)),
              contents: [
                .h2('Note introuvable.'),
                .link('/', text: 'Retour à l\'accueil'),
              ],
            ),
          ),
        ];
      }
      final title = note['title'].toString();
      final body = note['body'].toString();
      return [
        .center(
          content: .column(
            gap: .px(16),
            decoration: Decoration(
              width: .percent(100),
              maxWidth: .px(640),
              padding: .px(24),
            ),
            contents: [
              appHeader(),
              .h1(title),
              .p(body.isEmpty ? 'Aucune description n\'a été saisie pour cette note.' : body),
              .row(
                gap: .px(10),
                contents: [
                  .button(
                    contents: [
                      .icon(Icons.copy, size: 16),
                      .span('Copier le texte'),
                    ],
                    onClick: (details) async {
                      final ok = await Clipboard.copy('$title\n\n$body');
                      if (ok) {
                        showSuccessToast('Copié dans le presse-papiers.');
                      }
                    },
                  ),
                  .button(
                    decoration: Decoration(
                      backgroundColor: Color(0x262626),
                    ),
                    contents: [
                      .icon(Icons.arrowLeft, size: 16),
                      .span('Retour'),
                    ],
                    onClick: (details) => Navigator.goPage('/'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ];
    },
  );
}
```

Écrivons maintenant une simple page À propos pour illustrer l'exportation statique. Crée le fichier `bin/app/pages/about_page.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page aboutPage() {
  return Page(
    path: '/about',
    exportStatic: true,
    seo: const Seo(
      title: 'À propos',
      description: 'Informations sur l\'application Mon Carnet de Notes.',
      includeInSitemap: true,
    ),
    builder: (data) => [
      .center(
        content: .column(
          gap: .px(16),
          decoration: Decoration(
            width: .percent(100),
            maxWidth: .px(640),
            padding: .px(24),
          ),
          contents: [
            appHeader(),
            .h1('À propos'),
            .p('Cette application a été conçue uniquement avec Dart et Tutisella!.'),
          ],
        ),
      ),
    ],
  );
}
```

## 5. Thème et enregistrement des pages (app.dart)

Rassemblons les pages et le thème partagé dans `bin/app.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import 'app/pages/about_page.dart';
import 'app/pages/home_page.dart';
import 'app/pages/note_detail_page.dart';

TutisellaTheme get appTheme => const TutisellaTheme(
      colorScheme: .dark,
    );

List<Page> pages() => [
      homePage(),
      noteDetailPage(),
      aboutPage(),
    ];
```

> Pour appliquer le thème sur chaque page, ajoute la ligne `import '../../app.dart';` dans les fichiers de pages concernés (`home_page.dart`, `note_detail_page.dart`, `about_page.dart`) et passe le paramètre `theme: appTheme` dans `Page(...)`.

## 6. Écriture du serveur et du routage (my_notes.dart)

Ouvre le fichier `bin/my_notes.dart` et modifie son contenu comme ci-dessous.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

final List<Map<String, dynamic>> notes = [
  {'id': '1', 'title': 'Bienvenue', 'body': 'Voici votre première note d\'exemple.'},
];
int nextId = 2;

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Mon Carnet de Notes',
      language: 'tr',
    ),
    handle: (request) async {
      final path = '/${request.url.path}';
      if (path == '/') {
        return Server.getPage('/', data: {'notes': notes});
      }
      if (path == '/api/notes/add') {
        final body = await Server.read(request);
        if (body == null) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        final title = body['title']?.toString().trim() ?? '';
        if (title.isEmpty) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        notes.insert(0, {
          'id': '${nextId++}',
          'title': title,
          'body': body['body']?.toString().trim() ?? '',
        });
        return Server.reply({'ok': true, 'notes': notes});
      }
      if (path == '/api/notes/delete') {
        final body = await Server.read(request);
        if (body == null) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        final id = body['id']?.toString();
        notes.removeWhere((item) => item['id'] == id);
        return Server.reply({'ok': true, 'notes': notes});
      }
      final parts = request.url.pathSegments;
      if (parts.length == 2 && parts.first == 'note') {
        final id = parts[1];
        final note = notes.where((item) => item['id'] == id).firstOrNull;
        if (note == null) {
          return Server.getPage('/404');
        }
        return Server.getPage('/note/$id', data: {'note': note});
      }
      return null;
    },
  );
}
```

## 7. Exécution en mode développement

Lançons maintenant l'application :

```bash
dart run bin/my_notes.dart
```

Lorsque tu vois l'adresse `http://localhost:8884` dans le terminal, ouvre-la dans le navigateur.

1. Ajoute une nouvelle note et vérifie qu'elle apparaît dans la liste sans rechargement de page.
2. Clique sur le titre de la note pour accéder à la page de détail `/note/1` et essaie le bouton `Copier le texte`.
3. Passe à la page `/about` depuis le menu supérieur.

En mode développement, chaque modification d'un fichier `.dart` est compilée automatiquement et actualise le navigateur.

## 8. Mise en production

Une fois tes tests terminés, définis `isDebugMode` à `false` dans `bin/my_notes.dart` (ou démarre l'environnement avec un conteneur) :

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
  systemLanguage: .trTR,
  seo: const Seo(
    siteUrl: 'https://seninalanadin.com',
    siteName: 'Mon Carnet de Notes',
    language: 'tr',
  ),
  handle: ...,
);
```

Ensuite, lorsque tu exécutes l'application une fois ou que tu la lances avec Docker :

```bash
docker compose up -d --build
```

Tutisella! aura alors généré pour toi les fichiers suivants :
- `build/main.js`, `build/manifest.json`, `build/robots.txt`, `build/sitemap.xml`
- `build/static/about/index.html` pour la page `/about` marquée comme statique
- `.dockerignore`, `Dockerfile` et `docker-compose.yml` à la racine du projet

## Résumé

Dans cet exemple, nous avons réuni les briques essentielles de Tutisella! dans une seule application :

- **Séparation serveur et client :** `my_notes.dart` a géré les données, tandis que `app.dart` et les pages ont affiché l'interface.
- **Communication :** Les formulaires ont envoyé des données au serveur avec `Client.send`, puis `Server.read` et `Server.reply` ont répondu.
- **Page dynamique :** La requête `/note/:id` a été interceptée via `handle` et alimentée avec `Server.getPage`.
- **Outils prêts à l'emploi :** `Icons`, `Clipboard`, `Navigator.goPage` et les notifications `Toast` ont été utilisés en quelques lignes.
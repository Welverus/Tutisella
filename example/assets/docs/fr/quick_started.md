# Démarrage rapide

Bienvenue dans le guide de démarrage rapide de Tutisella!. Dans cette section, tu vas préparer ton environnement de développement, créer ta première application web et découvrir les principes fondamentaux de Tutisella!.

Tout au long de ce guide, nous allons créer une page web simple, mettre en forme son apparence et développer un compteur qui réagit aux interactions de l'utilisateur.

## 1. Prérequis

Pour utiliser Tutisella!, il suffit d'avoir le [Dart SDK](https://dart.dev/get-dart) installé sur ton ordinateur. Tu n'as pas besoin d'installer Flutter, Node.js ou un environnement de développement web supplémentaire.

Avant de commencer, vérifie la version de Dart dans le terminal.

```bash
dart --version
```

Tu dois utiliser au moins la version Dart 3.14.2 pour Tutisella!.

Si tu ne connais pas encore le langage de programmation Dart, nous te recommandons de consulter la documentation [Introduction à Dart](https://dart.dev/language).

## 2. Créer ton premier projet

Ouvre le terminal et exécute les commandes suivantes dans l'ordre.

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
```

Avec ces commandes, nous avons successivement :

1. Créé un nouveau projet Dart nommé `my_app`.
2. Accédé au répertoire du projet créé.
3. Ajouté le paquet Tutisella! aux dépendances du projet.

Tu as peut-être remarqué que nous utilisons le modèle `console` alors que nous développons une application web. C'est parce que notre application est lancée via un serveur HTTP Dart. Tutisella! se charge de générer les sorties HTML, CSS et JavaScript nécessaires au navigateur.

Pour en savoir plus sur la création de projets et la gestion des paquets avec Dart, tu peux consulter les documentations [dart create](https://dart.dev/tools/dart-create) et [dart pub add](https://dart.dev/tools/pub/cmd/pub-add).

## 3. Préparer la structure du projet

Tu verras qu'un fichier nommé `my_app.dart` a été créé dans le répertoire `bin` du projet. Crée un nouveau fichier nommé `app.dart` dans le même répertoire.

Les fichiers que nous utiliserons à cette étape sont les suivants.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
└── pubspec.yaml
```

| Fichier | Rôle |
|---|---|
| `my_app.dart` | Point d'entrée de l'application. Le serveur y est démarré. |
| `app.dart` | Fichier où sont définies les pages et l'interface utilisateur. |
| `pubspec.yaml` | Contient les informations du projet, les prérequis SDK et les dépendances. |

Lorsque Tutisella! compile le code qui s'exécutera côté client, il recherche le fichier `app.dart` dans le répertoire contenant le fichier d'entrée. Le nom et l'emplacement du fichier sont donc importants.

## 4. Configurer le serveur

Remplace le contenu actuel du fichier `bin/my_app.dart` par le code suivant.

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

Dans les applications Dart, la fonction `main()` est le point où le programme commence à s'exécuter. Ici, nous créons un objet `Tutisella` et nous démarrons l'application avec la méthode `init()`.

Examinons les paramètres utilisés.

| Paramètre | Description |
|---|---|
| `pages` | Fonction qui retourne les pages présentes dans l'application. |
| `isDebugMode` | Active le mode développement. |
| `systemLanguage` | Définit la langue des messages système générés par le framework. |

Nous n'avons pas encore défini la fonction `pages` ici. Nous allons créer cette fonction à l'étape suivante.

## 5. Créer ta première page

Ajoute le code suivant dans le fichier `bin/app.dart`.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.h1('Bonjour le monde !'),
        Block.p('Bienvenue dans ma première application Tutisella.'),
      ];
    },
  ),
];
```

Dans cet exemple, nous rencontrons trois concepts fondamentaux de Tutisella!.

### Page

`Page` représente une page web. Les propriétés telles que l'adresse de la page, son contenu, son thème, ses informations SEO et son cycle de vie sont gérées via cette classe.

L'expression `path: '/'` indique que la page créée sera affichée à l'adresse racine de l'application.

### Builder

`builder` est la fonction qui génère le contenu de la page. Elle reçoit en paramètre les données transmises à la page et retourne une `List<Block>`.

Tutisella! exécute cette fonction lorsque la page doit être construite ou réévaluée.

### Block

`Block` est l'unité de construction de base qui compose l'interface utilisateur. Les titres, paragraphes, boutons, images et éléments de mise en page sont tous des objets Block.

Par exemple, le code Dart suivant :

```dart
Block.h1('Bonjour le monde !')
```

Correspond fondamentalement côté HTML à la structure suivante.

```html
<h1>Bonjour le monde !</h1>
```

Tutisella! génère également automatiquement les informations d'identifiant et de style nécessaires à la gestion des composants.

## 6. Lancer l'application

Exécute la commande suivante dans le répertoire racine du projet.

```bash
dart run bin/my_app.dart
```

Lors du premier lancement, Tutisella! vérifie les dépendances, compile le code client en JavaScript et démarre le serveur HTTP.

Une fois les opérations terminées, ouvre [http://localhost:8884](http://localhost:8884) dans ton navigateur.

Tu devrais pouvoir afficher le titre et le paragraphe que tu as créés.

Tant que le mode développement est activé, Tutisella! surveille les modifications dans les fichiers Dart. Lorsque le code client est recompilé avec succès, la page dans le navigateur se recharge automatiquement. Un redémarrage de l'application peut être nécessaire pour appliquer les modifications côté serveur.

## 7. Mettre en forme l'interface

Lors de la création d'une page web, nous devons définir l'apparence des composants et la façon dont ils sont positionnés les uns par rapport aux autres.

Dans Tutisella!, les méthodes Block qui créent des dispositions comme `Row`, `Column` et `Grid` sont utilisées pour la mise en page, tandis que la classe `Decoration` est utilisée pour les propriétés visuelles.

Mettons à jour notre fichier `app.dart` comme suit.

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
              'Bonjour le monde !',
              decoration: Decoration(
                color: Colors.turquoise,
                fontSize: .px(36),
              ),
            ),
            Block.p(
              'Ma première application Tutisella.',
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

Dans cet exemple, nous avons aligné les composants verticalement à l'aide de `Block.column()`.

- `mainAlignment` définit l'alignement sur l'axe principal.
- `crossAlignment` définit l'alignement sur l'axe transversal.
- `gap` définit l'espacement entre les composants.
- `contents` contient les composants enfants.
- `decoration` définit les propriétés visuelles du composant.

L'expression `.px(12)` représente 12 pixels, tandis que `.vh(100)` représente toute la hauteur de la zone d'affichage du navigateur.

Le système de mise en page de Tutisella! s'appuie sur les propriétés CSS. Pour mieux comprendre le comportement des mises en page, il te sera utile de consulter la documentation sur [CSS Flexbox](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_flexible_box_layout/Basic_concepts_of_flexbox) et les [unités de longueur CSS](https://developer.mozilla.org/en-US/docs/Web/CSS/length).

## 8. Interaction utilisateur et gestion d'état

Créons maintenant un compteur simple dont la valeur augmente à chaque fois que l'utilisateur clique sur un bouton.

Remplace le contenu du fichier `app.dart` par le code suivant.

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
            .h1('Compteur'),
            .p('Valeur actuelle : $counter'),
            .button(
              text: 'Incrémenter',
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

À chaque clic sur le bouton, les opérations suivantes se produisent.

1. Le navigateur génère un événement de clic.
2. La fonction `onClick` est exécutée.
3. La valeur de la variable `counter` est incrémentée de un.
4. `setState()` déclenche la réévaluation de l'interface.
5. Tutisella! applique les modifications nécessaires aux éléments HTML dans le navigateur.

Pendant ces opérations, il n'est pas nécessaire de recharger toute la page ni d'envoyer une nouvelle requête HTTP au serveur.

Comme la valeur du compteur est conservée dans la mémoire du navigateur, elle revient à sa valeur initiale lorsque la page est entièrement actualisée.

### Pourquoi avons-nous arrêté d'écrire Block ?

Dans le dernier exemple, tu as peut-être remarqué que nous avons utilisé `.column()` au lieu de `Block.column()` et `.h1()` au lieu de `Block.h1()`.

Cette syntaxe est possible grâce à la fonctionnalité [Dot Shorthands](https://dart.dev/language/dot-shorthands) de Dart. Lorsque Dart peut déduire le type de données attendu à partir du contexte, il n'est plus nécessaire de réécrire le nom de la classe.

Par conséquent, les deux expressions suivantes produisent le même résultat.

```dart
Block title = Block.h1('Bonjour !');
```

```dart
Block title = .h1('Bonjour !');
```

## 9. Comment fonctionne Tutisella! en arrière-plan ?

Jusqu'ici, en écrivant uniquement du code Dart, nous avons créé à la fois un serveur HTTP et une interface web interactive.

Pour que cela soit possible, Tutisella! évalue l'application dans deux environnements d'exécution distincts.

### Côté serveur

Lorsqu'un navigateur demande une page, le serveur trouve l'objet `Page` correspondant. Il exécute la fonction `builder` de la page pour construire l'arbre de Block et le convertit en sortie HTML et CSS.

Cette approche est appelée [Rendu côté serveur (SSR)](https://web.dev/articles/rendering-on-the-web).

### Côté client

Tutisella! compile en JavaScript le code Dart devant s'exécuter dans le navigateur. Le navigateur exécute ce code pour gérer les interactions utilisateur, les changements d'état et les transitions entre les pages.

Lorsqu'une modification de l'interface survient, Tutisella! compare la structure DOM existante avec la nouvelle structure générée et effectue les mises à jour nécessaires.

En raison de cette architecture, les bibliothèques que tu utilises dans `app.dart` doivent être compatibles à la fois avec l'environnement serveur et l'environnement navigateur. Les connexions aux bases de données, les clés privées et les opérations spécifiques au serveur doivent être conservées côté serveur.

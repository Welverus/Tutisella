# Tout dans Tutisella!

Réfléchissons aux éléments fondamentaux qui composent une application web : les pages que l'utilisateur peut visiter, les titres, textes, images et boutons présents sur ces pages, ainsi que les dispositions qui déterminent comment tout cela est agencé.

Tutisella! structure l'ensemble de ces éléments autour de deux classes fondamentales.

- **Page**, qui représente une page web.
- **Block**, qui représente un composant constituant l'interface de la page.

La plupart des structures que vous rencontrerez en développant une application avec Tutisella! sont directement ou indirectement liées à ces deux classes. Il est donc essentiel de commencer par comprendre leurs rôles et leurs relations.

## 1. Qu'est-ce que Page ?

En plus du contenu visible à l'écran, une page web possède une adresse, un titre, une description, un thème et divers comportements.

Dans Tutisella!, toutes ces propriétés sont définies dans la classe `Page`.

```dart
Page(
  path: '/',
  seo: const Seo(
    title: 'Accueil',
    description: 'La page d\'accueil de mon site web.',
  ),
  builder: (data) {
    return [
      Block.h1('Bonjour le monde !'),
      Block.p('Bienvenue sur mon site web.'),
    ];
  },
)
```

Cet exemple met en jeu trois responsabilités distinctes.

| Propriété | Responsabilité |
|---|---|
| `path` | Détermine à quelle adresse la page sera affichée. |
| `seo` | Définit le titre, la description et les autres métadonnées de la page. |
| `builder` | Construit l'interface de la page. |

Par exemple, la propriété `title` définie dans `Seo` détermine le titre de la page affiché dans l'onglet du navigateur. `Block.h1()`, quant à lui, crée un titre affiché à l'utilisateur dans le corps de la page.

Bien qu'il s'agisse de titres dans les deux cas, ils assurent des rôles différents au sein du document HTML.

```html
<html>
  <head>
    <title>Accueil</title>
  </head>
  <body>
    <h1>Bonjour le monde !</h1>
    <p>Bienvenue sur mon site web.</p>
  </body>
</html>
```

Le code HTML ci-dessus est l'équivalent simplifié de cet exemple.

Vous pouvez consulter l'ensemble des propriétés de la classe `Page` dans [le fichier page.dart du code source de Tutisella!](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart).

## 2. Qu'est-ce que Block ?

`Block` est l'unité d'interface fondamentale de Tutisella!. Il permet de définir le type d'un élément HTML, son contenu, son apparence, ses attributs et ses interactions.

Imaginons par exemple que nous souhaitions créer un paragraphe.

```dart
Block(
  tag: 'p',
  text: 'Bonjour le monde !',
)
```

Voici l'équivalent HTML de base généré par cette définition.

```html
<p>Bonjour le monde !</p>
```

Nous pouvons également réaliser la même opération avec les méthodes prêtes à l'emploi fournies par Tutisella!.

```dart
Block.p('Bonjour le monde !')
```

Ces deux utilisations créent toutes deux un objet `Block`.

Voici quelques-unes des principales propriétés de la classe `Block`.

| Propriété | Description |
|---|---|
| `tag` | Le type de l'élément HTML à générer. |
| `id` | L'identifiant unique du composant. |
| `text` | Le contenu textuel du composant. |
| `contents` | Les autres composants imbriqués à l'intérieur du composant. |
| `decoration` | Les propriétés visuelles du composant. |
| `attributes` | Les attributs HTML et les définitions d'événements. |
| `className` | La classe CSS du composant. |
| `onClick` | La fonction exécutée lorsqu'un clic se produit. |

Un détail important mérite d'être souligné ici : le concept de `Block` dans Tutisella! est indépendant de la propriété CSS `display: block`. Un élément `span`, `button`, `img` ou `input` est lui aussi représenté comme un Block dans Tutisella!.

Vous pouvez retrouver le code source correspondant dans le fichier [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart).

## 3. Pourquoi tout est-il un Block ?

Un titre, un bouton et une image possèdent des caractéristiques très différentes. Pourtant, ils doivent pouvoir coexister dans l'interface et être gérés à l'aide des mêmes mécanismes.

Examinons l'exemple suivant.

```dart
List<Block> contents = [
  Block.h1('Mon profil'),
  Block.image('/assets/profile.png'),
  Block.p('JeaFriday'),
  Block.button(
    text: 'Modifier le profil',
    onClick: (details) {
      print('Modification démarrée.');
    },
  ),
];
```

Cette liste contient quatre éléments HTML différents. Cependant, comme leur type de retour en Dart est `Block` pour chacun d'eux, nous pouvons tous les stocker dans la même liste.

Grâce à cette structure commune :

- Différents composants peuvent être conservés dans une même structure de données.
- Les composants peuvent être imbriqués les uns dans les autres.
- Les interfaces peuvent être rendues réutilisables grâce à des fonctions Dart.
- Tous les composants peuvent passer par un processus commun de génération HTML.
- La gestion d'état peut être appliquée à différents types de composants.

Cette approche réduit la nécessité pour le framework de développer un système de gestion d'interface entièrement indépendant pour chaque type de composant.

### Comment fonctionnent les composants prêts à l'emploi ?

Lorsque vous utilisez des expressions comme `Block.h1()`, `Block.image()` ou `Block.button()` dans Tutisella!, des méthodes utilitaires créant le composant correspondant sont exécutées en arrière-plan.

Par exemple, la classe `Block` contient les définitions suivantes.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

C'est pourquoi les deux écritures suivantes produisent exactement le même composant.

```dart
Block.h1('Bonjour le monde !')
```

```dart
Text.h1('Bonjour le monde !')
```

Tutisella! offre ainsi via `Block` un point d'accès unifié à des composants répartis en différentes catégories.

Vous pouvez explorer la manière dont ces structures sont construites dans leurs fichiers sources respectifs.

- [Text | Composants de texte](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Layout | Composants de mise en page](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)
- [Button | Composants de bouton](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)
- [Media | Composants multimédias](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [Input | Composants de saisie](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 4. L'arbre de Block

Les éléments d'une page web entretiennent généralement une relation hiérarchique. Une carte peut contenir une image, un titre et une description, tout en étant elle-même placée à l'intérieur d'un autre élément de mise en page.

Dans Tutisella!, cette relation est établie via la propriété `contents`.

```dart
Block.column(
  contents: [
    Block.h1('Ma bibliothèque'),
    Block.row(
      contents: [
        Block.image(
          '/assets/book.png',
          width: 100,
        ),
        Block.column(
          contents: [
            Block.h2('Kürk Mantolu Madonna'),
            Block.p('Sabahattin Ali'),
          ],
        ),
      ],
    ),
  ],
)
```

Nous pouvons représenter la structure d'interface générée par ce code sous forme d'arbre.

```text
Column
├── H1
└── Row
    ├── Image
    └── Column
        ├── H2
        └── P
```

Dans cette structure, on peut appeler composant parent celui qui contient d'autres composants, et composants enfants ceux qui se trouvent à l'intérieur.

La propriété `contents` d'un Block est elle aussi de type `List<Block>`. L'interface peut ainsi être construite avec toute la profondeur nécessaire.

Les règles du HTML restent toutefois valables : par exemple, les éléments HTML tels que `img`, `input` et `br` ne peuvent pas contenir d'éléments enfants.

Cette approche hiérarchique est directement liée à la structure du [Document Object Model (DOM)](https://developer.mozilla.org/en-US/docs/Web/API/Document_Object_Model/Introduction), utilisée par les navigateurs pour représenter les documents HTML.

## 5. Créer ses propres composants

Vous pouvez souhaiter réutiliser la même interface dans différentes parties d'une application. Par exemple, sur un site de vente de livres, chaque ouvrage disposera d'une carte au design similaire.

Pour créer votre propre composant dans Tutisella!, il suffit d'écrire une fonction Dart qui retourne un `Block`.

```dart
Block bookCard({
  required String title,
  required String author,
}) {
  return Block.column(
    gap: .px(8),
    decoration: Decoration(
      padding: .px(16),
      backgroundColor: Color(0x171717),
      borderRadius: .px(12),
    ),
    contents: [
      .h2(title),
      .p(author),
    ],
  );
}
```

Nous pouvons désormais utiliser ce composant autant de fois que nous le souhaitons avec des données différentes.

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      .h1('Ma bibliothèque'),
      .column(
        gap: .px(12),
        contents: [
          bookCard(
            title: 'Kürk Mantolu Madonna',
            author: 'Sabahattin Ali',
          ),
          bookCard(
            title: 'Çalıkuşu',
            author: 'Reşat Nuri Güntekin',
          ),
          bookCard(
            title: 'Saatleri Ayarlama Enstitüsü',
            author: 'Ahmet Hamdi Tanpınar',
          ),
        ],
      ),
    ];
  },
)
```

Lorsque nous voulons modifier l'apparence des cartes, il nous suffit de modifier uniquement la fonction `bookCard()`.

### Retourner plusieurs Block

Dans certains cas, vous voudrez peut-être utiliser plusieurs composants ensemble sans les encapsuler dans un nouvel élément conteneur.

Pour cela, vous pouvez créer une fonction qui retourne `List<Block>`.

```dart
List<Block> pageHeader() {
  return [
    .h1('Ma bibliothèque'),
    .p('Choisissez le livre que vous souhaitez lire.'),
    .sizedBox(height: 20),
  ];
}
```

Vous pouvez ajouter la liste retournée par cette fonction à une liste existante grâce à l'opérateur spread de Dart.

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      ...pageHeader(),
      bookCard(
        title: 'Çalıkuşu',
        author: 'Reşat Nuri Güntekin',
      ),
    ];
  },
)
```

L'opérateur `...` insère individuellement les éléments de la liste retournée à cet emplacement précis, évitant ainsi la création d'un conteneur HTML supplémentaire.

Pour en savoir plus à ce sujet, vous pouvez consulter la documentation sur [les collections et les opérateurs spread en Dart](https://dart.dev/language/collections#spread-operators).

## 6. Comment Page et Block sont-ils convertis en HTML ?

Lorsqu'il génère une page, Tutisella! identifie d'abord l'objet `Page` concerné, puis exécute la fonction `builder` de cette page afin d'obtenir une `List<Block>`.

Chaque Block dispose d'une méthode `toHTML()` capable de générer sa propre représentation HTML.

```dart
final block = Block.h1('Bonjour le monde !');

print(block.toHTML());
```

Si un Block contient d'autres objets Block, leurs méthodes `toHTML()` sont appelées à leur tour. Ce processus se poursuit jusqu'à atteindre les composants situés tout en bas de l'arbre.

En informatique, cette méthode est appelée [récursivité (recursion)](https://developer.mozilla.org/en-US/docs/Glossary/Recursion).

Nous pouvons résumer ce processus de génération de manière simplifiée.

```text
Page
  │
  └── builder(data)
        │
        └── List<Block>
              │
              ├── Block.toHTML()
              ├── Block.toHTML()
              │     ├── Block.toHTML()
              │     └── Block.toHTML()
              └── Block.toHTML()
                        │
                        ▼
                  Document HTML
```

Le serveur combine le contenu HTML obtenu avec les informations SEO de la page, son thème, ses ressources externes et les fichiers JavaScript nécessaires, puis l'envoie au navigateur.

Côté client, ces mêmes définitions d'interface servent à attacher les écouteurs d'événements et à appliquer les changements d'état directement sur le DOM.

Vous pouvez examiner le code source de ce processus dans les fichiers suivants.

| Source | Rôle |
|---|---|
| [page.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) | Définition de la page et génération du contenu |
| [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) | Définition du composant et conversion en HTML |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | Construction du document HTML |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | Interactions côté client et mises à jour du DOM |

## 7. Quand utiliser Page et quand utiliser Block ?

Lors de la conception d'une interface, vous devez déterminer si la structure que vous créez constitue une page indépendante ou une partie d'une page existante.

| Structure à créer | Type à utiliser |
|---|---|
| Page d'accueil | `Page` |
| Page de profil utilisateur | `Page` |
| Page de détail d'un produit | `Page` |
| Barre de navigation | `Block` |
| Carte de profil utilisateur | `Block` |
| Carte de produit | `Block` |
| Formulaire de connexion | `Block` |
| Plusieurs éléments d'interface indépendants | `List<Block>` |

Par exemple, dans une application de commerce en ligne, l'adresse `/products` est représentée par une Page. Chaque carte de produit affichée sur cette page peut être créée sous forme de Block. De même, l'adresse `/products/:id`, visitée lorsque l'utilisateur sélectionne un produit, peut être définie comme une Page distincte.

Cette séparation vous permet de faire évoluer le routage de l'application indépendamment des composants d'interface : les objets Page définissent les sections adressables de l'application, tandis que les objets Block composent le contenu de ces sections.
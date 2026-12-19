# Structure des Blocks et les Blocks

Lorsque tu crées une interface utilisateur dans Tutisella!, la classe que tu utiliseras le plus souvent est `Block`. D'un simple titre à un formulaire complexe, d'une image à un composant animé, tous les éléments de l'interface sont représentés par cette classe.

Tutisella! propose plus de 110 méthodes de composants prêts à l'emploi, ainsi que la prise en charge du Markdown et une structure Block générique permettant de créer des éléments HTML personnalisés.

Dans cette section, nous allons examiner les composants prêts à l'emploi, leur utilisation et les traitements effectués en arrière-plan.

## 1. Structure de la classe Block

La manière la plus simple de créer un objet Block consiste à appeler directement le constructeur de la classe `Block`.

```dart
Block(
  tag: 'div',
  id: 'welcome',
  className: 'welcome-container',
  decoration: Decoration(
    padding: .px(16),
    backgroundColor: Color(0x171717),
    borderRadius: .px(12),
  ),
  contents: [
    .h1('Bonjour le monde !'),
    .p('Bienvenue dans mon application Tutisella.'),
  ],
)
```

Dans cet exemple, nous avons créé un élément HTML `div`, défini son apparence et placé deux composants différents à l'intérieur.

### Paramètres de Block

| Paramètre | Type | Description |
|---|---|---|
| `tag` | `String` | Définit la balise HTML à générer. |
| `id` | `String` | Définit l'identifiant du composant. |
| `text` | `String?` | Définit le contenu textuel du composant. |
| `contents` | `List<Block>?` | Contient les sous-composants. |
| `decoration` | `Decoration?` | Définit les propriétés CSS. |
| `attributes` | `Attributes?` | Définit les attributs HTML et les événements. |
| `className` | `String?` | Définit les classes CSS. |
| `title` | `String?` | Fournit des informations supplémentaires sur le composant. |
| `role` | `String?` | Définit le rôle d'accessibilité du composant. |
| `tabindex` | `String?` | Gère le comportement de focus au clavier. |
| `lang` | `String?` | Indique la langue du contenu. |
| `dir` | `String?` | Définit la direction d'écriture du texte. |
| `dataName` | `String?` | Ajoute l'attribut `data-name` à l'élément HTML. |
| `onClick` | `EventCallback?` | Gère l'événement de clic. |

Le seul paramètre obligatoire du constructeur général de Block est `tag`. Les composants prêts à l'emploi peuvent quant à eux avoir différents paramètres obligatoires selon leur usage.

[Voir le code source | Classe Block](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart)

## 2. Comment fonctionnent les Blocks prêts à l'emploi ?

Tutisella! propose diverses méthodes utilitaires afin que tu n'aies pas à créer chaque élément HTML manuellement.

Imaginons par exemple que nous souhaitions créer un titre.

```dart
Block(
  tag: 'h1',
  text: 'Bonjour le monde !',
)
```

Nous pouvons également créer le même composant avec l'expression suivante.

```dart
Block.h1('Bonjour le monde !')
```

En examinant le code source de la classe `Block`, nous rencontrons les définitions suivantes.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

Ici, on tire parti de la capacité de Dart à traiter les fonctions comme des valeurs. `Block.h1` référence directement la fonction `Text.h1`.

Par conséquent, les trois écritures suivantes sont équivalentes.

```dart
Block first = Block.h1('Bonjour !');
Block second = Text.h1('Bonjour !');
Block third = .h1('Bonjour !');
```

La troisième écriture utilise la fonctionnalité **dot shorthand** de Dart. Comme le type de données attendu est connu, il n'est pas nécessaire de répéter le nom de la classe.

### La fonction buildBlock

De nombreux composants prêts à l'emploi tels que les boutons, les éléments de formulaire, les composants média et les tableaux utilisent en arrière-plan une fonction utilitaire commune appelée `buildBlock()`.

Par exemple :

```dart
Block.button(
  text: 'Enregistrer',
  disabled: false,
  onClick: (details) {
    print('Bouton Enregistrer cliqué.');
  },
)
```

Cet appel passe par les étapes suivantes.

```text
Block.button()
      │
      ▼
Button.create()
      │
      ▼
buildBlock()
      │
      ├── Prépare les attributs HTML
      ├── Associe les fonctions d'événement
      ├── Transfère les propriétés visuelles
      └── Crée l'objet Block
```

Tous les composants ne sont pas tenus d'utiliser cette fonction utilitaire. Par exemple, les composants de texte et de mise en page possèdent leurs propres mécanismes de création.

`buildBlock()` est utilisé dans le mécanisme interne du framework. Lors du développement d'une application, il te suffit d'utiliser la classe générale `Block` et les méthodes prêtes à l'emploi.

- [Définitions des méthodes de Block](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L351-L460)
- [Code source de la fonction buildBlock](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

## 3. Composants de texte

Les composants de texte sont définis dans la classe `Text`.

Tutisella! te permet de créer des éléments textuels pour différents usages tout en préservant la structure sémantique du HTML.

| Block | Usage |
|---|---|
| `.h1()` – `.h6()` | Titres de différents niveaux |
| `.p()` | Paragraphe |
| `.span()` | Groupe de texte en ligne |
| `.b()` | Texte mis en valeur visuellement |
| `.strong()` | Contenu important |
| `.i()` | Expression distincte ou terme spécifique |
| `.em()` | Emphase sémantique |
| `.u()` | Annotation textuelle |
| `.s()` | Contenu obsolète |
| `.small()` | Annotations complémentaires et petits textes |
| `.mark()` | Texte surligné |
| `.del()` | Contenu supprimé |
| `.ins()` | Contenu ajouté ultérieurement |
| `.sub()` | Indice |
| `.sup()` | Exposant |
| `.code()` | Code source |
| `.pre()` | Texte préformaté |
| `.blockquote()` | Citation en bloc |
| `.q()` | Citation en ligne |
| `.cite()` | Titre d'œuvre ou de source |
| `.abbr()` | Abréviation |
| `.kbd()` | Saisie clavier |
| `.samp()` | Exemple de sortie de programme |
| `.variable()` | Variable ou expression mathématique |
| `.dfn()` | Terme défini |
| `.time()` | Date ou heure |
| `.address()` | Coordonnées |
| `.label()` | Étiquette |
| `.a()` | Élément de lien HTML |
| `.br()` | Saut de ligne |
| `.wbr()` | Opportunité de saut de ligne |
| `.rich()` | Combinaison de plusieurs composants de texte |

Par exemple :

```dart
Block.column(
  contents: [
    .h1('Tutisella!'),
    .h2('Installation'),
    .p('Exécutez la commande suivante dans le terminal.'),
    .code('dart pub add tutisella'),
    .small('Le SDK Dart est requis.'),
  ],
)
```

### Textes riches

Lorsque tu souhaites donner une apparence ou une signification différente à une partie précise d'un texte, tu peux utiliser `.rich()`.

```dart
Block.rich(
  contents: [
    .span('Cette action est '),
    .strong('irréversible'),
    .span('. Voulez-vous continuer ?'),
  ],
)
```

### Coloration syntaxique du code

Avec la propriété `highlightLanguage` dans `Decoration`, tu peux activer la coloration syntaxique des codes sources.

```dart
Block.pre(
  '''
void main() {
  print("Bonjour le monde !");
}
''',
  decoration: Decoration(
    highlightLanguage: 'dart',
    backgroundColor: Color(0x171717),
    padding: .px(16),
    borderRadius: .px(8),
  ),
)
```

Les formats tels que Dart, Java, Kotlin, JavaScript, TypeScript, Python, HTML, CSS, SQL, JSON, YAML, Bash, PowerShell, C, C++ et CSV sont pris en charge.

- [Code source de Text](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Mécanisme de coloration syntaxique](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/highlight_text.dart)

## 4. Composants de mise en page

Les composants de mise en page déterminent comment les autres objets Block sont positionnés dans la page.

Ces composants sont définis dans la classe `Layout` et s'appuient principalement sur les propriétés CSS Flexbox et Grid.

| Block | Description |
|---|---|
| `.row()` | Aligne les composants horizontalement. |
| `.column()` | Aligne les composants verticalement. |
| `.stack()` | Permet de superposer des composants. |
| `.positioned()` | Définit la position absolue d'un composant. |
| `.wrap()` | Renvoie à la ligne suivante les composants qui dépassent de l'espace disponible. |
| `.grid()` | Crée une grille selon le nombre de colonnes défini. |
| `.center()` | Centre un composant horizontalement et verticalement. |
| `.spacer()` | Crée un espace flexible. |
| `.sizedBox()` | Crée une zone aux dimensions fixes. |

### Row et Column

```dart
Block.column(
  gap: .px(16),
  contents: [
    .h1('Profil utilisateur'),
    .row(
      gap: .px(8),
      contents: [
        .image('/assets/profile.png', width: 48),
        .strong('JeaFriday'),
        .spacer(),
        .button(text: 'Modifier'),
      ],
    ),
  ],
)
```

Voici les paramètres que tu rencontreras le plus souvent dans `Row` et `Column`.

| Paramètre | Description |
|---|---|
| `mainAlignment` | Définit l'alignement sur l'axe principal. |
| `crossAlignment` | Définit l'alignement sur l'axe transversal. |
| `gap` | Définit l'espacement entre les composants. |
| `scrollable` | Active le défilement sur l'axe principal. |
| `isExpanded` | Permet au composant de remplir l'espace disponible dans une disposition flexible. |

L'axe principal est horizontal pour `Row` et vertical pour `Column`. Cela influence directement le comportement des paramètres d'alignement.

### Grid

```dart
Block.grid(
  columns: 3,
  gap: .px(12),
  contents: [
    .p('Premier'),
    .p('Deuxième'),
    .p('Troisième'),
    .p('Quatrième'),
    .p('Cinquième'),
    .p('Sixième'),
  ],
)
```

Cet exemple crée une disposition en trois colonnes.

```text
┌───────────┬───────────┬───────────┐
│ Premier   │ Deuxième  │ Troisième │
├───────────┼───────────┼───────────┤
│ Quatrième │ Cinquième │ Sixième   │
└───────────┴───────────┴───────────┘
```

### Stack et Positioned

```dart
Block.stack(
  contents: [
    .image('/assets/product.png', width: 300),
    .positioned(
      top: 10,
      right: 10,
      content: .strong('Nouveau'),
    ),
  ],
)
```

`Stack` place les sous-composants dans la même zone CSS Grid. `Positioned` modifie quant à lui les propriétés de positionnement CSS du composant donné.

Utilisés ensemble, ces deux composants permettent de placer des étiquettes, des boutons ou des descriptions par-dessus des images.

### Différence entre content et contents

Dans Tutisella!, ces deux paramètres représentent des types de données différents.

```dart
Block.center(
  content: .p('Un seul composant'),
)
```

```dart
Block.column(
  contents: [
    .p('Premier composant'),
    .p('Deuxième composant'),
  ],
)
```

`content` accepte un seul Block, tandis que `contents` accepte une `List<Block>`.

[Voir le code source | Layout](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)

## 5. Boutons

Les composants de bouton sont définis dans la classe `Button`.

| Block | Description |
|---|---|
| `.button()` | Crée un bouton polyvalent et personnalisable. |
| `.normal()` | Crée un bouton standard. |
| `.submit()` | Déclenche la soumission d'un formulaire. |
| `.reset()` | Réinitialise les champs du formulaire à leurs valeurs initiales. |

```dart
Block.button(
  text: 'Enregistrer',
  onClick: (details) {
    showSuccessToast('Enregistré.');
  },
)
```

Tu peux également placer d'autres composants à l'intérieur d'un bouton.

```dart
Block.button(
  contents: [
    .row(
      gap: .px(8),
      contents: [
        .icon(Icons.user, size: 20),
        .span('Mon profil'),
      ],
    ),
  ],
  onClick: (_) {
    Navigator.goPage('/profile');
  },
)
```

Le type HTML par défaut de la méthode `.button()` est défini sur `button`. Ainsi, lorsqu'il est placé dans un formulaire, il ne déclenche pas automatiquement la soumission du formulaire.

[Voir le code source | Button](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)

## 6. Composants de saisie

Les composants de saisie permettent de recueillir différents types de données auprès de l'utilisateur.

| Block | Usage |
|---|---|
| `.input()` | Définir directement le type d'entrée HTML |
| `.inputText()` | Texte sur une seule ligne |
| `.password()` | Saisie de mot de passe |
| `.email()` | Adresse e-mail |
| `.number()` | Valeur numérique |
| `.checkbox()` | Case à cocher |
| `.radio()` | Choix unique parmi un groupe |
| `.range()` | Sélection numérique via curseur |
| `.file()` | Sélection de fichier |
| `.date()` | Sélection de date |
| `.color()` | Sélection de couleur |
| `.hidden()` | Champ de formulaire masqué |
| `.textarea()` | Texte sur plusieurs lignes |
| `.select()` | Liste déroulante |
| `.option()` | Option dans une liste déroulante |
| `.optionGroup()` | Regroupement d'options |

### Saisie de texte

```dart
Block.inputText(
  id: 'username',
  name: 'username',
  placeholder: 'Votre nom d\'utilisateur',
  maxLength: 32,
  isRequired: true,
  onInput: (details) {
    print(details.value);
  },
)
```

Tu peux aussi lire ultérieurement la valeur saisie par l'utilisateur via son ID.

```dart
final username = State('username').getValue();
```

### Liste de sélection

```dart
Block.select(
  id: 'language',
  contents: [
    .option('Türkçe', value: 'tr'),
    .option('English', value: 'en'),
    .option('Deutsch', value: 'de'),
  ],
  onChange: (details) {
    print(details.value);
  },
)
```

### Case à cocher

```dart
Block.checkbox(
  id: 'agreement',
  checked: false,
  onChange: (details) {
    print(details.checked);
  },
)
```

Les valeurs des champs texte peuvent être lues via `details.value`, tandis que l'état des éléments cochables peut être lu via `details.checked`.

Les validations effectuées côté navigateur par les composants de saisie améliorent l'expérience utilisateur. Les données envoyées au serveur doivent tout de même être validées côté serveur.

[Voir le code source | Input](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 7. Composants de formulaire

Les formulaires servent à regrouper des saisies utilisateur liées entre elles en un ensemble logique.

| Block | Équivalent HTML | Description |
|---|---|---|
| `.form()` | `form` | Crée un formulaire. |
| `.fieldset()` | `fieldset` | Regroupe les champs associés. |
| `.legend()` | `legend` | Ajoute un titre à un groupe de champs. |
| `.formLabel()` | `label` | Associe une étiquette descriptive à un élément de saisie. |
| `.output()` | `output` | Affiche le résultat d'une opération. |

Créons un formulaire simple de recherche de livre.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final name = State('book-name').getValue();

    if (name == null || name.trim().isEmpty) {
      showWarningToast('Veuillez saisir le nom d\'un livre.');
      return;
    }

    State('result').setText('Livre recherché : $name');
  },
  contents: [
    .column(
      gap: .px(12),
      contents: [
        .formLabel(
          'Nom du livre',
          forId: 'book-name',
        ),
        .inputText(
          id: 'book-name',
          isRequired: true,
        ),
        .submit('Rechercher'),
        .p('', id: 'result'),
      ],
    ),
  ],
)
```

`details.preventDefault()` empêche le comportement de soumission par défaut du navigateur. Nous pouvons ainsi traiter les données du formulaire en Dart.

Le paramètre `forId` dans `formLabel` établit un lien sémantique entre l'étiquette et le champ de saisie correspondant. Ce lien est important pour les visiteurs utilisant un clavier ou un lecteur d'écran.

[Voir le code source | Form](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/form.dart)

## 8. Composants média

Tutisella! gère les images, les sons, les vidéos et les dessins vectoriels via la classe `Media`.

| Block | Usage |
|---|---|
| `.icon()` | Icône vectorielle prête à l'emploi |
| `.image()` | Image |
| `.video()` | Lecteur vidéo |
| `.audio()` | Lecteur audio |
| `.source()` | Source média alternative |
| `.track()` | Sous-titres et piste textuelle |
| `.picture()` | Sources d'image adaptées à différentes conditions |
| `.iframe()` | Document HTML externe |
| `.canvas()` | Zone de dessin programmatique |
| `.svg()` | Graphique vectoriel |
| `.svgPath()` | Tracé de dessin SVG |

### Utilisation des images

```dart
Block.image(
  Assets.get('images/book.png'),
  alt: 'Couverture avant du livre',
  width: 240,
  lazy: true,
  decoration: Decoration(
    borderRadius: .px(12),
  ),
)
```

Le paramètre `alt` fournit l'équivalent textuel de l'image. La propriété `lazy` permet au navigateur de différer le chargement de l'image.

### Utilisation des icônes

```dart
Block.icon(
  Icons.user,
  size: 32,
  color: Colors.turquoise,
  label: 'Profil utilisateur',
)
```

Les icônes prêtes à l'emploi de Tutisella! sont générées en tant que composants SVG. Tu peux choisir différentes épaisseurs d'icône prises en charge via `IconWeight`.

### Utilisation des vidéos

```dart
Block.video(
  controls: true,
  contents: [
    .source(
      Assets.get('videos/example.mp4'),
      type: 'video/mp4',
    ),
    .track(
      Assets.get('videos/subtitles.vtt'),
      lang: 'fr',
      label: 'Français',
    ),
  ],
)
```

- [Code source de Media](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [Système d'icônes](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icon.dart)
- [Liste des icônes prêtes à l'emploi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icons.dart)

## 9. Composants de liste

Le HTML dispose de différents éléments pour créer des listes ordonnées, non ordonnées et de description. Tutisella! met ces éléments à disposition via la classe `ListView`.

| Block | Équivalent HTML |
|---|---|
| `.ordered()` | `ol` |
| `.unordered()` | `ul` |
| `.item()` | `li` |
| `.description()` | `dl` |
| `.term()` | `dt` |
| `.definition()` | `dd` |

### Liste ordonnée

```dart
Block.ordered(
  contents: [
    .item(text: 'Installer le SDK Dart.'),
    .item(text: 'Créer un nouveau projet.'),
    .item(text: 'Ajouter le paquet Tutisella.'),
  ],
)
```

### Liste dynamique

Tu peux transformer directement une liste de données en interface grâce aux fonctionnalités de création de collections de Dart.

```dart
final languages = [
  'Dart',
  'Java',
  'Kotlin',
  'Python',
];

final list = Block.unordered(
  contents: [
    for (final language in languages)
      .item(text: language),
  ],
);
```

### Liste de description

```dart
Block.description(
  contents: [
    .term('Page'),
    .definition('Représente une page web.'),
    .term('Block'),
    .definition('Représente un composant d\'interface.'),
  ],
)
```

[Voir le code source | ListView](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/list_view.dart)

## 10. Composants de tableau

Les tableaux sont utilisés pour afficher des données structurées en lignes et en colonnes.

| Block | Équivalent HTML | Rôle |
|---|---|---|
| `.table()` | `table` | Crée un tableau. |
| `.tableHead()` | `thead` | Crée la section d'en-tête. |
| `.tableBody()` | `tbody` | Crée la section des données. |
| `.tableFoot()` | `tfoot` | Crée la section de pied de tableau. |
| `.tableRow()` | `tr` | Crée une ligne. |
| `.tableCell()` | `td` | Crée une cellule de données. |
| `.tableHeader()` | `th` | Crée une cellule d'en-tête. |

```dart
Block.table(
  caption: 'Liste de livres',
  headers: [
    .tableRow(
      contents: [
        .tableHeader(text: 'Livre', scope: 'col'),
        .tableHeader(text: 'Auteur', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      contents: [
        .tableCell(text: 'Çalıkuşu'),
        .tableCell(text: 'Reşat Nuri Güntekin'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'İnce Memed'),
        .tableCell(text: 'Yaşar Kemal'),
      ],
    ),
  ],
)
```

Le tableau généré affiche les données suivantes.

| Livre | Auteur |
|---|---|
| Çalıkuşu | Reşat Nuri Güntekin |
| İnce Memed | Yaşar Kemal |

La méthode `Block.table()` génère automatiquement les sections HTML correspondantes à l'aide des paramètres `headers`, `rows` et `footer`.

Tu peux utiliser les propriétés `colSpan` et `rowSpan` pour fusionner des cellules.

[Voir le code source | Table](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/table.dart)

## 11. Composants de navigation

Les composants de navigation permettent aux utilisateurs d'accéder à différentes pages et de télécharger des fichiers.

| Block | Description |
|---|---|
| `.link()` | Crée un lien. |
| `.nav()` | Regroupe des liens de navigation. |
| `.download()` | Crée un lien de téléchargement de fichier. |

```dart
Block.nav(
  label: 'Menu principal',
  contents: [
    .row(
      gap: .px(16),
      contents: [
        .link('/', text: 'Accueil'),
        .link('/books', text: 'Livres'),
        .link('/about', text: 'À propos'),
      ],
    ),
  ],
)
```

`Block.link()` crée un véritable élément HTML `a`. Les liens compatibles peuvent être gérés par le système de navigation côté client de Tutisella!.

Lorsque tu souhaites utiliser le comportement de redirection standard du navigateur, tu peux activer le paramètre `native`.

```dart
Block.link(
  'https://dart.dev',
  text: 'Documentation Dart',
  target: '_blank',
  native: true,
)
```

Pour créer un lien de téléchargement de fichier :

```dart
Block.download(
  Assets.get('documents/guide.pdf'),
  text: 'Télécharger le guide',
  fileName: 'guide.pdf',
)
```

[Voir le code source | Navigation](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 12. Composant Markdown

Tutisella! peut convertir directement des textes au format Markdown en une arborescence de Blocks.

```dart
Block.markdown('''
# Tutisella!

Ceci est un exemple en **Markdown**.

- Premier élément
- Deuxième élément
- Troisième élément
''')
```

Lors du traitement d'un contenu Markdown, les étapes suivantes sont effectuées.

1. Le texte est lu par l'analyseur Markdown.
2. Les titres, paragraphes, listes et autres contenus sont analysés.
3. Les éléments pris en charge sont convertis en objets Block.
4. Les adresses de liens et d'images sont vérifiées.
5. La coloration syntaxique est appliquée aux blocs de code dont le langage est spécifié.

La prise en charge du Markdown s'appuie sur les extensions GitHub Flavored Markdown. Tutisella! limite les éléments analysés aux balises qu'il prend en charge.

Tu peux également lire un fichier Markdown avec `Assets.readFile()`.

```dart
final content = await Assets.readFile(
  'docs/introduction.md',
);
```

Ensuite, tu peux transmettre le texte obtenu à l'interface.

```dart
Block.markdown(content)
```

Comme la lecture de fichier est asynchrone, tu ne dois pas effectuer cette opération directement dans `Page.builder`, qui fonctionne de manière synchrone.

[Voir le code source | Mécanisme Markdown](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L221-L327)

## 13. Composants animés

Tutisella! propose des méthodes de Block animées pour créer des transitions entre les propriétés visuelles des composants lors des changements d'état.

| Block | Propriété contrôlée |
|---|---|
| `.animatedOpacity()` | Opacité |
| `.animatedScale()` | Échelle |
| `.animatedRotation()` | Rotation |
| `.animatedSlide()` | Mouvement horizontal et vertical |
| `.animatedPadding()` | Marge intérieure |
| `.animatedContainer()` | Plusieurs propriétés visuelles |
| `.animatedPositioned()` | Position et taille |
| `.animatedAlign()` | Alignement |
| `.animatedSwitcher()` | Changement de contenu |
| `.animatedSize()` | Changement de taille selon le contenu |
| `.animatedCrossFade()` | Transition d'opacité entre deux composants |

Créons une animation d'opacité simple.

```dart
bool visible = true;

Block animationExample() {
  return .column(
    gap: .px(12),
    contents: [
      .animatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        content: .h2('Bonjour le monde !'),
      ),
      .button(
        text: 'Basculer la visibilité',
        onClick: (_) {
          visible = !visible;
          setState();
        },
      ),
    ],
  );
}
```

Lorsque la variable `visible` est mise à jour, `setState()` réévalue l'interface. Le composant dont l'opacité change joue l'animation selon les propriétés de transition définies.

La durée et le comportement de transition des animations peuvent être configurés via la classe `Motion`.

- [Code source d'AnimatedBlocks](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animated_blocks.dart)
- [Code source de Motion](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/motion.dart)

## 14. Surface de jeu

Tutisella! propose une surface de jeu dédiée pour créer des jeux 2D et des rendus graphiques en temps réel.

```dart
Block.gameSurface(
  id: 'game',
  width: 800,
  height: 600,
)
```

Ce composant génère un élément HTML Canvas doté d'attributs spécifiques reconnus par le moteur de jeu.

La boucle de jeu est démarrée avec la fonction `startGame()`.

```dart
startGame(
  'game',
  update: (game, delta) {
    // Mettre à jour l'état du jeu.
  },
  draw: (game) {
    game.canvas.clear('#171717');

    game.canvas.circle(
      400,
      300,
      40,
      color: '#40E0D0',
    );
  },
);
```

La fonction `update` gère la logique du jeu et la fonction `draw` gère les opérations de dessin. Tu peux appeler cette fonction après la création de la surface de jeu, par exemple dans `pageStarted`.

[Voir le code source | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

## 15. Comment un Block devient-il du HTML ?

Au cœur du mécanisme de génération d'interface de Tutisella! se trouve la méthode `toHTML()`.

```dart
final block = Block.p(
  'Dart & HTML',
  id: 'example',
);

print(block.toHTML());
```

La sortie produite est la suivante.

```html
<p id="example" data-tutisella-id="0">Dart &amp; HTML</p>
```

Plusieurs opérations importantes entrent en jeu ici.

### Génération des identifiants

Lorsqu'aucun ID n'est fourni à un composant, Tutisella! génère automatiquement un identifiant à partir de sa position dans l'arborescence.

```dart
Block.column(
  contents: [
    .h1('Titre'),
    .p('Description'),
    .button(text: 'Enregistrer'),
  ],
)
```

En supposant que cette structure soit le premier composant de niveau supérieur, les identifiants automatiques sont générés ainsi.

```text
tutisella-auto-0
├── tutisella-auto-0-0
├── tutisella-auto-0-1
└── tutisella-auto-0-2
```

L'attribut `data-tutisella-id` indique quant à lui la position du composant dans l'arborescence. Le framework utilise cette information pour associer les écouteurs d'événements aux éléments HTML correspondants.

Les identifiants automatiques peuvent changer lorsque l'ordre des composants est modifié. Tu dois attribuer un ID unique et stable aux composants que tu gères avec `State`.

### Traitement des textes

Lorsque des caractères ayant une signification particulière en HTML sont utilisés dans un contenu textuel, ils sont convertis en entités HTML appropriées.

Par exemple :

```dart
Block.p('<strong>Bonjour</strong>')
```

Cette écriture affiche les balises HTML sous forme de texte à l'utilisateur. Pour créer un texte en gras, tu dois utiliser le composant correspondant.

```dart
Block.strong('Bonjour')
```

Tutisella! ajoute également automatiquement le style `white-space: pre-wrap` lorsque cela est nécessaire pour les textes contenant des sauts de ligne, des tabulations ou des espaces consécutifs.

### Génération des sous-composants

Si un Block contient d'autres objets Block, la méthode `toHTML()` de chacun d'eux est appelée.

Dans le code source, cette opération est réalisée comme suit.

```dart
String content = "";

for (int i = 0; i < (contents?.length ?? 0); i++) {
  content += contents![i].toHTML(path: "$path-$i");
}
```

Ce processus se poursuit jusqu'à ce que tous les sous-composants soient générés.

Si du texte ou des sous-composants sont fournis à des éléments HTML qui n'acceptent pas de contenu, tels que `img`, `input`, `br` ou `source`, le framework émet un avertissement et ignore ce contenu.

[Voir le code source | Block.toHTML()](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L66-L185)

## 16. Copier et convertir des objets Block

La classe Block propose diverses méthodes pour créer de nouveaux composants à partir de composants existants et représenter leurs données sous différents formats.

### copyWith()

Crée un nouveau Block en modifiant certaines propriétés d'un objet Block existant.

```dart
final original = Block.p(
  'Premier texte',
  decoration: Decoration(
    color: Colors.white,
    fontSize: .px(16),
  ),
);

final modified = original.copyWith(
  text: 'Deuxième texte',
);
```

Le texte de l'objet `original` reste inchangé. L'objet `modified` utilise le nouveau texte tout en conservant les mêmes propriétés d'apparence.

### toMap()

Convertit les propriétés prises en charge de l'objet Block en une structure `Map<String, dynamic>`.

```dart
final block = Block.h1(
  'Bonjour',
  id: 'title',
);

final map = block.toMap();
```

Données obtenues :

```json
{
  "tag": "h1",
  "id": "title",
  "text": "Bonjour"
}
```

### toJson()

Convertit les données produites par `toMap()` en une chaîne de caractères au format JSON.

```dart
final json = block.toJson();
```

Le code Dart exécutable, comme les fonctions d'événement, n'est pas inclus dans cette conversion. La sortie JSON ne conserve donc pas l'ensemble des comportements d'exécution d'un composant.

## 17. Relation entre les Blocks et la gestion d'état

Lorsque tu crées un Block, tu définis l'apparence que doit avoir l'interface. Le composant affiché dans le navigateur est l'élément DOM créé à partir de cette définition.

Tutisella! maintient le lien entre ces deux structures grâce à la gestion d'état réactive.

Créons par exemple une carte de livre réutilisable.

```dart
Block bookCard(
  String id,
  String title,
  String author,
) {
  return Block(
    tag: 'article',
    id: 'book-$id',
    decoration: Decoration(
      padding: .px(16),
    ),
    contents: [
      .h2(title),
      .p(
        'L\'auteur n\'est pas encore affiché.',
        id: 'author-$id',
      ),
      .button(
        text: 'Afficher l\'auteur',
        onClick: (_) {
          State('author-$id').setText(author);
        },
      ),
    ],
  );
}
```

Utilisons ce composant dans une page.

```dart
Page(
  path: '/',
  builder: (_) => [
    .h1('Ma bibliothèque'),

    bookCard(
      '42',
      'Çalıkuşu',
      'Reşat Nuri Güntekin',
    ),

    bookCard(
      '57',
      'İnce Memed',
      'Yaşar Kemal',
    ),
  ],
)
```

Bien que chaque carte de livre soit créée par la même fonction, elles possèdent des identifiants différents. Lorsque l'utilisateur clique sur le bouton de la première carte, seul le texte du composant portant l'identifiant `author-42` est mis à jour.

Le flux de fonctionnement général est le suivant.

```text
Définitions de Block
       │
       ▼
Génération HTML
       │
       ▼
Arbre DOM du navigateur
       │
       ▼
Association des écouteurs d'événements
       │
       ▼
Interaction utilisateur
       │
       ├── setState()
       │     └── Réévaluer l'arborescence de la page
       │
       └── State(id)
             └── Mettre à jour le composant ciblé
                      │
                      ▼
                Mise à jour du DOM
```

Lorsque `setState()` est appelé, l'arborescence de Blocks de la page est réévaluée et comparée au DOM existant. Dans les modifications effectuées via `State(id)`, l'opération porte uniquement sur le composant concerné et, si nécessaire, ses sous-composants.

Cette différence est importante pour choisir la méthode de gestion d'état à utiliser, en particulier sur les pages contenant un grand nombre de composants.

Tu peux consulter le code source des mécanismes concernés dans les fichiers suivants.

- [Interface réactive et système de mise à jour du DOM](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)
- [Opérations d'état effectuées sur Block](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)
- [Gestion d'état des champs de saisie](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/input_state.dart)
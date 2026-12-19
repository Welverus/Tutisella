# Thème

Dans une application web, répéter manuellement les mêmes couleurs et la même police sur chaque titre, chaque bouton et chaque carte est à la fois fastidieux et difficile à maintenir. Dès que vous souhaitez modifier une couleur, vous devez mettre à jour des dizaines de fichiers.

Tutisella! résout ce problème grâce à la classe `TutisellaTheme`. Vous pouvez gérer l'arrière-plan de la page, la couleur principale, les polices, le mode sombre ou clair ainsi que l'apparence commune de tous les blocs de base depuis un seul endroit.

## 1. Créer un thème et l'appliquer à une page

Dans sa forme la plus simple, vous pouvez définir un thème et le passer à la page via le paramètre `theme`.

```dart
import 'package:tutisella/tutisella.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  onPrimary: Color(0x171717),
  surface: Color(0x171717),
  secondSurface: Color(0x262626),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

Vous pouvez ensuite utiliser ce thème sur les pages de votre choix.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Accueil'),
    .p('Les couleurs du thème sont appliquées automatiquement.'),
    .button(text: 'Continuer'),
  ],
)
```

Vous pouvez définir le thème dans un fichier partagé ou dans `app.dart` et le transmettre à toutes vos pages. Ainsi, une seule modification de couleur se répercute sur l'ensemble de votre application.

## 2. Paramètres de couleur

`TutisellaTheme` propose huit paramètres de couleur de base qui composent la palette de votre application.

| Paramètre | Type | Description |
|---|---|---|
| `background` | `Color?` | Couleur d'arrière-plan de la page. |
| `primary` | `Color?` | Couleur d'accentuation principale. Utilisée pour les boutons et les liens. |
| `onPrimary` | `Color?` | Couleur du texte affiché sur la couleur d'accentuation principale. |
| `surface` | `Color?` | Couleur d'arrière-plan des cartes, fenêtres et notifications. |
| `secondSurface` | `Color?` | Arrière-plan des zones secondaires, blocs de code et lignes mises en évidence. |
| `textColor` | `Color?` | Couleur principale du texte. |
| `secondaryTextColor` | `Color?` | Couleur du texte d'aide et des textes indicatifs. |
| `borderColor` | `Color?` | Couleur des bordures et des lignes de séparation. |

Ces valeurs sont ajoutées à la page sous forme de variables CSS. Si vous ne fournissez aucune valeur, Tutisella! utilise des valeurs par défaut qui s'adaptent aussi bien au mode clair qu'au mode sombre.

| Paramètre | Variable CSS générée |
|---|---|
| `background` | `--tutisella-background` |
| `primary` | `--tutisella-primary` |
| `onPrimary` | `--tutisella-on-primary` |
| `surface` | `--tutisella-surface` |
| `secondSurface` | `--tutisella-second-surface` |
| `textColor` | `--tutisella-text` |
| `secondaryTextColor` | `--tutisella-secondary-text` |
| `borderColor` | `--tutisella-border` |

Si vous le souhaitez, vous pouvez également utiliser ces variables directement dans un `Decoration` personnalisé.

## 3. Mode sombre et mode clair

Dans Tutisella!, deux réglages gèrent l'affichage clair et sombre : `colorScheme` dans `TutisellaTheme` et `isDarkTheme` dans `Page`.

### ColorScheme

`colorScheme` indique au navigateur et aux couleurs par défaut dans quel schéma de couleurs la page doit fonctionner.

| Valeur | Description |
|---|---|
| `.dark` | Force le mode sombre. Actif par défaut. |
| `.light` | Force le mode clair. |
| `.lightDark` | S'adapte selon la préférence du système d'exploitation de l'utilisateur. |
| `.normal` | Utilise le comportement par défaut du navigateur. |
| `.onlyLight` | Applique uniquement le mode clair. |
| `.onlyDark` | Applique uniquement le mode sombre. |

### isDarkTheme

Le paramètre `isDarkTheme` de la classe `Page` vaut `true` par défaut. Lorsqu'une page est marquée comme sombre, les métadonnées correspondantes pour le navigateur et les extensions de mode sombre sont ajoutées à la section `head` du document HTML.

Si vous configurez un thème clair, vous devez mettre à jour à la fois `colorScheme` et `isDarkTheme`.

```dart
final lightTheme = TutisellaTheme(
  background: Color(0xFFFFFF),
  primary: Color(0x111111),
  onPrimary: Color(0xFFFFFF),
  surface: Color(0xF5F5F5),
  textColor: Color(0x111111),
  secondaryTextColor: Color(0x666666),
  borderColor: Color(0xE5E5E5),
  colorScheme: .light,
);

Page(
  path: '/',
  isDarkTheme: false,
  theme: lightTheme,
  builder: (_) => [
    .h1('Thème clair'),
    .p('La page apparaît en mode clair.'),
  ],
)
```

Pour vous adapter à la préférence système de l'utilisateur, vous pouvez définir `colorScheme: .lightDark` et profiter des transitions de couleurs clair/sombre intégrées de Tutisella! sans spécifier de couleurs.

## 4. Polices

Par défaut, Tutisella! intègre directement les polices `Geist Sans`, `Geist Mono` et `Poppins`. Aucune adresse externe n'est nécessaire pour celles-ci.

Pour changer la police globale de la page, vous pouvez utiliser le paramètre `fontFamily`.

```dart
final theme = TutisellaTheme(
  fontFamily: .sansSerif,
);
```

Si vous souhaitez spécifier le nom d'une police personnalisée, vous pouvez utiliser `FontFamily.named`. Pour définir plusieurs polices avec des solutions de repli, utilisez `FontFamily.fallbacks`.

```dart
final theme = TutisellaTheme(
  fontFamily: .fallbacks([
    .named('Ubuntu Mono'),
    .monospace,
  ]),
);
```

Si vous utilisez une police qui n'est pas installée sur le système, n'oubliez pas de la charger sur la page via `imports`.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
  ],
  theme: TutisellaTheme(
    fontFamily: .fallbacks([
      .named('Ubuntu Mono'),
      .monospace,
    ]),
  ),
  builder: (_) => [
    .h1('Police personnalisée'),
  ],
)
```

Pour charger un fichier de police local, vous pouvez utiliser `Import.localFont('NomDePolice', 'fonts/font.woff2')`.

### Valeurs prédéfinies de FontFamily

| Valeur | Équivalent |
|---|---|
| `FontFamily.systemUi` | Police du système d'exploitation |
| `FontFamily.sansSerif` | Police sans empattement générale |
| `FontFamily.serif` | Police à empattement |
| `FontFamily.monospace` | Police à chasse fixe |
| `FontFamily.uiSansSerif` | Police sans empattement d'interface |
| `FontFamily.uiSerif` | Police à empattement d'interface |
| `FontFamily.uiMonospace` | Police à chasse fixe d'interface |
| `FontFamily.uiRounded` | Police d'interface arrondie |

## 5. Mettre en forme les blocs en lot

Au-delà des couleurs, vous pouvez personnaliser individuellement l'apparence de tous les titres, de tous les boutons ou de tous les champs de saisie via `TutisellaTheme`.

```dart
final theme = TutisellaTheme(
  primary: Colors.turquoise,
  onPrimary: Color(0x0A0A0A),
  h1: Decoration(
    fontSize: .px(40),
    letterSpacing: .px(-1),
  ),
  button: Decoration(
    borderRadius: .px(10),
    padding: .symmetric(vertical: 10, horizontal: 20),
  ),
  input: Decoration(
    borderRadius: .px(8),
  ),
);
```

Les styles définis ici sont appliqués avec des sélecteurs de faible priorité. Autrement dit, lorsque vous donnez son propre paramètre `decoration` à un bloc, le style propre du bloc l'emporte toujours sur le style du thème.

### Propriétés personnalisables

| Catégorie | Paramètres |
|---|---|
| Général | `body`, `text` |
| Textes | `h1`, `h2`, `h3`, `h4`, `h5`, `h6`, `paragraph` |
| Médias | `image`, `video`, `audio` |
| Formulaires et interactions | `button`, `input`, `checkbox`, `radio`, `range`, `select`, `textarea`, `form`, `label` |
| Tableaux | `table`, `tableHeader`, `tableRow`, `tableCell` |
| Navigation et listes | `link`, `navigation`, `list`, `listItem` |
| Fenêtres et cartes | `dialog`, `modal`, `toast`, `popup`, `card` |

### Règles CSS personnalisées (cssRules)

Lorsque les propriétés prédéfinies ne suffisent pas, vous pouvez utiliser la carte `cssRules` pour des noms de classes ou des sélecteurs.

```dart
final theme = TutisellaTheme(
  cssRules: {
    '.ozel-kart': Decoration(
      backgroundColor: Color(0x1E1E1E),
      padding: .px(16),
      borderRadius: .px(12),
    ),
    '.ozel-kart:hover': Decoration(
      borderColor: Colors.turquoise,
    ),
  },
);
```

### Désactiver les styles par défaut (useDefaults)

Au démarrage, Tutisella! charge un ensemble de styles de base modernes ainsi que les polices par défaut pour `button`, `input`, `h1`, `p` et les classes de fenêtres. Si vous souhaitez bâtir votre propre structure CSS entièrement à partir de zéro, vous pouvez passer `useDefaults: false`.

```dart
final rawTheme = TutisellaTheme(
  useDefaults: false,
);
```

Lorsque `useDefaults: false` est défini, les polices par défaut et les styles de composants prédéfinis ne sont pas ajoutés à la page. Seules les variables de couleur, les styles de composants et les `cssRules` que vous avez définis sont générés.

## 6. Thèmes et textes des sélecteurs

Si vous utilisez des sélecteurs de date, d'heure, de couleur ou de valeur, vous pouvez également lier leur apparence et leurs paramètres de langue au thème.

```dart
final theme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 12,
  ),
  pickerTexts: PickerTexts(
    cancel: 'Annuler',
    confirm: 'Sélectionner',
  ),
  pickerSettings: PickerSettings(
    language: 'fr',
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| Paramètre | Type | Description |
|---|---|---|
| `pickerTheme` | `PickerTheme` | Définit les couleurs, la police et les rayons d'angle des sélecteurs. |
| `pickerTexts` | `PickerTexts` | Personnalise les textes tels que annuler, confirmer, ainsi que les noms des mois et des jours. |
| `pickerSettings` | `PickerSettings` | Configure la langue, le format 24 heures, le premier jour de la semaine et l'ordre de la date. |

## 7. Erreurs fréquentes

**J'ai créé un thème clair, mais les champs de formulaire ou la barre de défilement sont restés sombres.**
Assurez-vous d'avoir défini à la fois `isDarkTheme: false` dans `Page` et `colorScheme: .light` dans `TutisellaTheme`.

**La police personnalisée ne se charge pas.**
`FontFamily.named` indique uniquement au navigateur quelle police rechercher. Si la police n'est pas intégrée, n'oubliez pas de l'ajouter à la page avec `Import.googleFont(...)` ou `Import.localFont(...)`.

**J'ai changé la couleur du bouton dans le thème, mais mon bouton n'a pas changé.**
Si vous avez défini `backgroundColor` dans le paramètre `decoration` propre au bouton, cette couleur écrase le style du thème. Supprimez l'arrière-plan personnalisé sur le bloc pour que le style global s'applique.

**Je dois réécrire le thème sur chaque page.**
Définissez un seul objet ou accesseur `TutisellaTheme` et passez le même objet au paramètre `theme` de toutes vos pages.

## Résumé

| Besoin | Utiliser |
|---|---|
| Définir les couleurs de l'application | `background`, `primary`, `surface`, `textColor` |
| Choisir le mode sombre ou clair | `colorScheme` et `Page.isDarkTheme` |
| Changer la police | `fontFamily` et si nécessaire `Page.imports` |
| Mettre en forme tous les titres ou boutons | Des propriétés `Decoration` comme `h1`, `button`, `input` |
| Écrire des règles de sélecteurs personnalisées | `cssRules` |
| Désactiver les styles intégrés | `useDefaults: false` |
| Adapter les sélecteurs au thème | `pickerTheme`, `pickerTexts`, `pickerSettings` |
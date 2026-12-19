# Style et Decoration

Ce qui compte pour une page ou un bloc, ce n'est pas seulement ce qu'il affiche, mais aussi son apparence à l'écran. Écrire du CSS brut sur chaque élément entraîne des erreurs de saisie et supprime la vérification des types.

Pour cela, Tutisella! propose une classe `Decoration` typée et prévisible. De la largeur à l'ombre, des couleurs à la barre de défilement, tu peux écrire toutes les propriétés CSS directement en Dart avec prise en charge de l'autocomplétion.

## 1. Comment appliquer Decoration ?

`Decoration` peut être utilisé aussi bien sur la classe `Page` que sur tous les composants `Block`.

```dart
Block.column(
  decoration: Decoration(
    width: .px(360),
    padding: .px(20),
    backgroundColor: Color(0x171717),
    border: .of(width: 1, color: Color(0x262626)),
    borderRadius: .px(12),
  ),
  contents: [
    .h2('Carte mise en avant'),
    .p('Toutes les propriétés de style sont définies avec des types.'),
  ],
)
```

> Lorsqu'un raccourci pointé (`.px`, `.of`, `.center`) est utilisé, Dart déduit automatiquement le type CSS attendu à partir du paramètre.

### Méthodes de style de base

| Méthode | Retour | Description |
|---|---|---|
| `copyWith(...)` | `Decoration` | Modifie les champs indiqués et produit une nouvelle copie. |
| `merge(other)` | `Decoration` | Fusionne deux objets `Decoration` en mettant à jour les règles brutes en conflit. |
| `toMap()` | `Map<String, String>` | Retourne les propriétés CSS générées sous forme de carte clé-valeur. |
| `toCss()` | `String` | Génère une chaîne CSS combinée pour l'attribut `style` en ligne. |

## 2. Unités de mesure et d'espacement

Tous les champs tels que la largeur, la hauteur, la marge et la taille de police possèdent leur propre classe de valeur typée et proposent des constructeurs d'unités communs.

```dart
Decoration(
  width: .percent(100),
  maxWidth: .px(960),
  minHeight: .vh(60),
  padding: .symmetric(vertical: 16, horizontal: 24),
  margin: .only(top: 12, bottom: 24),
  gap: .rem(1.5),
)
```

### Principales unités prises en charge

| Constructeur | Équivalent CSS | Domaine d'utilisation |
|---|---|---|
| `.px(16)` | `16px` | Mesure fixe en pixels |
| `.pxResponsive(...)` | `16px` | Mesure en pixels adaptée selon l'appareil |
| `.percent(50)` | `50%` | Pourcentage par rapport au conteneur |
| `.vw(80)` / `.vh(100)` | `80vw` / `100vh` | Largeur et hauteur de la zone d'affichage |
| `.dvw(100)` / `.dvh(100)` | `100dvw` / `100dvh` | Unités dynamiques de zone d'affichage mobile |
| `.em(1.2)` / `.rem(1)` | `1.2em` / `1rem` | Mesures relatives à la taille de police |
| `.ch(60)` / `.pt(12)` | `60ch` / `12pt` | Largeur de caractère et unité en points |

Les champs à quatre directions comme `Margin` et `Padding` disposent également des raccourcis `.symmetric(vertical: ..., horizontal: ...)` et `.only(top: ..., right: ..., bottom: ..., left: ...)`.

## 3. Couleurs (Color et Colors)

La classe `Color` est directement compatible avec toutes les propriétés acceptant une couleur, comme l'arrière-plan, le texte, la bordure, l'ombre et les tracés.

```dart
Decoration(
  color: Colors.turquoise,
  backgroundColor: Color(0x0A0A0A),
  borderColor: Color.rgba(255, 255, 255, 0.12),
)
```

### Façons de créer une Color

| Utilisation | Description |
|---|---|
| `Color(0x0A0A0A)` | Crée une couleur à partir d'une valeur hexadécimale entière sur 24 bits. |
| `Color.fromHex('#00D2D3')` | Lit un code hexadécimal sous forme de chaîne (3, 4, 6 ou 8 caractères). |
| `Color.rgb(0, 210, 211)` | Crée une couleur avec les canaux rouge, vert et bleu (entre 0 et 255). |
| `Color.rgba(0, 210, 211, 0.5)` | Crée une couleur en ajoutant la transparence (`0.0` à `1.0`). |
| `Color.fromARGB(255, 0, 210, 211)` | Utilise le format entier classique 0-255 avec canal alpha. |
| `Color.hsl(180, 100, 41)` | Crée une couleur à partir des valeurs de teinte, saturation et luminosité. |
| `Colors.turquoise` | Sélectionne parmi les constantes de couleurs CSS nommées standard. |

> Lorsqu'un code hexadécimal invalide ou une valeur de canal hors plage est fourni, Tutisella! écrit un avertissement dans le journal au lieu de lever une exception et retourne `Colors.transparent` par sécurité.

## 4. Dégradés (Gradient)

Le paramètre `gradient` sert à créer des transitions multicolores sur les arrière-plans ou sur le texte.

```dart
Decoration(
  gradient: Gradient.linear(
    [Colors.turquoise, Color(0x3B82F6)],
    angle: 135,
  ),
)
```

| Constructeur | Description |
|---|---|
| `Gradient.linear(colors, {angle = 180})` | Crée une transition de couleur linéaire selon l'angle donné. |
| `Gradient.radial(colors)` | Crée une transition de couleur circulaire du centre vers l'extérieur. |
| `Gradient.conic(colors, {angle = 0})` | Crée une transition conique angulaire dans le sens horaire. |

`Gradient` exige au moins deux couleurs. Si une seule couleur est fournie ou si la liste est vide, un avertissement est émis et le dégradé est désactivé. Appliqué sur des images (`img`), il agit comme une couche de filtre dont l'intensité peut être ajustée avec `imageOpacity`.

## 5. Bordure, ombre, flou et mouvement

Les propriétés composées fréquemment utilisées pour les cartes, les fenêtres contextuelles et les boutons interactifs sont également typées.

```dart
Decoration(
  border: .of(width: 2, style: .solid, color: Colors.turquoise),
  borderRadius: .px(16),
  boxShadow: .combine([
    .offset(x: 0, y: 12, blur: 28, color: Color.rgba(0, 0, 0, 0.35)),
  ]),
  backdropFilter: .blur(12),
  transform: .rotate(-2),
  transition: .seconds(0.25),
)
```

| Propriété | Assistant fréquent | Description |
|---|---|---|
| `border` | `Border.of(width:, style:, color:)` | Définit sur une seule ligne l'épaisseur, le style de trait et la couleur. |
| `boxShadow` | `BoxShadow.offset(...)` / `.combine([...])` | Définit une ou plusieurs ombres de boîte. |
| `backdropFilter` | `BackdropFilter.blur(10)` | Floute l'arrière-plan ou ajuste la luminosité. |
| `transform` | `Transform.rotate`, `.translateX`, `.translateY` | Fait pivoter ou déplace l'élément. |
| `transition` | `Transition.seconds(0.2)` / `.easeInOut` | Assure une transition fluide lors des changements d'état. |

## 6. Barre de défilement personnalisée (ScrollBar)

Tu peux masquer la barre de défilement d'une page ou d'un bloc défilant avec `scrollBar` ou adapter sa couleur à ton thème.

```dart
Decoration(
  overflowY: .scroll,
  scrollBar: ScrollBar(
    visible: true,
    width: .px(8),
    color: Color(0x404040),
    hoverColor: Colors.turquoise,
    backgroundColor: Color(0x121212),
    borderRadius: .px(8),
  ),
)
```

Pour masquer complètement la barre de défilement, il suffit de passer `ScrollBar(visible: false)`.

## 7. Règles CSS brutes (raw)

Dans les cas où tu ne souhaites pas encore passer par un constructeur dédié ou lorsque tu dois ajouter une nouvelle règle CSS propre au navigateur, tu peux utiliser la carte `raw`.

```dart
Decoration(
  padding: .px(16),
  raw: {
    'aspect-ratio': '16 / 9',
    'scroll-snap-align': 'start',
  },
)
```

Les règles écrites dans `raw` sont ajoutées au style en ligne final. Toutefois, écrire les styles utilisés régulièrement avec des paramètres typés autant que possible permet de détecter les erreurs tôt.

## 8. Erreurs fréquentes

**J'ai passé la valeur numérique de mesure directement, mais elle n'a pas été acceptée.**
Au lieu de `width: 100`, tu dois utiliser des constructeurs indiquant l'unité de mesure, comme `width: .px(100)` ou `width: .percent(100)`.

**J'ai donné une valeur négative à `margin`, mais `padding` ne l'accepte pas.**
Selon la norme CSS, `margin` peut prendre des valeurs négatives, tandis que pour des champs comme `padding`, `width` et `height`, la valeur minimale est limitée à `0`. Si tu donnes une valeur négative, Tutisella! émet un avertissement et utilise `0`.

**Le dégradé ou l'ombre n'apparaît pas.**
Assure-toi de fournir au moins 2 couleurs pour `Gradient`, et pour `BoxShadow`, vérifie que les valeurs de flou (`blur`) ou de position (`x`, `y`) ont une valeur significative autre que `0`.

**J'ai ajouté le champ `raw` avec `copyWith`, mais les anciennes règles ont été supprimées.**
`copyWith` remplace l'ancienne carte `raw` par la nouvelle qui lui est fournie. Utilise la méthode `merge()` pour fusionner deux objets `Decoration` sans perdre leurs règles brutes.

## Résumé

| Besoin | Utiliser |
|---|---|
| Définir la taille et l'espacement | `.px()`, `.percent()`, `.vw()`, `.vh()`, `.symmetric()`, `.only()` |
| Définir des pixels selon l'écran | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| Définir une couleur | `Color(...)`, `Color.rgba(...)`, `Colors` |
| Ajouter un arrière-plan multicolore | `Gradient.linear`, `Gradient.radial`, `Gradient.conic` |
| Appliquer une bordure et une ombre | `Border.of(...)`, `BoxShadow.offset(...)` |
| Masquer la barre de défilement | `ScrollBar(visible: false)` |
| Écrire du CSS brut non pris en charge | `Decoration(raw: {...})` |

# Icônes et presse-papiers

Tu n'as pas besoin d'ajouter de fichiers externes ni de paquets de polices pour chaque icône de l'interface. Tutisella! intègre plus de 1500 icônes vectorielles prêtes à l'emploi ainsi qu'une classe simple `Clipboard` pour accéder au presse-papiers du navigateur.

| Outil | À quoi sert-il ? |
|---|---|
| `Icons` et `.icon()` | Affiche des icônes vectorielles prêtes à l'emploi (`svg`). |
| `Clipboard` | Copie du texte dans le presse-papiers, lit le texte du presse-papiers et le vide. |

## 1. Icônes (Icons)

Pour afficher une icône, on utilise `Block.icon(...)` ou simplement `.icon(...)`.

```dart
.icon(
  Icons.user,
  size: 28,
  color: Colors.turquoise,
)
```

| Paramètre | Par défaut | Description |
|---|---|---|
| `icon` | obligatoire | L'icône `IconData` sélectionnée depuis la classe `Icons`. |
| `id` | `null` | Identifiant du bloc. |
| `weight` | `.regular` | Épaisseur et style de l'icône (`IconWeight`). |
| `size` | `24` | Largeur et hauteur (en pixels). |
| `color` | `null` | Couleur de l'icône. Si vide, prend la couleur du texte du bloc parent. |
| `label` | `null` | Description d'accessibilité pour les lecteurs d'écran. |
| `decoration` | `null` | Propriétés CSS supplémentaires. |
| `attributes` | `null` | Attributs HTML et événements. |
| `onClick` | `null` | Événement de clic. |

> Si tu ne précises pas `color`, l'icône utilise `currentColor`. Autrement dit, lorsque tu la places dans un bouton ou un texte, elle prend automatiquement la couleur de son environnement.

### Épaisseurs d'icône (IconWeight)

Chaque icône est disponible en six épaisseurs et styles différents.

| Valeur | Description |
|---|---|
| `IconWeight.regular` | Épaisseur de trait standard (par défaut). |
| `IconWeight.thin` | Trait fin. |
| `IconWeight.light` | Trait léger. |
| `IconWeight.bold` | Trait épais. |
| `IconWeight.fill` | Rempli. |
| `IconWeight.duotone` | Bicolore (avec remplissage semi-transparent). |

```dart
.row(
  gap: .px(12),
  contents: [
    .icon(Icons.heart, weight: .thin),
    .icon(Icons.heart, weight: .regular),
    .icon(Icons.heart, weight: .bold),
    .icon(Icons.heart, weight: .fill, color: Color(0xEF4444)),
    .icon(Icons.heart, weight: .duotone, color: Colors.turquoise),
  ],
)
```

### Utiliser une icône dans un bouton

Tu peux placer une icône et du texte dans `.button(...)` grâce à `contents`.

```dart
.button(
  contents: [
    .icon(Icons.trash, size: 18),
    .span('Supprimer'),
  ],
  onClick: (details) {
    print('Supprimé.');
  },
)
```

### Accessibilité

Si l'icône est purement décorative, `label` peut être laissé vide (elle est alors masquée aux lecteurs d'écran). Si l'icône porte un sens à elle seule (par exemple un bouton contenant uniquement une icône), tu dois fournir `label`.

```dart
.icon(
  Icons.magnifyingGlass,
  size: 20,
  label: 'Rechercher',
)
```

## 2. Presse-papiers (Clipboard)

La classe `Clipboard` te permet d'écrire du texte dans le presse-papiers système de l'utilisateur, de lire le texte qui s'y trouve et de le vider.

| Méthode | Retour | Description |
|---|---|---|
| `Clipboard.copy(text)` | `Future<bool>` | Copie le texte donné dans le presse-papiers. Retourne `true` en cas de succès. |
| `Clipboard.paste()` | `Future<String?>` | Lit le texte du presse-papiers. Retourne `null` en cas d'échec. |
| `Clipboard.clear()` | `Future<bool>` | Vide le presse-papiers en y écrivant une chaîne vide. |

### Copier dans le presse-papiers

```dart
bool copied = false;

Page(
  path: '/',
  builder: (data) => [
    .button(
      contents: [
        .icon(copied ? Icons.check : Icons.copy, size: 18),
        .span(copied ? 'Copié' : 'Copier le lien'),
      ],
      onClick: (details) async {
        final ok = await Clipboard.copy('https://welverus.com');
        if (ok) {
          copied = true;
          setState();
          showSuccessToast('Copié dans le presse-papiers.');
        } else {
          showErrorToast("L'autorisation de copie a été refusée.");
        }
      },
    ),
  ],
)
```

### Lire et vider le presse-papiers

```dart
.row(
  gap: .px(8),
  contents: [
    .button(
      contents: [
        .icon(Icons.clipboard, size: 18),
        .span('Coller'),
      ],
      onClick: (details) async {
        final text = await Clipboard.paste();
        if (text != null) {
          State('code-input').setValue(text);
        }
      },
    ),
    .button(
      text: 'Vider le presse-papiers',
      onClick: (details) async {
        await Clipboard.clear();
        showInfoToast('Presse-papiers vidé.');
      },
    ),
  ],
)
```

### Autorisations du navigateur et règles de sécurité

Les navigateurs appliquent ces règles pour protéger le presse-papiers :

- L'accès au presse-papiers fonctionne uniquement sur des connexions sécurisées (`https://` ou `http://localhost` en développement local).
- Lorsque `Clipboard.paste()` est appelé, le navigateur demande à l'utilisateur la permission de lire le presse-papiers. Si l'utilisateur refuse, la méthode retourne `null`.
- Appelle les opérations du presse-papiers dans une interaction directe, comme le clic d'un utilisateur sur un bouton, et non au chargement de la page.

## 3. Serveur et client

- Les **icônes** sont générées directement sur le serveur sous forme de code HTML SVG et fonctionnent des deux côtés.
- Le **presse-papiers (`Clipboard`)** fonctionne uniquement dans le navigateur. S'il est appelé côté serveur, un journal d'avertissement est écrit ; il retourne `false` pour `copy` et `clear`, et `null` pour `paste`.

## 4. Erreurs fréquentes

**`Clipboard.copy` ou `paste` retourne toujours `false` / `null`.**
Le site est peut-être ouvert en `http://` sur un nom de domaine non local, ou l'utilisateur a refusé l'accès au presse-papiers. Utilise `http://localhost:8884` en local, `https://` en production, et effectue l'appel directement dans un événement de clic.

**La couleur de l'icône ne correspond pas à celle du bouton ou du texte.**
Si tu as défini le paramètre `color` manuellement, il remplace la couleur du bloc parent. Laisse le paramètre `color` vide pour qu'elle s'adapte à la couleur du bloc parent.

**Je ne trouve pas l'icône que je cherche dans `Icons`.**
Tutisella! utilise le jeu d'icônes Phosphor. Les noms d'icônes sont au format camelCase commençant par une minuscule (`magnifyingGlass`, `house`, `arrowRight`).

## Résumé

| Besoin | À utiliser |
|---|---|
| Afficher une icône à l'écran | `.icon(Icons.user, size: 24)` |
| Choisir le style de l'icône | `weight: .bold`, `.fill`, `.duotone` |
| Copier du texte dans le presse-papiers | `await Clipboard.copy('texte')` |
| Lire du texte depuis le presse-papiers | `await Clipboard.paste()` |
| Vider le presse-papiers | `await Clipboard.clear()` |
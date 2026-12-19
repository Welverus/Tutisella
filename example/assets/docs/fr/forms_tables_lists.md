# Formulaires, tableaux et listes

La plupart des applications web reposent sur la collecte de données auprès de l'utilisateur, leur affichage structuré et leur présentation sous forme de listes d'éléments. Tutisella! propose pour cela les blocs `Form`, `Table` et `ListView`, qui correspondent directement à la structure HTML.

| Classe | Raccourcis | À quoi sert-elle ? |
|---|---|---|
| `Form` | `.form`, `.fieldset`, `.legend`, `.formLabel`, `.output` | Collecte, regroupement et validation des données utilisateur. |
| `Table` | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` | Tableaux de données composés de lignes et de colonnes. |
| `ListView` | `.unordered`, `.ordered`, `.item`, `.description` | Listes non ordonnées, ordonnées et de description. |

## 1. Formulaires

Pour créer un formulaire, on utilise `Block.form(...)` ou `.form(...)`. On y place les champs de saisie, les étiquettes et le bouton d'envoi.

### Composants de formulaire

| Bloc | Description |
|---|---|
| `.form(...)` | Conteneur du formulaire (`method` vaut `'post'` par défaut). |
| `.fieldset(...)` | Regroupe les champs associés ; peut être désactivé en bloc avec `disabled`. |
| `.legend(...)` | Donne un titre au groupe `fieldset`. |
| `.formLabel(...)` | Associe une étiquette à un champ de saisie via `forId`. |
| `.output(...)` | Affiche le résultat d'un calcul ou d'une opération. |
| `.submit(...)` | Bouton qui envoie le formulaire (`type="submit"`). |
| `.reset(...)` | Bouton qui réinitialise le formulaire (`type="reset"`). |

### Exemple pratique : Formulaire d'inscription

Pour éviter le rechargement de la page dans le navigateur, on appelle `details.preventDefault()` dans `onSubmit`. Les valeurs sont lues avec `State('id').getValue()` ou envoyées au serveur avec `Client.send()`.

```dart
.form(
  onSubmit: (details) async {
    details.preventDefault();
    final name = State('full-name').getValue() ?? '';
    final email = State('user-email').getValue() ?? '';
    final role = State('user-role').getValue() ?? 'member';
    final accepted = State('terms').getChecked() ?? false;
    if (name.trim().isEmpty) {
      showWarningToast('Le nom complet ne peut pas être vide.');
      State('full-name').focus();
      return;
    }
    if (!accepted) {
      showWarningToast('Vous devez accepter les conditions.');
      return;
    }
    final result = await Client.send('/api/register', {
      'name': name.trim(),
      'email': email.trim(),
      'role': role,
    });
    if (result != null && result['ok'] == true) {
      showSuccessToast('Inscription terminée.');
    } else {
      showErrorToast('Une erreur est survenue lors de l\'inscription.');
    }
  },
  contents: [
    .fieldset(
      contents: [
        .legend('Informations du compte'),
        .column(
          gap: .px(12),
          contents: [
            .formLabel('Nom complet', forId: 'full-name'),
            .inputText(
              id: 'full-name',
              name: 'name',
              placeholder: 'Votre nom et prénom',
              isRequired: true,
            ),
            .formLabel('E-mail', forId: 'user-email'),
            .email(
              id: 'user-email',
              name: 'email',
              placeholder: 'exemple@site.com',
              isRequired: true,
            ),
            .formLabel('Rôle', forId: 'user-role'),
            .select(
              id: 'user-role',
              name: 'role',
              contents: [
                .option('Membre', value: 'member', selected: true),
                .option('Auteur', value: 'author'),
                .option('Administrateur', value: 'admin'),
              ],
            ),
            .row(
              gap: .px(8),
              crossAlignment: .center,
              contents: [
                .checkbox(id: 'terms', name: 'terms', isRequired: true),
                .formLabel('J\'accepte les conditions d\'utilisation', forId: 'terms'),
              ],
            ),
            .row(
              gap: .px(8),
              contents: [
                .submit('S\'inscrire'),
                .reset('Réinitialiser'),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
)
```

### Regroupement de liste déroulante (.optionGroup)

Vous pouvez utiliser `.optionGroup` pour organiser de longues listes `.select(...)` par thème.

```dart
.select(
  id: 'city',
  contents: [
    .optionGroup(
      label: 'Marmara',
      contents: [
        .option('Istanbul', value: '34'),
        .option('Bursa', value: '16'),
      ],
    ),
    .optionGroup(
      label: 'Anatolie centrale',
      contents: [
        .option('Ankara', value: '06'),
        .option('Konya', value: '42'),
      ],
    ),
  ],
)
```

### Calcul instantané et .output()

```dart
.row(
  gap: .px(8),
  crossAlignment: .center,
  contents: [
    .number(
      id: 'price',
      value: 100,
      min: 0,
      onInput: (details) {
        final raw = num.tryParse(details.value) ?? 0;
        State('total-out').setText('TTC : ${(raw * 1.2).toStringAsFixed(2)} €');
      },
    ),
    .output(
      id: 'total-out',
      forId: 'price',
      value: 'TTC : 120.00 €',
    ),
  ],
)
```

## 2. Tableaux

Les tableaux se construisent via `Table.create` (`.table`). Vous pouvez passer les paramètres `headers`, `rows`, `footer` et `caption` au même endroit.

### Composants de tableau

| Bloc | Équivalent HTML | Description |
|---|---|---|
| `.table(...)` | `table` | `rows` est obligatoire. `headers`, `footer` et `caption` sont facultatifs. |
| `.tableRow(...)` | `tr` | Une ligne de tableau. Prend en charge `onClick`. |
| `.tableHeader(...)` | `th` | Cellule d'en-tête (`scope`, `colSpan`, `rowSpan`). |
| `.tableCell(...)` | `td` | Cellule de données (`colSpan`, `rowSpan`, `onClick`). |
| `.tableHead(...)` | `thead` | Lorsque vous souhaitez envelopper `thead` manuellement. |
| `.tableBody(...)` | `tbody` | Lorsque vous souhaitez envelopper `tbody` manuellement. |
| `.tableFoot(...)` | `tfoot` | Lorsque vous souhaitez envelopper `tfoot` manuellement. |

### Exemple pratique : Tableau de produits

```dart
.table(
  caption: 'Résumé des ventes mensuelles',
  headers: [
    .tableRow(
      contents: [
        .tableHeader('Produit', scope: 'col'),
        .tableHeader('Quantité', scope: 'col'),
        .tableHeader('Montant', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      onClick: (details) => showInfoToast('Ligne Cahier sélectionnée.'),
      contents: [
        .tableCell(text: 'Cahier'),
        .tableCell(text: '12'),
        .tableCell(text: '600 €'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'Stylo'),
        .tableCell(text: '30'),
        .tableCell(text: '450 €'),
      ],
    ),
  ],
  footer: [
    .tableRow(
      contents: [
        .tableHeader('Total', scope: 'row', colSpan: 2),
        .tableCell(text: '1050 €'),
      ],
    ),
  ],
)
```

Dans `.tableCell`, vous pouvez placer non seulement `text`, mais aussi des boutons, icônes ou autres blocs grâce au paramètre `contents`.

```dart
.tableCell(
  contents: [
    .button(
      text: 'Modifier',
      onClick: (details) {
        details.stopPropagation();
        print('Clic sur Modifier.');
      },
    ),
  ],
)
```

Si la ligne elle-même possède un `onClick`, appelez `details.stopPropagation()` afin que le bouton dans la cellule ne déclenche pas le clic de la ligne.

## 3. Listes (ListView)

Tutisella! propose trois types de listes : non ordonnée (`ul`), ordonnée (`ol`) et liste de définitions (`dl`).

### Liste non ordonnée (.unordered)

```dart
.unordered(
  contents: [
    .item(text: 'Dart SDK'),
    .item(text: 'Paquet Tutisella'),
    .item(
      contents: [
        .link('/docs/quick-started', text: 'Démarrage rapide'),
      ],
    ),
  ],
)
```

### Liste ordonnée (.ordered)

`start` définit le numéro de départ, `type` le style de numérotation (`'1'`, `'a'`, `'A'`, `'i'`, `'I'`) et `reversed` l'ordre inversé.

```dart
.ordered(
  start: 1,
  type: '1',
  contents: [
    .item(text: 'Créer le projet'),
    .item(text: 'Ajouter les pages dans app.dart'),
    .item(text: 'Démarrer le serveur'),
  ],
)
```

### Élément de liste cliquable

Chaque `.item(...)` peut recevoir son propre événement `onClick`.

```dart
String selectedItem = 'Pas encore sélectionné';

.column(
  gap: .px(8),
  contents: [
    .p('Sélection : $selectedItem'),
    .unordered(
      contents: [
        for (final name in ['Pomme', 'Poire', 'Banane'])
          .item(
            id: 'fruit-$name',
            text: name,
            decoration: Decoration(cursor: .pointer),
            onClick: (details) {
              selectedItem = name;
              setState();
            },
          ),
      ],
    ),
  ],
)
```

### Liste de description (.description)

On utilise `.description`, `.term` et `.definition` pour afficher des paires terme et description.

```dart
.description(
  contents: [
    .term('Page'),
    .definition('Représente une adresse unique de l\'application et son contenu.'),
    .term('Block'),
    .definition('Est l\'élément de base de chaque composant d\'interface affiché sur la page.'),
  ],
)
```

## 4. Serveur et client

Tous les blocs de formulaire, tableau et liste sont générés côté serveur sous forme de balises HTML valides. Les événements tels que `onSubmit`, `onInput`, `onChange` et `onClick` s'exécutent quant à eux dans le navigateur.

## 5. Erreurs fréquentes

**La page se recharge complètement lorsque j'appuie sur le bouton d'envoi.**
Vous avez oublié d'appeler `details.preventDefault()` à la première ligne lors de la définition de `onSubmit` dans `.form`. Par défaut, le navigateur envoie le formulaire via une nouvelle requête de page.

**Cliquer sur le texte de `.formLabel` ne donne pas le focus au champ de saisie.**
Assurez-vous que la valeur `forId` dans `.formLabel` est strictement identique à l'`id` du champ de saisie correspondant.

**Cliquer sur le bouton dans une cellule du tableau déclenche aussi l'événement `onClick` de la ligne.**
Appelez `details.stopPropagation()` dans le gestionnaire `onClick` du bouton de la cellule.

**Les en-têtes du tableau ne s'alignent pas avec les colonnes.**
Assurez-vous que le nombre de cellules des lignes dans `headers` correspond au nombre de cellules (ou aux sommes de `colSpan`) dans `rows`.

## Résumé

| Besoin | Utiliser |
|---|---|
| Créer un formulaire et gérer l'envoi | `.form`, `onSubmit` + `details.preventDefault()` |
| Étiqueter et regrouper les champs | `.formLabel`, `.fieldset`, `.legend`, `.output` |
| Créer une liste déroulante et des groupes | `.select`, `.option`, `.optionGroup` |
| Créer un tableau | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` |
| Construire une liste ordonnée ou non ordonnée | `.ordered`, `.unordered`, `.item` |
| Lister des termes et descriptions | `.description`, `.term`, `.definition` |
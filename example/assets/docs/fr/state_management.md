# Gestion d'état

Une application est une structure qui dialogue avec l'utilisateur. L'utilisateur appuie sur un bouton, saisit un texte, effectue un choix et s'attend à ce que l'écran s'adapte en conséquence. Le changement au fil du temps des données affichées à l'écran s'appelle l'**état**.

Dans Tutisella!, deux outils permettent de gérer l'état.

| Outil | Que fait-il ? |
|---|---|
| `setState()` | Réévalue l'ensemble de la page et met uniquement à jour les parties qui ont changé. |
| `State('id')` | Modifie directement un seul bloc via son identifiant. |

Dans cette section, vous apprendrez comment fonctionnent ces deux outils, quand choisir l'un ou l'autre, ainsi que les erreurs les plus fréquentes.

## 1. Où l'état est-il conservé ?

Dans Tutisella!, l'état n'est pas conservé dans une classe spéciale, mais dans de simples variables Dart.

```dart
int counter = 0;
```

Cette variable est déclarée en dehors de la fonction `builder`. Ainsi, elle conserve sa valeur lorsque la page est redessinée.

> Les variables d'état vivent dans la mémoire du navigateur. Lorsque la page est entièrement rechargée, elles reviennent à leur valeur initiale. Le serveur ne voit pas ces valeurs. Pour les données persistantes, consultez la section [Session et stockage](/docs/storage).

### Déclarer la variable dans builder

C'est l'erreur la plus courante.

```dart
Page(
  path: '/',
  builder: (data) {
    int counter = 0;
    return [
      .p('Valeur : $counter'),
      .button(
        text: 'Incrémenter',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

Dans ce code, le compteur n'augmente jamais. En effet, lorsque `setState()` est appelé, `builder` s'exécute à nouveau et `counter` est réinitialisé à zéro à chaque fois. Déplacez la variable en dehors de `builder`.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .p('Valeur : $counter'),
      .button(
        text: 'Incrémenter',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

## 2. Comment fonctionne setState() ?

Lorsque `setState()` est appelé, les étapes suivantes se déroulent dans l'ordre.

1. La fonction `builder` de la page est exécutée à nouveau.
2. La nouvelle interface obtenue est comparée à l'interface actuelle dans le navigateur.
3. Seuls les éléments, attributs et textes qui ont changé sont mis à jour.
4. Les fonctions d'événement sont réenregistrées avec les nouvelles valeurs.

La page n'est pas rechargée et aucune requête n'est envoyée au serveur. Tout se passe dans le navigateur.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .column(
        gap: .px(12),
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
)
```

Ici, seul le texte `Valeur actuelle` est mis à jour. Le titre et le bouton restent intacts.

### Les fonctions d'événement restent toujours à jour

À chaque appel à `setState()`, les fonctions d'événement sont également renouvelées. Ainsi, une fonction d'événement voit toujours la valeur la plus récente des variables.

## 3. Quel élément correspond à quel élément ?

Lorsque le navigateur associe la nouvelle interface à l'ancienne, il doit savoir quel élément est lequel. Tutisella! procède de deux manières.

- Si vous avez attribué un `id` au bloc, l'association s'effectue via cet identifiant.
- Si vous n'avez pas attribué d'`id`, l'ordre et le style du bloc dans la structure sont utilisés.

La plupart du temps, la seconde méthode suffit. Toutefois, dans des structures comme une liste où des éléments peuvent être ajoutés et supprimés, il est plus sûr d'attribuer un `id` fixe à chaque élément.

```dart
List<String> tasks = ['Acheter du lait', 'Écrire du code'];

.column(
  contents: [
    for (final task in tasks)
      .p(task, id: 'task-$task'),
  ],
)
```

Les valeurs d'`id` doivent être uniques sur la page.

### Champs de saisie

Lorsqu'un utilisateur saisit quelque chose dans un champ de saisie, `setState()` n'efface pas ce texte. Le champ n'est mis à jour que lorsque la valeur `value` dans `builder` change.

```dart
String name = '';

.inputText(
  id: 'name',
  placeholder: 'Votre nom',
  onInput: (details) {
    name = details.value;
  },
),
.p('Bonjour $name'),
```

Même si vous n'appelez pas `setState()` pendant que l'utilisateur saisit du texte, vous gardez la variable à jour. Si nécessaire, vous l'appelez lors du clic sur un bouton.

## 4. La classe State

Parfois, vous souhaitez uniquement modifier un seul endroit. Il est alors inutile de réévaluer toute la page. `State` modifie directement un bloc via son identifiant.

```dart
.inputText(
  id: 'comment',
  placeholder: 'Écrire un commentaire',
  onInput: (details) {
    State('counter').setText('${details.value.length} / 200');
  },
),
.p('0 / 200', id: 'counter'),
```

À chaque caractère saisi par l'utilisateur, seul le texte de `counter` change. `builder` ne s'exécute pas à nouveau.

> `State` fonctionne uniquement sur les blocs auxquels un `id` a été attribué. Un appel effectué sur un bloc dont l'identifiant est introuvable ne produit pas d'erreur et ne fait rien.

### Opérations de modification

| Méthode | Description |
|---|---|
| `setText(texte)` | Modifie le texte et supprime les sous-blocs. |
| `setDecoration(decoration)` | Ajoute le nouveau style au style existant. |
| `setAttributes(attributes)` | Met à jour les attributs. L'`id` ne peut pas être modifié. |
| `setContents(liste)` | Remplace l'ensemble des sous-blocs. |
| `setBlock(bloc)` | Remplace entièrement le bloc par un nouveau. |
| `setValue(valeur)` | Modifie la valeur du champ de saisie. |
| `setChecked(coche)` | Coche ou décoche la case à cocher. |
| `setEnabled(actif)` | Active ou désactive le bloc. |
| `setVisible(visible)` | Affiche ou masque le bloc. |
| `setEvents(evenements)` | Remplace les fonctions d'événement. |
| `addContent(bloc)` | Ajoute un nouveau sous-bloc à la fin. |
| `removeContent(id)` | Supprime le sous-bloc correspondant à l'identifiant donné. |
| `clearContents()` | Supprime tous les sous-blocs. |
| `remove()` | Supprime le bloc de la page. |
| `reset()` | Annule toutes les modifications effectuées avec `State`. |

Il est impossible de définir une valeur non vide avec `setValue` sur un champ de saisie de fichier (`file`). C'est une restriction de sécurité du navigateur.

### Opérations de lecture

| Méthode | Valeur retournée |
|---|---|
| `getText()` | Le texte du bloc. |
| `getValue()` | La valeur du champ de saisie. |
| `getChecked()` | L'état de la case à cocher. |
| `getDecoration()` | Les valeurs CSS en ligne du bloc. |
| `getAttributes()` | Les attributs du bloc. |
| `getWidth()` | La largeur, en pixels. |
| `getHeight()` | La hauteur, en pixels. |
| `exists()` | Le bloc existe-t-il sur la page ? |

Si le bloc est introuvable, les méthodes de lecture retournent `null`.

### Focus et défilement

| Méthode | Description |
|---|---|
| `focus()` | Donne le focus au bloc. |
| `blur()` | Retire le focus. |
| `scrollTo()` | Fait défiler la page jusqu'à rendre le bloc visible. |

```dart
.button(
  text: 'Aller au champ en erreur',
  onClick: (details) {
    State('email').scrollTo();
    State('email').focus();
  },
)
```

### Les modifications de State sont persistantes

C'est le comportement le plus important à connaître lorsque vous utilisez `State`.

Les modifications effectuées avec `State` sont également conservées lors des appels suivants à `setState()`. Quoi que produise `builder`, la modification de `State` est appliquée par-dessus.

```dart
String title = 'Bonjour';

Page(
  path: '/',
  builder: (data) => [
    .h1(title, id: 'title'),
    .button(
      text: 'Modifier',
      onClick: (details) {
        State('title').setText('Modifié !');
      },
    ),
    .button(
      text: 'Redessiner',
      onClick: (details) {
        title = 'Nouveau titre';
        setState();
      },
    ),
  ],
)
```

Lorsque vous cliquez d'abord sur « Modifier », puis sur « Redessiner », le titre reste `Modifié !`. La modification de `State` l'emporte sur la variable `title`.

Pour annuler les modifications, utilisez `reset()`.

```dart
State('title').reset();
```

`reset()` efface toutes les modifications `State` sur ce bloc et rafraîchit la page avec `setState()`. Lorsque le bloc disparaît de la sortie de `builder`, les modifications conservées pour lui sont aussi automatiquement supprimées.

## 5. Lequel choisir ?

| Situation | Recommandation |
|---|---|
| Plusieurs endroits dépendent de la même donnée. | `setState()` |
| Une liste, un bloc conditionnel ou la structure de la page change. | `setState()` |
| Un seul texte ou style change. | `State` |
| Une opération exécutée à chaque frappe au clavier. | `State` |
| Lire la valeur d'un champ de saisie. | `State(...).getValue()` |
| Donner le focus à un bloc ou faire défiler jusqu'à lui. | `State` |

Une règle simple : si vous stockez la donnée dans une variable, utilisez `setState()` ; si vous modifiez instantanément un seul endroit à l'écran, utilisez `State`.

Vous pouvez combiner les deux sur une même page. Toutefois, si vous gérez le même bloc à la fois avec `State` et avec une variable de `builder`, la modification de `State` l'emporte. Essayez de gérer chaque bloc d'une seule manière.

## 6. Exemple pratique : Liste de tâches

```dart
import 'package:tutisella/tutisella.dart';

List<String> tasks = [];

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          gap: .px(12),
          decoration: Decoration(
            maxWidth: .px(420),
          ),
          contents: [
            .h1('Tâches'),
            .inputText(
              id: 'task-input',
              placeholder: 'Nouvelle tâche',
            ),
            .button(
              text: 'Ajouter',
              onClick: (details) {
                final text = State('task-input').getValue();
                if (text == null || text.trim().isEmpty) {
                  return;
                }
                tasks.add(text.trim());
                State('task-input').setValue('');
                setState();
              },
            ),
            .p('${tasks.length} tâches', id: 'summary'),
            for (int i = 0; i < tasks.length; i++)
              .row(
                id: 'task-$i',
                gap: .px(8),
                contents: [
                  .p(tasks[i]),
                  .button(
                    text: 'Supprimer',
                    onClick: (details) {
                      tasks.removeAt(i);
                      setState();
                    },
                  ),
                ],
              ),
          ],
        ),
      ];
    },
  ),
];
```

Remarquez dans cet exemple que les deux outils sont utilisés ensemble.

- `setState()` est utilisé car la liste des tâches est stockée dans une variable.
- La valeur du champ de saisie est lue et vidée avec `State`, car il s'agit d'une action ponctuelle sur l'interface et non d'une donnée.

## 7. Structures en superposition

Les notifications et fenêtres ouvertes avec `showToast`, `showModal` et `showDialog` ne disparaissent pas lorsque `setState()` est appelé. Ces structures sont conservées lors du redessin de la page.

Pour plus de détails, consultez la section [Toast, Modal et Dialog](/docs/toast-modal-dialog).

## 8. Lors d'un changement de page

`setState()` ne fonctionne que pour la page actuellement ouverte. Si l'utilisateur est passé sur une autre page, un appel tardif à `setState()` provenant de l'ancienne page est ignoré silencieusement. Ainsi, les minuteurs ou les opérations en attente ne perturbent pas la mauvaise page.

La même règle s'applique à `State`.

## 9. Comportement côté serveur

`setState()` et `State` n'ont de sens que dans le navigateur.

- Sur le serveur, `setState()` ne fait rien.
- Sur le serveur, les méthodes de `State` ne font rien et les méthodes de lecture retournent `null`.

C'est pourquoi vous devez effectuer ces appels dans les fonctions d'événement ou dans `pageStarted`. Pour la distinction entre serveur et client, consultez la section [Communication entre serveur et client](/docs/server-and-client).

## 10. Erreurs fréquentes

**Le compteur n'augmente pas.**
Vous avez déclaré la variable dans `builder`. Elle est réinitialisée à chaque redessin. Déplacez la variable en dehors de `builder`.

**La variable a changé, mais l'écran n'a pas changé.**
Vous avez oublié d'appeler `setState()`. Une variable seule ne met pas à jour l'interface.

**L'appel à `State` ne fait rien.**
Vous n'avez pas attribué d'`id` au bloc, l'`id` est mal orthographié ou le bloc n'est pas présent sur la page à ce moment-là. Vous pouvez le vérifier avec `State('id').exists()`.

**L'écran ne change pas lorsque `builder` change.**
Vous avez précédemment effectué une modification sur ce bloc avec `State`. La modification est persistante. Effacez-la avec `reset()`.

**Les éléments de la liste se mélangent.**
Attribuez un `id` fixe et unique à chaque élément.

**La page se fige.**
Vous avez appelé `setState()` dans `builder`. Chaque dessin déclenche un nouveau dessin. `setState()` doit être appelé uniquement dans les fonctions d'événement ou les opérations différées.

**J'appelle `setState()` très souvent et la page ralentit.**
Chaque appel exécute la fonction `builder`. Si vous avez modifié plusieurs variables, mettez-les d'abord toutes à jour, puis appelez `setState()` une seule fois. Pour les petites mises à jour fréquentes, utilisez `State`.

## Résumé

| Information | Description |
|---|---|
| Où est l'état ? | Dans les variables Dart en dehors de `builder`. |
| `setState()` | Exécute à nouveau `builder` et met uniquement à jour les différences. |
| `State('id')` | Modifie ou lit directement un seul bloc. |
| `State` est persistant | S'applique par-dessus la sortie de `builder` et s'efface avec `reset()`. |
| `id` est important | Nécessaire pour l'association des éléments et pour `State`. |
| Navigateur uniquement | Sur le serveur, ces appels restent sans effet. |
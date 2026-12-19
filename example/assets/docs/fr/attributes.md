# Attributes et événements

Nous pouvons gérer l'apparence des composants d'une page web avec la classe `Decoration`. Cependant, nous devons également définir comment un composant interagit avec l'utilisateur, quels attributs HTML il possède et quelles actions il exécute dans certaines situations.

Par exemple, nous pouvons vouloir exécuter une action lorsqu'un bouton est cliqué, lire la valeur saisie dans un champ de texte ou détecter le survol d'un composant par le curseur de la souris.

Dans Tutisella!, nous pouvons effectuer ces opérations à l'aide de la classe `Attributes` et des fonctions d'événements.

## 1. Qu'est-ce qu'Attributes ?

En HTML, les propriétés qui apportent des informations supplémentaires et des comportements à un élément sont appelées **attributs** (en anglais **attribute**).

Examinons le code HTML suivant.

```html
<input
  type="text"
  placeholder="Nom du livre"
  required
  maxlength="100"
>
```

Dans cet exemple, quatre attributs différents sont définis sur l'élément `input`.

| Attribut | Rôle |
|---|---|
| `type` | Définit le type du champ de saisie. |
| `placeholder` | Définit le texte indicatif affiché lorsque le champ est vide. |
| `required` | Rend le remplissage du champ obligatoire. |
| `maxlength` | Limite le nombre maximal de caractères pouvant être saisis. |

Dans Tutisella!, nous pouvons créer la même structure de la manière suivante.

```dart
Block.inputText(
  attributes: Attributes(
    placeholder: HtmlPlaceholder('Nom du livre'),
    required: HtmlRequired.yes,
    maxLength: HtmlMaxLength(100),
  ),
)
```

Tutisella! représente les attributs HTML à travers des classes Dart. Ainsi, tu peux profiter de l'autocomplétion et de la vérification de type de ton environnement de développement.

> Dans le code source de Tutisella!, un alias de type nommé `Attributes` est également défini pour la classe `Attributes`. Tu peux utiliser les deux noms de classe. Cependant, le nom du paramètre sur Block est `attributes`.

```dart
typedef Attributes = Attributes;
```

[Voir le code source | Classe Attributes](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/attributes.dart)

## 2. Définition des attributs

Dans Tutisella!, de nombreux attributs HTML disposent de leur propre classe Dart.

| Attribut HTML | Équivalent Tutisella! |
|---|---|
| `title` | `HtmlTitle` |
| `placeholder` | `HtmlPlaceholder` |
| `disabled` | `HtmlDisabled` |
| `required` | `HtmlRequired` |
| `maxlength` | `HtmlMaxLength` |
| `readonly` | `HtmlReadOnly` |
| `checked` | `HtmlChecked` |
| `alt` | `HtmlAlt` |
| `aria-label` | `HtmlAriaLabel` |
| `aria-pressed` | `HtmlAriaPressed` |

Par exemple, ajoutons une infobulle à un bouton et désactivons-le.

```dart
Block.button(
  text: 'Enregistrer',
  attributes: Attributes(
    title: HtmlTitle('Enregistrer les modifications'),
    disabled: HtmlDisabled.yes,
    ariaLabel: HtmlAriaLabel('Enregistrer'),
  ),
)
```

Certains attributs proposent des valeurs prédéfinies.

```dart
HtmlDisabled.yes
HtmlDisabled.no

HtmlRequired.yes
HtmlRequired.no
```

Tu peux simplifier ces expressions en utilisant la syntaxe raccourcie contextuelle de Dart.

```dart
Block.button(
  text: 'Enregistrer',
  attributes: Attributes(
    disabled: .yes,
    required: .no,
  ),
)
```

Tu dois faire attention à savoir si un attribut est pris en charge par l'élément HTML concerné. Par exemple, l'attribut `required` a du sens pour un champ de saisie de texte, mais n'est pas fonctionnel sur un bouton normal.

### Paramètres Block prêts à l'emploi

Certaines méthodes Block prêtes à l'emploi proposent directement les attributs HTML fréquemment utilisés sous forme de paramètres.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Nom d\'utilisateur',
  maxLength: 30,
  isRequired: true,
)
```

En arrière-plan de cette utilisation, les attributs correspondants sont également créés et transmis à l'objet Block.

[Voir le code source | Mécanisme de création de Block](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

[Voir tous les attributs HTML](https://github.com/Welverus/Tutisella/tree/main/lib/src/attributes)

## 3. Définir des attributs personnalisés avec Raw

Pour les attributs HTML qui ne possèdent pas de classe prête à l'emploi ou que tu souhaites définir directement, tu peux utiliser le paramètre `raw`.

```dart
Block(
  tag: 'article',
  text: 'Çalıkuşu',
  attributes: Attributes(
    raw: {
      'data-book-id': '42',
      'data-category': 'roman',
      'data-price': 150,
    },
  ),
)
```

Dans le document HTML généré, l'élément concerné possédera principalement les attributs suivants.

```html
<article
  data-book-id="42"
  data-category="roman"
  data-price="150"
>
  Çalıkuşu
</article>
```

Le paramètre `raw` accepte une valeur de type `Map<String, Object?>`.

Les types de valeurs de base pris en charge sont les suivants.

- `String`
- `num`
- `bool`
- `null`

Si un même attribut est défini à la fois avec un paramètre typé et dans `raw`, la valeur présente dans `raw` est prioritaire lors de la génération de `Attributes.toMap()`.

### DataAttributes

Les attributs `data-*` du HTML nous permettent d'attacher des informations supplémentaires spécifiques à l'application sur un élément.

Tutisella! propose un paramètre dédié `dataAttributes` à cet effet.

```dart
Block(
  tag: 'article',
  text: 'Çalıkuşu',
  attributes: Attributes(
    dataAttributes: {
      'book-id': HtmlDataValue.text('42'),
      'price': HtmlDataValue.number(150),
      'available': HtmlDataValue.boolean(true),
    },
  ),
)
```

Cette définition génère les attributs HTML suivants.

```html
data-book-id="42"
data-price="150"
data-available="true"
```

N'oublie pas que les attributs `data-*` peuvent être vus par l'utilisateur. Tu ne dois pas stocker de mots de passe, de clés API ou d'autres informations sensibles dans ces champs.

[MDN | Propriété HTML dataset](https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/dataset)

## 4. Inspecter et tester les attributs

La classe `Attributes` propose des méthodes qui te permettent d'inspecter les attributs que tu as créés sous différents formats de données.

```dart
final attributes = Attributes(
  placeholder: HtmlPlaceholder('Nom du livre'),
  required: HtmlRequired.yes,
  raw: {
    'data-source': 'catalog',
  },
);
```

### toMap()

Convertit les attributs en une collection Dart.

```dart
final values = attributes.toMap();

print(values['placeholder']);
print(values['required']);
print(values.containsKey('data-source'));
```

Sortie :

```text
Nom du livre
true
true
```

Cette méthode te permet de vérifier si un attribut est défini et quelle valeur il possède.

### toHTML()

Convertit les attributs en une chaîne de texte utilisable dans du HTML.

```dart
print(attributes.toHTML());
```

Sortie :

```html
placeholder="Nom du livre" required data-source="catalog"
```

### toJson()

Convertit les attributs en une valeur `String` au format JSON.

```dart
print(attributes.toJson());
```

```json
{
  "placeholder": "Nom du livre",
  "required": true,
  "data-source": "catalog"
}
```

Les fonctions d'événements ne sont pas incluses dans ces conversions. Tutisella! gère les événements et les attributs HTML dans des structures distinctes.

### copyWith()

Tu peux créer un nouvel objet en modifiant certaines propriétés d'un objet `Attributes` existant.

```dart
final updatedAttributes = attributes.copyWith(
  placeholder: HtmlPlaceholder('Nom de l\'auteur'),
  required: HtmlRequired.no,
);
```

Cette opération ne modifie pas l'objet `attributes` d'origine.

## 5. Que sont les événements ?

Dans les applications web, les actions spécifiques effectuées par l'utilisateur ou le navigateur sont appelées **événements** (en anglais **event**).

Le clic sur un bouton, la pression d'une touche du clavier, le défilement de la page ou l'envoi d'un formulaire sont des exemples de ce cas.

Dans Tutisella!, nous pouvons écouter les événements à l'aide de fonctions Dart.

Examinons l'exemple le plus simple sur un bouton.

```dart
Block.button(
  text: 'Clique-moi',
  onClick: (details) {
    print('Bouton cliqué.');
  },
)
```

Chaque fois que l'utilisateur clique sur le bouton, la fonction que nous avons passée au paramètre `onClick` est exécutée.

Nous pouvons également définir le même comportement via `Attributes`.

```dart
Block.button(
  text: 'Clique-moi',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('Bouton cliqué.');
    }),
  ),
)
```

Définir des événements via `Attributes` nous permet également de créer de l'interactivité sur les méthodes Block qui n'exposent pas directement le paramètre d'événement correspondant.

Par exemple, nous pouvons détecter un clic sur un paragraphe.

```dart
Block.p(
  'Clique sur ce texte.',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('Paragraphe cliqué.');
    }),
  ),
)
```

Si tu conçois un composant qui exécute une action utilisateur, tu dois privilégier des éléments HTML adaptés à cet usage comme `Block.button` pour l'accessibilité au clavier.

## 6. La classe EventDetails

Dans Tutisella!, le type de base des fonctions d'événements est défini comme suit.

```dart
typedef EventCallback = void Function(EventDetails details);
```

Lorsqu'un événement se produit, Tutisella! transmet un objet `EventDetails` à la fonction concernée.

Cet objet nous permet d'accéder à diverses données telles que le type de l'événement, l'élément sur lequel il s'est produit, les coordonnées de la souris et les informations du clavier.

```dart
Block.button(
  id: 'save-button',
  text: 'Enregistrer',
  onClick: (details) {
    print(details.type);
    print(details.id);
    print(details.clientX);
    print(details.clientY);
  },
)
```

Une sortie possible est la suivante.

```text
click
save-button
425
280
```

### Propriétés fréquemment utilisées de EventDetails

| Propriété | Description |
|---|---|
| `type` | Type de l'événement qui s'est produit. |
| `id` | Identifiant de l'élément auquel l'écouteur d'événement est attaché. |
| `target` | Cible sur laquelle l'événement a commencé. |
| `currentTarget` | Cible à laquelle l'écouteur d'événement est attaché. |
| `value` | Valeur actuelle du champ de saisie cible. |
| `checked` | État coché de l'élément cible. |
| `key` | Valeur de la touche pressée sur le clavier. |
| `code` | Code de la touche physique sur le clavier. |
| `clientX` | Coordonnée horizontale par rapport à la zone d'affichage. |
| `clientY` | Coordonnée verticale par rapport à la zone d'affichage. |
| `pageX` | Coordonnée horizontale par rapport au document. |
| `pageY` | Coordonnée verticale par rapport au document. |
| `button` | Bouton de la souris concerné. |
| `ctrlKey` | Indique si la touche Ctrl est maintenue enfoncée. |
| `shiftKey` | Indique si la touche Shift est maintenue enfoncée. |
| `altKey` | Indique si la touche Alt est maintenue enfoncée. |
| `timeStamp` | Horodatage du moment où l'événement s'est produit. |

Tous les événements ne fournissent pas toutes les propriétés. Par exemple, un événement clavier peut ne pas contenir de coordonnées de souris. C'est pourquoi de nombreuses propriétés sont définies comme nullables.

[Voir le code source | EventDetails et EventCallback](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/event_details.dart)

## 7. Différence entre Target et CurrentTarget

Dans les structures Block imbriquées, il est important de bien comprendre les concepts de `target` et `currentTarget`.

Examinons l'exemple suivant.

```dart
Block.button(
  id: 'save-button',
  contents: [
    Block.span(
      'Enregistrer',
      id: 'save-text',
    ),
  ],
  onClick: (details) {
    print(details.target.id);
    print(details.currentTarget.id);
  },
)
```

Dans cet exemple, un élément `span` se trouve à l'intérieur d'un bouton.

```text
button (save-button)
└── span (save-text)
```

Lorsque l'utilisateur clique directement sur le texte, la sortie suivante est obtenue.

```text
save-text
save-button
```

En effet, l'événement a commencé sur l'élément `span` et s'est propagé jusqu'à l'écouteur d'événement situé sur l'élément parent `button`.

| Propriété | Valeur |
|---|---|
| `details.target.id` | `save-text` |
| `details.currentTarget.id` | `save-button` |
| `details.id` | `save-button` |

La propagation d'un événement depuis l'élément d'origine vers ses éléments parents est appelée **Event Bubbling**.

### Lire les propriétés de l'élément cible

`target` et `currentTarget` sont des objets de type `EventTargetDetails`.

```dart
onClick: (details) {
  print(details.currentTarget.tag);
  print(details.currentTarget.text);
  print(details.currentTarget.className);
  print(details.currentTarget.disabled);
  print(details.currentTarget.clientWidth);
  print(details.currentTarget.clientHeight);
},
```

Tu peux également lire les propriétés du navigateur qui n'ont pas d'équivalent prêt à l'emploi avec la méthode `get<T>()`.

```dart
final title = details.currentTarget.get<String>('title');
```

Il est également possible d'accéder aux attributs de données personnalisés.

```dart
final bookId = details.currentTarget.get<String>(
  'dataset.bookId',
);
```

Cette expression lit la valeur de l'attribut `data-book-id` dans le HTML.

[MDN | Event.currentTarget](https://developer.mozilla.org/en-US/docs/Web/API/Event/currentTarget)

## 8. Événements de la souris

Les événements de la souris nous permettent de suivre les mouvements du curseur de l'utilisateur et les actions effectuées avec les boutons de la souris.

| Événement | Situation de déclenchement |
|---|---|
| `onClick` | Lorsque l'élément est cliqué |
| `onMouseEnter` | Lorsque la souris entre dans la zone de l'élément |
| `onMouseLeave` | Lorsque la souris quitte la zone de l'élément |
| `onMouseMove` | Lorsque la souris se déplace sur l'élément |
| `onMouseDown` | Lorsqu'un bouton de la souris est enfoncé |
| `onMouseUp` | Lorsqu'un bouton de la souris est relâché |
| `onMouseOver` | Lorsque la souris passe sur l'élément ou ses éléments enfants |
| `onMouseOut` | Lorsque la souris quitte la zone de la cible concernée |
| `onWheel` | Lorsque la molette de la souris est actionnée |

Créons maintenant un exemple qui détecte lorsque le curseur de la souris passe sur un bouton.

```dart
Page(
  path: '/',
  builder: (data) => [
    Block.button(
      text: 'Détails du livre',
      attributes: Attributes(
        onMouseEnter: HtmlOnMouseEnter((details) {
          State('info').setText('Afficher les détails du livre.');
        }),
        onMouseLeave: HtmlOnMouseLeave((details) {
          State('info').setText('');
        }),
      ),
    ),
    Block.p(
      '',
      id: 'info',
    ),
  ],
)
```

Lorsque la souris passe sur le bouton, la description s'affiche. Lorsqu'elle quitte le bouton, la description est retirée.

Ici, nous avons modifié uniquement le texte du composant ayant l'identifiant `info` en utilisant la classe `State`.

### Différence entre MouseEnter et MouseOver

L'événement `mouseenter` se déclenche lorsque l'on entre dans les limites d'un élément et ne se propage pas vers les éléments parents.

L'événement `mouseover`, en revanche, peut se propager. Passer d'un élément enfant à un autre peut provoquer la réexécution de l'écouteur sur l'élément parent.

Si tu souhaites détecter le survol d'une carte composée d'éléments imbriqués, il est généralement plus adapté d'utiliser `onMouseEnter` et `onMouseLeave`.

[MDN | Comparaison entre MouseEnter et MouseOver](https://developer.mozilla.org/en-US/docs/Web/API/Element/mouseenter_event)

## 9. Événements du clavier

En utilisant les événements du clavier, tu peux vérifier quelle touche l'utilisateur a pressée et si des touches modificatrices sont maintenues enfoncées.

```dart
Block.inputText(
  id: 'search',
  placeholder: 'Rechercher un livre',
  attributes: Attributes(
    onKeyDown: HtmlOnKeyDown((details) {
      if (details.key == 'Enter') {
        final query = details.value;

        print('Livre à rechercher : $query');
      }
    }),
  ),
)
```

Lorsque l'utilisateur appuie sur la touche Enter dans le champ de texte, nous pouvons lancer l'opération de recherche.

Nous pouvons aussi vérifier l'utilisation simultanée de plusieurs touches.

```dart
onKeyDown: HtmlOnKeyDown((details) {
  if (details.ctrlKey == true &&
      details.key?.toLowerCase() == 's') {
    details.preventDefault();

    print('Opération d\'enregistrement lancée.');
  }
}),
```

Dans cet exemple, lorsque l'utilisateur appuie sur les touches Ctrl + S, le comportement par défaut de l'événement arrivant à l'écouteur est bloqué et notre propre action est exécutée.

| Propriété | Rôle |
|---|---|
| `onKeyDown` | S'exécute lorsqu'une touche est enfoncée. |
| `onKeyUp` | S'exécute lorsqu'une touche est relâchée. |
| `details.key` | Donne la valeur produite par la touche. |
| `details.code` | Donne le code de la touche physique. |
| `details.repeat` | Indique que l'événement se répète car la touche est maintenue enfoncée. |

## 10. Événements de formulaire et de saisie

Dans les applications où nous recueillons des données auprès de l'utilisateur, parmi les événements que nous rencontrerons le plus fréquemment figurent `onInput`, `onChange` et `onSubmit`.

### OnInput

S'exécute lorsque la valeur du champ de saisie est modifiée par l'utilisateur.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Nom d\'utilisateur',
  onInput: (details) {
    print(details.value);
  },
)
```

Si l'utilisateur saisit successivement les caractères `D`, `a`, `r` et `t`, les sorties suivantes sont obtenues.

```text
D
Da
Dar
Dart
```

Cet événement peut être utilisé pour la recherche en direct, le compteur de caractères et la validation instantanée.

### OnChange

S'exécute lorsqu'une modification dans un champ de saisie est validée par le navigateur. Le moment où l'événement se produit dépend de l'élément HTML utilisé.

```dart
Block.inputText(
  placeholder: 'Adresse e-mail',
  onChange: (details) {
    print('Nouvelle valeur : ${details.value}');
  },
)
```

Dans les champs de texte, cela se produit généralement lorsque l'utilisateur modifie la valeur puis que le champ perd le focus.

### OnSubmit

S'exécute lorsqu'un formulaire est envoyé.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final username = State('username').getValue();

    print('Nom d\'utilisateur : $username');
  },
  contents: [
    Block.formLabel(
      'Nom d\'utilisateur',
      forId: 'username',
    ),
    Block.inputText(
      id: 'username',
      isRequired: true,
    ),
    Block.submit('Envoyer'),
  ],
)
```

En utilisant `preventDefault()`, nous avons empêché le comportement d'envoi de formulaire par défaut du navigateur. Ainsi, nous pouvons traiter les données du formulaire dans notre code Dart.

## 11. Contrôler le comportement des événements

La classe `EventDetails` propose trois méthodes importantes pour contrôler les comportements par défaut et les modes de propagation des événements.

### preventDefault()

Empêche le comportement par défaut exécuté par le navigateur pour un événement annulable.

```dart
details.preventDefault();
```

Par exemple, elle peut être utilisée pour empêcher l'envoi HTTP standard d'un formulaire.

### stopPropagation()

Arrête la propagation de l'événement vers les autres éléments.

```dart
Block(
  tag: 'div',
  onClick: (details) {
    print('Zone externe cliquée.');
  },
  contents: [
    Block.button(
      text: 'Supprimer',
      onClick: (details) {
        details.stopPropagation();

        print('Bouton supprimer cliqué.');
      },
    ),
  ],
)
```

Lorsque l'utilisateur clique sur le bouton supprimer, seul le message suivant s'affiche.

```text
Bouton supprimer cliqué.
```

Si `stopPropagation()` n'avait pas été utilisé, l'événement de clic aurait également atteint l'écouteur de l'élément parent.

### stopImmediatePropagation()

Arrête la propagation de l'événement et empêche l'exécution des autres écouteurs d'événements qui n'ont pas encore été exécutés sur la même cible.

```dart
details.stopImmediatePropagation();
```

| Méthode | Bloque le comportement par défaut | Arrête la propagation |
|---|---|---|
| `preventDefault()` | Oui, si l'événement est annulable | Non |
| `stopPropagation()` | Non | Oui |
| `stopImmediatePropagation()` | Non | Oui |

Pour plus d'informations, tu peux consulter les documentations correspondantes du navigateur.

- [MDN | preventDefault](https://developer.mozilla.org/en-US/docs/Web/API/Event/preventDefault)
- [MDN | stopPropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopPropagation)
- [MDN | stopImmediatePropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopImmediatePropagation)

## 12. Modifier les attributs à l'exécution

Après la création d'un Block, tu peux utiliser la classe `State` pour lire ou modifier ses attributs.

Définissons d'abord un bouton.

```dart
Block.button(
  id: 'save-button',
  text: 'Enregistrer',
  disabled: true,
)
```

### Lire les attributs actuels

```dart
final attributes = State('save-button').getAttributes();

print(attributes);
```

Nous pouvons vérifier si un attribut spécifique est présent.

```dart
final isDisabled = State('save-button')
    .getAttributes()
    .containsKey('disabled');

print(isDisabled);
```

En HTML, la présence d'attributs booléens comme `disabled` indique que la fonctionnalité correspondante est active.

C'est pourquoi, lors de la vérification de l'attribut `disabled`, il convient d'examiner si l'attribut est présent.

### Mettre à jour les attributs

```dart
State('save-button').setAttributes(
  Attributes(
    disabled: .no,
    title: HtmlTitle('Tu peux maintenant enregistrer.'),
  ),
);
```

Il existe également une méthode plus courte pour modifier l'état d'activation du bouton.

```dart
State('save-button').setEnabled(true);
```

### Mettre à jour les événements

Tu peux modifier à l'exécution les écouteurs d'événements présents sur un Block.

```dart
State('save-button').setEvents({
  'click': (details) {
    print('Nouvelle action de clic exécutée.');
  },
  'mouseenter': (details) {
    print('La souris est sur le bouton.');
  },
});
```

`setEvents()` remplace l'ensemble d'événements existant par le nouvel ensemble d'événements fourni.

Pour supprimer tous les écouteurs d'événements, tu peux envoyer une collection vide.

```dart
State('save-button').setEvents({});
```

Les méthodes `State` utilisées dans ces opérations fonctionnent avec les éléments dans le navigateur. Par conséquent, le Block concerné doit avoir été créé et être accessible.

[Voir le code source | Opérations State](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)

## 13. Exemple pratique : Bouton favori

Rassemblons maintenant les fonctionnalités que nous avons apprises pour créer une interface permettant de basculer l'état favori d'un livre.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Çalıkuşu'),

      Block.button(
        id: 'favorite',
        text: 'Favori',
        attributes: Attributes(
          ariaPressed: .falseValue,

          dataAttributes: {
            'book-id': HtmlDataValue.text('42'),
          },

          onMouseEnter: HtmlOnMouseEnter((details) {
            State('hint').setText(
              'Clique pour modifier l\'état de favori.',
            );
          }),

          onMouseLeave: HtmlOnMouseLeave((details) {
            State('hint').setText('');
          }),

          onClick: HtmlOnClick((details) {
            final button = State('favorite');
            final attributes = button.getAttributes();

            final selected =
                attributes['aria-pressed'] == 'true';

            button.setAttributes(
              Attributes(
                ariaPressed: HtmlAriaPressed.fromBool(
                  !selected,
                ),
              ),
            );

            State('result').setText(
              selected
                  ? 'Retiré des favoris.'
                  : 'Ajouté aux favoris.',
            );
          }),
        ),
      ),

      Block.p('', id: 'hint'),

      Block.p(
        'Pas encore sélectionné.',
        id: 'result',
      ),
    ],
  ),
];
```

Examinons les opérations que nous avons effectuées dans cette application.

1. Nous avons attaché un numéro de livre au bouton avec `dataAttributes`.
2. Nous avons défini l'état initial du bouton avec `ariaPressed`.
3. Nous avons détecté lorsque le curseur de la souris passe sur le bouton avec `onMouseEnter`.
4. Nous avons retiré le texte d'explication avec `onMouseLeave`.
5. Nous avons capturé l'action de clic de l'utilisateur avec `onClick`.
6. Nous avons lu l'état favori actuel avec `getAttributes()`.
7. Nous avons modifié l'état du bouton avec `setAttributes()`.
8. Nous avons informé l'utilisateur du résultat de l'opération avec `setText()`.

L'attribut `aria-pressed` est utilisé pour signaler aux technologies d'assistance l'état des boutons à bascule.

Dans cet exemple, l'information de favori est conservée uniquement sur l'interface actuelle. Si tu souhaites que l'information soit persistante, tu dois utiliser un système de stockage ou un service serveur.

[MDN | Attribut aria-pressed](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-pressed)

## 14. Comment fonctionnent les événements en arrière-plan ?

Tu te demandes peut-être comment les fonctions Dart que nous définissons dans Tutisella! sont transférées vers le document HTML.

Examinons le Block suivant.

```dart
Block.button(
  id: 'example',
  text: 'Cliquer',
  onClick: (details) {
    print('Cliqué.');
  },
)
```

Lorsque le serveur convertit ce composant au format HTML, il génère une sortie similaire à celle-ci.

```html
<button
  id="example"
  type="button"
  data-tutisella-id="0"
>
  Cliquer
</button>
```

Tu peux remarquer qu'il n'y a pas d'attribut `onclick` dans le HTML.

Tutisella! stocke les fonctions d'événements dans une collection séparée des attributs HTML.

La propriété `events` présente dans la classe `Attributes` fonctionne essentiellement selon la logique suivante.

```dart
Map<String, EventCallback> get events => {
  if (onClick != null)
    'click': onClick!.callback,

  if (onMouseEnter != null)
    'mouseenter': onMouseEnter!.callback,

  if (onMouseLeave != null)
    'mouseleave': onMouseLeave!.callback,
};
```

Lorsque le JavaScript côté client s'exécute, Tutisella! évalue l'arbre des Block, trouve les éléments HTML correspondants et attache les écouteurs d'événements à l'aide du mécanisme `addEventListener()` du navigateur.

Nous pouvons simplifier et représenter ce processus de la manière suivante.

```text
Attributes
    │
    ├── toMap()
    │     └── Attributs HTML
    │
    └── events
          └── Fonctions d'événements Dart
                    │
                    ▼
           Le client démarre
                    │
                    ▼
        L'élément HTML est trouvé
         via data-tutisella-id
                    │
                    ▼
            addEventListener()
                    │
                    ▼
           Action utilisateur
                    │
                    ▼
         EventDetails est créé
                    │
                    ▼
       La fonction Dart s'exécute
```

Lorsque l'interface est réévaluée, Tutisella! vérifie également les liaisons d'événements existantes. Il met à jour les fonctions des écouteurs toujours utilisés et supprime les liaisons qui ne sont plus utilisées.

Ce mécanisme évite qu'un même événement soit inutilement attaché plusieurs fois lors des mises à jour de l'interface.

- [Voir le code source | Génération des attributs HTML](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/html_attribute_value.dart)
- [Voir le code source | Génération de la collection d'événements](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/attributes/attributes.dart#L1016-L1131)
- [Voir le code source | Liaison des événements aux éléments HTML](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/state/reactive_web.dart#L168-L297)

## Résumé

Dans Tutisella!, la structure, l'apparence, les attributs et les interactions utilisateur d'un composant sont gérés à travers différentes classes liées entre elles.

| Classe | Responsabilité |
|---|---|
| `Block` | Structure et contenu du composant |
| `Decoration` | Propriétés CSS du composant |
| `Attributes` | Attributs HTML et définitions d'événements |
| `EventDetails` | Informations relatives à l'événement qui s'est produit |
| `EventTargetDetails` | Propriétés de la cible associée à l'événement |
| `State` | Lecture et mise à jour du composant à l'exécution |

En utilisant ces structures ensemble, tu peux développer des composants qui réagissent aux interactions utilisateur, peuvent mettre à jour leur propre état et tirent parti des fonctionnalités du navigateur.

# Toast, Modal et Dialog

Vous n'avez pas besoin de perturber la mise en page pour afficher le résultat d'une action à l'utilisateur, ouvrir un menu d'options depuis le bas ou afficher une fenêtre de confirmation au centre de la page. Tutisella! les propose sous forme de couches flottantes au-dessus de la page.

| Outil | Quand l'utiliser ? |
|---|---|
| `showToast` | Pour afficher une courte information, une notification de succès ou d'erreur. |
| `showModal` | Pour afficher une liste de boutons ou d'actions qui s'ouvre depuis le bas de l'écran. |
| `showDialog` | Pour ouvrir une fenêtre de confirmation ou d'information avec un contenu personnalisé au centre de l'écran. |

Ces trois structures ne disparaissent pas lorsque `setState()` est appelé et conservent leur place sur la page actuelle. Vous pouvez également attribuer un `id` aux blocs internes pour les mettre à jour avec `State`.

## 1. Notifications Toast

Pour les messages rapides, vous pouvez utiliser les fonctions d'aide prêtes à l'emploi.

```dart
.button(
  text: 'Enregistrer',
  onClick: (details) {
    showSuccessToast('Modifications enregistrées.');
  },
)
```

Il existe quatre types de notifications prêtes à l'emploi. Chacune apparaît avec une bande colorée sur son bord gauche.

| Fonction | Couleur | Utilisation |
|---|---|---|
| `showSuccessToast` | Vert | Opération réussie |
| `showErrorToast` | Rouge | Cas d'erreur |
| `showWarningToast` | Orange | Avertissement |
| `showInfoToast` | Bleu | Information générale |

Toutes acceptent les paramètres `position` et `duration`.

```dart
showErrorToast(
  'Connexion impossible.',
  position: .topRight,
  duration: Duration(seconds: 3),
);
```

### Toast avec contenu personnalisé

Utilisez `showToast` pour afficher n'importe quel `Block` à la place du texte ou pour gérer tous les réglages.

```dart
showToast(
  content: .row(
    gap: .px(8),
    contents: [
      .p('Fichier envoyé.'),
      .button(
        text: 'Annuler',
        onClick: (details) {
          print('Action annulée.');
        },
      ),
    ],
  ),
  position: .bottomRight,
  duration: Duration(seconds: 6),
);
```

| Paramètre | Par défaut | Description |
|---|---|---|
| `content` | obligatoire | Bloc qui apparaîtra à l'intérieur de la notification. |
| `position` | `bottomCenter` | Position à l'écran. |
| `duration` | 5 secondes | Durée avant fermeture automatique. |
| `animationDuration` | 400 ms | Durée d'ouverture et de fermeture. |
| `autoDismiss` | `true` | Doit-elle se fermer automatiquement à l'expiration du délai ? |
| `swipeToDismiss` | `true` | Peut-on la fermer en glissant sur le côté ? |
| `pauseOnHover` | `true` | Le minuteur doit-il se mettre en pause au survol de la souris ? |
| `showCloseButton` | `true` | Le bouton de fermeture doit-il apparaître à droite ? |
| `decoration` | `null` | Propriétés CSS supplémentaires de la boîte de notification. |
| `onTap` | `null` | S'exécute lorsque l'on clique sur la notification. |
| `onClose` | `null` | S'exécute lorsque la notification est complètement fermée. |

### Positions des notifications (ToastPosition)

| Valeur | Position |
|---|---|
| `ToastPosition.topLeft` | En haut à gauche |
| `ToastPosition.topCenter` | En haut au centre |
| `ToastPosition.topRight` | En haut à droite |
| `ToastPosition.bottomLeft` | En bas à gauche |
| `ToastPosition.bottomCenter` | En bas au centre |
| `ToastPosition.bottomRight` | En bas à droite |

### Fermer une notification par le code

`showToast` et les fonctions d'aide prêtes à l'emploi renvoient l'identifiant de la notification (`String?`). Avec cet identifiant, vous pouvez fermer la notification à tout moment.

```dart
final toastId = showInfoToast(
  'Chargement...',
  duration: Duration(seconds: 30),
);

removeToast(toastId);
```

Pour fermer toutes les notifications de la page en une seule fois, utilisez `removeAllToasts()`.

## 2. Modal (Menu inférieur)

`showModal` est un menu d'options qui s'ouvre en glissant vers le haut depuis le bas de l'écran. Il est particulièrement adapté aux listes d'actions.

```dart
.button(
  text: 'Actions',
  onClick: (details) async {
    final secim = await showModal(
      title: 'Actions sur le fichier',
      buttons: [
        modalButton(
          'Modifier',
          result: 'edit',
        ),
        modalButton(
          'Supprimer',
          result: 'delete',
          decoration: Decoration(color: Color(0xEF4444)),
        ),
      ],
    );
    if (secim == 'delete') {
      showWarningToast('Suppression sélectionnée.');
    }
  },
)
```

`showModal` renvoie un `Future`. La valeur `result` du bouton sur lequel l'utilisateur appuie est renvoyée. Si l'utilisateur ferme le menu en cliquant à l'extérieur ou avec la touche `Esc`, `null` est renvoyé.

### modalButton

`modalButton` crée un bouton prêt à l'emploi adapté au modal. Lorsqu'on clique dessus, il ferme le modal avec la valeur `result` et exécute la fonction `onTap` si elle est définie.

| Paramètre | Type | Description |
|---|---|---|
| `text` | `String` | Texte du bouton. Obligatoire. |
| `icon` | `Block?` | Icône ou bloc affiché à gauche du texte. |
| `decoration` | `Decoration?` | Réglages d'apparence supplémentaires. |
| `onTap` | `Function?` | Action supplémentaire exécutée au clic. |
| `result` | `dynamic` | Valeur de retour de `showModal`. |

### Paramètres de showModal

| Paramètre | Par défaut | Description |
|---|---|---|
| `title` | obligatoire | Titre affiché en haut du menu. |
| `buttons` | obligatoire | Liste de blocs à afficher dans le menu. |
| `decoration` | `null` | Propriétés CSS supplémentaires du corps du menu. |
| `titleDecoration` | `null` | Propriétés CSS supplémentaires du texte de titre. |
| `maxHeight` | `70` | Hauteur maximale du menu (pourcentage de l'écran, entre 10 et 100). |
| `dismissible` | `true` | Doit-il se fermer en cliquant sur l'arrière-plan ? |
| `closeOnEscape` | `true` | Doit-il se fermer avec la touche `Esc` ? |
| `animationDuration` | 300 ms | Durée d'ouverture et de fermeture. |

Si vous utilisez votre propre bouton personnalisé, vous pouvez appeler `closeModal(deger)` pour fermer le modal.

```dart
closeModal('ok');
```

## 3. Dialog (Fenêtre centrale)

`showDialog` est une fenêtre à contenu libre qui s'ouvre au centre de la page. Elle sert à demander une confirmation, afficher un avertissement ou contenir un formulaire.

```dart
.button(
  text: 'Supprimer le compte',
  onClick: (details) async {
    final onay = await showDialog(
      label: 'Confirmation de suppression',
      content: .column(
        gap: .px(16),
        decoration: Decoration(
          width: .px(320),
        ),
        contents: [
          .h3('Êtes-vous sûr ?'),
          .p('Cette action est irréversible.'),
          .row(
            gap: .px(8),
            contents: [
              .button(
                text: 'Annuler',
                onClick: (details) => closeDialog(false),
              ),
              .button(
                text: 'Oui, supprimer',
                decoration: Decoration(backgroundColor: Color(0xEF4444)),
                onClick: (details) => closeDialog(true),
              ),
            ],
          ),
        ],
      ),
    );
    if (onay == true) {
      showSuccessToast('Compte supprimé.');
    }
  },
)
```

`showDialog` renvoie également un `Future`. La valeur envoyée via `closeDialog(deger)` est reçue comme résultat de `await showDialog(...)`. Si l'utilisateur ferme la fenêtre lui-même, `null` est renvoyé.

### Paramètres de showDialog

| Paramètre | Par défaut | Description |
|---|---|---|
| `content` | obligatoire | Bloc qui apparaîtra à l'intérieur de la fenêtre. |
| `dismissible` | `true` | Doit-elle se fermer en cliquant sur l'arrière-plan ? |
| `closeOnEscape` | `true` | Doit-elle se fermer avec la touche `Esc` ? |
| `animationDuration` | 200 ms | Durée d'ouverture et de fermeture. |
| `label` | `'Dialog'` | Étiquette d'accessibilité pour les lecteurs d'écran. |

> Lorsqu'un Modal ou un Dialog est ouvert, le défilement de la page en arrière-plan est automatiquement verrouillé. Le verrouillage est levé lorsque la fenêtre se ferme.

## 4. Style commun avec le thème

Vous pouvez définir en un seul endroit le style par défaut de toutes les notifications, tous les modaux et tous les dialogues via `TutisellaTheme`.

```dart
final theme = TutisellaTheme(
  toast: Decoration(
    borderRadius: .px(14),
  ),
  modal: Decoration(
    backgroundColor: Color(0x141414),
  ),
  dialog: Decoration(
    borderRadius: .px(16),
    padding: .px(24),
  ),
);
```

## 5. Réduction des animations et transitions de page

- Si le réglage de réduction des animations est activé dans le système d'exploitation de l'utilisateur, les animations d'ouverture de Modal et de Dialog s'exécutent avec une durée nulle.
- Lorsqu'on navigue vers une autre page avec `Navigator`, toutes les fenêtres Toast, Modal et Dialog ouvertes sont automatiquement fermées.

## 6. Serveur et client

Ces fenêtres et notifications fonctionnent uniquement dans le navigateur.

- Si `showToast`, `showModal` et `showDialog` sont appelés côté serveur, un journal d'avertissement est écrit et `null` est renvoyé.
- `removeToast`, `removeAllToasts`, `closeModal` et `closeDialog` ne font rien sur le serveur.

C'est pourquoi vous ne devez utiliser ces fonctions que dans des événements côté navigateur comme un clic, l'envoi d'un formulaire ou `pageStarted`.

## 7. Erreurs fréquentes

**J'ai appelé `showDialog` ou `showModal`, mais la ligne suivante s'est exécutée avant la fermeture de la fenêtre.**
Pour attendre le résultat, vous devez ajouter `await` devant l'appel et `async` devant la fonction d'événement.

**Au lieu du bouton de fermeture dans `showToast`, l'événement de clic sur toute la notification s'est aussi déclenché.**
Le bouton de fermeture intégré arrête lui-même la propagation de l'événement. Si vous avez placé votre propre bouton dans `content` et que `onTap` est défini, appelez `details.stopPropagation()` dans votre bouton.

**Je ne veux pas que la fenêtre se ferme lorsque l'utilisateur clique en dehors.**
Dans une fenêtre de confirmation obligatoire, passez `dismissible: false` et `closeOnEscape: false`. Gérez la fermeture uniquement via vos propres boutons avec `closeDialog(...)` ou `closeModal(...)`.

**Je l'ai appelé dans `builder`, mais rien ne s'est affiché.**
`builder` s'exécute sur le serveur et pendant le rendu. Pour afficher une notification ou une fenêtre, utilisez les fonctions d'événement ou le cycle de vie `pageStarted`.

## Résumé

| Besoin | Utiliser |
|---|---|
| Notification d'état rapide | `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Notification personnalisable | `showToast`, `removeToast`, `removeAllToasts` |
| Menu d'options depuis le bas | `showModal`, `modalButton`, `closeModal` |
| Fenêtre personnalisée au centre | `showDialog`, `closeDialog` |
| Appliquer un style global avec le thème | `TutisellaTheme(toast: ..., modal: ..., dialog: ...)` |

# Sélecteurs

Vous n'avez pas besoin de concevoir une fenêtre à partir de zéro pour demander à l'utilisateur une couleur, une date, une heure, une durée, un nombre, une sélection dans une liste ou un fichier. Tutisella! propose des sélecteurs prêts à l'emploi qui s'ouvrent via un simple appel de fonction pour tous ces choix.

Chaque sélecteur retourne un `Future`. Lorsque l'utilisateur confirme son choix, la valeur sélectionnée est renvoyée ; s'il annule ou ferme la fenêtre, `null` est retourné.

## 1. Liste des sélecteurs

| Catégorie | Fonction | Type retourné |
|---|---|---|
| Couleur | `showColorPicker` | `Color?` |
| Date | `showDatePicker` | `DateTime?` |
| Plage de dates | `showDateRangePicker` | `DateTimeRange?` |
| Date et heure | `showDateTimePicker` | `DateTime?` |
| Heure | `showTimePicker` | `TimeOfDay?` |
| Durée | `showDurationPicker` | `Duration?` |
| Nombre | `showNumberPicker` | `num?` |
| Élément unique | `showItemPicker<T>` | `T?` |
| Éléments multiples | `showMultiItemPicker<T>` | `List<T>?` |
| Fichier unique | `showFilePicker` | `PickedFile?` |
| Fichiers multiples | `showFilesPicker` | `List<PickedFile>?` |
| Image | `showImagePicker` | `PickedFile?` |

> Tous les sélecteurs s'attendent avec `await`. Vous devez donc les appeler dans une fonction d'événement `async`.

## 2. Sélecteur de couleur

`showColorPicker` permet à l'utilisateur de choisir une couleur depuis une palette ou des canaux de couleur.

```dart
.button(
  text: 'Choisir une couleur',
  onClick: (details) async {
    final color = await showColorPicker(
      initialColor: Colors.turquoise,
      enableAlpha: true,
    );
    if (color != null) {
      State('preview').setDecoration(
        Decoration(backgroundColor: color),
      );
    }
  },
)
```

| Paramètre | Par défaut | Description |
|---|---|---|
| `initialColor` | `null` | Couleur initiale. |
| `enableAlpha` | `true` | Affiche le réglage de transparence (alpha). |

## 3. Sélecteurs de date, de plage de dates et d'heure

### Sélecteur de date

`firstDate` et `lastDate` sont obligatoires. Ils délimitent la plage de dates sélectionnables.

```dart
final date = await showDatePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
);
```

Pour désactiver certains jours, vous pouvez utiliser `selectableDayPredicate`. Par exemple, pour bloquer les week-ends :

```dart
final workDay = await showDatePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  selectableDayPredicate: (day) {
    return day.weekday != DateTime.saturday && day.weekday != DateTime.sunday;
  },
);
```

### Sélecteur de plage de dates

Pour sélectionner un intervalle entre deux dates, utilisez `showDateRangePicker`. La valeur de retour est de type `DateTimeRange`.

```dart
final range = await showDateRangePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
);
if (range != null) {
  print('${range.start} - ${range.end}');
  print('Total de jours : ${range.duration.inDays}');
}
```

### Sélecteur de date et d'heure

Pour récupérer à la fois le jour et l'heure dans une même fenêtre, utilisez `showDateTimePicker`.

```dart
final dateTime = await showDateTimePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  use24HourFormat: true,
);
```

### Sélecteur d'heure

Pour récupérer uniquement l'heure et les minutes, utilisez `showTimePicker`. La valeur de retour est de type `TimeOfDay`.

```dart
final time = await showTimePicker(
  initialTime: TimeOfDay(hour: 9, minute: 30),
  use24HourFormat: true,
);
if (time != null) {
  print(time.format());
}
```

Avec `TimeOfDay`, vous pouvez accéder à l'heure (`hour`), aux minutes (`minute`), au total en minutes (`totalMinutes`) et au texte formaté (`format(use24HourFormat: true)`). `TimeOfDay.now()` donne l'heure actuelle.

## 4. Sélecteurs de durée, de nombre et de liste

### Sélecteur de durée

Pour récupérer une durée en heures, minutes ou secondes, utilisez `showDurationPicker`.

```dart
final duration = await showDurationPicker(
  initialDuration: Duration(minutes: 15),
  maxHours: 24,
);
```

### Sélecteur de nombre

Pour choisir un nombre dans un intervalle donné avec un pas défini, utilisez `showNumberPicker`.

```dart
final count = await showNumberPicker(
  title: 'Choisir la quantité',
  initialValue: 1,
  min: 1,
  max: 20,
  step: 1,
);
```

### Sélecteurs d'élément unique et multiple

Pour sélectionner un seul élément dans n'importe quelle liste, utilisez `showItemPicker`, et pour sélectionner plusieurs éléments, utilisez `showMultiItemPicker`.

```dart
final city = await showItemPicker<String>(
  title: 'Choisir une ville',
  items: ['Istanbul', 'Ankara', 'Izmir', 'Bursa'],
  initialValue: 'Istanbul',
  searchable: true,
);
```

Si vous utilisez vos propres classes dans la liste, vous pouvez définir leur affichage à l'écran avec `labelBuilder`.

```dart
final selectedTags = await showMultiItemPicker<String>(
  title: 'Étiquettes',
  items: ['Dart', 'Web', 'Serveur', 'Jeu'],
  initialValues: ['Dart'],
  searchable: true,
  labelBuilder: (item) => '#$item',
);
```

Lorsque `searchable: true` est défini, un champ de recherche s'affiche au-dessus de la liste.

## 5. Sélecteurs de fichiers et d'images

Trois fonctions permettent de sélectionner des fichiers depuis le navigateur. Elles retournent le fichier sélectionné sous forme d'objets `PickedFile` lisibles directement en mémoire.

```dart
final file = await showFilePicker(
  allowedExtensions: ['pdf', 'txt'],
  maxFileSize: 5 * 1024 * 1024,
);
if (file != null) {
  final bytes = await file.readBytes();
  print('${file.name} (${bytes.length} octets)');
}
```

Pour sélectionner plusieurs fichiers, utilisez `showFilesPicker`.

```dart
final files = await showFilesPicker(
  allowedExtensions: ['png', 'jpg'],
  maxFiles: 5,
  maxFileSize: 2 * 1024 * 1024,
);
```

Pour accepter uniquement des fichiers image, `showImagePicker` est disponible.

```dart
final image = await showImagePicker(
  maxFileSize: 4 * 1024 * 1024,
);
```

### Propriétés de PickedFile

| Membre | Type | Description |
|---|---|---|
| `name` | `String` | Nom du fichier. |
| `mimeType` | `String` | Type de fichier signalé par le navigateur. |
| `size` | `int` | Taille du fichier en octets. |
| `extension` | `String` | Extension du fichier (en minuscules). |
| `readBytes()` | `Future<Uint8List>` | Lit le contenu du fichier sous forme de tableau d'octets. |

> `showFilePicker`, `showFilesPicker` et `showImagePicker` lisent uniquement le fichier depuis l'appareil de l'utilisateur. Pour le téléverser sur le serveur, utilisez la fonction `pickFile` dans la section [Téléversement de fichiers](/docs/file-upload).

Si l'extension du fichier ne figure pas dans la liste autorisée, si sa taille dépasse `maxFileSize` ou si plus de fichiers que `maxFiles` sont sélectionnés, un journal d'avertissement est écrit et le résultat retourné est `null`.

## 6. Personnalisation : Thème, textes et paramètres

Tous les sélecteurs, à l'exception des sélecteurs de fichiers, acceptent les paramètres `dismissible`, `theme`, `texts` et `settings`.

### Configuration spécifique à un appel

```dart
final date = await showDatePicker(
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
  dismissible: false,
  theme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 16,
  ),
  texts: PickerTexts(
    title: 'Date de naissance',
    cancel: 'Annuler',
    confirm: 'Choisir',
  ),
  settings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
  ),
);
```

### Appliquer à toute la page avec le thème

Au lieu de répéter les mêmes réglages d'apparence et de langue pour chaque sélecteur, vous pouvez les placer dans `TutisellaTheme`.

```dart
final appTheme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    backgroundColor: Color(0x141414),
    textColor: Color(0xFAFAFA),
  ),
  pickerTexts: PickerTexts(
    cancel: 'Annuler',
    confirm: 'OK',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    dateFormat: .dayMonthYear,
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| Classe | Utilité |
|---|---|
| `PickerTheme` | Couleurs, police, dimensions, arrondis des angles et règles `styles` supplémentaires. |
| `PickerTexts` | Traductions de `title`, `cancel`, `confirm`, `months`, `weekdays` et `messages`. |
| `PickerSettings` | `language`, `dateFormat`, `mondayFirst`, `use24HourFormat`, `dismissible`. |

Si le paramètre `language` commence par `'tr'` (ou si la langue HTML de la page est le turc), le lundi est sélectionné par défaut comme premier jour de la semaine.

## 7. Serveur et client

Les sélecteurs fonctionnent uniquement dans le navigateur. Lorsqu'ils sont appelés côté serveur, ils écrivent un journal d'avertissement et retournent `null`.

Utilisez donc les sélecteurs uniquement dans les fonctions d'événement ou dans le cycle de vie client.

## 8. Erreurs fréquentes

**J'ai sélectionné un fichier mais `showFilePicker` a retourné `null`.**
Le fichier sélectionné ne figure peut-être pas dans la liste `allowedExtensions` ou dépasse la limite `maxFileSize`. De plus, `null` est également retourné si l'utilisateur annule la fenêtre.

**Les éléments de ma liste de classes personnalisées ne s'affichent pas correctement.**
Passez `labelBuilder` dans `showItemPicker` ou `showMultiItemPicker` pour indiquer quel texte afficher pour chaque élément.

**Je souhaite que le sélecteur ne se ferme pas lorsque l'utilisateur clique à l'extérieur.**
Définissez `dismissible: false`. Ainsi, l'utilisateur ne pourra fermer le sélecteur qu'avec les boutons Annuler ou Confirmer.

**Le sélecteur d'heure s'ouvre au format 12 heures.**
Définissez `use24HourFormat: true` ou configurez-le pour toute l'application via `PickerSettings`.

## Résumé

| Besoin | Utiliser |
|---|---|
| Sélection de couleur | `showColorPicker` |
| Sélection de date ou de plage | `showDatePicker`, `showDateRangePicker` |
| Sélection de date et d'heure | `showDateTimePicker`, `showTimePicker` |
| Sélection de durée et de nombre | `showDurationPicker`, `showNumberPicker` |
| Sélection dans une liste | `showItemPicker`, `showMultiItemPicker` |
| Lecture de fichier ou d'image depuis l'appareil | `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| Mise en forme commune de tous les sélecteurs | `pickerTheme`, `pickerTexts`, `pickerSettings` dans `TutisellaTheme` |

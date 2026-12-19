# Téléversement de fichiers

Recevoir une image, un document ou un autre fichier depuis l'appareil d'un utilisateur pour le stocker sur le serveur exige une attention particulière en matière de sécurité. La taille du fichier, son extension, qui peut le téléverser et qui peut le télécharger doivent impérativement être contrôlés.

Tutisella! divise le processus de téléversement de fichiers en deux parties.

| Partie | Où s'exécute-t-elle ? | Que fait-elle ? |
|---|---|---|
| `FileUpload` | Serveur | Applique les règles, vérifie les autorisations et stocke les fichiers sur le disque. |
| `pickFile()` | Client (navigateur) | Fait choisir un fichier à l'utilisateur, le téléverse sur le serveur et renvoie son adresse. |

> Si tu souhaites uniquement lire le fichier dans la mémoire du navigateur sans l'envoyer au serveur, utilise les fonctions `showFilePicker`, `showFilesPicker` et `showImagePicker` de la section [Sélecteurs](/docs/pickers).

## 1. Configuration de FileUpload sur le serveur

Pour activer le téléversement de fichiers, tu dois passer un objet `FileUpload` à `Tutisella().init()`.

```dart
import 'package:tutisella/tutisella.dart';

void main(List<String> arguments) {
  final uploads = FileUpload(
    directory: '.uploads',
    allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    maxFileSize: 5 * 1024 * 1024,
    onAuthorize: (request) {
      return true;
    },
    onApprove: (request, file) {
      return UploadApproval(
        access: .public,
        data: {'uploadedBy': 'guest'},
      );
    },
  );

  Tutisella().init(
    pages,
    fileUpload: uploads,
  );
}
```

Au démarrage du serveur, `uploads` est préparé automatiquement et ouvre l'adresse `POST /_tutisella/upload` pour le téléversement ainsi que `GET /_tutisella/files/<id>` pour le téléchargement.

> `FileUpload` doit uniquement se trouver dans le code serveur (`main`). Il ne doit pas être placé dans le code client où sont écrits les pages et les événements.

### Paramètres de FileUpload

| Paramètre | Par défaut | Description |
|---|---|---|
| `onAuthorize` | obligatoire | Détermine dès réception de la requête si le téléversement est autorisé ou non. |
| `onApprove` | obligatoire | Approuve ou rejette l'enregistrement permanent une fois le fichier lu temporairement. |
| `onAccess` | `null` | Contrôle l'autorisation de téléchargement pour les fichiers conditionnels (`conditional`). |
| `directory` | `'.uploads'` | Dossier dans lequel les fichiers seront stockés. |
| `origin` | `null` | Adresse d'origine attendue (`https://ornek.com`). Si vide, l'origine de la requête est utilisée. |
| `maxFileSize` | 20 Mo | Taille maximale en octets d'un seul fichier. |
| `maxTotalSize` | 1 Go | Limite totale en octets de l'ensemble des fichiers téléversés. |
| `maxFiles` | `10000` | Nombre maximal de fichiers pouvant être stockés. |
| `maxConcurrentUploads` | `4` | Nombre maximal de téléversements pouvant être traités simultanément. |
| `uploadTimeout` | 120 secondes | Délai d'expiration pour la requête de téléversement. |
| `allowedExtensions` | `[]` | Extensions autorisées. Si vide, toutes les extensions non bloquées sont acceptées. |
| `blockedExtensions` | `FileRules.defaultBlocked` | Liste des extensions interdites. |

Le chemin `directory` ne peut pas se trouver à l'intérieur ou au-dessus de `assets` ou des dossiers de fichiers publics. En cas de conflit, le serveur ne démarre pas.

## 2. Flux de sécurité en trois étapes

Chaque téléversement et chaque accès passe par trois contrôles.

### 1) onAuthorize

S'exécute dès que le navigateur envoie la requête de téléversement, avant même la lecture du corps du fichier. Tu peux y effectuer la vérification de session, de cookies ou d'en-têtes. Si tu renvoies `false`, la requête est immédiatement rejetée avec `403`.

```dart
onAuthorize: (request) {
  final token = request.headers['authorization'];
  return token != null && token.isNotEmpty;
},
```

### 2) onApprove

S'exécute une fois le fichier placé dans la zone temporaire. Tu reçois un objet `UploadCandidate`.

| Membre | Type | Description |
|---|---|---|
| `name` | `String` | Nom du fichier. |
| `size` | `int` | Taille du fichier en octets. |
| `mimeType` | `String` | Type détecté à partir du contenu du fichier. |
| `extension` | `String` | Extension en minuscules. |
| `read()` | `Stream<List<int>>` | Lit le contenu du fichier sous forme de flux. |

Renvoie `UploadApproval` pour approuver, ou `null` pour rejeter.

```dart
onApprove: (request, file) {
  if (!file.mimeType.startsWith('image/')) {
    return null;
  }
  return UploadApproval(
    access: .conditional,
    data: {'originalName': file.name},
  );
},
```

La table `data` dans `UploadApproval` est stockée en tant que métadonnées à côté du fichier.

### 3) onAccess

Effectue le contrôle d'accès lorsqu'un fichier est téléchargé ou affiché.

`UploadApproval` propose deux modes d'accès :

| Accès | Comportement |
|---|---|
| `FileAccess.public` | Toute personne connaissant l'adresse du fichier peut y accéder. |
| `FileAccess.conditional` | Mode par défaut. `onAccess` est appelé lors du téléchargement. |

> `UploadApproval` utilise `FileAccess.conditional` par défaut. Si tu veux que le fichier soit directement accessible à tous, indique `access: .public` ; sinon, définis impérativement `onAccess`. Si `onAccess` n'est pas défini, l'accès aux fichiers conditionnels est refusé.

```dart
onAccess: (request, file) {
  return file.data['owner'] == 'ali';
},
```

## 3. Règles de fichiers (FileRules)

`FileRules` fournit une protection intégrée pour les noms et extensions de fichiers.

- La liste `FileRules.defaultBlocked` bloque par défaut les fichiers exécutables et les paquets (`exe`, `apk`, `msi`, `bat`, `sh`, `ps1`, `jar`, `dll`, etc.).
- Le nom du fichier ne peut pas être vide, dépasser 200 caractères, se terminer par un point ni contenir `/` ou `\`.
- Tutisella! inspecte également les premiers octets du contenu du fichier pour rejeter les fichiers exécutables dissimulés.
- Pour les images (`png`, `jpeg`, `gif`, `webp`), il détermine lui-même le type de contenu réel à partir des octets du fichier.

## 4. Utilisation de pickFile() côté client

Pour que l'utilisateur choisisse un fichier depuis le navigateur et l'envoie au serveur, on appelle `pickFile()`.

```dart
String? uploadedUrl;

Page(
  path: '/',
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .button(
          text: 'Téléverser une image',
          onClick: (details) async {
            final url = await pickFile(
              allowedExtensions: ['png', 'jpg', 'webp'],
              maxFileSize: 5 * 1024 * 1024,
            );
            if (url == null) {
              showErrorToast('Impossible de téléverser le fichier.');
              return;
            }
            uploadedUrl = url;
            setState();
          },
        ),
        if (uploadedUrl != null)
          .image(uploadedUrl!, width: 240),
      ],
    ),
  ],
)
```

Lorsque le téléversement réussit, `pickFile()` renvoie une adresse au format `/_tutisella/files/<identifiant-32-caracteres>`. Si l'utilisateur annule la sélection, si une règle n'est pas respectée ou si le serveur refuse, elle renvoie `null`.

### Paramètres de pickFile

| Paramètre | Par défaut | Description |
|---|---|---|
| `allowedExtensions` | `[]` | Extensions autorisées dans le sélecteur de fichiers. |
| `blockedExtensions` | `FileRules.defaultBlocked` | Extensions qui ne peuvent pas être sélectionnées. |
| `maxFileSize` | `null` | Limite maximale en octets côté client. |
| `timeout` | 150 secondes | Délai d'expiration de la requête de téléversement. |

Les vérifications `allowedExtensions` et `maxFileSize` côté client offrent un retour rapide à l'utilisateur. La véritable limite de sécurité reste toujours la configuration `FileUpload` sur le serveur.

## 5. Gérer les fichiers téléversés sur le serveur

Via l'objet `FileUpload`, tu peux lire, créer ou supprimer les fichiers enregistrés sur le serveur.

```dart
final file = uploads.get(url);
if (file != null) {
  print('${file.name} - ${file.size} octets');
}
```

### Propriétés de UploadedFile

| Membre | Type | Description |
|---|---|---|
| `id` | `String` | Identifiant unique de 32 caractères. |
| `url` | `String` | Adresse d'accès `/_tutisella/files/<id>`. |
| `name` | `String` | Nom original du fichier. |
| `extension` | `String` | Extension en minuscules. |
| `size` | `int` | Taille en octets. |
| `mimeType` | `String` | Type de contenu vérifié. |
| `createdAt` | `DateTime` | Date et heure de téléversement. |
| `access` | `FileAccess` | Type d'accès (`public` ou `conditional`). |
| `data` | `Map<String, dynamic>` | Métadonnées enregistrées dans `onApprove`. |

### Méthodes de gestion

La plupart des méthodes acceptent aussi bien l'`id` seul que l'`url` complète (`/ _tutisella/files/<id>`).

| Méthode | Description |
|---|---|
| `get(idOrUrl)` | Renvoie les informations du `UploadedFile` enregistré. |
| `getAll()` | Renvoie la liste de tous les fichiers. |
| `exists(idOrUrl)` | Vérifie si le fichier existe. |
| `getSize(idOrUrl)` | Donne la taille d'un fichier en octets. |
| `getTotalSize()` | Donne l'espace total utilisé en octets. |
| `getCount()` | Donne le nombre de fichiers enregistrés. |
| `openRead(idOrUrl)` | Ouvre le contenu du fichier sous forme de `Stream<List<int>>`. |
| `create(name:, bytes:, approval:)` | Enregistre directement un nouveau fichier depuis le serveur. |
| `remove(idOrUrl)` | Supprime le fichier du disque et des enregistrements. |
| `removeWhere(condition)` | Supprime les fichiers correspondant à la condition et renvoie le nombre supprimé. |
| `removeAll()` | Supprime tous les fichiers téléversés. |

Par exemple, pour nettoyer les fichiers de plus de 30 jours :

```dart
final sinir = DateTime.now().subtract(Duration(days: 30));
await uploads.removeWhere((file) => file.createdAt.isBefore(sinir));
```

## 6. Erreurs fréquentes

**Le fichier a été téléversé, mais j'obtiens `403` lorsque j'accède à l'image ou à l'adresse.**
`UploadApproval()` utilise `access: .conditional` par défaut. Si tu veux que le fichier soit accessible à tous, passe `access: .public` ; s'il doit être restreint, définis `onAccess` dans `FileUpload`.

**J'ai sélectionné un fichier avec `pickFile()`, mais il a renvoyé `null`.**
Cela peut provenir de l'une des raisons suivantes :
- L'utilisateur a annulé la boîte de dialogue de sélection.
- L'extension ne fait pas partie de `allowedExtensions` ou figure dans `blockedExtensions`.
- La taille dépasse la limite `maxFileSize`.
- `fileUpload` n'est pas défini sur le serveur, ou `onAuthorize` / `onApprove` a refusé.

**J'ai fourni à la fois `allowedExtensions` et `blockedExtensions`, et le sélecteur ne s'est pas ouvert.**
Si toutes les extensions que tu autorises figurent aussi dans la liste bloquée, aucun type ne reste sélectionnable et `pickFile()` renvoie immédiatement `null`.

**J'ai placé le dossier `.uploads` dans `assets/`, et le serveur n'a pas démarré.**
Pour des raisons de sécurité, le répertoire de téléversement ne peut pas entrer en conflit avec le dossier public `assets`. Utilise un nom de dossier distinct, tel que `.uploads`.

## Résumé

| Besoin | Utiliser |
|---|---|
| Activer le système de téléversement sur le serveur | `Tutisella().init(pages, fileUpload: FileUpload(...))` |
| Définir qui peut téléverser | `onAuthorize` |
| Inspecter le fichier et choisir le type d'accès | `onApprove` et `UploadApproval` |
| Accorder une autorisation de téléchargement conditionnelle | `onAccess` |
| Choisir et téléverser un fichier depuis le navigateur | `pickFile()` |
| Lire un fichier uniquement dans le navigateur | `showFilePicker()`, `showImagePicker()` |
| Lire ou supprimer des fichiers enregistrés | `get`, `openRead`, `remove`, `removeWhere` |
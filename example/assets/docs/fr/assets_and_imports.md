# Ressources et importations

Un site ne contient pas uniquement du code Dart ; les images, documents JSON, fichiers Markdown, polices de caractères et fichiers CSS/JS externes font également partie de l'application.

Tutisella! propose la classe `Assets` pour lire et publier les fichiers du projet, et la classe `Import` pour ajouter des ressources externes ou locales dans la section `head` de la page.

## 1. Publier des fichiers statiques (Assets.get)

Le dossier `assets/` à la racine du projet est automatiquement exposé à l'adresse `/assets/...` au démarrage du serveur.

```dart
Block.image(
  '/assets/images/logo.png',
  alt: 'Logo',
)
```

Si le nom du fichier contient des espaces ou des caractères spéciaux, tu peux utiliser l'assistant `Assets.get` pour encoder l'adresse en toute sécurité.

```dart
final url = Assets.get('images/image couverture.png');
```

Cet appel génère l'adresse `/assets/images/image%20couverture.png`.

## 2. Lire des fichiers et du JSON (`readFile` et `readJson`)

`Assets` fournit deux méthodes asynchrones pour lire les fichiers texte et JSON dans le dossier `assets/`.

```dart
final markdown = await Assets.readFile('docs/quick_started.md');
final items = await Assets.readJson('docs.json') as List;
```

| Méthode | Retour | Description |
|---|---|---|
| `Assets.get(path)` | `String` | Génère une adresse `/assets/...` sécurisée pour le chemin de fichier donné. |
| `Assets.readFile(path)` | `Future<String>` | Lit le fichier sous forme de texte. |
| `Assets.readJson(path)` | `Future<dynamic>` | Lit le fichier et le décode avec `jsonDecode`. |

> Pour des raisons de sécurité, les chemins contenant `..`, `.`, `\` ou `:` ne sont pas autorisés ; une erreur `ArgumentError` est levée si un chemin invalide est fourni.

### Différence de `Assets` entre serveur et client

`Assets.readFile` et `Assets.readJson` fonctionnent dans les deux environnements, mais utilisent des méthodes différentes en arrière-plan :

- **Côté serveur :** Lit directement le système de fichiers depuis le dossier `assets/` pour répondre. Lire les données dans `handle` avant le rendu de la page et les transmettre via `Server.getPage(..., data: ...)` est à la fois plus rapide et fournit un contenu prêt dès le premier HTML pour les moteurs de recherche.
- **Côté client (dans le navigateur) :** Télécharge le fichier en envoyant une requête `GET` (`fetch`) à l'adresse `/assets/...`.

Côté client, pour éviter de relancer un `fetch` à chaque rendu de la page, tu dois effectuer la lecture dans `initState` puis appeler `setState()`, ou envoyer les données directement depuis le serveur via `data` dans `handle`.

## 3. Ressources intégrées du paquet (`getTutisellaAsset`)

Pour accéder depuis le serveur au logo ou aux ressources intégrées fournies avec le paquet Tutisella!, on utilise `getTutisellaAsset`.

```dart
final path = await getTutisellaAsset('images/logo/tutisella-logo-4096x4096.svg');
```

Côté navigateur, ces fichiers intégrés sont servis avec le préfixe `/_tutisella/assets/...`. Par exemple, le logo par défaut est accessible à l'adresse `/_tutisella/assets/images/logo/tutisella-logo-4096x4096.svg`.

## 4. Ajouter des ressources à la page (`Import`)

Pour ajouter une Google Font, une police locale, du CSS externe, du JavaScript ou une icône à une page, tu peux utiliser la liste `imports` dans `Page`.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
    Import.localFont('PolicePerso', 'fonts/ozel.woff2', weight: 600),
    Import.css('/assets/styles/custom.css'),
    Import.js('/assets/scripts/analytics.js'),
    Import.favicon('/assets/favicon.ico'),
  ],
  builder: (_) => [
    .h1('Ressources personnalisées'),
  ],
)
```

| Constructeur | Description |
|---|---|
| `Import.googleFont(name, {weights})` | Charge une police via Google Fonts avec `display=swap`. |
| `Import.localFont(name, path, {weight, italic})` | Génère un `@font-face` pour un fichier de police local situé dans `assets/`. |
| `Import.css(url)` | Lie une feuille de style CSS externe ou locale à la page. |
| `Import.js(url, {defer = true})` | Lie un fichier JavaScript. Ajoute `defer` par défaut. |
| `Import.favicon(url)` | Ajoute une icône d'onglet personnalisée à la page. |

`Import.localFont` prend en deuxième paramètre le chemin du fichier relatif au dossier `assets/` (comme `fonts/ozel.woff2`) et génère automatiquement l'adresse avec `Assets.get`.

## 5. Erreurs fréquentes

**J'ai écrit `Assets.readFile('/assets/docs/a.md')`, mais le fichier est introuvable.**
`Assets.readFile` et `Assets.readJson` partent déjà de l'intérieur du dossier `assets/`. Tu dois écrire `'docs/a.md'` ou `'docs.json'` sans ajouter `/assets/` au début.

**L'appel à `Assets.readJson` s'exécute à nouveau à chaque clic dans le navigateur.**
Si tu places la lecture directement dans le corps de `builder`, une nouvelle requête réseau est envoyée à chaque `setState()`. Effectue la lecture côté serveur dans `handle` et passe-la via `data`, ou charge-la une seule fois dans `initState`.

**J'ai ajouté `Import.localFont`, mais la police ne s'affiche pas.**
`Import.localFont` ne fait que déclarer le fichier auprès de la page. Pour que le texte utilise cette police, tu dois également ajouter `fontFamily: .named('PolicePerso')` dans `TutisellaTheme` ou `Decoration`.

**J'ai placé une nouvelle image dans le dossier `assets/`, mais le serveur renvoie 404.**
Le dossier `assets/` doit exister au démarrage du serveur. Assure-toi que les nouveaux dossiers ajoutés sont bien reconnus et écris exactement le chemin après `assets/` en respectant la casse.

## Résumé

| Besoin | Utiliser |
|---|---|
| Générer l'adresse d'une image ou d'un média | `Assets.get('images/a.png')` |
| Lire un fichier texte ou Markdown | `await Assets.readFile('docs/giris.md')` |
| Lire des données JSON | `await Assets.readJson('data.json')` |
| Trouver le chemin d'une ressource intégrée au paquet | `await getTutisellaAsset('...')` |
| Charger des Google Fonts | `Import.googleFont('...')` |
| Charger une police locale | `Import.localFont('Nom', 'fonts/a.woff2')` |
| Ajouter du CSS ou du JS personnalisé | `Import.css(...)` / `Import.js(...)` |
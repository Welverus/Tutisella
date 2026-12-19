# Déploiement

Pendant le développement, vous souhaitez tester vos pages rapidement ; lors du déploiement en production, la vitesse, la sécurité, la compression, la protection contre la charge et la portabilité deviennent prioritaires.

Tutisella! sépare les modes développement et production via les paramètres de `Tutisella().init()` ; il prépare lui-même la compilation, l'exportation statique, la compression, la file d'attente de requêtes et les fichiers Docker.

## 1. Mode développement et production (isDebugMode)

`isDebugMode` vaut `false` par défaut. Les principales différences entre les deux modes sont les suivantes :

| Fonctionnalité | `isDebugMode: true` | `isDebugMode: false` |
|---|---|---|
| Adresse d'écoute | `127.0.0.1:8884` | `0.0.0.0:8884` |
| Compilation client | Surveille les changements, actualise en direct | Génère un JS entièrement optimisé (`build/main.js`) |
| `robots.txt` | Bloque toute exploration (`Disallow: /`) | Généré selon les règles `Seo` |
| `/sitemap.xml` | Renvoie `404` | Servi si `siteUrl` est défini |
| Cookies `Session` | Fonctionnent sur HTTP | Protégés par `Secure` et `__Host-` |
| Génération Docker | Non effectuée | Effectuée si `generateDocker: true` |
| Exportation statique | Non effectuée | Les pages `exportStatic: true` sont générées |

> Si `TUTISELLA_CONTAINER=1` est défini comme variable d'environnement, Tutisella! passe automatiquement en mode production même si `isDebugMode: true` est écrit dans le code.

## 2. Exemple de démarrage en production

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: false,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Mon application',
      language: 'tr',
    ),
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: Duration(seconds: 5),
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,
    generateDocker: true,
  );
}
```

Dans les deux modes, le serveur écoute sur le port `8884` et fournit une adresse de contrôle de santé indépendante de la file d'attente : `GET /_tutisella/health` (réponse : `200 OK`).

## 3. Compilation et sharedFiles

En mode production, lorsque `Tutisella().init()` démarre, le code contenu dans `app.dart` est compilé en JavaScript et écrit dans le fichier `build/main.js`.

Avant la compilation, Tutisella! effectue une vérification des dépendances. Si vous reliez un paquet spécifique au serveur (comme `dart:io`, `shelf`, un pilote de base de données) aux pages côté client, la compilation est arrêtée par mesure de sécurité.

Si vous avez des fichiers utilitaires que le serveur et le client doivent partager, vous devez les déclarer avec `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

Les chemins sont résolus depuis le dossier du fichier d’entrée. Avec `bin/my_app.dart`, le fichier `bin/app/shared/models.dart` doit être indiqué par `app/shared/models.dart`.

## 4. Exportation statique (build/static)

Pour les environnements d'hébergement sans serveur (CDN ou serveurs de fichiers statiques), vous pouvez pré-générer vos pages en HTML. Il suffit de définir `exportStatic: true` sur les pages concernées.

```dart
Page(
  path: '/about',
  exportStatic: true,
  seo: const Seo(
    title: 'À propos',
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('À propos'),
  ],
)
```

En mode production (`isDebugMode: false`), au démarrage du serveur, le dossier `build/static/` est créé automatiquement et contient les éléments suivants :

- `index.html` pour chaque page sélectionnée (par exemple `/about/index.html`)
- `main.js`, `manifest.json`, `robots.txt`, `sitemap.xml`
- Les dossiers `assets/` et `/_tutisella/assets/`

### Limitations

- Les routes dynamiques comme `/docs/:id` ne peuvent pas être exportées statiquement.
- Les adresses de pages commençant par `/assets` ou `/_tutisella` ne peuvent pas être exportées statiquement.
- Sur les pages statiques, `handle`, `Session`, `Client.send()` et `FileUpload` basés sur le serveur ne fonctionnent pas ; cependant, les interactions dans le navigateur (`setState`, `State`, animations, `Navigator`) continuent de fonctionner.

Vous pouvez téléverser directement le dossier `build/static` généré vers n'importe quel service d'hébergement statique.

## 5. Déploiement avec Docker

Lorsque `isDebugMode: false` et `generateDocker: true` (par défaut), Tutisella! crée automatiquement ces trois fichiers à la racine du projet :

- `.dockerignore`
- `Dockerfile`
- `docker-compose.yml`

> Si ces fichiers existent déjà, Tutisella! ne les écrase pas ; vos propres modifications sont conservées.

Le `Dockerfile` généré automatiquement :
- Utilise par défaut l'image `dart:<sdk>-sdk` correspondant à la version du Dart SDK sur le système (vous pouvez la modifier avec `dockerImage` si vous le souhaitez).
- Définit la variable d'environnement `TUTISELLA_CONTAINER=1`.
- Exécute l'application avec l'utilisateur non-root `tutisella` et expose le port `8884`.

Le `docker-compose.yml` généré automatiquement :
- Définit le port `8884` comme prêt à être exposé (`expose`).
- Si vous avez utilisé `FileUpload`, monte le dossier de téléversement sur le volume persistant `uploads` (`volume`).
- Effectue un contrôle de santé automatique via l'adresse `/_tutisella/health`.

```bash
docker compose up -d --build
```

Si vous disposez de votre propre serveur proxy inverse (Nginx, Caddy, etc.), vous pouvez rediriger vers le port `8884` ou l'ouvrir directement en ajoutant la ligne `ports: ["8884:8884"]` dans `docker-compose.yml`.

### Règles pour l'image personnalisée et le dossier de téléversement

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Pour la génération Docker automatique, votre fichier de démarrage doit se trouver dans le dossier du projet. De plus, le chemin `FileUpload.directory` ne doit pas se trouver dans des dossiers système tels que `bin`, `lib`, `assets` ou `build`.

## 6. Compression (Gzip)

Tutisella! compresse automatiquement les réponses pour réduire le trafic réseau et accélérer l'ouverture des pages.

| Paramètre | Par défaut | Description |
|---|---|---|
| `gzipEnabled` | `true` | Active ou désactive la compression. |
| `gzipLevel` | `6` | Niveau de compression. |
| `gzipMinSize` | `1024` | Les réponses plus petites que cette taille en octets ne sont pas compressées. |

Pour des raisons de sécurité et de compatibilité, les réponses contenant les en-têtes `cookie`, `set-cookie`, `authorization` ou `range` ainsi que les requêtes `HEAD` ne sont pas compressées.

## 7. File d'attente des requêtes

Pour éviter que le serveur ne s'effondre lors de pics de trafic soudains, les requêtes entrantes passent par une couche de file d'attente.

| Paramètre | Par défaut | Description |
|---|---|---|
| `maxConcurrentRequests` | `100` | Nombre maximal de requêtes traitées simultanément. |
| `maxQueuedRequests` | `1000` | Nombre maximal de requêtes pouvant attendre dans la file. |
| `requestQueueTimeout` | `5 secondes` | Durée maximale d'attente d'une requête dans la file. |

Si la file est pleine ou si le délai d'attente est dépassé, le code d'état `503` et l'en-tête `Retry-After: 1` sont envoyés au client. Si l'une de ces trois valeurs est invalide (comme `maxConcurrentRequests < 1`), le serveur ne démarre pas.

## 8. Liste de contrôle avant la mise en production

- Définissez `isDebugMode` à `false` (ou utilisez `TUTISELLA_CONTAINER=1`).
- Définissez un `siteUrl` valide dans le `Seo` global.
- Si vous utilisez `FileUpload`, vérifiez `origin` et les contrôles d'accès (`onAuthorize`, `onApprove`, `onAccess`).
- Placez l'application derrière un proxy inverse fournissant HTTPS (en particulier pour les cookies `Session` et `__Host-`).

## 9. Erreurs fréquentes

**J'ai démarré le serveur mais je ne peux pas y accéder de l'extérieur.**
`isDebugMode: true` est peut-être resté activé. En mode développement, le serveur n'écoute que sur `127.0.0.1`. Passez `isDebugMode: false` pour la production.

**J'ai modifié les fichiers Docker, seront-ils réinitialisés au redémarrage ?**
Non. `DeploymentFiles` ne crée le fichier que s'il n'existe pas. Il ne touche pas aux fichiers `.dockerignore`, `Dockerfile` ou `docker-compose.yml` existants.

**Le dossier `build/static` n'a pas été créé.**
Assurez-vous que `isDebugMode: false` et qu'au moins une page a `exportStatic: true`.

**J'obtiens une erreur de dépendance lors de la compilation de `app.dart`.**
Un fichier ou un paquet appartenant au serveur a fuité côté client. Gardez le code spécifique au serveur dans un fichier séparé et ajoutez les modèles de données partagés à la liste `sharedFiles`.

## Résumé

| Besoin | Utiliser |
|---|---|
| Passer en mode production | `isDebugMode: false` |
| Inclure des fichiers partagés dans la compilation | `sharedFiles: [...]` |
| Générer une sortie HTML statique | `exportStatic: true` sur la page |
| Générer des fichiers Docker | `generateDocker: true`, `dockerImage` |
| Compression des réponses | `gzipEnabled`, `gzipLevel`, `gzipMinSize` |
| Protection contre le trafic et la charge | `maxConcurrentRequests`, `maxQueuedRequests`, `requestQueueTimeout` |
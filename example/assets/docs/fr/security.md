# Sécurité et isolation

Le plus grand risque lorsqu'on écrit à la fois le code serveur et le code client en Dart dans un même projet est que des clés secrètes du serveur, des pilotes de base de données ou une logique d'administration se retrouvent dans le fichier JavaScript côté client.

Tutisella! ne laisse pas cette fuite au hasard. Avant le démarrage de l'application, il analyse statiquement l'ensemble de l'arbre des dépendances et annule la compilation dès qu'il détecte une intersection dangereuse.

## 1. Comment fonctionne l'audit des dépendances ?

Lorsque `Tutisella().init(...)` s'exécute, le compilateur extrait deux arbres de dépendances distincts :

1. **Arbre serveur :** part du fichier d'entrée principal (`main`) et parcourt toutes les importations serveur en dehors de `app.dart`.
2. **Arbre client :** parcourt le fichier `app.dart` qui sera compilé pour le navigateur ainsi que tous les fichiers accessibles depuis ses importations.

Si un fichier se croise entre ces deux arbres ou si une bibliothèque Dart interdite est utilisée côté client, une erreur `[SECURITY]` s'affiche dans la console et le serveur ne démarre pas.

### Principales bibliothèques interdites côté client

Les bibliothèques du SDK qui ne peuvent pas fonctionner dans l'environnement du navigateur ou qui franchiraient la frontière de sécurité sont bloquées :

- `dart:io` (système de fichiers, sockets, variables d'environnement)
- `dart:isolate` et `dart:ffi`
- `shelf`, `shelf_static` et les pilotes de base de données conçus uniquement pour le serveur

```text
SERVER: bin/my_app.dart -> bin/server/db.dart
CLIENT: bin/app.dart -> bin/server/db.dart
[SECURITY] Fichier en conflit : .../bin/server/db.dart
[SECURITY] Échec du contrôle de sécurité. Compilation annulée.
```

## 2. Fichiers en conflit et `sharedFiles`

Dans certains cas, le serveur et le client peuvent tous deux avoir besoin d'utiliser le même fichier de données pures (par exemple, une liste de codes de langues pris en charge ou un fichier `enum` constant).

Si un tel fichier est importé des deux côtés, l'audit de sécurité le rejette par défaut. Pour déclarer que le fichier est véritablement une ressource partagée sûre, tu peux utiliser le paramètre `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'constants/langs.dart',
  ],
);
```

Le chemin de fichier écrit dans `sharedFiles` est résolu par rapport au fichier d'entrée.

> Ajoute uniquement des constantes pures, des modèles ou des classes utilitaires à la liste `sharedFiles`. N'y place jamais un fichier utilisant `dart:io` ou contenant des informations secrètes.

De plus, lors de la compilation, l'étape `verifyUnchanged` vérifie de nouveau que les fichiers analysés n'ont pas été modifiés sur le disque ; si le chemin ou le contenu d'un fichier change pendant la compilation, le processus est annulé.

## 3. Sécurité du système de fichiers et des chemins

### Protection de `Assets.readFile`

`Assets.readFile` et `Assets.readJson` ne peuvent lire que les fichiers situés dans le dossier `assets/` à la racine du projet.

- Les chemins contenant les caractères `..`, `.`, `\` ou `:` sont rejetés immédiatement.
- Sur le serveur, après résolution des liens symboliques, il est vérifié de nouveau que le chemin réel du fichier reste à l'intérieur du répertoire `assets/`.

### Protection de `FileUpload`

Lors de la réception de fichiers provenant des utilisateurs, les fichiers exécutables dangereux sont bloqués par défaut (`apk`, `exe`, `sh`, `bat`, `dll`, `jar` et extensions similaires).

En outre, le dossier de téléversement ne peut pas chevaucher des répertoires publics ou sensibles tels que `assets/`, `bin/` ou `build/` ; en cas de chevauchement, le serveur ne démarre pas.

## 4. Protections réseau, de session et contre les injections

Tutisella! intègre des mesures par défaut contre les attaques web courantes :

| Couche | Protection appliquée |
|---|---|
| `Session` | `HttpOnly`, `SameSite=Lax`, `Secure` en production et préfixe `__Host-tutisella-`. |
| `Client.send` et `Server.read` | Exigence `same-origin`, vérification `X-Tutisella-Request: 1`, limites de taille et de délai. |
| HTML et `Import` | Échappements HTML dédiés (`HtmlEscape`) et encodage sécurisé du texte CSS. |
| Limite de fréquence des journaux | Le point d'accès `/_tutisella/log` limite le nombre de journaux par seconde et par navigateur. |

## 5. Erreurs fréquentes

**J'obtiens l'erreur `[SECURITY] Bibliothèque interdite côté client : dart:io`.**
`app.dart` ou un fichier de page ou de schéma qu'il importe utilise `dart:io` directement ou indirectement. Suis la chaîne d'importation affichée dans la console et déplace le code serveur dans le dossier `server/`.

**J'ai reçu une erreur `[SECURITY] Fichier en conflit`, mais il n'y a pas de code serveur dans le fichier.**
Si tu as un fichier de constantes utilisé par les deux côtés, ajoute-le à la liste `Tutisella().init(..., sharedFiles: ['dosya_yolu.dart'])`.

**Si je mets ma clé API secrète dans `if (!Page.info.isBrowser)` à l'intérieur de `app.dart`, sera-t-elle cachée ?**
Non. Tout le code contenu dans `app.dart` est compilé dans `main.js` et peut être lu par toute personne qui ouvre le navigateur. Garde les clés secrètes uniquement dans `my_app.dart` et le dossier `server/`.

**J'ai indiqué `assets/uploads` comme dossier de téléversement, mais le serveur ne démarre pas.**
`assets/` est un dossier statique directement exposé à l'extérieur. Pour protéger les fichiers téléversés par les utilisateurs, définis un dossier distinct à la racine du projet, comme `uploads`.

## Résumé

| Besoin | Solution |
|---|---|
| Séparer le code serveur et le code client | Garder le code serveur dans `server/` et l'interface dans `app/` |
| Partager des constantes communes sûres | `Tutisella().init(..., sharedFiles: ['...'])` |
| Protéger les clés secrètes | Les utiliser uniquement dans `handle` ou dans les services serveur |
| Assurer la sécurité des téléversements | Définir un répertoire de téléversement séparé et des règles d'extension avec `FileUpload` |
| Protéger les points d'accès JSON | Utiliser `Client.send` et `Server.read` |

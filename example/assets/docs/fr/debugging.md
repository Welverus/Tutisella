# Débogage

Voir ce que produit le code exécuté dans le navigateur, être averti immédiatement en cas d'erreur et ne pas avoir à actualiser la page manuellement à chaque modification du code ont un impact direct sur la vitesse de développement.

Tutisella! transmet directement les erreurs du navigateur et les sorties `print()` vers le terminal du serveur ; en mode développement, il surveille également les fichiers et actualise la page automatiquement.

| Outil | Rôle |
|---|---|
| `isDebugMode: true` | Surveille les fichiers, recompile automatiquement et actualise le navigateur. |
| `onClientLOG` | Capture côté serveur les journaux `print()` provenant du navigateur. |
| `onClientError` | Capture côté serveur les erreurs non interceptées dans le navigateur. |
| `systemLanguage` | Définit la langue des journaux du framework (`trTR` ou `enEN`). |

## 1. Mode développement (isDebugMode)

Lors du développement local, vous pouvez passer `isDebugMode: true` dans `Tutisella().init()`.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

Lorsque `isDebugMode: true` est activé, les fonctionnalités suivantes entrent en action :

- **Surveillance des fichiers :** Tutisella! vérifie les fichiers `.dart` du projet toutes les 500 millisecondes. Lorsqu'une modification est détectée, il recompile le code client.
- **Actualisation en direct :** Lorsque la compilation réussit, le numéro de version est incrémenté. Les onglets de navigateur ouverts le détectent via `/_tutisella/version` et actualisent automatiquement la page.
- **Protection contre les erreurs :** Si vous commettez une erreur de compilation classique, une erreur rouge s'affiche dans le terminal, mais le `main.js` fonctionnel précédent est conservé. Si la vérification des dépendances échoue, la diffusion du JavaScript est arrêtée par mesure de sécurité (`503`).
- **Protection contre les moteurs de recherche :** `noindex` est ajouté aux pages et `robots.txt` bloque toute exploration.

> N'oubliez pas de définir `isDebugMode: false` lors du déploiement en production. De plus, si la variable d'environnement `TUTISELLA_CONTAINER=1` est présente, `isDebugMode` passe automatiquement à `false`.

## 2. Journaux client et print()

Chaque appel `print(...)` écrit côté navigateur (fonctions d'événements, `pageStarted`, etc.) ainsi que les avertissements internes du framework sont automatiquement envoyés au serveur par le navigateur via `navigator.sendBeacon('/_tutisella/log', ...)`.

```dart
.button(
  text: 'Tester',
  onClick: (details) {
    print('Bouton cliqué.');
  },
)
```

Lorsque cette ligne s'exécute, elle apparaît avec l'étiquette `[CLIENT]` à la fois dans la console développeur du navigateur et dans le terminal du serveur.

### Préfixes des journaux

Les journaux envoyés par le client sont affichés avec différentes couleurs dans le terminal selon leur préfixe :

| Préfixe | Affichage dans le terminal du serveur |
|---|---|
| `[ERROR] ` | Erreur rouge (`[CLIENT]`) |
| `[WARNING] ` | Avertissement jaune (`[CLIENT]`) |
| `[INFO] ` | Information bleu/cyan (`[CLIENT]`) |
| `[SUCCESS] ` | Succès vert (`[CLIENT]`) |
| Texte brut sans préfixe | Journal client bleu (`[CLIENT]`) |

### Limites des journaux

Le serveur applique trois limites pour protéger le point de terminaison des journaux contre la surcharge :

- Un seul journal peut faire au maximum `8192` octets. S'il dépasse cette limite, il renvoie `413`.
- Au maximum `100` journaux par seconde sont acceptés. Si la limite est dépassée, il renvoie `429`.
- Seules les requêtes `POST` provenant de la même origine (`same-origin`) sont acceptées.

### Cas des pages statiques

Si la page a été générée statiquement avec `exportStatic: true`, il n'y a pas de serveur Tutisella! derrière elle. Par conséquent, le navigateur n'envoie pas de requête `sendBeacon` ; il écrit uniquement les erreurs commençant par `[ERROR] ` dans la propre console d'erreurs du navigateur (`console.error`).

## 3. onClientLOG et onClientError

Vous pouvez vouloir non seulement afficher les journaux et erreurs provenant du navigateur dans le terminal, mais aussi les enregistrer dans un fichier, envoyer une notification ou les écrire en base de données. Pour cela, utilisez les fonctions de rappel `onClientLOG` et `onClientError`.

```dart
import 'dart:io';
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    onClientLOG: (log) {
      File('client.log').writeAsStringSync(
        '${DateTime.now()} $log\n',
        mode: FileMode.append,
      );
    },
    onClientError: (error) {
      File('client_errors.log').writeAsStringSync(
        '${DateTime.now()} ERREUR : $error\n',
        mode: FileMode.append,
      );
    },
  );
}
```

### Erreurs non interceptées

Le côté client s'exécute dans `runZonedGuarded`. Ainsi, si une erreur non interceptée est levée lors d'un clic sur un bouton ou dans une opération asynchrone, l'application ne reste pas silencieuse ; l'erreur est transmise au serveur avec le préfixe `[ERROR] ...` et `onClientError` est déclenché.

Dans le texte reçu par `onClientError`, le préfixe `[ERROR] ` au début est automatiquement supprimé.

## 4. Langue de sortie du framework (PrintLang)

Les sorties terminal et messages d'erreur de Tutisella! peuvent être en turc ou en anglais. La langue par défaut est `PrintLang.enEN`. Pour des sorties en turc, passez `systemLanguage: .trTR`.

```dart
Tutisella().init(
  pages,
  systemLanguage: .trTR,
);
```

## 5. Débogage étape par étape

1. **La page du navigateur est vide ou semble ancienne :** Vérifiez s'il y a une erreur de compilation rouge dans le terminal du serveur. Lorsque la compilation échoue, `DebugCompiler` ne génère pas de nouvelle sortie.
2. **Les modifications de la page ne sont pas reflétées :** Vérifiez si `isDebugMode: true` est activé. Assurez-vous également que le fichier que vous modifiez est bien utilisé par `app.dart`.
3. **Erreur de discordance de version :** Si vous voyez `Les versions de la page et du JavaScript ne correspondent pas` dans la console du navigateur, effectuez un rechargement forcé de la page (`Ctrl + Shift + R`). Le HTML et le `main.js` en cache peuvent appartenir à des compilations différentes.
4. **Rien ne se passe lorsque je clique sur le bouton :** Vérifiez si une ligne d'erreur rouge `[CLIENT]` apparaît dans le terminal et consultez l'onglet Réseau (`Network`) des outils de développement du navigateur.

## 6. Erreurs fréquentes

**`onClientLOG` s'est exécuté mais `onClientError` n'a pas été déclenché.**
Écrire `print('Erreur : ...')` n'est pas considéré comme une erreur et va dans `onClientLOG`. `onClientError` n'est déclenché que lorsqu'une véritable erreur est levée (ou qu'un journal avec le préfixe `[ERROR] ` arrive).

**Je vois les sorties `print` dans le terminal mais pas dans le navigateur.**
`print` s'exécute à deux endroits différents : lorsque `builder` s'exécute pour la première fois sur le serveur, il n'apparaît que dans le terminal du serveur. Le `print` exécuté dans les fonctions d'événements apparaît à la fois dans la console du navigateur et dans le terminal du serveur.

**J'ai fait une modification mais `DebugCompiler` ne l'a pas détectée.**
`DebugCompiler` surveille uniquement les fichiers avec l'extension `.dart` (à l'exception des dossiers `build`, `assets` et ceux commençant par `.`). Lorsque des fichiers HTML, JSON ou de ressources (`assets`) changent, un redémarrage du serveur peut être nécessaire.

**J'ai écrit du code hors serveur dans `onClientLOG` et `onClientError`, est-ce un problème ?**
Comme ces deux fonctions de rappel se trouvent dans `Tutisella().init()`, elles ne s'exécutent que sur le serveur. Vous pouvez y effectuer en toute sécurité des opérations d'écriture de fichiers et de base de données.

## Résumé

| Besoin | Utiliser |
|---|---|
| Compilation automatique et actualisation en direct | `isDebugMode: true` |
| Mettre les messages du framework en turc | `systemLanguage: .trTR` |
| Traiter les journaux client | `onClientLOG: (log) { ... }` |
| Capturer les erreurs client | `onClientError: (error) { ... }` |
| Envoyer des journaux du navigateur au serveur | `print(...)` dans les événements client |
# SEO et Manifest

Pour qu'un site web apparaisse avec le bon titre dans les moteurs de recherche, affiche une image et un résumé lors du partage sur les réseaux sociaux et puisse être ajouté sur les appareils comme une application, il faut des métadonnées et des fichiers de configuration.

Tutisella! génère et sert tout cela automatiquement via la classe `Seo` et `manifestData`.

| Sortie | Où est-ce géré ? | À quoi cela sert-il ? |
|---|---|---|
| Balises meta HTML | `Seo` | Titre, description, règles pour moteurs de recherche, cartes pour réseaux sociaux. |
| `manifest.json` | `Seo` et `manifestData` | Informations d'application pour les navigateurs et appareils mobiles. |
| `robots.txt` | `Seo` | Adresses auxquelles les robots d'indexation peuvent accéder. |
| `sitemap.xml` | `Seo` et `Page` | Liste des pages à signaler aux moteurs de recherche. |

## 1. SEO global et par page

Tu définis les informations communes de l'application dans `Tutisella().init()` et les informations propres à chaque page dans chaque `Page`.

```dart
void main(List<String> arguments) {
  Tutisella().init(
    pages,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Mon site',
      language: 'fr',
      locale: 'fr_FR',
      author: 'Équipe',
      themeColor: '#171717',
      favicon: '/assets/favicon.png',
      faviconType: 'image/png',
    ),
  );
}
```

Le `Seo` défini sur une page surcharge (est fusionné avec) les paramètres globaux.

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'À propos',
    description: 'Informations sur notre équipe et nos projets.',
    keywords: ['Tutisella', 'Dart', 'Web'],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('À propos'),
  ],
)
```

> Il est très important de définir `siteUrl` dans le `Seo` global. Les adresses absolues (`canonical`, `og:image`, `sitemap.xml`) sont résolues à partir de ce champ.

### Comportement de fusion

Si tu ne modifies que `title` ou `description` sur une page, Tutisella! réinitialise les anciennes valeurs `ogTitle` ou `ogDescription` provenant du réglage global. Ainsi, la carte de réseau social ne conserve pas l'ancien titre de page. Si tu souhaites donner un autre `ogTitle` propre à la page, tu peux le définir directement.

## 2. Balises meta de base et icônes

| Paramètre | Description |
|---|---|
| `siteUrl` | Adresse principale du site (`https://ornek.com`). |
| `siteName` | Nom général du site. |
| `title` | Titre de l'onglet du navigateur et du résultat de recherche. |
| `description` | Description de la page. |
| `language` | Attribut HTML `lang` (`fr`, `en`, etc.). |
| `locale` | Code de langue et de région Open Graph (`fr_FR`). |
| `keywords` | Liste de mots-clés. |
| `canonical` | Adresse principale de la page. Si omise, générée à partir de `siteUrl` et du chemin de la page. |
| `author`, `publisher`, `copyright` | Informations sur l'auteur, l'éditeur et les droits d'auteur. |
| `applicationName`, `themeColor` | Nom de l'application et couleur du thème. |
| `favicon`, `faviconType`, `faviconSizes` | Icône principale du site. |
| `favicons` | Plusieurs icônes selon la taille (`{'32x32': '/assets/icon-32.png'}`). |
| `appleTouchIcon`, `maskIcon`, `maskIconColor` | Paramètres d'icône pour Apple et Safari. |
| `alternateLanguages` | Pages dans différentes langues (`{'en': '/en/about'}`). |
| `meta` | Balises meta personnalisées supplémentaires (`Map<String, String>`). |

## 3. Cartes de réseaux sociaux (Open Graph et Twitter)

Tu peux définir le titre, la description et l'image qui apparaîtront lorsqu'un lien est partagé.

```dart
Page(
  path: '/blog/merhaba',
  seo: const Seo(
    title: 'Bonjour Tutisella !',
    description: 'Développement web de bout en bout avec Dart.',
    ogType: 'article',
    ogImage: '/assets/kapak.png',
    ogImageAlt: 'Image de couverture',
    ogImageWidth: 1200,
    ogImageHeight: 630,
    twitterCard: 'summary_large_image',
    twitterSite: '@welverus',
  ),
  builder: (_) => [
    .h1('Bonjour Tutisella !'),
  ],
)
```

Si `ogTitle` n'est pas fourni, `title` est utilisé ; si `ogDescription` n'est pas fourni, `description` est utilisé. Si `twitterImage` n'est pas fourni, `ogImage` est utilisé.

Des cartes `openGraph` et `twitter` existent également pour ajouter des clés personnalisées.

## 4. Vérification par les moteurs de recherche et JSON-LD

### Vérification du site

Tu peux fournir directement les codes de vérification de propriété des moteurs de recherche.

| Paramètre | Balise générée |
|---|---|
| `googleVerification` | `google-site-verification` |
| `bingVerification` | `msvalidate.01` |
| `yandexVerification` | `yandex-verification` |
| `facebookVerification` | `facebook-domain-verification` |
| `pinterestVerification` | `p:domain_verify` |

### Données structurées (jsonLd)

La liste `jsonLd` est utilisée pour fournir aux moteurs de recherche des données structurées telles qu'un article, un produit ou une organisation.

```dart
Page(
  path: '/',
  seo: const Seo(
    jsonLd: [
      {
        '@context': 'https://schema.org',
        '@type': 'WebSite',
        'name': 'Tutisella!',
        'url': 'https://ornek.com',
      },
    ],
  ),
  builder: (_) => [
    .h1('Accueil'),
  ],
)
```

Tutisella! convertit cette carte de manière sûre en une balise `<script type="application/ld+json">`.

## 5. Règles d'exploration et robots.txt

### Règles au niveau de la page

Tu peux contrôler l'indexation d'une page dans les moteurs de recherche ou le suivi des liens.

| Paramètre | Description |
|---|---|
| `noIndex` | Si `true`, la page n'apparaît pas dans les résultats de recherche. |
| `noFollow` | Si `true`, les liens de la page ne sont pas suivis. |
| `noArchive` | Empêche la mise en cache. |
| `noSnippet` | Empêche l'affichage d'un extrait de texte dans les résultats de recherche. |
| `noTranslate` | Empêche la proposition de traduction. |
| `noImageIndex` | Empêche l'indexation des images de la page. |
| `maxSnippet`, `maxVideoPreview`, `maxImagePreview` | Limites de taille d'aperçu. |
| `botRules` | Règles spécifiques pour certains robots (`{'googlebot': 'noindex'}`). |

### Fichier robots.txt

Au démarrage, le fichier `build/robots.txt` est généré et servi à l'adresse `/robots.txt`.

```dart
seo: const Seo(
  siteUrl: 'https://ornek.com',
  robotsAllow: ['/'],
  robotsDisallow: ['/admin', '/private'],
),
```

Lorsque `isDebugMode: true` est activé, Tutisella! bloque automatiquement toute exploration (`Disallow: /`) et ajoute `noindex` à toutes les pages afin d'éviter que les sites de développement n'entrent dans les moteurs de recherche. Il en va de même pour les pages introuvables (`/404`).

## 6. Plan du site (sitemap.xml)

Tutisella! parcourt les pages définies avec un chemin fixe pour générer le fichier `build/sitemap.xml`. Pour qu'une page soit incluse dans le plan du site, les trois conditions suivantes doivent être remplies.

1. Un `siteUrl` valide doit être défini dans le `Seo` global.
2. `includeInSitemap: true` doit être défini dans la configuration `Seo` de la page.
3. La page ne doit pas avoir `noIndex: true` et son chemin ne doit pas être dynamique (comme `/docs/:id`).

```dart
Page(
  path: '/pricing',
  seo: Seo(
    title: 'Tarifs',
    includeInSitemap: true,
    lastModified: DateTime.utc(2026, 12, 18),
  ),
  builder: (_) => [
    .h1('Tarifs'),
  ],
)
```

> Lorsque `isDebugMode: true` ou si `siteUrl` n'est pas défini, une requête vers `/sitemap.xml` retourne `404`.

## 7. Manifeste d'application web (manifest.json)

Au démarrage, Tutisella! génère le fichier `build/manifest.json` et ajoute par défaut la balise `<link rel="manifest" href="/manifest.json">` aux pages.

Les champs de base (`name`, `short_name`, `description`, `lang`, `theme_color`, `icons`) sont automatiquement récupérés depuis les paramètres `Seo`. Tu peux fournir les champs à ajouter ou modifier avec la carte `manifestData` dans `Tutisella().init()`.

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteName: 'Ma bibliothèque',
    language: 'fr',
    themeColor: '#171717',
    favicon: '/assets/icon.png',
    faviconSizes: '512x512',
    faviconType: 'image/png',
  ),
  manifestData: {
    'short_name': 'Bibliothèque',
    'display': 'standalone',
    'background_color': '#0A0A0A',
    'start_url': '/',
  },
);
```

Les valeurs indiquées dans `manifestData` remplacent les champs générés automatiquement.

## 8. Erreurs fréquentes

**J'obtiens une erreur 404 en accédant à `/sitemap.xml`.**
Il peut y avoir deux raisons : soit `isDebugMode: true` est activé, soit `siteUrl` n'est pas défini dans le `Seo` global. Vérifie les deux.

**Ma page n'apparaît pas dans `sitemap.xml`.**
Assure-toi d'avoir passé `includeInSitemap: true` dans le champ `seo` de la page. De plus, les routes dynamiques comme `/docs/:id` ne sont pas ajoutées automatiquement.

**`robots.txt` contient toujours `Disallow: /`.**
Tu es en mode développement (`isDebugMode: true`). Passe `isDebugMode: false` lors de la mise en production.

**L'image n'apparaît pas lors du partage sur les réseaux sociaux.**
`siteUrl` doit être défini dans le `Seo` global afin que l'adresse `ogImage` puisse être résolue au format `https://...`.

## Résumé

| Besoin | Utiliser |
|---|---|
| Paramètres meta globaux du site | `Tutisella().init(pages, seo: Seo(...))` |
| Titre et description propres à une page | `Page(seo: Seo(...))` |
| Cartes de partage sur les réseaux sociaux | `ogImage`, `ogTitle`, `twitterCard` |
| Masquer aux moteurs de recherche | `noIndex: true`, `noFollow: true` |
| Règles `robots.txt` | `robotsAllow`, `robotsDisallow` |
| Entrée dans `sitemap.xml` | `siteUrl` + `includeInSitemap: true` |
| Personnaliser `manifest.json` | `Tutisella().init(..., manifestData: {...})` |

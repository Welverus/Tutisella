# SEO e Manifest

Para que um site apareça com o título correto nos mecanismos de busca, exiba imagem e resumo ao ser compartilhado nas redes sociais e possa ser adicionado a dispositivos como um aplicativo, são necessárias metainformações e arquivos de configuração.

O Tutisella! gera e fornece tudo isso automaticamente por meio da classe `Seo` e de `manifestData`.

| Saída | Onde é gerenciada? | Para que serve? |
|---|---|---|
| Tags meta HTML | `Seo` | Título, descrição, regras para mecanismos de busca, cartões de redes sociais. |
| `manifest.json` | `Seo` e `manifestData` | Informações do aplicativo para navegadores e dispositivos móveis. |
| `robots.txt` | `Seo` | Quais endereços os rastreadores dos mecanismos de busca podem acessar. |
| `sitemap.xml` | `Seo` e `Page` | Lista de páginas a serem informadas aos mecanismos de busca. |

## 1. SEO global e por página

Você define as informações comuns da aplicação dentro de `Tutisella().init()` e as informações específicas de cada página dentro de cada `Page`.

```dart
void main(List<String> arguments) {
  Tutisella().init(
    pages,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Meu Site',
      language: 'tr',
      locale: 'tr_TR',
      author: 'Equipe',
      themeColor: '#171717',
      favicon: '/assets/favicon.png',
      faviconType: 'image/png',
    ),
  );
}
```

O `Seo` definido na página sobrescreve (é mesclado com) as configurações globais.

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'Sobre Nós',
    description: 'Informações sobre nossa equipe e nossos projetos.',
    keywords: ['Tutisella', 'Dart', 'Web'],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Sobre Nós'),
  ],
)
```

> É muito importante definir `siteUrl` no `Seo` global. Endereços absolutos (`canonical`, `og:image`, `sitemap.xml`) são resolvidos a partir desse campo.

### Comportamento de mesclagem

Se você alterar apenas `title` ou `description` em uma página, o Tutisella! redefine os valores antigos de `ogTitle` ou `ogDescription` vindos da configuração global. Assim, o cartão de rede social não fica com o título da página anterior. Se quiser definir outro `ogTitle` específico para a página, você pode declará-lo diretamente.

## 2. Tags meta básicas e ícones

| Parâmetro | Descrição |
|---|---|
| `siteUrl` | Endereço principal do site (`https://ornek.com`). |
| `siteName` | Nome geral do site. |
| `title` | Título da aba do navegador e do resultado de busca. |
| `description` | Descrição da página. |
| `language` | Atributo HTML `lang` (`tr`, `en` etc.). |
| `locale` | Código de idioma e região do Open Graph (`tr_TR`). |
| `keywords` | Lista de palavras-chave. |
| `canonical` | Endereço principal da página. Se não for informado, é gerado a partir de `siteUrl` e do caminho da página. |
| `author`, `publisher`, `copyright` | Informações de autor, publicador e direitos autorais. |
| `applicationName`, `themeColor` | Nome da aplicação e cor do tema. |
| `favicon`, `faviconType`, `faviconSizes` | Ícone principal do site. |
| `favicons` | Múltiplos ícones por tamanho (`{'32x32': '/assets/icon-32.png'}`). |
| `appleTouchIcon`, `maskIcon`, `maskIconColor` | Configurações de ícone da Apple e do Safari. |
| `alternateLanguages` | Páginas em diferentes idiomas (`{'en': '/en/about'}`). |
| `meta` | Tags meta personalizadas adicionais (`Map<String, String>`). |

## 3. Cartões de redes sociais (Open Graph e Twitter)

Você pode definir o título, a descrição e a imagem que aparecerão quando um link for compartilhado.

```dart
Page(
  path: '/blog/merhaba',
  seo: const Seo(
    title: 'Olá Tutisella!',
    description: 'Desenvolvimento web de ponta a ponta com Dart.',
    ogType: 'article',
    ogImage: '/assets/kapak.png',
    ogImageAlt: 'Imagem de capa',
    ogImageWidth: 1200,
    ogImageHeight: 630,
    twitterCard: 'summary_large_image',
    twitterSite: '@welverus',
  ),
  builder: (_) => [
    .h1('Olá Tutisella!'),
  ],
)
```

Se `ogTitle` não for informado, usa-se `title`; se `ogDescription` não for informado, usa-se `description`. Se `twitterImage` não for informado, usa-se `ogImage`.

Também existem os mapas `openGraph` e `twitter` para adicionar chaves personalizadas.

## 4. Verificação em mecanismos de busca e JSON-LD

### Verificação do site

Você pode informar diretamente os códigos de verificação de propriedade dos mecanismos de busca.

| Parâmetro | Tag gerada |
|---|---|
| `googleVerification` | `google-site-verification` |
| `bingVerification` | `msvalidate.01` |
| `yandexVerification` | `yandex-verification` |
| `facebookVerification` | `facebook-domain-verification` |
| `pinterestVerification` | `p:domain_verify` |

### Dados estruturados (jsonLd)

A lista `jsonLd` é usada para fornecer dados estruturados, como artigos, produtos ou organizações, aos mecanismos de busca.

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
    .h1('Página Inicial'),
  ],
)
```

O Tutisella! converte esse mapa com segurança em uma tag `<script type="application/ld+json">`.

## 5. Regras de rastreamento e robots.txt

### Regras em nível de página

Você pode controlar se uma página será indexada pelos mecanismos de busca ou se seus links serão seguidos.

| Parâmetro | Descrição |
|---|---|
| `noIndex` | Se `true`, a página não é exibida nos resultados de busca. |
| `noFollow` | Se `true`, os links da página não são seguidos. |
| `noArchive` | Impede o armazenamento em cache. |
| `noSnippet` | Impede a exibição de trecho de texto no resultado da busca. |
| `noTranslate` | Impede a sugestão de tradução. |
| `noImageIndex` | Impede a indexação das imagens da página. |
| `maxSnippet`, `maxVideoPreview`, `maxImagePreview` | Limites de tamanho da pré-visualização. |
| `botRules` | Regras específicas para determinados robôs (`{'googlebot': 'noindex'}`). |

### Arquivo robots.txt

Durante a inicialização, o arquivo `build/robots.txt` é gerado e servido no endereço `/robots.txt`.

```dart
seo: const Seo(
  siteUrl: 'https://ornek.com',
  robotsAllow: ['/'],
  robotsDisallow: ['/admin', '/private'],
),
```

Quando `isDebugMode: true` está ativado, o Tutisella! bloqueia automaticamente todo o rastreamento (`Disallow: /`) e adiciona `noindex` a todas as páginas para evitar que sites de desenvolvimento entrem nos mecanismos de busca. O mesmo vale para páginas não encontradas (`/404`).

## 6. Mapa do site (sitemap.xml)

O Tutisella! analisa as páginas com caminhos fixos definidos e gera o arquivo `build/sitemap.xml`. Para que uma página entre no mapa do site, estas três condições devem ser atendidas.

1. Um `siteUrl` válido deve estar definido no `Seo` global.
2. A configuração `Seo` da página deve ter `includeInSitemap: true`.
3. A página não deve ter `noIndex: true` e o caminho da página não deve ser dinâmico (como `/docs/:id`).

```dart
Page(
  path: '/pricing',
  seo: Seo(
    title: 'Preços',
    includeInSitemap: true,
    lastModified: DateTime.utc(2026, 12, 18),
  ),
  builder: (_) => [
    .h1('Preços'),
  ],
)
```

> Quando `isDebugMode: true` estiver ativo ou `siteUrl` não estiver definido, a requisição `/sitemap.xml` retorna `404`.

## 7. Manifesto da aplicação web (manifest.json)

Durante a inicialização, o Tutisella! gera o arquivo `build/manifest.json` e adiciona por padrão a tag `<link rel="manifest" href="/manifest.json">` às páginas.

Os campos básicos (`name`, `short_name`, `description`, `lang`, `theme_color`, `icons`) são obtidos automaticamente das configurações de `Seo`. Os campos que você deseja adicionar ou alterar podem ser informados por meio do mapa `manifestData` dentro de `Tutisella().init()`.

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteName: 'Minha Biblioteca',
    language: 'tr',
    themeColor: '#171717',
    favicon: '/assets/icon.png',
    faviconSizes: '512x512',
    faviconType: 'image/png',
  ),
  manifestData: {
    'short_name': 'Biblioteca',
    'display': 'standalone',
    'background_color': '#0A0A0A',
    'start_url': '/',
  },
);
```

Os valores informados em `manifestData` sobrescrevem os campos gerados automaticamente.

## 8. Erros comuns

**Estou recebendo 404 ao acessar `/sitemap.xml`.**
Pode haver dois motivos: `isDebugMode: true` está ativado ou `siteUrl` não foi definido no `Seo` global. Verifique ambos.

**Minha página não aparece em `sitemap.xml`.**
Certifique-se de ter definido `includeInSitemap: true` no campo `seo` da página. Além disso, rotas dinâmicas como `/docs/:id` não são adicionadas automaticamente.

**O arquivo `robots.txt` sempre mostra `Disallow: /`.**
Você está no modo de desenvolvimento (`isDebugMode: true`). Ao publicar em produção, defina `isDebugMode: false`.

**A imagem não aparece ao compartilhar nas redes sociais.**
Para que o endereço de `ogImage` possa ser resolvido no formato `https://...`, `siteUrl` deve estar definido no `Seo` global.

## Resumo

| Necessidade | Use |
|---|---|
| Configurações de meta para todo o site | `Tutisella().init(pages, seo: Seo(...))` |
| Título e descrição específicos da página | `Page(seo: Seo(...))` |
| Cartões de compartilhamento em redes sociais | `ogImage`, `ogTitle`, `twitterCard` |
| Ocultar dos mecanismos de busca | `noIndex: true`, `noFollow: true` |
| Regras de `robots.txt` | `robotsAllow`, `robotsDisallow` |
| Registro no `sitemap.xml` | `siteUrl` + `includeInSitemap: true` |
| Personalizar `manifest.json` | `Tutisella().init(..., manifestData: {...})` |

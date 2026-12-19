# Tutisella! para IA

Olá! Se pediram para você desenvolver uma aplicação web usando o Tutisella!, você está no lugar certo. Este guia resumido foi preparado para que você veja rapidamente todos os recursos do framework em uma única página.

## 1. O que é o Tutisella! e Instalação

O Tutisella! é um framework web full-stack escrito inteiramente em Dart, que funciona tanto no lado do servidor quanto no navegador. Ele gera HTML/CSS no servidor e compila o código Dart do cliente para JavaScript. Não requer Flutter, Node.js ou um SDK separado (o Dart SDK `3.14.2`+ é suficiente).

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
dart run bin/my_app.dart
```

Estrutura de projeto recomendada:

```text
my_app/
├── assets/
│   ├── docs/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── app/
    │   ├── pages/
    │   ├── schemas/
    │   └── constants/
    └── server/
        └── handles/
```

Importação geral: `import 'package:tutisella/tutisella.dart';` (não importe diretamente de `src/`). `app.dart` deve estar no mesmo diretório do arquivo de entrada. O endereço padrão é `http://localhost:8884`.

## 2. Início (`Tutisella().init`)

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

Future<void> main() => Tutisella().init(
  pages,
  isDebugMode: true,
  systemLanguage: .trTR,
  defaultLanguage: 'tr',
  languages: ['tr', 'en'],
  sharedFiles: ['app/constants/shared.dart'],
  seo: const Seo(title: 'Meu Aplicativo', description: 'Descrição', language: 'tr'),
  handle: (request) async => null,
);
```

- Passe a função `pages` para `init()`, não o resultado `pages()`.
- `isDebugMode: true`: monitoramento de arquivos a cada 500 ms, recompilação automática, recarregamento ao vivo via `/_tutisella/version` e `noindex` para motores de busca.
- `isDebugMode: false` (ou `TUTISELLA_CONTAINER=1`): modo de produção.
- Outros parâmetros importantes: `fileUpload`, `generateDocker`, `gzip`, fila de requisições (`RequestQueue`), `onClientLOG`, `onClientError`.

## 3. `Page` e `Block`

Cada página é um objeto `Page` e cada elemento de interface é um objeto `Block`. Quando o contexto for `Block`, é possível usar dot shorthand do Dart (`.h1()`, `.column()`).

```dart
Page homePage() => Page(
  path: '/',
  exportStatic: true,
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  pageStarted: () {},
  pageClosed: () {},
  builder: (data) => [
    .column(
      mainAlignment: .center,
      crossAlignment: .center,
      gap: .px(12),
      contents: [
        .h1('Bem-vindo!'),
        .p('Tutisella Framework'),
        .button(text: 'Continuar', onClick: (_) => Navigator.goPage('/about')),
      ],
    ),
  ],
);
```

Principais componentes:

| Categoria | Componentes |
|---|---|
| Layout | `.row`, `.column`, `.stack`, `.positioned`, `.wrap`, `.grid`, `.center`, `.spacer`, `.sizedBox` |
| Texto | `.h1`–`.h6`, `.p`, `.span`, `.strong`, `.code`, `.pre`, `.rich`, `.markdown` |
| Mídia | `.image`, `.video`, `.audio`, `.icon`, `.svg`, `.canvas`, `.iframe` |
| Formulário | `.form`, `.inputText`, `.password`, `.email`, `.checkbox`, `.select`, `.textarea` |
| Botão | `.button`, `.submit`, `.reset` |
| Lista e Tabela | `.ordered`, `.unordered`, `.item`, `.listView`, `.table`, `.tableRow`, `.tableCell`, `.tableHeader` |
| Navegação | `.link`, `.nav`, `.download` |

Para tags personalizadas, use `Block(tag: 'section', id: 'hero', contents: [...])`; para partes reutilizáveis, escreva funções Dart que retornam `Block` ou `List<Block>`.

## 4. `Decoration`, `TutisellaTheme` e Design Responsivo

Com `Decoration`, as regras CSS são definidas como objetos Dart:

```dart
Decoration(
  width: .pxResponsive(isDesktop: 960, isTablet: 680, isMobile: 340),
  padding: .pxResponsive(isDesktop: 24, isMobile: 12),
  backgroundColor: Color(0x171717),
  color: Colors.white,
  borderRadius: .px(12),
  cursor: .pointer,
  raw: {'user-select': 'none'},
)
```

- Unidades de medida: `.px()`, `.percent()`, `.vw()`, `.vh()` e, em classes baseadas em pixels, `.pxResponsive(isDesktop: ..., isTablet: ..., isMobile: ...)`.
- Ferramentas avançadas de estilo: `Colors`, `Gradient`, `ScrollBar`, `boxShadow`, `backdropFilter`, `transition`, `transform`, `copyWith()`, `merge()`.
- Tema global da página: passe o objeto `TutisellaTheme(background: ..., primary: ..., surface: ..., textColor: ..., colorScheme: .dark)` para o parâmetro `Page.theme`.
- Breakpoints de `Page.info`: `isMobile` (`<768`), `isTablet` (`768..1023`), `isDesktop` (`>=1024`). Também estão disponíveis `width`, `height`, `isPortrait`, `isBrowser`, `isDebugMode`, `isStatic`, `path`, `queryParameters`, `prefersDarkMode`, `seo`. O padrão no servidor é considerado `1024x768`.

## 5. `Attributes` e Eventos

Atributos HTML e eventos são passados com `attributes: Attributes(...)` ou como parâmetros diretos nos blocos que os suportam (`onClick`, `onInput`, etc.):

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Nome de usuário',
  attributes: Attributes(
    onMouseEnter: HtmlOnMouseEnter((_) => print('Em cima')),
  ),
  onInput: (details) => print(details.value),
)
```

Por meio de `EventDetails`, é possível usar `value`, `checked`, `key`, `clientX`, `clientY`, `target`, `currentTarget` e `preventDefault()`.

## 6. Gerenciamento de Estado (`setState` e `State`)

- `setState()`: é chamado sem parâmetros; após a alteração das variáveis Dart, reavalia a árvore da página e atualiza os nós DOM modificados.
- `State(id)`: gerencia diretamente um único componente com ID fixo: `setText()`, `setValue()`, `getValue()`, `getText()`, `setVisible()`, `setDecoration()`, `setAttributes()`, `setContents()`, `setBlock()`, `setChecked()`, `setEnabled()`, `addContent()`, `removeContent()`, `getWidth()`, `getHeight()`, `focus()`, `blur()`, `remove()`, `reset()`.

## 7. Roteamento e `handle`

Adicione as páginas à lista `pages()`. Rotas dinâmicas (`/product/:id` -> `data['routeParams']['id']`) são avaliadas após as rotas fixas.

- Navegação: `Navigator.goPage()`, `replacePage()`, `backPage()`, `forwardPage()`, `reloadPage()`, `preloadPage()`, `clearPageCache()` e `.link()`.
- `handle(request)`: usado no servidor para retornar uma API personalizada ou uma resposta de página dinâmica. Retorne `null` para continuar o fluxo normal.
- `Server.getPage('/product/123', data: {...})`: usado apenas dentro de `handle`; o endereço informado deve corresponder ao endereço da requisição. Como `data` é enviado ao navegador, não coloque informações confidenciais nele.

## 8. Comunicação Servidor-Cliente e Segurança

```dart
final result = await Client.send('/api/hello', {'name': 'JeaFriday'});
```

No lado do servidor, usam-se `Server.read(request)` (que verifica método, origem, tipo de conteúdo, tamanho e tempo limite) e `Server.reply({...})`. Para erros de transferência de dados, existe `TransferException`.

Segurança e isolamento:

- `DependencyCheck`: analisa as árvores de dependências do servidor e do cliente com AST; se detectar `dart:io`, `dart:isolate`, `dart:ffi`, `shelf` ou módulos do servidor em `app.dart`, cancela a compilação.
- Arquivos comuns puros de constantes/modelos são especificados com `sharedFiles`.
- `Assets.readFile` / `Assets.readJson` leem apenas dentro de `assets/`; rejeitam caminhos que contenham `..`, `.`, `\`, `:`.

## 9. Multi-idioma (`Lang`)

- Os arquivos `assets/lang/<idioma>.json` (`tr.json`, `en.json`...) mantêm um dicionário chave-valor (há suporte para marcadores `{name}`).
- Quando `languages` e `defaultLanguage` são informados em `init()`, os endereços recebem automaticamente o prefixo `/<idioma>/...`, a raiz `/` redireciona para o idioma padrão e `sitemap.xml` é gerado para cada idioma.
- No cliente e no servidor: `Lang.current`, `Lang.defaultCode`, `Lang.supported`, `Lang.get('key')`, `Lang.set('en')`.
- Idioma do console (`systemLanguage`): `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 10. Recursos, Importações, Markdown e Código

- `Assets.get('logo.png')`, `await Assets.readFile('...')`, `await Assets.readJson('...')`.
- `Page.imports`: `Import.googleFont('Ubuntu Mono')`, `Import.css('/assets/style.css')`, `Import.js('/assets/script.js')`.
- `Block.markdown(text)` e `Block.code(source, decoration: Decoration(highlightLanguage: 'dart'))`.

## 11. Sessão e Armazenamento

- `Session` baseado em cookies no servidor: `Session.setSession()`, `Session.getSession()`, `Session.removeSession()` (faça validação no servidor para autorização).
- `TutisellaDB('my_app')` baseado em IndexedDB no navegador: `add()`, `get()`, `getBox()`, `contains()`, `remove()`, `removeBox()`, `clear()`.

## 12. Sistemas Prontos, Upload de Arquivos e Ícones

| Necessidade | API |
|---|---|
| Notificação | `showToast`, `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Diálogo e Modal | `showDialog`, `closeDialog`, `showModal`, `modalButton`, `closeModal` |
| Área de transferência | `Clipboard.copy`, `Clipboard.paste`, `Clipboard.clear` |
| Seletores | `showColorPicker`, `showDatePicker`, `showTimePicker`, `showDateTimePicker`, `showDateRangePicker`, `showNumberPicker`, `showItemPicker`, `showMultiItemPicker`, `showDurationPicker`, `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| Upload de arquivos | `pickFile`, `FileUpload` (`onAuthorize`, `onApprove`, `onAccess`), `FileRules` |
| Ícones | `Block.icon`, `Icons`, `IconWeight` |

## 13. Animação e Motor de Jogos

- Blocos de transição: `animatedOpacity`, `animatedScale`, `animatedRotation`, `animatedSlide`, `animatedContainer`, e `Motion` para comportamento.
- Linha do tempo: `animate()`, `MotionFrame`, `MotionTimeline`.
- Jogo 2D: `gameSurface()`, `startGame()`, `GameLoop`, `PhysicsWorld`, `PhysicsBody`, `ParticleEmitter`.

## 14. SEO, Implantação e Depuração

- `Seo`: título, descrição, canonical URL, favicon, Open Graph, Twitter cards, robots e JSON-LD (`Tutisella().init()` global, `Page` por página).
- Saídas: `robots.txt`, `sitemap.xml`, `manifest.json`, exportação estática (`exportStatic: true` -> `build/static/`, apenas rotas fixas), Docker (`generateDocker`), verificação de integridade (`/_tutisella/health`).
- Depuração: `print()` e erros no navegador são enviados ao terminal do servidor (`[CLIENT]`) via `/_tutisella/log`; podem ser capturados com `onClientLOG` e `onClientError`.

## 15. Arquitetura Interna e Regras Críticas para IAs

- **Fluxo:** Servidor (`Shelf` -> `RequestQueue` -> `SessionMiddleware` -> `Server.dispatch` -> `Page.find` -> `Block.toHTML`, Dart `Zone` para isolamento de requisições) e Cliente (`DependencyCheck` -> `Dart->JS` -> `initClient` -> `initReactiveClient` -> DOM diff).
- Não use widgets Flutter (`BuildContext`, `StatelessWidget`, `StatefulWidget`).
- Não adicione `dart:io` ou código específico do servidor dentro de `app.dart`.
- `Page.builder` é síncrono; não use `await`, requisições HTTP contínuas ou temporizadores dentro dele (faça o carregamento de dados em `handle`, `pageStarted` ou em eventos).
- `setState()` não possui parâmetros; forneça um ID fixo exclusivo para `State`.
- Não armazene dados específicos do usuário em variáveis globais do servidor.
- Não modifique os caminhos `/_tutisella/` nem o arquivo `main.js` gerado.
- Não invente APIs desconhecidas; verifique as assinaturas e valide o código com `dart analyze`.

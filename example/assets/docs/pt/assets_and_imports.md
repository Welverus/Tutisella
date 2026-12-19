# Recursos e Importação

Um site não contém apenas código Dart; imagens, documentos JSON, arquivos Markdown, fontes e arquivos CSS/JS externos também fazem parte da aplicação.

O Tutisella! oferece a classe `Assets` para ler e servir arquivos do projeto, e a classe `Import` para adicionar recursos externos ou locais à seção `head` da página.

## 1. Servir arquivos estáticos (Assets.get)

A pasta `assets/` na raiz do projeto é exposta automaticamente pelo endereço `/assets/...` quando o servidor é iniciado.

```dart
Block.image(
  '/assets/images/logo.png',
  alt: 'Logo',
)
```

Se o nome do arquivo contiver espaços ou caracteres especiais, você pode usar o auxiliar `Assets.get` para codificar o endereço com segurança.

```dart
final url = Assets.get('images/imagem de capa.png');
```

Essa chamada gera o endereço `/assets/images/imagem%20de%20capa.png`.

## 2. Ler arquivos e JSON (`readFile` e `readJson`)

`Assets` oferece dois métodos assíncronos para ler arquivos de texto e JSON na pasta `assets/`.

```dart
final markdown = await Assets.readFile('docs/quick_started.md');
final items = await Assets.readJson('docs.json') as List;
```

| Método | Retorno | Descrição |
|---|---|---|
| `Assets.get(path)` | `String` | Gera um endereço `/assets/...` seguro para o caminho de arquivo informado. |
| `Assets.readFile(path)` | `Future<String>` | Lê o arquivo como texto. |
| `Assets.readJson(path)` | `Future<dynamic>` | Lê o arquivo e o decodifica com `jsonDecode`. |

> Por motivos de segurança, caminhos que contêm `..`, `.`, `\` ou `:` não são permitidos; quando um caminho inválido é informado, um `ArgumentError` é lançado.

### Diferença do `Assets` no servidor e no cliente

`Assets.readFile` e `Assets.readJson` funcionam em ambos os ambientes, mas usam métodos diferentes nos bastidores:

- **No servidor:** Responde lendo o sistema de arquivos diretamente da pasta `assets/`. Ler os dados dentro de `handle` antes da renderização da página e passá-los com `Server.getPage(..., data: ...)` é mais rápido e também fornece conteúdo pronto no HTML inicial para mecanismos de busca.
- **No cliente (no navegador):** Baixa o arquivo fazendo uma requisição `GET` (`fetch`) para o endereço `/assets/...`.

No lado do cliente, para evitar fazer um novo `fetch` toda vez que a página for desenhada novamente, você deve realizar a leitura dentro de `initState` e chamar `setState()`, ou enviar os dados diretamente pelo `handle` no servidor por meio de `data`.

## 3. Recursos integrados do pacote (`getTutisellaAsset`)

Para acessar no servidor o logotipo ou os recursos integrados que acompanham o próprio pacote Tutisella!, utiliza-se `getTutisellaAsset`.

```dart
final path = await getTutisellaAsset('images/logo/tutisella-logo-4096x4096.svg');
```

No lado do navegador, esses arquivos integrados são servidos com o prefixo `/_tutisella/assets/...`. Por exemplo, o endereço padrão do logotipo pode ser acessado por `/_tutisella/assets/images/logo/tutisella-logo-4096x4096.svg`.

## 4. Adicionar recursos à página (`Import`)

Para adicionar uma Google Font personalizada, uma fonte local, CSS externo, JavaScript ou um ícone a uma página, você pode usar a lista `imports` dentro de `Page`.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
    Import.localFont('FontePersonalizada', 'fonts/ozel.woff2', weight: 600),
    Import.css('/assets/styles/custom.css'),
    Import.js('/assets/scripts/analytics.js'),
    Import.favicon('/assets/favicon.ico'),
  ],
  builder: (_) => [
    .h1('Recursos Personalizados'),
  ],
)
```

| Construtor | Descrição |
|---|---|
| `Import.googleFont(name, {weights})` | Carrega uma fonte pelo Google Fonts com `display=swap`. |
| `Import.localFont(name, path, {weight, italic})` | Gera `@font-face` para um arquivo de fonte local dentro de `assets/`. |
| `Import.css(url)` | Vincula um arquivo de estilo CSS externo ou local à página. |
| `Import.js(url, {defer = true})` | Vincula um arquivo JavaScript. Adiciona `defer` por padrão. |
| `Import.favicon(url)` | Adiciona um ícone de aba personalizado à página. |

`Import.localFont` recebe como segundo parâmetro o caminho do arquivo relativo à pasta `assets/` (como `fonts/ozel.woff2`) e gera o endereço automaticamente com `Assets.get`.

## 5. Erros frequentes

**Escrevi `Assets.readFile('/assets/docs/a.md')`, mas não foi encontrado.**
`Assets.readFile` e `Assets.readJson` já começam dentro da pasta `assets/`. Você deve escrever `'docs/a.md'` ou `'docs.json'` sem colocar `/assets/` no início.

**A chamada `Assets.readJson` é executada novamente a cada clique no navegador.**
Se você colocar a leitura diretamente no corpo de `builder`, uma nova requisição de rede será feita a cada `setState()`. Faça a leitura no servidor dentro de `handle` e passe-a com `data`, ou carregue uma única vez dentro de `initState`.

**Adicionei `Import.localFont`, mas a fonte não aparece.**
`Import.localFont` apenas registra o arquivo na página. Para que o texto use essa fonte, você também deve adicionar a definição `fontFamily: .named('FontePersonalizada')` em `TutisellaTheme` ou `Decoration`.

**Coloquei uma nova imagem na pasta `assets/`, mas o servidor retorna 404.**
A pasta `assets/` precisa existir quando o servidor é iniciado. Certifique-se de que as novas pastas adicionadas sejam reconhecidas e escreva o caminho corretamente após `assets/`, respeitando maiúsculas e minúsculas.

## Resumo

| Necessidade | Use |
|---|---|
| Gerar endereço de imagem ou mídia | `Assets.get('images/a.png')` |
| Ler arquivo de texto ou Markdown | `await Assets.readFile('docs/giris.md')` |
| Ler dados JSON | `await Assets.readJson('data.json')` |
| Obter caminho de recurso integrado do pacote | `await getTutisellaAsset('...')` |
| Carregar Google Fonts | `Import.googleFont('...')` |
| Carregar fonte local | `Import.localFont('Nome', 'fonts/a.woff2')` |
| Adicionar CSS ou JS personalizado | `Import.css(...)` / `Import.js(...)` |
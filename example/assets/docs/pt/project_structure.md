# Organização de Grandes Projetos

Em pequenos experimentos de uma única página, é fácil manter todo o código dentro de `app.dart`. No entanto, quando o projeto cresce e adiciona dezenas de páginas, menus superiores repetidos, áreas de rodapé e rotas de servidor, um único arquivo rapidamente se torna complexo.

O Tutisella! permite que você divida seu projeto em pastas limpas sem quebrar a fronteira entre servidor e cliente.

## 1. Estrutura de pastas recomendada

Em um projeto Tutisella! em crescimento, o lado do servidor, as páginas de interface, os esquemas compartilhados e as constantes devem ficar separados entre si.

```text
my_app/
├── assets/
│   ├── docs/
│   ├── images/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── constants/
    │   ├── langs.dart
    │   └── route_names.dart
    ├── server/
    │   └── handles/
    │       └── docs.dart
    └── app/
        ├── pages/
        │   ├── home_page.dart
        │   └── docs_page.dart
        └── schemas/
            ├── top_bar.dart
            └── bottom_bar.dart
```

## 2. Arquivos de entrada e registro

### `my_app.dart`

Mantém apenas a configuração do servidor, a lista de idiomas, os roteamentos de `handle` e a chamada `Tutisella().init(...)`. Códigos de desenho de páginas ou blocos não ficam aqui.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'constants/langs.dart';
import 'server/handles/docs.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    defaultLanguage: 'tr',
    languages: langs,
    handle: (request) async {
      final parts = request.url.pathSegments;
      if (parts.firstOrNull == 'docs' && parts.length == 2) {
        return handleDocs(request);
      }
      return null;
    },
  );
}
```

### `app.dart`

Exporta a definição do tema e a lista de páginas. É o arquivo central onde todas as páginas são reunidas em uma única função `pages()`.

```dart
import 'package:tutisella/tutisella.dart';

import 'app/pages/docs_page.dart';
import 'app/pages/home_page.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
);

List<Page> pages() => [
  homePage(),
  docsPage(),
];
```

## 3. Componentes reutilizáveis com esquemas (schemas)

Você pode escrever menus superiores, rodapés, cartões ou janelas modais que aparecem em várias páginas como pequenas funções dentro de `app/schemas/`.

```dart
import 'package:tutisella/tutisella.dart';

Block topBar({required int activePage}) {
  return .row(
    mainAlignment: .spaceBetween,
    decoration: Decoration(
      width: .percent(100),
      padding: .symmetric(vertical: 14, horizontal: 24),
    ),
    contents: [
      .h2('Tutisella!'),
      .row(
        gap: .px(16),
        contents: [
          .link('/', text: Lang.get('nav_home')),
          .link('/docs', text: Lang.get('nav_docs')),
        ],
      ),
    ],
  );
}
```

Ao usar dentro de uma página, basta chamar a função. Já os esquemas que retornam vários blocos podem ser adicionados com o operador de espalhamento no formato `...bottomBar()`.

## 4. Páginas (pages) e manipuladores (handles)

Cada página é escrita em seu próprio arquivo como uma função que retorna um `Page`.

- Os arquivos dentro de `app/pages/` também são compilados para o navegador. Por isso, nunca deve haver `dart:io`, driver de banco de dados ou chave de API secreta aqui.
- Os arquivos dentro de `server/handles/` são importados apenas por `my_app.dart`. Consultas ao banco de dados, leituras de `Assets.readFile(...)` ou verificações de `Session` são feitas aqui, e o resultado é enviado para a página com `Server.getPage(path, data: ...)`.

## 5. Constantes e arquivos compartilhados

Listas de constantes puras de que tanto o servidor quanto o cliente precisam (como `langs.dart`) podem ser mantidas em uma pasta `constants/` separada.

Porém, se o mesmo arquivo for importado tanto por `my_app.dart` (ou `server/`) quanto por `app.dart` (ou `app/`), a verificação de segurança interrompe isso como um arquivo conflitante. Se você realmente tiver um arquivo de constantes seguro que ambos precisem ler, deverá declará-lo explicitamente com `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: ['constants/langs.dart'],
);
```

## 6. Erros comuns

**Importei por engano um arquivo de dentro de `server/` a partir de um arquivo de página.**
O compilador interrompe a compilação para evitar vazamento para o cliente. Estabeleça o fluxo de dados entre o manipulador do servidor e a página não por `import`, mas com `Server.getPage(..., data: ...)` ou `Client.send(...)`.

**Usei `Page.info` no esquema, mas não atualizou quando a tela cresceu.**
Defina o esquema como uma função e faça a leitura do valor de `Page.info` de forma atualizada durante a chamada de `builder` da página.

**Movi o arquivo `app.dart` para outra pasta e o projeto não abre.**
O Tutisella! procura o arquivo `app.dart` ao lado do ponto de entrada durante a compilação. Você pode dividir as subpáginas em quantas pastas quiser, mas o arquivo `app.dart` deve permanecer ao lado do arquivo principal de entrada.

## Resumo

| Pasta / Arquivo | Papel | Onde funciona? |
|---|---|---|
| `bin/my_app.dart` | Inicialização do servidor e captura de rotas | Apenas servidor |
| `bin/server/handles/` | Lógica de negócios, preparação de dados, autorização | Apenas servidor |
| `bin/app.dart` | Tema e ponto de registro de `pages()` | Servidor e cliente |
| `bin/app/pages/` | Definições de página | Servidor e cliente |
| `bin/app/schemas/` | Partes comuns de interface | Servidor e cliente |
| `bin/constants/` | Valores constantes (pode exigir `sharedFiles`) | Conforme a necessidade |

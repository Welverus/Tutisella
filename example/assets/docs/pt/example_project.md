# Projeto de Exemplo

Nesta seção, criaremos do zero uma pequena mas real aplicação web de **Bloco de Notas**, a executaremos em modo de desenvolvimento e depois a colocaremos em produção.

Nossa aplicação terá os seguintes recursos:

- Listar notas na página inicial, adicionar novas notas e excluir notas
- Página de detalhes separada para cada nota no endereço `/note/:id` e cópia para a área de transferência
- Página Sobre pronta para exportação estática no endereço `/about`
- Tema compartilhado, barra superior, notificações (`Toast`) e publicação com Docker

## 1. Criando o projeto

Abra o terminal, crie um novo projeto Dart e adicione o pacote `tutisella`.

```bash
dart create -t console my_notes
cd my_notes
dart pub add tutisella
```

A estrutura de arquivos que teremos como objetivo é a seguinte:

```text
my_notes/
├── bin/
│   ├── my_notes.dart
│   ├── app.dart
│   └── app/
│       ├── components/
│       │   └── header.dart
│       └── pages/
│           ├── home_page.dart
│           ├── note_detail_page.dart
│           └── about_page.dart
└── pubspec.yaml
```

## 2. Criando a barra superior compartilhada

Primeiro, vamos escrever a barra de navegação superior que usaremos em todas as páginas. Crie o arquivo `bin/app/components/header.dart`.

```dart
import 'package:tutisella/tutisella.dart';

Block appHeader() {
  return .nav(
    label: 'Navegação Principal',
    decoration: Decoration(
      width: .percent(100),
      padding: .px(16),
      backgroundColor: Color(0x171717),
      borderRadius: .px(12),
    ),
    contents: [
      .row(
        mainAlignment: .spaceBetween,
        crossAlignment: .center,
        contents: [
          .link(
            '/',
            contents: [
              .row(
                gap: .px(8),
                crossAlignment: .center,
                contents: [
                  .icon(Icons.note, size: 22, color: Colors.turquoise),
                  .strong('Meu Bloco de Notas'),
                ],
              ),
            ],
          ),
          .row(
            gap: .px(16),
            contents: [
              .link('/', text: 'Notas'),
              .link('/about', text: 'Sobre'),
            ],
          ),
        ],
      ),
    ],
  );
}
```

## 3. Escrevendo a página inicial

Na página inicial, listaremos as notas vindas do servidor. O usuário poderá adicionar uma nova nota por meio do formulário ou excluir uma nota. Crie o arquivo `bin/app/pages/home_page.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

List<Map<String, dynamic>>? localNotes;

Page homePage() {
  return Page(
    path: '/',
    seo: const Seo(
      title: 'Meu Bloco de Notas',
      description: 'Um bloco de notas simples feito com Tutisella.',
      includeInSitemap: true,
    ),
    builder: (data) {
      final serverNotes = (data['notes'] as List?)
              ?.map((e) => Map<String, dynamic>.from(e as Map))
              .toList() ??
          <Map<String, dynamic>>[];
      final notes = localNotes ?? serverNotes;
      return [
        .center(
          content: .column(
            gap: .px(20),
            decoration: Decoration(
              width: .percent(100),
              maxWidth: .px(640),
              padding: .px(24),
            ),
            contents: [
              appHeader(),
              .h1('Minhas Notas'),
              .form(
                onSubmit: (details) async {
                  details.preventDefault();
                  final title = State('note-title').getValue()?.trim() ?? '';
                  final body = State('note-body').getValue()?.trim() ?? '';
                  if (title.isEmpty) {
                    showWarningToast('O título da nota não pode ficar vazio.');
                    State('note-title').focus();
                    return;
                  }
                  final response = await Client.send('/api/notes/add', {
                    'title': title,
                    'body': body,
                  });
                  if (response == null || response['ok'] != true) {
                    showErrorToast('Não foi possível adicionar a nota.');
                    return;
                  }
                  localNotes = (response['notes'] as List)
                      .map((e) => Map<String, dynamic>.from(e as Map))
                      .toList();
                  State('note-title').setValue('');
                  State('note-body').setValue('');
                  setState();
                  showSuccessToast('Nota adicionada.');
                },
                contents: [
                  .column(
                    gap: .px(10),
                    decoration: Decoration(
                      padding: .px(16),
                      backgroundColor: Color(0x171717),
                      borderRadius: .px(12),
                    ),
                    contents: [
                      .formLabel('Título', forId: 'note-title'),
                      .inputText(
                        id: 'note-title',
                        placeholder: 'Exemplo: Lista de compras',
                        isRequired: true,
                      ),
                      .formLabel('Conteúdo', forId: 'note-body'),
                      .textarea(
                        id: 'note-body',
                        placeholder: 'Escreva os detalhes aqui...',
                        rows: 3,
                      ),
                      .submit('Adicionar Nota'),
                    ],
                  ),
                ],
              ),
              if (notes.isEmpty)
                .p('Nenhuma nota foi adicionada ainda.')
              else
                .column(
                  gap: .px(10),
                  contents: [
                    for (final note in notes)
                      .row(
                        id: 'note-${note['id']}',
                        mainAlignment: .spaceBetween,
                        crossAlignment: .center,
                        decoration: Decoration(
                          padding: .px(14),
                          backgroundColor: Color(0x171717),
                          borderRadius: .px(10),
                        ),
                        contents: [
                          .link(
                            '/note/${note['id']}',
                            text: note['title'].toString(),
                          ),
                          .button(
                            decoration: Decoration(
                              backgroundColor: Color(0x262626),
                            ),
                            contents: [
                              .icon(Icons.trash, size: 16),
                            ],
                            onClick: (details) async {
                              final response = await Client.send(
                                '/api/notes/delete',
                                {'id': note['id']},
                              );
                              if (response != null && response['ok'] == true) {
                                localNotes = (response['notes'] as List)
                                    .map((e) => Map<String, dynamic>.from(e as Map))
                                    .toList();
                                setState();
                                showInfoToast('Nota excluída.');
                              }
                            },
                          ),
                        ],
                      ),
                  ],
                ),
            ],
          ),
        ),
      ];
    },
  );
}
```

## 4. Escrevendo as páginas de Detalhes e Sobre

Vamos escrever a página `/note/:id` que será aberta ao clicar em uma nota. Crie o arquivo `bin/app/pages/note_detail_page.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page noteDetailPage() {
  return Page(
    path: '/note/:id',
    seo: const Seo(
      title: 'Detalhes da Nota',
    ),
    builder: (data) {
      final note = data['note'] as Map<String, dynamic>?;
      if (note == null) {
        return [
          .center(
            content: .column(
              gap: .px(16),
              decoration: Decoration(padding: .px(24)),
              contents: [
                .h2('Nota não encontrada.'),
                .link('/', text: 'Voltar para a página inicial'),
              ],
            ),
          ),
        ];
      }
      final title = note['title'].toString();
      final body = note['body'].toString();
      return [
        .center(
          content: .column(
            gap: .px(16),
            decoration: Decoration(
              width: .percent(100),
              maxWidth: .px(640),
              padding: .px(24),
            ),
            contents: [
              appHeader(),
              .h1(title),
              .p(body.isEmpty ? 'Nenhuma descrição foi informada para esta nota.' : body),
              .row(
                gap: .px(10),
                contents: [
                  .button(
                    contents: [
                      .icon(Icons.copy, size: 16),
                      .span('Copiar Texto'),
                    ],
                    onClick: (details) async {
                      final ok = await Clipboard.copy('$title\n\n$body');
                      if (ok) {
                        showSuccessToast('Copiado para a área de transferência.');
                      }
                    },
                  ),
                  .button(
                    decoration: Decoration(
                      backgroundColor: Color(0x262626),
                    ),
                    contents: [
                      .icon(Icons.arrowLeft, size: 16),
                      .span('Voltar'),
                    ],
                    onClick: (details) => Navigator.goPage('/'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ];
    },
  );
}
```

Agora vamos escrever uma página Sobre simples para demonstrar a exportação estática. Crie o arquivo `bin/app/pages/about_page.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page aboutPage() {
  return Page(
    path: '/about',
    exportStatic: true,
    seo: const Seo(
      title: 'Sobre',
      description: 'Informações sobre a aplicação Meu Bloco de Notas.',
      includeInSitemap: true,
    ),
    builder: (data) => [
      .center(
        content: .column(
          gap: .px(16),
          decoration: Decoration(
            width: .percent(100),
            maxWidth: .px(640),
            padding: .px(24),
          ),
          contents: [
            appHeader(),
            .h1('Sobre'),
            .p('Esta aplicação foi desenvolvida usando apenas Dart e Tutisella!.'),
          ],
        ),
      ),
    ],
  );
}
```

## 5. Registro de tema e páginas (app.dart)

Vamos reunir as páginas e o tema compartilhado dentro de `bin/app.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import 'app/pages/about_page.dart';
import 'app/pages/home_page.dart';
import 'app/pages/note_detail_page.dart';

TutisellaTheme get appTheme => const TutisellaTheme(
      colorScheme: .dark,
    );

List<Page> pages() => [
      homePage(),
      noteDetailPage(),
      aboutPage(),
    ];
```

> Para aplicar o tema em cada página, adicione a linha `import '../../app.dart';` nos arquivos de página correspondentes (`home_page.dart`, `note_detail_page.dart`, `about_page.dart`) e passe o parâmetro `theme: appTheme` dentro de `Page(...)`.

## 6. Escrevendo o servidor e o roteamento (my_notes.dart)

Abra o arquivo `bin/my_notes.dart` e edite seu conteúdo conforme abaixo.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

final List<Map<String, dynamic>> notes = [
  {'id': '1', 'title': 'Boas-vindas', 'body': 'Esta é a sua primeira nota de exemplo.'},
];
int nextId = 2;

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Meu Bloco de Notas',
      language: 'pt',
    ),
    handle: (request) async {
      final path = '/${request.url.path}';
      if (path == '/') {
        return Server.getPage('/', data: {'notes': notes});
      }
      if (path == '/api/notes/add') {
        final body = await Server.read(request);
        if (body == null) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        final title = body['title']?.toString().trim() ?? '';
        if (title.isEmpty) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        notes.insert(0, {
          'id': '${nextId++}',
          'title': title,
          'body': body['body']?.toString().trim() ?? '',
        });
        return Server.reply({'ok': true, 'notes': notes});
      }
      if (path == '/api/notes/delete') {
        final body = await Server.read(request);
        if (body == null) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        final id = body['id']?.toString();
        notes.removeWhere((item) => item['id'] == id);
        return Server.reply({'ok': true, 'notes': notes});
      }
      final parts = request.url.pathSegments;
      if (parts.length == 2 && parts.first == 'note') {
        final id = parts[1];
        final note = notes.where((item) => item['id'] == id).firstOrNull;
        if (note == null) {
          return Server.getPage('/404');
        }
        return Server.getPage('/note/$id', data: {'note': note});
      }
      return null;
    },
  );
}
```

## 7. Executando em modo de desenvolvimento

Agora vamos executar a aplicação:

```bash
dart run bin/my_notes.dart
```

Quando vir o endereço `http://localhost:8884` no terminal, abra-o no navegador.

1. Adicione uma nova nota e veja que ela entra na lista sem recarregar a página.
2. Clique no título da nota para ir até a página de detalhes `/note/1` e teste o botão `Copiar Texto`.
3. Navegue até a página `/about` pelo menu superior.

No modo de desenvolvimento, toda alteração feita em arquivos `.dart` é compilada automaticamente e atualiza o navegador.

## 8. Publicação

Quando terminar seus testes, defina o valor de `isDebugMode` como `false` dentro de `bin/my_notes.dart` (ou inicie o ambiente com contêiner):

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
  systemLanguage: .trTR,
  seo: const Seo(
    siteUrl: 'https://seninalanadin.com',
    siteName: 'Meu Bloco de Notas',
    language: 'pt',
  ),
  handle: ...,
);
```

Em seguida, ao executar a aplicação uma vez ou ao subir com o Docker:

```bash
docker compose up -d --build
```

O Tutisella! terá preparado para você os seguintes arquivos:
- `build/main.js`, `build/manifest.json`, `build/robots.txt`, `build/sitemap.xml`
- `build/static/about/index.html` para a página `/about` marcada como estática
- `.dockerignore`, `Dockerfile` e `docker-compose.yml` na raiz do projeto

## Resumo

Neste exemplo, reunimos as peças fundamentais do Tutisella! em uma única aplicação:

- **Separação entre servidor e cliente:** `my_notes.dart` gerenciou os dados, enquanto `app.dart` e as páginas desenharam a interface.
- **Comunicação:** Os formulários enviaram dados ao servidor com `Client.send`, e `Server.read` e `Server.reply` responderam.
- **Página dinâmica:** A requisição `/note/:id` foi capturada por meio de `handle` e preenchida com `Server.getPage`.
- **Ferramentas prontas:** `Icons`, `Clipboard`, `Navigator.goPage` e as notificações `Toast` foram usadas em linhas únicas.
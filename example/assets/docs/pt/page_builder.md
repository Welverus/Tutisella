# Estrutura de Página

Em uma aplicação web, os usuários acessam diferentes conteúdos visitando diferentes endereços. A página inicial de um site de compras, os detalhes de um produto, o perfil do usuário e o carrinho de compras podem ser citados como exemplos dessa situação.

No Tutisella!, cada uma dessas páginas é definida com a classe `Page`. O endereço da página, seu conteúdo, sua aparência, seu ciclo de vida e suas interações com o navegador são gerenciados por meio dessa classe.

Nesta seção, examinaremos a estrutura da classe `Page`, os parâmetros que ela pode receber e como as páginas são criadas.

## 1. Definindo uma página

Em sua forma mais básica, uma página pode ser criada da seguinte maneira.

```dart
Page(
  path: '/',
  builder: (data) {
    return [
      Block.h1('Página Inicial'),
      Block.p('Bem-vindo ao meu site.'),
    ];
  },
)
```

O único parâmetro obrigatório da classe `Page` é o valor `path`. No entanto, para poder exibir algum conteúdo, também precisamos definir a função `builder`.

Também é possível definir uma página dentro de uma função Dart separada.

```dart
Page homePage() {
  return Page(
    path: '/',
    builder: (data) {
      return [
        .h1('Página Inicial'),
        .p('Bem-vindo ao meu site.'),
      ];
    },
  );
}
```

Em seguida, podemos registrar a página criada dentro de `app.dart`.

```dart
List<Page> pages() => [
  homePage(),
];
```

À medida que o projeto cresce, definir cada página em um arquivo separado aumentará a legibilidade e a manutenibilidade do código-fonte.

```text
bin/
├── my_app.dart
├── app.dart
└── app/
    └── pages/
        ├── home_page.dart
        ├── about_page.dart
        └── contact_page.dart
```

Essa estrutura de diretórios é apenas uma recomendação. O Tutisella! não impõe nenhuma obrigação sobre em quais subdiretórios você deve armazenar suas páginas.

## 2. Parâmetros de Page

A classe `Page` oferece vários parâmetros para gerenciar diferentes características de uma página.

| Parâmetro | Tipo | Descrição |
|---|---|---|
| `path` | `String` | Define o endereço da página. |
| `builder` | `Function` | Constrói a interface da página. |
| `decoration` | `Decoration?` | Define as propriedades CSS do corpo da página. |
| `theme` | `TutisellaTheme?` | Define o tema geral da página. |
| `isDarkTheme` | `bool?` | Gerencia as notificações do navegador relacionadas ao tema escuro. |
| `seo` | `Seo?` | Define as informações de SEO específicas da página. |
| `imports` | `List<Import>?` | Adiciona recursos externos à página. |
| `pageStarted` | `Function?` | É executado quando a página é iniciada no lado do cliente. |
| `pageClosed` | `Function?` | É executado quando a página atual é fechada em uma transição de página dentro da aplicação. |
| `exportStatic` | `bool?` | Permite exportar a página de forma estática. |
| `cacheEnabled` | `bool` | Ativa o cache da página. |
| `cacheDuration` | `Duration` | Define por quanto tempo a página pode ser mantida em cache. |
| `preloadEnabled` | `bool` | Permite que a página seja pré-carregada. |
| `windowEvents` | `Map<String, EventCallback>` | Define eventos pertencentes à janela do navegador. |
| `documentEvents` | `Map<String, EventCallback>` | Define eventos pertencentes ao documento HTML. |

Além desses parâmetros, diversos eventos do navegador podem ser definidos diretamente na classe `Page`.

Você pode consultar todos os parâmetros e valores padrão da classe no [código-fonte de Page](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart).

## 3. Path e endereços de página

`path` define por qual caminho de URL uma página pode ser acessada.

```dart
Page(
  path: '/about',
  builder: (data) => [
    .h1('Sobre Nós'),
  ],
)
```

No ambiente de desenvolvimento, essa página pode ser acessada pelo endereço `http://localhost:8884/about`.

Vamos definir várias páginas.

```dart
List<Page> pages() => [
  Page(
    path: '/',
    builder: (_) => [
      .h1('Página Inicial'),
    ],
  ),
  Page(
    path: '/about',
    builder: (_) => [
      .h1('Sobre Nós'),
    ],
  ),
  Page(
    path: '/contact',
    builder: (_) => [
      .h1('Contato'),
    ],
  ),
];
```

O Tutisella! compara o endereço da requisição recebida com as páginas registradas para determinar qual página será gerada.

| Endereço da requisição | Página exibida |
|---|---|
| `/` | Página Inicial |
| `/about` | Sobre Nós |
| `/contact` | Contato |
| `/example` | 404 Página não encontrada |

Ao definir endereços de página, preste atenção ao uso de letras maiúsculas e minúsculas, bem como ao caractere `/` no final do endereço. No sistema de roteamento atual, `/about` e `/about/` são avaliados como endereços diferentes.

### Endereços de página dinâmicos

Considere uma aplicação de venda de livros com milhares de livros diferentes. Em vez de definir um `Page` separado para cada livro, podemos usar um endereço com variável.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      .h1('Detalhes do Livro'),
      .p('Número do livro: $id'),
    ];
  },
)
```

A expressão `:id` dentro do endereço define um parâmetro dinâmico.

| Endereço visitado | Valor de `id` |
|---|---|
| `/books/1` | `1` |
| `/books/42` | `42` |
| `/books/abc` | `abc` |

Os parâmetros dinâmicos de endereço são passados no tipo `String`. Se você espera um valor numérico, deve realizar as operações de conversão e validação por conta própria.

```dart
final id = int.tryParse(data['routeParams']['id']);
```

Você também pode definir vários parâmetros dinâmicos.

```dart
Page(
  path: '/categories/:category/books/:id',
  builder: (data) {
    final params = data['routeParams'];

    return [
      .h1('Categoria: ${params['category']}'),
      .p('Livro: ${params['id']}'),
    ];
  },
)
```

Quando o endereço `/categories/history/books/25` é visitado, `routeParams` contém os seguintes dados.

```json
{
  "category": "history",
  "id": "25"
}
```

O Tutisella! avalia primeiro os endereços fixos e, em seguida, os endereços dinâmicos. Portanto, quando `/books/new` e `/books/:id` são definidos juntos, uma requisição feita para `/books/new` corresponde à página fixa.

Essas operações são realizadas pelos métodos `isDynamic`, `matchPath()` e `find()` da classe `Page`.

[Ver código-fonte | Algoritmo de correspondência de páginas](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/page.dart#L144-L186)

## 4. Função Builder

`builder` é a função que gera o conteúdo da página a ser exibido ao usuário.

Sua definição no código-fonte é a seguinte.

```dart
final List<Block> Function(Map<String, dynamic> data)? builder;
```

Dessa definição podemos extrair três conclusões importantes.

- `builder` recebe um `Map<String, dynamic>` como parâmetro.
- Retorna uma `List<Block>`.
- É uma função que executa de forma síncrona.

Dentro do builder você pode usar expressões condicionais, laços, variáveis e funções do Dart.

```dart
Page(
  path: '/books',
  builder: (data) {
    final books = [
      'Dom Casmurro',
      'Vidas Secas',
      'Capitães da Areia',
    ];

    return [
      .h1('Minha Biblioteca'),

      if (books.isEmpty)
        .p('Ainda não há nenhum livro.'),

      for (final book in books)
        .p(book),
    ];
  },
)
```

Neste exemplo, utilizamos as expressões `if` e `for` do Dart que podem ser usadas dentro de coleções.

Quando adicionamos um novo livro à lista e a interface é reavaliada, o novo livro também aparecerá automaticamente no conteúdo.

Para mais informações sobre esses recursos da linguagem, consulte a documentação de [Dart Collections](https://dart.dev/language/collections).

### Quando o Builder é executado?

A função `builder` pode ser chamada várias vezes ao longo do tempo de execução da aplicação.

Por exemplo:

- Quando o servidor gera o documento HTML inicial,
- Quando o navegador prepara a interface no lado do cliente,
- Quando `setState()` é chamado,
- Quando as informações de tela usadas pela página mudam,
- Quando ocorre uma transição de página dentro da aplicação.

Por esse motivo, você deve evitar realizar dentro do `builder` operações que não deseja que sejam repetidas a cada chamada.

O uso abaixo é um exemplo disso.

```dart
builder: (data) {
  Client.send('/api/visit', {});

  return [
    .h1('Página Inicial'),
  ];
},
```

Essa abordagem pode fazer com que a mesma requisição HTTP seja repetida sempre que a interface for reconstruída.

Para operações únicas no cliente, você pode preferir `pageStarted`; para ações iniciadas pelo usuário, as respectivas funções de evento.

## 5. O parâmetro data dentro do Builder

O parâmetro `data` passado para a função `builder` carrega os dados necessários durante a construção da página.

Esses dados podem ser definidos pelo servidor.

Por exemplo, suponha que o servidor gere a seguinte resposta.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'age': 25,
    'isPremium': true,
  },
);
```

Podemos usar esses dados diretamente dentro da página.

```dart
Page(
  path: '/profile',
  builder: (data) {
    final username = data['username'] as String? ?? 'Visitante';
    final age = data['age'] as int?;
    final isPremium = data['isPremium'] == true;

    return [
      .h1(username),

      if (age != null)
        .p('Idade: $age'),

      if (isPremium)
        .strong('Membro Premium'),
    ];
  },
)
```

`Server.getPage()` deve ser usado dentro da função `handle` do servidor e o endereço fornecido deve corresponder ao endereço da requisição.

Os dados transmitidos precisam ser conversíveis para o formato JSON.

### Como os dados são transmitidos para o navegador?

O Tutisella! converte os dados da página vindos do servidor para o formato JSON. Em seguida, usando UTF-8 e Base64, os insere em um elemento `meta` no documento HTML.

```html
<meta name="tutisella-page-data" content="...">
```

O código JavaScript no lado do cliente lê esses dados e os converte novamente em objetos Dart. Assim, servidor e cliente podem usar os mesmos dados iniciais.

**Importante para a segurança:** Base64 é um método de codificação e não oferece sigilo. Todas as informações que você adiciona em `data` podem ser lidas pelo navegador. Mesmo um valor que você não exibe na interface estará presente no código-fonte HTML.

Por esse motivo, você não deve incluir senhas, chaves de API privadas ou informações que devam permanecer apenas no servidor dentro de `data`.

Implementações relacionadas:

- [Preparação dos dados da página no lado do servidor](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)
- [Leitura dos dados da página no lado do cliente](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 6. Configurando a aparência da página

O Tutisella! oferece os parâmetros `decoration` e `theme` para gerenciar a aparência de uma página.

### Decoration

O `Decoration` passado para a página define as propriedades de estilo do elemento `body` no documento HTML.

```dart
Page(
  path: '/',
  decoration: Decoration(
    display: .flex,
    flexDirection: .column,
    alignItems: .center,
    justifyContent: .center,
    minHeight: .vh(100),
    backgroundColor: Color(0x171717),
    scrollBar: ScrollBar(visible: false),
  ),
  builder: (_) => [
    .h1('Olá Mundo!'),
    .p('Estou no centro da página.'),
  ],
)
```

Neste exemplo, os componentes diretamente filhos da página são centralizados horizontal e verticalmente.

### Theme

`TutisellaTheme` define a aparência geral dos componentes usados dentro da página.

```dart
final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  surface: Color(0x171717),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

Podemos usar o tema criado em várias páginas.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Página Inicial'),
  ],
)
```

O valor padrão do parâmetro `isDarkTheme` é definido como `true`. Esse parâmetro controla o envio de metadados relacionados ao esquema de cores escuro para o navegador. Já as cores do tema são configuradas através de `TutisellaTheme`.

[Ver código-fonte | TutisellaTheme](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/theme.dart)

## 7. Recursos externos e SEO

### Imports

Você pode querer usar fontes externas, arquivos CSS ou bibliotecas JavaScript dentro de uma página.

Esses recursos podem ser definidos com o parâmetro `imports`.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono'),
    Import.css('/assets/styles.css'),
    Import.js('/assets/script.js'),
  ],
  builder: (_) => [
    .h1('Página Inicial'),
  ],
)
```

O Tutisella! adiciona os recursos definidos à seção `head` do documento HTML.

Entre os tipos de recursos suportados estão `googleFont`, `localFont`, `css`, `js` e `favicon`.

[Ver código-fonte | Import](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/assets/import.dart)

### SEO

Cada página pode ter suas próprias informações para mecanismos de busca e redes sociais.

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'Sobre Nós',
    description: 'Informações sobre nossa equipe e nossos trabalhos.',
    language: 'pt',
    keywords: [
      'Tutisella',
      'Dart',
      'Desenvolvimento web',
    ],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Sobre Nós'),
  ],
)
```

O Tutisella! mescla as configurações gerais de SEO definidas em `Tutisella().init()` com as configurações específicas da página.

Assim, você não precisa redefinir todas as vezes as informações comuns a todas as páginas.

[Ver código-fonte | Seo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

## 8. Ciclo de vida da página

O início da exibição de uma página e o fechamento da página atual quando o usuário navega para outra página são duas etapas importantes que a aplicação precisa gerenciar.

O Tutisella! oferece as funções `pageStarted` e `pageClosed` para essas operações.

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('Página de perfil iniciada.');
  },

  pageClosed: () {
    print('Saiu da página de perfil.');
  },

  builder: (_) => [
    .h1('Perfil'),
  ],
)
```

### pageStarted

É executada após a interface da página no lado do cliente ser preparada.

Pode ser usada para as seguintes operações.

- Realizar requisições HTTP.
- Ler informações do banco de dados local.
- Iniciar animações.
- Criar temporizadores.
- Atualizar o estado de um componente específico.

```dart
Page(
  path: '/profile',

  pageStarted: () async {
    final result = await Client.send('/api/profile', {});

    if (result == null) {
      State('username').setText('Não foi possível obter as informações.');
      return;
    }

    State('username').setText(
      result['username'] as String? ?? 'Visitante',
    );
  },

  builder: (_) => [
    .h1('Perfil'),
    .p('Carregando...', id: 'username'),
  ],
)
```

Neste exemplo, quando a página é criada pela primeira vez, um texto de carregamento é exibido ao usuário. Quando a resposta do servidor é recebida, o conteúdo do componente correspondente é atualizado.

### pageClosed

Nas transições de página dentro da aplicação gerenciadas pelo Tutisella!, é executada ao sair da página atual.

É especialmente útil para liberar recursos que você criou.

```dart
import 'dart:async';
import 'package:tutisella/tutisella.dart';

Timer? timer;

Page clockPage() {
  return Page(
    path: '/clock',

    pageStarted: () {
      timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) {
          State('clock').setText(
            DateTime.now().toString(),
          );
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (_) => [
      .h1('Relógio'),
      .p('Preparando...', id: 'clock'),
    ],
  );
}
```

Quando o usuário muda para outra página, o temporizador é interrompido. Dessa forma, operações desnecessárias não continuam sendo executadas para uma página que não está mais sendo exibida.

Não há garantia de que a função `pageClosed` será executada ao fechar a aba do navegador ou ao recarregar completamente a página. Você não deve depender apenas dessa função para salvar dados críticos.

## 9. Eventos da página

Além das funções de ciclo de vida, você também pode ouvir diretamente os eventos gerados pelo navegador.

```dart
Page(
  path: '/',

  onResize: (details) {
    print('Largura da tela: ${Page.info.width}');
  },

  onOnline: (details) {
    print('Conexão com a internet estabelecida.');
  },

  onOffline: (details) {
    print('Conexão com a internet perdida.');
  },

  builder: (_) => [
    .h1('Página Inicial'),
  ],
)
```

Os eventos de página mais utilizados são os seguintes.

| Evento | Condição de ocorrência |
|---|---|
| `onLoad` | Quando o carregamento da página e dos recursos relacionados é concluído |
| `onResize` | Quando o tamanho da janela do navegador muda |
| `onScroll` | Quando o documento é rolado |
| `onFocus` | Quando a janela do navegador ganha foco |
| `onBlur` | Quando a janela do navegador perde foco |
| `onOnline` | Quando o navegador fica online |
| `onOffline` | Quando o navegador fica offline |
| `onVisibilityChange` | Quando o estado de visibilidade do documento muda |
| `onHashChange` | Quando o fragmento dentro da URL muda |
| `onPopState` | Quando o registro ativo no histórico do navegador muda |
| `onBeforeUnload` | Quando o documento está prestes a ser fechado ou recarregado |

Para definições de eventos mais específicas, você pode utilizar os parâmetros `windowEvents` e `documentEvents`.

Para informações detalhadas sobre o funcionamento dos eventos do navegador, consulte a documentação [MDN Web Events](https://developer.mozilla.org/en-US/docs/Web/Events).

## 10. Acessando informações da página com Page.info

`Page.info` é uma propriedade estática que fornece informações sobre a página atual e o ambiente de execução.

Você não precisa criar um novo objeto `Page` para acessar essa propriedade.

```dart
final info = Page.info;
```

Por exemplo, podemos alterar o conteúdo da página de acordo com a largura da tela do usuário.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;

    return [
      .h1('Página Inicial'),

      if (info.isMobile)
        .p('Visualização móvel'),

      if (info.isTablet)
        .p('Visualização para tablet'),

      if (info.isDesktop)
        .p('Visualização para desktop'),
    ];
  },
)
```

O Tutisella! monitora as informações de tela lidas dentro do `builder`. Quando um dos valores correspondentes muda, ele garante que a interface seja reavaliada.

| Propriedade | Descrição |
|---|---|
| `width`, `height` | Dimensões da área de visualização do navegador |
| `screenWidth`, `screenHeight` | Dimensões da tela |
| `isMobile` | Se a largura for menor que 768 pixels |
| `isTablet` | Se a largura estiver entre 768 e 1024 pixels |
| `isDesktop` | Se a largura for de pelo menos 1024 pixels |
| `isBrowser` | Se o código estiver executando no ambiente do navegador |
| `isDebugMode` | Se o modo de desenvolvimento estiver ativo |
| `isStatic` | Se estiver em uma página gerada estaticamente |
| `path` | Caminho de endereço da página atual |
| `queryParameters` | Parâmetros de consulta da URL |
| `seo` | Informações de SEO da página atual |

Como no lado do servidor as dimensões reais da tela do usuário ainda não são conhecidas, os valores 1024×768 são usados por padrão. Quando o navegador começa a executar, as dimensões reais são obtidas.

`Page.info` usa implementações diferentes de acordo com a plataforma.

- [Classe PageInfo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info.dart)
- [Implementação do servidor](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_server.dart)
- [Implementação do navegador](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_web.dart)

## 11. Cache e pré-carregamento

O Tutisella! oferece um sistema de cache opcional para acelerar as transições entre páginas.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (_) => [
    .h1('Sobre Nós'),
  ],
)
```

Os valores padrão dessas propriedades são os seguintes.

| Parâmetro | Valor padrão |
|---|---|
| `cacheEnabled` | `false` |
| `preloadEnabled` | `false` |
| `cacheDuration` | 5 minutos |

### Cache

Quando o cache está ativado, o Tutisella! pode armazenar respostas de página adequadas na memória do cliente.

Para páginas geradas no lado do servidor, são utilizados os mecanismos `ETag` e `If-None-Match`. Se o conteúdo não tiver mudado, o servidor pode retornar uma resposta `304 Not Modified`.

Assim, evita-se que o mesmo conteúdo HTML seja transferido novamente.

### Pré-carregamento

Para pré-carregar uma página que o usuário provavelmente visitará, o método abaixo pode ser utilizado.

```dart
Navigator.preloadPage('/about');
```

Para que o pré-carregamento funcione, tanto `cacheEnabled` quanto `preloadEnabled` da página de destino devem estar ativados.

Páginas que utilizam o sistema de sessão não são armazenadas em cache para proteger os dados específicos do usuário.

Você pode consultar os detalhes desse mecanismo nas fontes abaixo.

- [Tutisella! Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [Respostas de cache do servidor](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | HTTP Caching](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching)

## 12. Páginas estáticas

Páginas cujo conteúdo não muda com frequência e que podem ser geradas da mesma forma para cada visitante podem ser exportadas estaticamente.

```dart
Page(
  path: '/about',
  exportStatic: true,
  builder: (_) => [
    .h1('Sobre Nós'),
    .p('Informações sobre nossa equipe.'),
  ],
)
```

Durante a compilação de produção, essa página é exportada para o seguinte local.

```text
build/static/about/index.html
```

Páginas geradas estaticamente também podem suportar interações do usuário por meio de JavaScript. No entanto, para operações realizadas no lado do servidor, é necessário um servidor em execução à parte.

Endereços dinâmicos como `/products/:id` não podem ser exportados diretamente de forma estática. Durante a exportação estática, o endereço da página precisa estar previamente definido.

[Ver código-fonte | StaticExport](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/static_export.dart)

## 13. O que acontece quando uma página não é encontrada?

Quando o Tutisella! não encontra uma página correspondente ao endereço visitado, ele gera uma página 404 padrão.

Para projetar sua própria página de erro, você pode definir uma Page com o endereço `/404`.

```dart
Page notFoundPage() {
  return Page(
    path: '/404',
    seo: const Seo(
      title: 'Página não encontrada',
      noIndex: true,
    ),
    builder: (_) => [
      .column(
        mainAlignment: .center,
        crossAlignment: .center,
        gap: .px(12),
        decoration: Decoration(
          minHeight: .vh(100),
        ),
        contents: [
          .h1('404'),
          .p('A página que você procura não foi encontrada.'),
          .link('/', text: 'Voltar para a página inicial'),
        ],
      ),
    ],
  );
}
```

Basta adicionar essa página à função `pages()`, assim como as suas outras páginas.

```dart
List<Page> pages() => [
  homePage(),
  aboutPage(),
  notFoundPage(),
];
```

O Tutisella! usa essa página para endereços sem correspondência e define o código de status HTTP como `404`.

Em endereços dinâmicos, porém, há um detalhe importante. Quando a rota `/books/:id` é definida, o endereço `/books/999` é uma correspondência de rota válida. Contudo, o framework não tem como saber por si só se existe um livro de número 999 na fonte de dados.

Nesses casos, verificar a existência do registro no lado do servidor e gerar a resposta HTTP apropriada é responsabilidade da aplicação.
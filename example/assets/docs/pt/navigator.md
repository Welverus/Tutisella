# Navegando com o Navigator!

Em uma aplicação web, os usuários precisam conseguir se mover entre diferentes páginas. Visualizar os detalhes de um produto, acessar o painel do usuário após fazer login ou voltar para uma página visitada anteriormente são exemplos dessas ações.

No Tutisella!, podemos gerenciar as transições entre páginas com a classe `Navigator`.

Além das transições de página, o `Navigator` também cuida do gerenciamento do histórico do navegador, do pré-carregamento de páginas, do armazenamento em cache e da preservação das posições de rolagem.

## 1. O que é o Navigator?

O `Navigator` é a classe de navegação do Tutisella! que funciona no lado do cliente.

Como todos os seus métodos são definidos como estáticos, você não precisa criar um objeto `Navigator`.

```dart
Navigator.goPage('/about');
```

Essa instrução faz com que o usuário vá para o endereço `/about`.

Por exemplo, ao clicar em um botão, podemos abrir a página de perfil.

```dart
Block.button(
  text: 'Ver meu perfil',
  onClick: (details) {
    Navigator.goPage('/profile');
  },
)
```

Em condições adequadas, o Tutisella! consegue renderizar a página de destino sem recarregar completamente o documento HTML atual. Assim, ele oferece uma experiência de navegação semelhante à de uma SPA (Single Page Application) entre páginas com endereços independentes.

> O `Navigator` funciona no ambiente do navegador. Para redirecionamentos HTTP realizados no lado do servidor, você deve usar as classes `handle` e `Response`.

[Ver código-fonte | Classe Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)

## 2. Métodos e propriedades do Navigator

Todos os métodos e propriedades públicos oferecidos pela classe `Navigator` estão listados na tabela abaixo.

| Método ou propriedade | Tipo de retorno | Função |
|---|---|---|
| `goPage(path)` | `Future<bool>` | Navega para o endereço especificado. |
| `replacePage(path)` | `Future<bool>` | Muda para outra página substituindo o registro atual do histórico. |
| `backPage()` | `void` | Volta no histórico do navegador. |
| `forwardPage()` | `void` | Avança no histórico do navegador. |
| `reloadPage()` | `Future<bool>` | Recarrega a página atual com seu conteúdo atualizado. |
| `preloadPage(path)` | `Future<bool>` | Tenta pré-carregar a página de destino. |
| `clearPageCache()` | `void` | Limpa o cache de páginas. |
| `isNavigating` | `bool` | Informa se há uma solicitação de navegação interna em andamento. |
| `cacheCount` | `int` | Retorna a quantidade de páginas válidas presentes no cache. |

## 3. Mudando de página com GoPage

O método `goPage()` é usado para fazer a transição para o endereço especificado.

Vamos preparar uma aplicação simples composta por duas páginas diferentes.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Página Inicial'),

      Block.button(
        text: 'Sobre Nós',
        onClick: (details) {
          Navigator.goPage('/about');
        },
      ),
    ],
  ),

  Page(
    path: '/about',
    builder: (data) => [
      Block.h1('Sobre Nós'),

      Block.button(
        text: 'Voltar para a página inicial',
        onClick: (details) {
          Navigator.goPage('/');
        },
      ),
    ],
  ),
];
```

Quando o usuário clica no botão Sobre Nós, o endereço do navegador muda para `/about` e o conteúdo da página correspondente é exibido.

### Uso assíncrono

O método `goPage()` retorna um `Future<bool>`.

```dart
Block.button(
  text: 'Ir para o meu perfil',
  onClick: (details) async {
    final result = await Navigator.goPage('/profile');

    if (!result) {
      print('Não foi possível realizar a transição de página.');
    }
  },
)
```

Quando a solicitação de transição é cancelada ou não pode ser processada, o valor `false` pode ser retornado.

O valor `true` indica que a operação de navegação foi executada ou delegada ao mecanismo de navegação padrão do navegador. Ele não garante necessariamente que o servidor de destino tenha retornado uma resposta HTTP bem-sucedida.

### Navegando para endereços externos

O `goPage()` também pode ser usado para acessar outro site.

```dart
Navigator.goPage(
  'https://github.com/Welverus/Tutisella',
);
```

Para endereços HTTP e HTTPS externos, o mecanismo de navegação padrão do navegador é utilizado.

## 4. ReplacePage e o histórico do navegador

A principal diferença entre os métodos `goPage()` e `replacePage()` está na forma como eles gerenciam o histórico do navegador.

Vamos imaginar que um usuário visitou as seguintes páginas em sequência.

```text
Página Inicial → Entrar → Painel do Usuário
```

Se executarmos a operação abaixo após o usuário fazer login com sucesso:

```dart
Navigator.goPage('/dashboard');
```

O histórico do navegador ficará assim.

```text
/
└── /login
    └── /dashboard
```

Quando o usuário pressionar o botão de voltar do navegador, ele retornará ao endereço `/login`.

No entanto, após o processo de login, podemos usar o método abaixo.

```dart
Navigator.replacePage('/dashboard');
```

Nesse caso, o registro `/login` atual é substituído por `/dashboard`.

```text
/
└── /dashboard
```

Quando o usuário pressionar o botão de voltar, ele retornará à página inicial.

| Uso | Comportamento no histórico do navegador |
|---|---|
| `goPage('/profile')` | Cria um novo registro ao mudar para outro endereço. |
| `replacePage('/profile')` | Substitui o registro atual. |

O `replacePage()` é especialmente útil nas seguintes situações.

- Ir para o painel do usuário após um login bem-sucedido.
- Abrir a página de perfil após a conclusão do cadastro.
- Sair de uma tela de carregamento temporária.
- Evitar a criação de registros desnecessários no histórico quando filtros de busca mudam.

Essas operações são realizadas por meio do mecanismo History API do navegador.

- [MDN | History.pushState](https://developer.mozilla.org/en-US/docs/Web/API/History/pushState)
- [MDN | History.replaceState](https://developer.mozilla.org/en-US/docs/Web/API/History/replaceState)

## 5. Movendo-se pelo histórico do navegador

### BackPage

É usado para voltar ao registro anterior no histórico do navegador.

```dart
Block.button(
  text: 'Voltar',
  onClick: (details) {
    Navigator.backPage();
  },
)
```

### ForwardPage

É usado para avançar para o próximo registro no histórico do navegador.

```dart
Block.button(
  text: 'Avançar',
  onClick: (details) {
    Navigator.forwardPage();
  },
)
```

Vamos imaginar que temos o seguinte histórico de navegação.

```text
Página Inicial → Livros → Detalhes do Livro
```

Se chamarmos `backPage()` enquanto estivermos na página de detalhes do livro, voltaremos para a página de livros.

```text
Página Inicial → [Livros] → Detalhes do Livro
```

Em seguida, se chamarmos `forwardPage()`, chegaremos novamente aos detalhes do livro.

```text
Página Inicial → Livros → [Detalhes do Livro]
```

Esses métodos utilizam o próprio histórico do navegador. Portanto, também podem existir sites externos à aplicação no histórico do usuário.

Se você quiser garantir que o usuário chegue a uma página específica com certeza, deve informar o endereço correspondente explicitamente por meio de `goPage()` ou `replacePage()`.

## 6. Recarregando a página com ReloadPage

Você pode usar o método `reloadPage()` para obter o conteúdo atualizado da página atual.

```dart
Block.button(
  text: 'Atualizar',
  onClick: (details) async {
    await Navigator.reloadPage();
  },
)
```

Ao recarregar o endereço atual, esse método não utiliza a cópia existente no cache de páginas do Tutisella! e não adiciona um novo registro ao histórico do navegador.

Ele é especialmente útil quando dados alterados no lado do servidor precisam ser buscados novamente.

### Diferença entre ReloadPage e setState

Ambos os métodos podem fazer com que o conteúdo exibido mude. No entanto, seus princípios de funcionamento são diferentes.

| Recurso | `setState()` | `Navigator.reloadPage()` |
|---|---|---|
| Reavalia a interface atual | Sim | Sim |
| Solicita o conteúdo atualizado da página ao servidor | Não | Sim |
| Mantém o endereço atual | Sim | Sim |
| Cria um novo registro no histórico | Não | Não |
| Executa o ciclo de vida de transição de página | Não | Sim na atualização interna |

Por exemplo, você pode usar `setState()` ao alterar o valor de um contador e `reloadPage()` quando quiser buscar novamente uma lista de produtos atualizada no servidor.

## 7. Navegando entre páginas dinâmicas

Os endereços de página dinâmicos do Tutisella! são suportados pelo `Navigator`.

Vamos definir uma página de detalhes do livro.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      Block.h1('Detalhes do Livro'),
      Block.p('Número do livro: $id'),
    ];
  },
)
```

Em seguida, podemos ir para a página do livro desejado.

```dart
Navigator.goPage('/books/42');
```

Nesse caso, `routeParams` contém os seguintes dados.

```json
{
  "id": "42"
}
```

Em uma aplicação real, podemos obter o endereço a partir de variáveis.

```dart
Block bookButton(String id, String title) {
  return Block.button(
    text: title,
    onClick: (details) {
      Navigator.goPage('/books/${Uri.encodeComponent(id)}');
    },
  );
}
```

Podemos usar a função que criamos para diferentes livros.

```dart
Page(
  path: '/books',
  builder: (data) => [
    bookButton('42', 'Dom Casmurro'),
    bookButton('43', 'Capitães da Areia'),
    bookButton('44', 'A Hora da Estrela'),
  ],
)
```

Assim, podemos realizar transições entre páginas pertencentes a diferentes livros com uma única definição dinâmica de `Page`.

### Parâmetros de consulta (Query)

Também é possível enviar parâmetros adicionais pela URL durante a navegação.

```dart
Navigator.goPage('/search?q=dart&page=2');
```

Ao montar um endereço com valores recebidos do usuário, você pode aproveitar a classe `Uri` do Dart.

```dart
final url = Uri(
  path: '/search',
  queryParameters: {
    'q': 'Programação em Dart',
    'page': '2',
  },
);

Navigator.goPage(url.toString());
```

A classe `Uri` realiza a codificação de URL necessária para espaços e caracteres especiais.

No lado do servidor, você pode acessar esses parâmetros dentro de `handle` por meio de `request.url.queryParameters`.

## 8. Navegando para uma seção específica dentro da página

A parte que aparece após o caractere `#` em uma URL é chamada de **fragment**.

Usando um fragment, podemos alcançar um elemento HTML específico dentro de uma página.

```dart
Page(
  path: '/article',
  builder: (data) => [
    Block.h1('Programação em Dart'),

    Block.button(
      text: 'Ir para os comentários',
      onClick: (details) {
        Navigator.goPage('/article#comments');
      },
    ),

    Block.p('Conteúdo do artigo...'),

    Block.h2(
      'Comentários',
      id: 'comments',
    ),
  ],
)
```

Quando o usuário clica no botão, o Tutisella! encontra o elemento com o identificador `comments` e rola até a área visível.

Quando a única diferença entre o endereço atual e o endereço de destino é o fragment, o Tutisella! consegue executar essa ação sem solicitar novamente o conteúdo HTML da página.

```dart
Navigator.goPage('#comments');
```

Esse recurso é especialmente útil em páginas longas de documentação, artigos e seções de índice.

## 9. Relação entre Block.link e Navigator

Você não precisa definir sempre um botão e uma função `onClick` para fazer a transição para uma página.

Para isso, o Tutisella! oferece um componente de link pronto.

```dart
Block.link(
  '/about',
  text: 'Sobre Nós',
)
```

Esse componente gera um elemento `a` no lado do HTML.

```html
<a href="/about" data-tutisella-navigate="1">
  Sobre Nós
</a>
```

O atributo `data-tutisella-navigate` indica que o link pode ser gerenciado pelo sistema de navegação do Tutisella! em condições adequadas.

Quando o usuário clica no link, o Tutisella! avalia o endereço de destino e, se houver uma página interna correspondente, realiza a transição por meio de `Navigator.goPage()`.

### Usando o comportamento padrão do navegador

Se você quiser que um link seja gerenciado diretamente pelo navegador, pode usar o parâmetro `native`.

```dart
Block.link(
  '/about',
  text: 'Sobre Nós',
  native: true,
)
```

### Abrindo em uma nova aba

```dart
Block.link(
  'https://github.com/Welverus/Tutisella',
  text: 'Ver no GitHub',
  target: '_blank',
)
```

Quando `target: '_blank'` é usado, o Tutisella! também adiciona o atributo `rel="noopener noreferrer"` por padrão.

### Criando um menu de navegação

Podemos agrupar vários links dentro de `Block.nav()`.

```dart
Block.nav(
  label: 'Menu Principal',
  contents: [
    Block.link('/', text: 'Página Inicial'),
    Block.link('/books', text: 'Livros'),
    Block.link('/about', text: 'Sobre Nós'),
    Block.link('/contact', text: 'Contato'),
  ],
)
```

Usar `Block.link()` para links normais de página preserva recursos nativos do navegador, como copiar o link e abrir em uma nova aba.

Quando você quiser mudar de página programaticamente como resultado de uma ação, pode usar os métodos do `Navigator`.

[Ver código-fonte | Navigation e Block.link](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 10. Cache de páginas

Vamos imaginar uma aplicação em que o usuário visita as mesmas páginas repetidamente.

Transferir novamente o mesmo conteúdo HTML a cada transição pode aumentar o tráfego de rede. O Tutisella! oferece um mecanismo de cache que pode reduzir esse custo armazenando conteúdos de página adequados na memória do cliente.

O comportamento do cache pode ser configurado separadamente para cada página.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (data) => [
    Block.h1('Sobre Nós'),
    Block.p('Nossas informações institucionais.'),
  ],
)
```

| Parâmetro | Valor padrão | Função |
|---|---|---|
| `cacheEnabled` | `false` | Permite que a página seja armazenada em cache. |
| `cacheDuration` | 5 minutos | Define por quanto tempo a página pode permanecer no cache. |
| `preloadEnabled` | `false` | Permite que a página seja pré-carregada. |

### Como funciona o cache?

Nas páginas geradas pelo servidor cuja inclusão em cache é permitida, o Tutisella! utiliza o mecanismo `ETag` do HTTP.

O servidor gera um valor `ETag` a partir do hash SHA-256 do conteúdo HTML que produziu.

Quando o usuário visita a mesma página novamente, o cliente envia ao servidor as informações de validação do conteúdo em cache.

```http
If-None-Match: "abc123"
```

Se o conteúdo não tiver mudado, o servidor pode responder com o código de status abaixo.

```http
304 Not Modified
```

Nesse caso, o cliente utiliza o conteúdo HTML que havia armazenado anteriormente.

Se o conteúdo tiver mudado, o servidor envia o documento HTML atualizado e o cache é renovado.

```text
Solicitação de página
     │
     ▼
Há registro no cache?
     │
     ├── Não → Buscar o conteúdo HTML
     │
     └── Sim → Validar no servidor
                    │
                    ├── 304 → Usar o conteúdo em cache
                    │
                    └── 200 → Usar o novo conteúdo
```

Portanto, o fato de o cache estar ativado não significa necessariamente que a solicitação HTTP deixará de existir. Enquanto a atualidade do conteúdo é validada, evita-se transferir novamente o mesmo documento HTML.

### Consultando a quantidade de páginas em cache

```dart
final count = Navigator.cacheCount;

print('Há $count páginas no cache.');
```

### Limpando o cache

```dart
Navigator.clearPageCache();
```

Essa ação limpa o cache de navegação do Tutisella! e cancela as operações de pré-carregamento em andamento.

O histórico do navegador, os dados do IndexedDB e outras áreas de armazenamento não são afetados por essa operação.

### Limites do cache

Na implementação atual do Navigator, existem alguns limites máximos para restringir o consumo de memória.

| Característica | Limite máximo |
|---|---|
| Quantidade de páginas no cache | 12 |
| Comprimento total de HTML | 2.097.152 caracteres |
| Comprimento de HTML de uma única página | 524.288 caracteres |
| Duração do cache | 30 minutos |
| Pré-carregamentos simultâneos | 2 |

Respostas do servidor que utilizam informações de sessão e respostas com o cabeçalho `Cache-Control: no-store` não são armazenadas no cache de navegação.

- [Ver código-fonte | Mecanismo de cache do Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [Ver código-fonte | NavigationResponse](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | ETag](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/ETag)

## 11. Pré-carregando páginas com PreloadPage

O pré-carregamento, ou **preloading** em inglês, é o processo de preparar o conteúdo de uma página que o usuário provavelmente visitará antes mesmo de ele navegar até ela.

Vamos imaginar que um usuário que está visualizando uma lista de livros tenha alta probabilidade de acessar os detalhes de um livro.

Primeiro, vamos ativar os recursos necessários na página de destino.

```dart
Page(
  path: '/books/:id',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  builder: (data) {
    final id = data['routeParams']['id'];

    return [
      Block.h1('Detalhes do Livro'),
      Block.p('Número do livro: $id'),
    ];
  },
)
```

Agora já podemos tentar pré-carregar a página correspondente.

```dart
final result = await Navigator.preloadPage('/books/42');

if (result) {
  print('A página do livro está pronta no cache.');
}
```

Essa operação não altera a página em que o usuário está nem o histórico do navegador.

### Pré-carregamento automático com movimentos do mouse

O Tutisella! oferece suporte ao pré-carregamento automático em links `Block.link()` adequados.

```dart
Block.link(
  '/books/42',
  text: 'Dom Casmurro',
)
```

Quando o usuário passa o cursor do mouse sobre o link, o Tutisella! verifica as configurações de pré-carregamento da página de destino.

Quando o cursor permanece sobre o link por aproximadamente 100 milissegundos, a operação de pré-carregamento pode ser iniciada.

Graças a esse comportamento, o conteúdo da página de destino começa a ser preparado antes que o usuário clique no link.

Para que o pré-carregamento funcione, as condições abaixo devem ser atendidas na página de destino.

```dart
cacheEnabled: true,
preloadEnabled: true,
```

Além disso, a duração do cache deve ser maior que zero e a resposta do servidor deve ser elegível para armazenamento em cache.

Pré-carregar todos os links pode causar tráfego de rede desnecessário. É mais eficiente usar esse recurso em páginas com alta probabilidade de serem visitadas.

[Ver código-fonte | Algoritmo de pré-carregamento](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L423-L470)

## 12. Verificando o estado de transição com IsNavigating

Enquanto uma transição de página está em andamento, você pode querer impedir que o usuário inicie uma nova transição.

A propriedade `isNavigating` pode ser usada para essa finalidade.

```dart
Block.button(
  text: 'Ver livros',
  onClick: (details) async {
    if (Navigator.isNavigating) return;

    await Navigator.goPage('/books');
  },
)
```

Neste exemplo, impedimos que uma nova ação seja iniciada se houver uma solicitação de navegação em andamento.

O Tutisella! também gerencia internamente solicitações de navegação simultâneas. Quando uma nova operação de navegação é iniciada, uma solicitação de transição interna anterior que ainda esteja em andamento pode ser cancelada.

Esse mecanismo ajuda a evitar que uma solicitação iniciada antes, mas concluída tardiamente, sobrescreva a última página selecionada pelo usuário.

## 13. Ciclo de vida da página e navegação

No Tutisella!, podemos aproveitar duas importantes funções de ciclo de vida da classe `Page` durante as transições de página.

- `pageStarted`
- `pageClosed`

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('A página de perfil foi iniciada.');
  },

  pageClosed: () {
    print('Saiu da página de perfil.');
  },

  builder: (data) => [
    Block.h1('Perfil'),
  ],
)
```

`pageStarted` é executado após a página ser preparada no lado do cliente.

Já `pageClosed` é executado ao sair da página atual durante uma mudança de página interna gerenciada pelo Tutisella!.

Por exemplo, podemos criar um temporizador que busca dados em intervalos regulares.

```dart
import 'dart:async';

import 'package:tutisella/tutisella.dart';

Timer? timer;

Page dashboardPage() {
  return Page(
    path: '/dashboard',

    pageStarted: () {
      timer?.cancel();

      timer = Timer.periodic(
        const Duration(seconds: 10),
        (_) {
          print('Verificando os dados.');
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (data) => [
      Block.h1('Painel de Controle'),
    ],
  );
}
```

Quando o usuário entra no painel de controle, o temporizador é iniciado. Ao navegar para outra página por meio de uma transição interna, o temporizador é interrompido.

Em situações como o fechamento da aba do navegador ou a navegação para um site externo, não há garantia de que a função `pageClosed` será executada.

## 14. Como o Navigator funciona nos bastidores?

Quando uma transição de uma página para outra é realizada no Tutisella!, diversas operações são executadas no lado do cliente.

Por exemplo, vamos supor que chamamos o método abaixo.

```dart
await Navigator.goPage('/books/42');
```

Primeiro, o Tutisella! avalia o endereço de destino e as páginas registradas na aplicação.

Quando uma página adequada para transição interna é encontrada, as seguintes operações são geralmente executadas.

```text
Navigator.goPage('/books/42')
           │
           ▼
   Validar o endereço de destino
           │
           ▼
   Encontrar a página registrada
           │
           ▼
   Avaliar o cache
           │
           ▼
   Obter o conteúdo da página
           │
           ▼
   Validar o documento HTML
           │
           ▼
   Atualizar o histórico do navegador
           │
           ▼
   Limpar o estado da página anterior
           │
           ▼
       pageClosed()
           │
           ▼
   Inserir o novo conteúdo HTML
           │
           ▼
   Criar conexões de Block e eventos
           │
           ▼
   Ajustar a posição de rolagem
           │
           ▼
       pageStarted()
```

Durante a transição, os ouvintes de eventos da página anterior, alterações temporárias de State, janelas modais abertas, notificações e animações em execução são limpos.

Enquanto o conteúdo HTML da nova página é montado, o título do documento, as tags meta e os dados da página também são atualizados.

### Toda transição acontece dentro da aplicação?

Em alguns casos, o Tutisella! recorre ao mecanismo padrão de carregamento de página do navegador.

Por exemplo:

- Se o endereço de destino não corresponder a uma página registrada,
- Se a página de destino pertencer a uma compilação diferente da aplicação,
- Se houver arquivos JavaScript ou de estilo incompatíveis entre as páginas,
- Se a estrutura esperada do documento HTML não puder ser obtida do servidor,
- Se o endereço de destino pertencer a um site externo.

Essas verificações ajudam a evitar que um documento HTML incompatível com a aplicação atual seja inserido na interface em execução.

### Preservação da posição de rolagem

Vamos imaginar que você avançou até a metade de uma longa lista de livros e entrou nos detalhes de um livro.

Ao voltar, continuar do início da lista pode prejudicar a experiência do usuário.

O Tutisella! armazena as posições de rolagem horizontal e vertical pertencentes aos registros do histórico do navegador. Ao voltar ou avançar pelo histórico, ele tenta restaurar a posição salva.

Na implementação atual, são armazenadas as posições de rolagem de no máximo 50 registros do histórico.

- [Ver código-fonte | Algoritmo de transição de página](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L559-L706)
- [Ver código-fonte | Eventos do navegador e gerenciamento de histórico](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L728-L844)
- [MDN | Trabalhando com a History API](https://developer.mozilla.org/en-US/docs/Web/API/History_API/Working_with_the_History_API)

## Resumo

Ao realizar operações de navegação no Tutisella!, você pode escolher o método adequado à sua necessidade.

| Ação que você deseja realizar | Uso |
|---|---|
| Ir para outra página | `Navigator.goPage('/about')` |
| Substituir o registro atual do histórico | `Navigator.replacePage('/about')` |
| Voltar no histórico | `Navigator.backPage()` |
| Avançar no histórico | `Navigator.forwardPage()` |
| Recarregar a página atual | `Navigator.reloadPage()` |
| Pré-carregar uma página | `Navigator.preloadPage('/about')` |
| Limpar o cache de páginas | `Navigator.clearPageCache()` |
| Verificar o estado da navegação | `Navigator.isNavigating` |
| Consultar a quantidade de páginas em cache | `Navigator.cacheCount` |
| Ir para um elemento HTML específico | `Navigator.goPage('#comments')` |
| Criar um link padrão | `Block.link('/about')` |
| Usar a navegação nativa do navegador | `Block.link('/about', native: true)` |

A classe `Navigator` gerencia a navegação interna da aplicação ao reunir a estrutura de páginas gerada no servidor pelo Tutisella! com os mecanismos de histórico, cache e DOM do navegador.
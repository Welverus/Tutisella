# Tudo no Tutisella!

Vamos pensar nos elementos fundamentais que compõem uma aplicação web. As páginas que o usuário pode visitar, os títulos, textos, imagens, botões presentes nessas páginas e os layouts que determinam como eles serão posicionados.

O Tutisella! estrutura todos esses elementos em torno de duas classes fundamentais.

- **Page** representa uma página web.
- **Block** representa um componente que compõe a interface da página.

Muitas das estruturas que você encontrará ao desenvolver aplicações com o Tutisella! estão direta ou indiretamente relacionadas a essas duas classes. Por isso, é necessário compreender primeiro as responsabilidades dessas classes e como elas se relacionam entre si.

## 1. O que é Page?

Uma página web, além do conteúdo que vemos na tela, possui um endereço, título, descrição, tema e diversos comportamentos.

No Tutisella!, todas essas propriedades são definidas dentro da classe `Page`.

```dart
Page(
  path: '/',
  seo: const Seo(
    title: 'Página Inicial',
    description: 'Página inicial do meu site.',
  ),
  builder: (data) {
    return [
      Block.h1('Olá, Mundo!'),
      Block.p('Bem-vindo ao meu site.'),
    ];
  },
)
```

Neste exemplo, existem três responsabilidades distintas.

| Propriedade | Responsabilidade |
|---|---|
| `path` | Define em qual endereço a página será exibida. |
| `seo` | Define o título, a descrição e outros metadados da página. |
| `builder` | Constrói a interface da página. |

Por exemplo, o `title` definido dentro de `Seo` determina o título da página exibido na aba do navegador. Já `Block.h1()` cria um título exibido ao usuário no corpo da página.

Embora ambos sejam títulos, eles desempenham papéis diferentes dentro do documento HTML.

```html
<html>
  <head>
    <title>Página Inicial</title>
  </head>
  <body>
    <h1>Olá, Mundo!</h1>
    <p>Bem-vindo ao meu site.</p>
  </body>
</html>
```

O HTML acima é a representação simplificada do exemplo.

Você pode conferir todas as propriedades da classe `Page` no [arquivo page.dart do código-fonte do Tutisella!](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart).

## 2. O que é Block?

`Block` é a unidade básica de interface do Tutisella!. Ele pode definir o tipo, o conteúdo, a aparência, os atributos e as interações de um elemento HTML.

Por exemplo, imagine que queremos criar um parágrafo.

```dart
Block(
  tag: 'p',
  text: 'Olá, Mundo!',
)
```

A representação básica do elemento HTML gerado a partir dessa definição é a seguinte.

```html
<p>Olá, Mundo!</p>
```

Também podemos realizar a mesma operação com os métodos prontos oferecidos pelo Tutisella!.

```dart
Block.p('Olá, Mundo!')
```

Ambas as formas criam um objeto `Block`.

Algumas das propriedades fundamentais da classe `Block` são as seguintes.

| Propriedade | Descrição |
|---|---|
| `tag` | O tipo do elemento HTML que será gerado. |
| `id` | O identificador único do componente. |
| `text` | O conteúdo textual do componente. |
| `contents` | Outros componentes contidos dentro do componente. |
| `decoration` | As propriedades visuais do componente. |
| `attributes` | Atributos HTML e definições de eventos. |
| `className` | A classe CSS do componente. |
| `onClick` | Função executada quando ocorre um clique. |

Há um detalhe importante aqui. O conceito de `Block` no Tutisella! é independente da propriedade `display: block` do CSS. Um elemento `span`, `button`, `img` ou `input` também é representado como um Block no Tutisella!.

Você pode encontrar o código-fonte correspondente no arquivo [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart).

## 3. Por que tudo é Block?

Um título, um botão e uma imagem possuem características bastante diferentes entre si. Apesar disso, eles precisam coexistir na interface e ser gerenciados pelos mesmos métodos.

Vamos analisar o exemplo abaixo.

```dart
List<Block> contents = [
  Block.h1('Meu Perfil'),
  Block.image('/assets/profile.png'),
  Block.p('JeaFriday'),
  Block.button(
    text: 'Editar perfil',
    onClick: (details) {
      print('Edição iniciada.');
    },
  ),
];
```

Esta lista contém quatro elementos HTML diferentes. No entanto, do ponto de vista do Dart, como o tipo de retorno de cada um deles é `Block`, conseguimos armazenar todos na mesma lista.

Graças a essa estrutura comum:

- Diferentes componentes podem ser mantidos na mesma estrutura de dados.
- Os componentes podem ser aninhados uns dentro dos outros.
- As interfaces podem se tornar reutilizáveis por meio de funções Dart.
- Todos os componentes podem passar por um processo comum de geração de HTML.
- O gerenciamento de estado pode ser aplicado a diferentes tipos de componentes.

Essa abordagem reduz a necessidade de o framework desenvolver um sistema de gerenciamento de interface totalmente independente para cada tipo de componente.

### Como funcionam os componentes prontos?

Quando você usa expressões como `Block.h1()`, `Block.image()` ou `Block.button()` no Tutisella!, métodos auxiliares que constroem o respectivo componente são executados em segundo plano.

Por exemplo, dentro da classe `Block` encontram-se as seguintes definições.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

Por esse motivo, os dois usos abaixo criam o mesmo componente.

```dart
Block.h1('Olá, Mundo!')
```

```dart
Text.h1('Olá, Mundo!')
```

O Tutisella! oferece um ponto de acesso comum através de `Block` para componentes divididos em diferentes categorias.

Você pode conferir como essas estruturas são criadas nos respectivos arquivos de código-fonte.

- [Text | Componentes de texto](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Layout | Componentes de layout](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)
- [Button | Componentes de botão](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)
- [Media | Componentes de mídia](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [Input | Componentes de entrada](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 4. Árvore de Block

Os elementos em uma página web geralmente possuem uma relação hierárquica. Um cartão pode conter uma imagem, um título e uma descrição. O próprio cartão também pode estar dentro de outro elemento de layout.

No Tutisella!, essa relação é estabelecida pela propriedade `contents`.

```dart
Block.column(
  contents: [
    Block.h1('Minha Biblioteca'),
    Block.row(
      contents: [
        Block.image(
          '/assets/book.png',
          width: 100,
        ),
        Block.column(
          contents: [
            Block.h2('Kürk Mantolu Madonna'),
            Block.p('Sabahattin Ali'),
          ],
        ),
      ],
    ),
  ],
)
```

Podemos representar em forma de árvore a estrutura de interface gerada por esse código.

```text
Column
├── H1
└── Row
    ├── Image
    └── Column
        ├── H2
        └── P
```

Nessa estrutura, podemos chamar os componentes que abrigam outros componentes de componentes pais, e os componentes que estão dentro deles de componentes filhos.

A propriedade `contents` de um Block também é do tipo `List<Block>`. Dessa forma, a interface pode ser construída na profundidade necessária.

No entanto, as regras do HTML continuam válidas. Por exemplo, elementos HTML como `img`, `input` e `br` não podem conter elementos filhos.

Essa abordagem hierárquica está diretamente relacionada à estrutura [Document Object Model (DOM)](https://developer.mozilla.org/en-US/docs/Web/API/Document_Object_Model/Introduction) usada pelos navegadores para representar documentos HTML.

## 5. Criando seus próprios componentes

Você pode querer usar a mesma interface em diferentes partes de uma aplicação. Por exemplo, em um site de venda de livros, haverá um design de cartão semelhante para cada livro.

Para criar seu próprio componente no Tutisella!, basta escrever uma função Dart que retorne um `Block`.

```dart
Block bookCard({
  required String title,
  required String author,
}) {
  return Block.column(
    gap: .px(8),
    decoration: Decoration(
      padding: .px(16),
      backgroundColor: Color(0x171717),
      borderRadius: .px(12),
    ),
    contents: [
      .h2(title),
      .p(author),
    ],
  );
}
```

Agora podemos usar esse componente quantas vezes quisermos com dados diferentes.

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      .h1('Minha Biblioteca'),
      .column(
        gap: .px(12),
        contents: [
          bookCard(
            title: 'Kürk Mantolu Madonna',
            author: 'Sabahattin Ali',
          ),
          bookCard(
            title: 'Çalıkuşu',
            author: 'Reşat Nuri Güntekin',
          ),
          bookCard(
            title: 'Saatleri Ayarlama Enstitüsü',
            author: 'Ahmet Hamdi Tanpınar',
          ),
        ],
      ),
    ];
  },
)
```

Quando quisermos alterar a aparência dos cartões, basta editar apenas a função `bookCard()`.

### Retornando múltiplos Block

Em alguns casos, você pode querer usar componentes juntos sem colocá-los dentro de um novo elemento contêiner.

Para isso, você pode criar uma função que retorna `List<Block>`.

```dart
List<Block> pageHeader() {
  return [
    .h1('Minha Biblioteca'),
    .p('Escolha o livro que deseja ler.'),
    .sizedBox(height: 20),
  ];
}
```

Você pode adicionar a lista retornada por essa função à lista existente usando o operador spread do Dart.

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      ...pageHeader(),
      bookCard(
        title: 'Çalıkuşu',
        author: 'Reşat Nuri Güntekin',
      ),
    ];
  },
)
```

O operador `...` insere os elementos da lista retornada separadamente na posição atual. Assim, nenhum contêiner HTML extra é criado.

Para mais informações sobre isso, você pode consultar a documentação sobre [coleções e operadores spread do Dart](https://dart.dev/language/collections#spread-operators).

## 6. Como Page e Block são convertidos em HTML?

Ao construir uma página, o Tutisella! identifica primeiro o respectivo objeto `Page`. Em seguida, executa a função `builder` da página para obter uma `List<Block>`.

Cada Block possui o método `toHTML()`, capaz de gerar sua própria representação em HTML.

```dart
final block = Block.h1('Olá, Mundo!');

print(block.toHTML());
```

Se houver outros objetos Block dentro de um Block, seus métodos `toHTML()` também serão chamados. Esse processo continua até atingir os componentes na base da árvore.

Na ciência da computação, esse método é chamado de [recursão (recursion)](https://developer.mozilla.org/en-US/docs/Glossary/Recursion).

Podemos expressar o processo de geração de forma simplificada.

```text
Page
  │
  └── builder(data)
        │
        └── List<Block>
              │
              ├── Block.toHTML()
              ├── Block.toHTML()
              │     ├── Block.toHTML()
              │     └── Block.toHTML()
              └── Block.toHTML()
                        │
                        ▼
                  Documento HTML
```

O servidor combina o conteúdo HTML obtido com as informações de SEO da página, o tema, os recursos externos e os arquivos JavaScript necessários e envia tudo ao navegador.

No lado do cliente, as mesmas definições de interface são usadas para vincular os ouvintes de eventos e aplicar as alterações de estado ao DOM.

Você pode conferir o código-fonte desse processo nos seguintes arquivos.

| Recurso | Responsabilidade |
|---|---|
| [page.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) | Definição da página e geração de conteúdo |
| [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) | Definição do componente e conversão para HTML |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | Geração do documento HTML |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | Interações do cliente e atualizações do DOM |

## 7. Quando devo usar Page e quando devo usar Block?

Ao desenvolver uma interface, você deve definir se a estrutura que vai criar é uma página independente ou parte de uma página existente.

| Estrutura a ser criada | Tipo a ser utilizado |
|---|---|
| Página inicial | `Page` |
| Página de perfil do usuário | `Page` |
| Página de detalhes do produto | `Page` |
| Barra de navegação | `Block` |
| Cartão de perfil do usuário | `Block` |
| Cartão de produto | `Block` |
| Formulário de login | `Block` |
| Múltiplos elementos de interface independentes | `List<Block>` |

Por exemplo, em uma aplicação de compras, o endereço `/products` é representado por uma Page. Cada cartão de produto exibido nessa página pode ser criado como um Block. O endereço `/products/:id`, que o usuário visitará ao selecionar um produto, também pode ser definido como uma Page separada.

Essa separação permite que você desenvolva a estrutura de roteamento da aplicação e os componentes de interface de forma independente. As páginas formam as seções endereçáveis da aplicação, enquanto os objetos Block formam o conteúdo dessas seções.
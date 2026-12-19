# Estrutura de Block e Blocos

Ao construir uma interface de usuário no Tutisella!, a classe que você usará com mais frequência é a classe `Block`. De um título a uma estrutura de formulário complexa, de uma imagem a um componente animado, todos os elementos de interface são representados por meio dessa classe.

O Tutisella! oferece, além de 110 (ou mais!) métodos de componentes prontos, suporte a Markdown e uma estrutura geral de Block com a qual você pode criar elementos HTML personalizados.

Nesta seção, examinaremos os componentes prontos, como são utilizados e por quais processos passam em segundo plano.

## 1. Estrutura da classe Block

A forma mais básica de criar um objeto Block é usar diretamente o método construtor da classe `Block`.

```dart
Block(
  tag: 'div',
  id: 'welcome',
  className: 'welcome-container',
  decoration: Decoration(
    padding: .px(16),
    backgroundColor: Color(0x171717),
    borderRadius: .px(12),
  ),
  contents: [
    .h1('Olá, Mundo!'),
    .p('Bem-vindo à minha aplicação Tutisella.'),
  ],
)
```

Neste exemplo, criamos um elemento HTML `div`, definimos sua aparência e inserimos dois componentes diferentes dentro dele.

### Parâmetros de Block

| Parâmetro | Tipo | Descrição |
|---|---|---|
| `tag` | `String` | Define a tag HTML que será criada. |
| `id` | `String` | Define o identificador do componente. |
| `text` | `String?` | Define o conteúdo de texto do componente. |
| `contents` | `List<Block>?` | Contém os componentes filhos. |
| `decoration` | `Decoration?` | Define as propriedades CSS. |
| `attributes` | `Attributes?` | Define os atributos HTML e os eventos. |
| `className` | `String?` | Define as classes CSS. |
| `title` | `String?` | Fornece informações adicionais sobre o componente. |
| `role` | `String?` | Define o papel de acessibilidade do componente. |
| `tabindex` | `String?` | Regula o comportamento de foco pelo teclado. |
| `lang` | `String?` | Especifica o idioma do conteúdo. |
| `dir` | `String?` | Define a direção de escrita do texto. |
| `dataName` | `String?` | Adiciona o atributo `data-name` ao elemento HTML. |
| `onClick` | `EventCallback?` | Gerencia o evento de clique. |

O único parâmetro obrigatório do construtor geral de Block é o valor `tag`. Já os componentes prontos podem ter diferentes parâmetros obrigatórios de acordo com sua finalidade de uso.

[Ver código-fonte | Classe Block](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart)

## 2. Como funcionam os Blocks prontos?

O Tutisella! oferece vários métodos auxiliares para que você não precise criar cada elemento HTML manualmente.

Por exemplo, imagine que queremos criar um título.

```dart
Block(
  tag: 'h1',
  text: 'Olá, Mundo!',
)
```

Também podemos criar o mesmo componente com a expressão abaixo.

```dart
Block.h1('Olá, Mundo!')
```

Ao analisar o código-fonte da classe `Block`, encontramos as seguintes definições.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

Aqui se aproveita a capacidade do Dart de usar funções como valores. `Block.h1` referencia diretamente a função `Text.h1`.

Portanto, os três usos a seguir são equivalentes.

```dart
Block first = Block.h1('Olá!');
Block second = Text.h1('Olá!');
Block third = .h1('Olá!');
```

O terceiro uso aproveita o recurso **dot shorthand** do Dart. Como o tipo de dado esperado é conhecido, não é necessário repetir o nome da classe.

### A função buildBlock

Muitos componentes prontos, como botões, elementos de formulário, componentes de mídia e tabelas, utilizam em segundo plano uma função auxiliar comum chamada `buildBlock()`.

Por exemplo:

```dart
Block.button(
  text: 'Salvar',
  disabled: false,
  onClick: (details) {
    print('Botão Salvar clicado.');
  },
)
```

Essa chamada passa pelas seguintes etapas.

```text
Block.button()
      │
      ▼
Button.create()
      │
      ▼
buildBlock()
      │
      ├── Prepara os atributos HTML
      ├── Mapeia as funções de evento
      ├── Transfere as propriedades visuais
      └── Cria o objeto Block
```

Nem todo componente precisa usar essa função auxiliar. Por exemplo, os componentes de texto e de layout possuem seus próprios mecanismos de criação.

`buildBlock()` é usada no mecanismo interno do framework. Ao desenvolver aplicações, basta usar a classe geral `Block` e os métodos prontos.

- [Definições dos métodos de Block](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L351-L460)
- [Código-fonte da função buildBlock](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

## 3. Componentes de texto

Os componentes de texto são definidos dentro da classe `Text`.

O Tutisella! permite criar elementos de texto para diferentes finalidades preservando a estrutura semântica do HTML.

| Block | Finalidade de uso |
|---|---|
| `.h1()` – `.h6()` | Títulos em diferentes níveis |
| `.p()` | Parágrafo |
| `.span()` | Grupo de texto em linha |
| `.b()` | Texto destacado visualmente |
| `.strong()` | Conteúdo importante |
| `.i()` | Expressão ou termo diferenciado |
| `.em()` | Ênfase semântica |
| `.u()` | Marcação textual |
| `.s()` | Conteúdo desatualizado |
| `.small()` | Notas adicionais e textos pequenos |
| `.mark()` | Texto realçado |
| `.del()` | Conteúdo removido |
| `.ins()` | Conteúdo adicionado posteriormente |
| `.sub()` | Subscrito |
| `.sup()` | Sobrescrito |
| `.code()` | Código-fonte |
| `.pre()` | Texto pré-formatado |
| `.blockquote()` | Citação em nível de bloco |
| `.q()` | Citação em linha |
| `.cite()` | Título de obra ou fonte |
| `.abbr()` | Abreviação |
| `.kbd()` | Entrada de teclado |
| `.samp()` | Exemplo de saída de programa |
| `.variable()` | Variável ou expressão matemática |
| `.dfn()` | Termo definido |
| `.time()` | Data ou hora |
| `.address()` | Informações de contato |
| `.label()` | Rótulo |
| `.a()` | Elemento de link HTML |
| `.br()` | Quebra de linha |
| `.wbr()` | Ponto possível de quebra de linha |
| `.rich()` | Combinação de múltiplos componentes de texto |

Por exemplo:

```dart
Block.column(
  contents: [
    .h1('Tutisella!'),
    .h2('Instalação'),
    .p('Execute o comando abaixo no terminal.'),
    .code('dart pub add tutisella'),
    .small('O Dart SDK é necessário.'),
  ],
)
```

### Textos ricos

Quando quiser aplicar uma aparência ou um significado diferente apenas a uma parte específica de um texto, você pode usar `.rich()`.

```dart
Block.rich(
  contents: [
    .span('Esta ação '),
    .strong('não pode ser desfeita'),
    .span('. Deseja continuar?'),
  ],
)
```

### Realce de código

Com a propriedade `highlightLanguage` dentro de `Decoration`, você pode ativar o realce de sintaxe para códigos-fonte.

```dart
Block.pre(
  '''
void main() {
  print("Olá, Mundo!");
}
''',
  decoration: Decoration(
    highlightLanguage: 'dart',
    backgroundColor: Color(0x171717),
    padding: .px(16),
    borderRadius: .px(8),
  ),
)
```

Formatos como Dart, Java, Kotlin, JavaScript, TypeScript, Python, HTML, CSS, SQL, JSON, YAML, Bash, PowerShell, C, C++ e CSV são suportados.

- [Código-fonte de Text](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Mecanismo de realce de código](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/highlight_text.dart)

## 4. Componentes de layout

Os componentes de layout determinam como outros objetos Block serão posicionados dentro da página.

Esses componentes são definidos na classe `Layout` e utilizam principalmente os recursos de CSS Flexbox e Grid.

| Block | Descrição |
|---|---|
| `.row()` | Alinha os componentes horizontalmente. |
| `.column()` | Alinha os componentes verticalmente. |
| `.stack()` | Permite sobrepor os componentes. |
| `.positioned()` | Define a posição absoluta de um componente. |
| `.wrap()` | Quebra para a linha seguinte os componentes que não cabem no espaço. |
| `.grid()` | Cria uma grade de acordo com o número de colunas definido. |
| `.center()` | Centraliza um componente horizontal e verticalmente. |
| `.spacer()` | Cria um espaçamento flexível. |
| `.sizedBox()` | Cria uma área com dimensões específicas. |

### Row e Column

```dart
Block.column(
  gap: .px(16),
  contents: [
    .h1('Perfil do usuário'),
    .row(
      gap: .px(8),
      contents: [
        .image('/assets/profile.png', width: 48),
        .strong('JeaFriday'),
        .spacer(),
        .button(text: 'Editar'),
      ],
    ),
  ],
)
```

Os parâmetros que você encontrará com mais frequência em `Row` e `Column` são os seguintes.

| Parâmetro | Descrição |
|---|---|
| `mainAlignment` | Define o alinhamento no eixo principal. |
| `crossAlignment` | Define o alinhamento no eixo transversal. |
| `gap` | Define a distância entre os componentes. |
| `scrollable` | Ativa a rolagem no eixo principal. |
| `isExpanded` | Faz o componente preencher o espaço disponível no layout flexível. |

Para `Row`, o eixo principal é horizontal; para `Column`, é vertical. Isso afeta diretamente o comportamento dos parâmetros de alinhamento.

### Grid

```dart
Block.grid(
  columns: 3,
  gap: .px(12),
  contents: [
    .p('Primeiro'),
    .p('Segundo'),
    .p('Terceiro'),
    .p('Quarto'),
    .p('Quinto'),
    .p('Sexto'),
  ],
)
```

Este exemplo cria um layout de três colunas.

```text
┌───────────┬───────────┬───────────┐
│ Primeiro  │ Segundo   │ Terceiro  │
├───────────┼───────────┼───────────┤
│ Quarto    │ Quinto    │ Sexto     │
└───────────┴───────────┴───────────┘
```

### Stack e Positioned

```dart
Block.stack(
  contents: [
    .image('/assets/product.png', width: 300),
    .positioned(
      top: 10,
      right: 10,
      content: .strong('Novo'),
    ),
  ],
)
```

`Stack` posiciona os componentes filhos na mesma área do CSS Grid. Já `Positioned` altera as propriedades de posicionamento CSS do componente informado.

Quando esses dois componentes são usados juntos, é possível posicionar etiquetas, botões ou descrições sobre imagens.

### Diferença entre content e contents

No Tutisella!, esses dois parâmetros representam tipos de dados diferentes.

```dart
Block.center(
  content: .p('Um único componente'),
)
```

```dart
Block.column(
  contents: [
    .p('Primeiro componente'),
    .p('Segundo componente'),
  ],
)
```

`content` aceita um único Block, enquanto `contents` aceita uma `List<Block>`.

[Ver código-fonte | Layout](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)

## 5. Botões

Os componentes de botão são definidos na classe `Button`.

| Block | Descrição |
|---|---|
| `.button()` | Cria um botão de uso geral e personalizável. |
| `.normal()` | Cria um botão padrão. |
| `.submit()` | Inicia o envio do formulário. |
| `.reset()` | Restaura os elementos do formulário aos valores iniciais. |

```dart
Block.button(
  text: 'Salvar',
  onClick: (details) {
    showSuccessToast('Salvo.');
  },
)
```

Você também pode usar outros componentes dentro de um botão.

```dart
Block.button(
  contents: [
    .row(
      gap: .px(8),
      contents: [
        .icon(Icons.user, size: 20),
        .span('Meu perfil'),
      ],
    ),
  ],
  onClick: (_) {
    Navigator.goPage('/profile');
  },
)
```

O tipo HTML padrão do método `.button()` é definido como `button`. Por isso, quando colocado dentro de um formulário, ele não realiza o envio automático do formulário por conta própria.

[Ver código-fonte | Button](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)

## 6. Componentes de entrada

Os componentes de entrada são usados para receber diferentes tipos de dados do usuário.

| Block | Finalidade de uso |
|---|---|
| `.input()` | Definir diretamente o tipo de entrada HTML |
| `.inputText()` | Texto de linha única |
| `.password()` | Entrada de senha |
| `.email()` | Endereço de e-mail |
| `.number()` | Valor numérico |
| `.checkbox()` | Seleção marcável |
| `.radio()` | Seleção única dentro de um grupo |
| `.range()` | Seleção numérica por controle deslizante |
| `.file()` | Seleção de arquivo |
| `.date()` | Seleção de data |
| `.color()` | Seleção de cor |
| `.hidden()` | Campo de formulário oculto |
| `.textarea()` | Texto de múltiplas linhas |
| `.select()` | Lista de seleção |
| `.option()` | Opção na lista de seleção |
| `.optionGroup()` | Agrupamento de opções |

### Entrada de texto

```dart
Block.inputText(
  id: 'username',
  name: 'username',
  placeholder: 'Seu nome de usuário',
  maxLength: 32,
  isRequired: true,
  onInput: (details) {
    print(details.value);
  },
)
```

Você também pode ler posteriormente o valor digitado pelo usuário por meio do ID.

```dart
final username = State('username').getValue();
```

### Lista de seleção

```dart
Block.select(
  id: 'language',
  contents: [
    .option('Türkçe', value: 'tr'),
    .option('English', value: 'en'),
    .option('Deutsch', value: 'de'),
  ],
  onChange: (details) {
    print(details.value);
  },
)
```

### Caixa de seleção

```dart
Block.checkbox(
  id: 'agreement',
  checked: false,
  onChange: (details) {
    print(details.checked);
  },
)
```

Os valores dos campos de texto podem ser lidos por `details.value`, enquanto o estado dos elementos marcáveis pode ser lido por `details.checked`.

As validações realizadas pelos componentes de entrada no lado do navegador melhoram a experiência do usuário. Os dados enviados ao servidor também devem ser validados no lado do servidor.

[Ver código-fonte | Input](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 7. Componentes de formulário

Os formulários são usados para organizar entradas de usuário relacionadas em um conjunto lógico.

| Block | Equivalente HTML | Descrição |
|---|---|---|
| `.form()` | `form` | Cria um formulário. |
| `.fieldset()` | `fieldset` | Agrupa campos relacionados. |
| `.legend()` | `legend` | Adiciona um título ao grupo de campos. |
| `.formLabel()` | `label` | Vincula um rótulo descritivo ao elemento de entrada. |
| `.output()` | `output` | Exibe o resultado de uma operação. |

Vamos criar um formulário simples de busca de livros.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final name = State('book-name').getValue();

    if (name == null || name.trim().isEmpty) {
      showWarningToast('Informe o nome de um livro.');
      return;
    }

    State('result').setText('Livro pesquisado: $name');
  },
  contents: [
    .column(
      gap: .px(12),
      contents: [
        .formLabel(
          'Nome do livro',
          forId: 'book-name',
        ),
        .inputText(
          id: 'book-name',
          isRequired: true,
        ),
        .submit('Buscar'),
        .p('', id: 'result'),
      ],
    ),
  ],
)
```

`details.preventDefault()` impede o comportamento padrão de envio do formulário no navegador. Assim, podemos processar os dados do formulário em Dart.

O parâmetro `forId` dentro de `formLabel` estabelece uma conexão semântica entre o rótulo e o campo de entrada correspondente. Essa conexão é importante para visitantes que utilizam teclado e leitores de tela.

[Ver código-fonte | Form](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/form.dart)

## 8. Componentes de mídia

O Tutisella! gerencia imagens, áudios, vídeos e desenhos vetoriais por meio da classe `Media`.

| Block | Finalidade de uso |
|---|---|
| `.icon()` | Ícone vetorial pronto |
| `.image()` | Imagem |
| `.video()` | Reprodutor de vídeo |
| `.audio()` | Reprodutor de áudio |
| `.source()` | Fonte de mídia alternativa |
| `.track()` | Legenda e faixa de texto |
| `.picture()` | Fontes de imagem adequadas a diferentes condições |
| `.iframe()` | Documento HTML externo |
| `.canvas()` | Área de desenho programático |
| `.svg()` | Gráfico vetorial |
| `.svgPath()` | Caminho de desenho SVG |

### Uso de imagem

```dart
Block.image(
  Assets.get('images/book.png'),
  alt: 'Capa frontal do livro',
  width: 240,
  lazy: true,
  decoration: Decoration(
    borderRadius: .px(12),
  ),
)
```

O parâmetro `alt` fornece a alternativa textual da imagem. A propriedade `lazy` permite que o carregamento da imagem seja adiado pelo navegador.

### Uso de ícone

```dart
Block.icon(
  Icons.user,
  size: 32,
  color: Colors.turquoise,
  label: 'Perfil do usuário',
)
```

Os ícones prontos do Tutisella! são criados como componentes SVG. Você pode escolher os diferentes pesos de ícone suportados por meio de `IconWeight`.

### Uso de vídeo

```dart
Block.video(
  controls: true,
  contents: [
    .source(
      Assets.get('videos/example.mp4'),
      type: 'video/mp4',
    ),
    .track(
      Assets.get('videos/subtitles.vtt'),
      lang: 'pt',
      label: 'Português',
    ),
  ],
)
```

- [Código-fonte de Media](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [Sistema de ícones](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icon.dart)
- [Lista de ícones prontos](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icons.dart)

## 9. Componentes de lista

No HTML existem diferentes elementos para criar listas ordenadas, não ordenadas e de descrição. O Tutisella! oferece esses elementos por meio da classe `ListView`.

| Block | Equivalente HTML |
|---|---|
| `.ordered()` | `ol` |
| `.unordered()` | `ul` |
| `.item()` | `li` |
| `.description()` | `dl` |
| `.term()` | `dt` |
| `.definition()` | `dd` |

### Lista ordenada

```dart
Block.ordered(
  contents: [
    .item(text: 'Realize a instalação do Dart SDK.'),
    .item(text: 'Crie um novo projeto.'),
    .item(text: 'Adicione o pacote Tutisella.'),
  ],
)
```

### Lista dinâmica

Usando os recursos de criação de coleções do Dart, você pode transformar diretamente uma lista de dados em interface.

```dart
final languages = [
  'Dart',
  'Java',
  'Kotlin',
  'Python',
];

final list = Block.unordered(
  contents: [
    for (final language in languages)
      .item(text: language),
  ],
);
```

### Lista de descrição

```dart
Block.description(
  contents: [
    .term('Page'),
    .definition('Representa uma página web.'),
    .term('Block'),
    .definition('Representa um componente de interface.'),
  ],
)
```

[Ver código-fonte | ListView](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/list_view.dart)

## 10. Componentes de tabela

As tabelas são usadas para exibir dados que possuem relação entre linhas e colunas.

| Block | Equivalente HTML | Função |
|---|---|---|
| `.table()` | `table` | Cria uma tabela. |
| `.tableHead()` | `thead` | Cria a seção de cabeçalho. |
| `.tableBody()` | `tbody` | Cria a seção de dados. |
| `.tableFoot()` | `tfoot` | Cria a seção de rodapé. |
| `.tableRow()` | `tr` | Cria uma linha. |
| `.tableCell()` | `td` | Cria uma célula de dados. |
| `.tableHeader()` | `th` | Cria uma célula de cabeçalho. |

```dart
Block.table(
  caption: 'Lista de livros',
  headers: [
    .tableRow(
      contents: [
        .tableHeader(text: 'Livro', scope: 'col'),
        .tableHeader(text: 'Autor', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      contents: [
        .tableCell(text: 'Çalıkuşu'),
        .tableCell(text: 'Reşat Nuri Güntekin'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'İnce Memed'),
        .tableCell(text: 'Yaşar Kemal'),
      ],
    ),
  ],
)
```

A tabela gerada exibe os seguintes dados.

| Livro | Autor |
|---|---|
| Çalıkuşu | Reşat Nuri Güntekin |
| İnce Memed | Yaşar Kemal |

O método `Block.table()` utiliza os parâmetros `headers`, `rows` e `footer` para gerar automaticamente as respectivas seções HTML.

Para mesclar células, você pode utilizar as propriedades `colSpan` e `rowSpan`.

[Ver código-fonte | Table](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/table.dart)

## 11. Componentes de navegação

Os componentes de navegação são usados para permitir que os usuários acessem diferentes páginas e baixem arquivos.

| Block | Descrição |
|---|---|
| `.link()` | Cria um link. |
| `.nav()` | Agrupa links de navegação. |
| `.download()` | Cria um link de download de arquivo. |

```dart
Block.nav(
  label: 'Menu principal',
  contents: [
    .row(
      gap: .px(16),
      contents: [
        .link('/', text: 'Página Inicial'),
        .link('/books', text: 'Livros'),
        .link('/about', text: 'Sobre Nós'),
      ],
    ),
  ],
)
```

`Block.link()` cria um elemento HTML `a` real. Links adequados podem ser gerenciados pelo sistema de navegação no lado do cliente do Tutisella!.

Quando quiser usar o comportamento padrão de redirecionamento do navegador, você pode ativar o parâmetro `native`.

```dart
Block.link(
  'https://dart.dev',
  text: 'Documentação do Dart',
  target: '_blank',
  native: true,
)
```

Para criar um link de download de arquivo:

```dart
Block.download(
  Assets.get('documents/guide.pdf'),
  text: 'Baixar guia',
  fileName: 'guide.pdf',
)
```

[Ver código-fonte | Navigation](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 12. Componente Markdown

O Tutisella! pode converter textos em formato Markdown diretamente em uma árvore de Block.

```dart
Block.markdown('''
# Tutisella!

Este é um exemplo de **Markdown**.

- Primeiro item
- Segundo item
- Terceiro item
''')
```

Durante o processamento do conteúdo Markdown, as seguintes etapas são executadas.

1. O texto é lido pelo analisador Markdown.
2. Títulos, parágrafos, listas e outros conteúdos são analisados.
3. Os elementos suportados são convertidos em objetos Block.
4. Os endereços de links e imagens são verificados.
5. O realce de sintaxe é aplicado aos blocos de código com idioma especificado.

O suporte a Markdown utiliza extensões do GitHub Flavored Markdown. O Tutisella! restringe os elementos analisados às tags suportadas por ele.

Você também pode ler um arquivo Markdown com `Assets.readFile()`.

```dart
final content = await Assets.readFile(
  'docs/introduction.md',
);
```

Em seguida, pode passar o texto obtido para a interface.

```dart
Block.markdown(content)
```

Como a operação de leitura de arquivo é assíncrona, você não deve executá-la diretamente dentro de `Page.builder`, que funciona de forma síncrona.

[Ver código-fonte | Mecanismo Markdown](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L221-L327)

## 13. Componentes animados

O Tutisella! oferece métodos de Block animados para criar transições entre propriedades visuais dos componentes durante mudanças de estado.

| Block | Propriedade controlada |
|---|---|
| `.animatedOpacity()` | Opacidade |
| `.animatedScale()` | Escala |
| `.animatedRotation()` | Rotação |
| `.animatedSlide()` | Movimento horizontal e vertical |
| `.animatedPadding()` | Espaçamento interno |
| `.animatedContainer()` | Múltiplas propriedades visuais |
| `.animatedPositioned()` | Posição e tamanho |
| `.animatedAlign()` | Alinhamento |
| `.animatedSwitcher()` | Troca de conteúdo |
| `.animatedSize()` | Mudança de tamanho baseada no conteúdo |
| `.animatedCrossFade()` | Transição de opacidade entre dois componentes |

Vamos criar uma animação simples de opacidade.

```dart
bool visible = true;

Block animationExample() {
  return .column(
    gap: .px(12),
    contents: [
      .animatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        content: .h2('Olá, Mundo!'),
      ),
      .button(
        text: 'Alternar visibilidade',
        onClick: (_) {
          visible = !visible;
          setState();
        },
      ),
    ],
  );
}
```

Quando a variável `visible` é atualizada, `setState()` reavalia a interface. O componente cujo valor de opacidade mudou reproduz a animação de acordo com as propriedades de transição definidas.

A duração e o comportamento de transição das animações podem ser configurados por meio da classe `Motion`.

- [Código-fonte de AnimatedBlocks](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animated_blocks.dart)
- [Código-fonte de Motion](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/motion.dart)

## 14. Superfície de jogo

O Tutisella! oferece uma superfície de jogo dedicada para a criação de jogos bidimensionais e desenhos em tempo real.

```dart
Block.gameSurface(
  id: 'game',
  width: 800,
  height: 600,
)
```

Esse componente cria um elemento HTML Canvas com atributos especiais que o motor de jogos consegue reconhecer.

O loop do jogo é iniciado com a função `startGame()`.

```dart
startGame(
  'game',
  update: (game, delta) {
    // Atualiza o estado do jogo.
  },
  draw: (game) {
    game.canvas.clear('#171717');

    game.canvas.circle(
      400,
      300,
      40,
      color: '#40E0D0',
    );
  },
);
```

A função `update` gerencia a lógica do jogo, enquanto a função `draw` gerencia as operações de desenho. Você pode chamar essa função depois que a superfície de jogo for criada, por exemplo dentro de `pageStarted`.

[Ver código-fonte | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

## 15. Como um Block é convertido em HTML?

No centro do mecanismo de construção de interface do Tutisella! está o método `toHTML()`.

```dart
final block = Block.p(
  'Dart & HTML',
  id: 'example',
);

print(block.toHTML());
```

A saída gerada é a seguinte.

```html
<p id="example" data-tutisella-id="0">Dart &amp; HTML</p>
```

Aqui há alguns processos importantes que merecem atenção.

### Geração de ID

Quando nenhum ID é fornecido a um componente, o Tutisella! gera um identificador automático com base na posição do componente dentro da árvore.

```dart
Block.column(
  contents: [
    .h1('Título'),
    .p('Descrição'),
    .button(text: 'Salvar'),
  ],
)
```

Supondo que essa estrutura seja o primeiro componente de nível superior, os identificadores automáticos são gerados da seguinte maneira.

```text
tutisella-auto-0
├── tutisella-auto-0-0
├── tutisella-auto-0-1
└── tutisella-auto-0-2
```

Já o atributo `data-tutisella-id` indica a posição do componente na árvore. O framework utiliza essa informação ao associar ouvintes de eventos aos respectivos elementos HTML.

Os identificadores automáticos podem mudar quando a ordem dos componentes é alterada. Para componentes que você gerenciará com `State`, você mesmo deve fornecer um ID único e estável.

### Processamento de textos

Quando caracteres com significado especial em HTML são usados no conteúdo de texto, eles são convertidos nas entidades HTML correspondentes.

Por exemplo:

```dart
Block.p('<strong>Olá</strong>')
```

Esse uso exibe ao usuário as tags HTML como texto. Para criar um texto em negrito, você deve usar o componente apropriado.

```dart
Block.strong('Olá')
```

Além disso, o Tutisella! adiciona automaticamente o estilo `white-space: pre-wrap` quando necessário para textos que contêm quebras de linha, tabulações ou espaços consecutivos.

### Criação de componentes filhos

Se houver outros objetos Block dentro de um Block, o método `toHTML()` de cada um deles é chamado.

No código-fonte, essa operação é realizada da seguinte forma.

```dart
String content = "";

for (int i = 0; i < (contents?.length ?? 0); i++) {
  content += contents![i].toHTML(path: "$path-$i");
}
```

Esse processo continua até que todos os componentes filhos sejam criados.

Caso seja fornecido texto ou componentes filhos a elementos HTML que não aceitam conteúdo, como `img`, `input`, `br` e `source`, o framework gera um aviso e ignora o conteúdo correspondente.

[Ver código-fonte | Block.toHTML()](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L66-L185)

## 16. Copiar e transformar objetos Block

A classe Block oferece vários métodos para criar novos componentes a partir de componentes existentes e representar os dados dos componentes em diferentes formatos.

### copyWith()

Cria um novo Block alterando propriedades específicas de um objeto Block existente.

```dart
final original = Block.p(
  'Primeiro texto',
  decoration: Decoration(
    color: Colors.white,
    fontSize: .px(16),
  ),
);

final modified = original.copyWith(
  text: 'Segundo texto',
);
```

O texto do objeto `original` não muda. Já o objeto `modified` utiliza o novo texto mantendo as mesmas propriedades de aparência.

### toMap()

Converte as propriedades suportadas do objeto Block em uma estrutura `Map<String, dynamic>`.

```dart
final block = Block.h1(
  'Olá',
  id: 'title',
);

final map = block.toMap();
```

Os dados obtidos são:

```json
{
  "tag": "h1",
  "id": "title",
  "text": "Olá"
}
```

### toJson()

Converte os dados gerados por `toMap()` em uma String no formato JSON.

```dart
final json = block.toJson();
```

Códigos Dart executáveis, como funções de evento, não são incluídos nessa conversão. Portanto, a saída JSON não armazena todos os comportamentos de execução de um componente.

## 17. A relação entre Blocks e gerenciamento de estado

Ao criar um Block, você define como a interface deve aparecer. Já o componente exibido no navegador é o elemento DOM criado a partir dessa definição.

O Tutisella! mantém a relação entre essas duas estruturas por meio do gerenciamento reativo de estado.

Por exemplo, vamos criar um cartão de livro reutilizável.

```dart
Block bookCard(
  String id,
  String title,
  String author,
) {
  return Block(
    tag: 'article',
    id: 'book-$id',
    decoration: Decoration(
      padding: .px(16),
    ),
    contents: [
      .h2(title),
      .p(
        'O autor ainda não foi exibido.',
        id: 'author-$id',
      ),
      .button(
        text: 'Mostrar autor',
        onClick: (_) {
          State('author-$id').setText(author);
        },
      ),
    ],
  );
}
```

Vamos usar esse componente dentro da página.

```dart
Page(
  path: '/',
  builder: (_) => [
    .h1('Minha Biblioteca'),

    bookCard(
      '42',
      'Çalıkuşu',
      'Reşat Nuri Güntekin',
    ),

    bookCard(
      '57',
      'İnce Memed',
      'Yaşar Kemal',
    ),
  ],
)
```

Embora cada cartão de livro seja criado pela mesma função, eles possuem identificadores diferentes. Quando o usuário clica no botão do primeiro cartão, apenas o texto do componente com o identificador `author-42` é atualizado.

O fluxo geral de funcionamento é o seguinte.

```text
Definições de Block
       │
       ▼
Geração de HTML
       │
       ▼
Árvore DOM do navegador
       │
       ▼
Vinculação dos ouvintes de evento
       │
       ▼
Interação do usuário
       │
       ├── setState()
       │     └── Reavaliar a árvore da página
       │
       └── State(id)
             └── Atualizar o componente correspondente
                      │
                      ▼
                Atualização do DOM
```

Quando `setState()` é chamado, a árvore de Block da página é reavaliada e comparada com o DOM atual. Já nas alterações feitas por meio de `State(id)`, a operação é realizada sobre o componente correspondente e, quando necessário, sobre seus componentes filhos.

Essa diferença é importante ao decidir qual método de gerenciamento de estado usar, especialmente em páginas que contêm muitos componentes.

Você pode consultar o código-fonte dos mecanismos relacionados nos arquivos abaixo.

- [Sistema de interface reativa e atualização do DOM](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)
- [Operações de estado realizadas em Block](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)
- [Gerenciamento de estado de campos de entrada](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/input_state.dart)
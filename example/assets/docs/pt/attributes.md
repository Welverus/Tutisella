# Attributes e Eventos

Podemos gerenciar a aparência dos componentes presentes em uma página web com a classe `Decoration`. No entanto, também precisamos definir como um componente irá interagir com o usuário, quais atributos HTML ele terá e quais ações executará em determinadas situações.

Por exemplo, podemos querer executar uma ação quando um botão é clicado, ler o valor digitado em um campo de texto ou detectar quando o cursor do mouse passa sobre um componente.

No Tutisella!, podemos realizar essas operações por meio da classe `Attributes` e das funções de evento.

## 1. O que é Attributes?

Em HTML, as propriedades que adicionam informações extras e comportamentos a um elemento são chamadas de **attribute**, ou **atributo** em português.

Vamos analisar o código HTML abaixo.

```html
<input
  type="text"
  placeholder="Nome do livro"
  required
  maxlength="100"
>
```

Neste exemplo, quatro atributos diferentes foram definidos para o elemento `input`.

| Atributo | Função |
|---|---|
| `type` | Define o tipo do campo de entrada. |
| `placeholder` | Define o texto explicativo exibido quando o campo está vazio. |
| `required` | Torna o preenchimento do campo obrigatório. |
| `maxlength` | Limita o número máximo de caracteres que podem ser inseridos. |

No Tutisella!, podemos criar a mesma estrutura da seguinte forma.

```dart
Block.inputText(
  attributes: Attributes(
    placeholder: HtmlPlaceholder('Nome do livro'),
    required: HtmlRequired.yes,
    maxLength: HtmlMaxLength(100),
  ),
)
```

O Tutisella! representa os atributos HTML por meio de classes Dart. Assim, você pode aproveitar os recursos de autocompletar e verificação de tipos do seu ambiente de desenvolvimento.

> No código-fonte do Tutisella!, também está definido um alias de tipo chamado `Attributes` para a classe `Attributes`. Você pode usar qualquer um dos dois nomes de classe. No entanto, o nome do parâmetro no Block é `attributes`.

```dart
typedef Attributes = Attributes;
```

[Ver código-fonte | Classe Attributes](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/attributes.dart)

## 2. Definição de atributos

No Tutisella!, muitos atributos HTML possuem sua própria classe Dart.

| Atributo HTML | Equivalente no Tutisella! |
|---|---|
| `title` | `HtmlTitle` |
| `placeholder` | `HtmlPlaceholder` |
| `disabled` | `HtmlDisabled` |
| `required` | `HtmlRequired` |
| `maxlength` | `HtmlMaxLength` |
| `readonly` | `HtmlReadOnly` |
| `checked` | `HtmlChecked` |
| `alt` | `HtmlAlt` |
| `aria-label` | `HtmlAriaLabel` |
| `aria-pressed` | `HtmlAriaPressed` |

Por exemplo, vamos adicionar uma descrição a um botão e desativá-lo.

```dart
Block.button(
  text: 'Salvar',
  attributes: Attributes(
    title: HtmlTitle('Salvar alterações'),
    disabled: HtmlDisabled.yes,
    ariaLabel: HtmlAriaLabel('Salvar'),
  ),
)
```

Alguns atributos oferecem valores predefinidos.

```dart
HtmlDisabled.yes
HtmlDisabled.no

HtmlRequired.yes
HtmlRequired.no
```

Você pode simplificar essas expressões usando o recurso de sintaxe abreviada baseada em contexto do Dart.

```dart
Block.button(
  text: 'Salvar',
  attributes: Attributes(
    disabled: .yes,
    required: .no,
  ),
)
```

Você deve prestar atenção se um atributo é suportado pelo elemento HTML correspondente. Por exemplo, o atributo `required` faz sentido em um campo de entrada de texto, enquanto não é funcional em um botão comum.

### Parâmetros prontos do Block

Alguns métodos prontos do Block oferecem atributos HTML usados com frequência diretamente como parâmetros.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Nome de usuário',
  maxLength: 30,
  isRequired: true,
)
```

Nos bastidores desse uso, os respectivos atributos também são criados e repassados ao objeto Block.

[Ver código-fonte | Mecanismo de criação do Block](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

[Explorar todos os atributos HTML](https://github.com/Welverus/Tutisella/tree/main/lib/src/attributes)

## 3. Definindo atributos personalizados com raw

Para atributos HTML que não possuem uma classe pronta ou que você deseja definir diretamente, você pode usar o parâmetro `raw`.

```dart
Block(
  tag: 'article',
  text: 'Çalıkuşu',
  attributes: Attributes(
    raw: {
      'data-book-id': '42',
      'data-category': 'romance',
      'data-price': 150,
    },
  ),
)
```

No documento HTML gerado, o elemento correspondente terá basicamente os seguintes atributos.

```html
<article
  data-book-id="42"
  data-category="romance"
  data-price="150"
>
  Çalıkuşu
</article>
```

O parâmetro `raw` aceita um valor do tipo `Map<String, Object?>`.

Os tipos básicos de valores suportados são os seguintes.

- `String`
- `num`
- `bool`
- `null`

Se o mesmo atributo for definido tanto por um parâmetro tipado quanto dentro de `raw`, ao gerar `Attributes.toMap()`, o valor dentro de `raw` terá prioridade.

### DataAttributes

Os atributos `data-*` do HTML permitem anexar informações extras específicas da aplicação a um elemento.

O Tutisella! oferece um parâmetro `dataAttributes` dedicado para essa finalidade.

```dart
Block(
  tag: 'article',
  text: 'Çalıkuşu',
  attributes: Attributes(
    dataAttributes: {
      'book-id': HtmlDataValue.text('42'),
      'price': HtmlDataValue.number(150),
      'available': HtmlDataValue.boolean(true),
    },
  ),
)
```

Como resultado dessa definição, os seguintes atributos HTML serão gerados.

```html
data-book-id="42"
data-price="150"
data-available="true"
```

Lembre-se de que os atributos `data-*` podem ser visualizados pelo usuário. Você não deve armazenar senhas, chaves de API ou outras informações sensíveis nesses campos.

[MDN | Propriedade dataset do HTML](https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/dataset)

## 4. Inspecionando e testando atributos

A classe `Attributes` oferece métodos que permitem inspecionar os atributos criados em diferentes formatos de dados.

```dart
final attributes = Attributes(
  placeholder: HtmlPlaceholder('Nome do livro'),
  required: HtmlRequired.yes,
  raw: {
    'data-source': 'catalog',
  },
);
```

### toMap()

Converte os atributos em uma coleção Dart.

```dart
final values = attributes.toMap();

print(values['placeholder']);
print(values['required']);
print(values.containsKey('data-source'));
```

Saída:

```text
Nome do livro
true
true
```

Com esse método, você pode verificar se um atributo foi definido e qual valor ele possui.

### toHTML()

Converte os atributos em um texto que pode ser usado dentro do HTML.

```dart
print(attributes.toHTML());
```

Saída:

```html
placeholder="Nome do livro" required data-source="catalog"
```

### toJson()

Converte os atributos em um valor `String` no formato JSON.

```dart
print(attributes.toJson());
```

```json
{
  "placeholder": "Nome do livro",
  "required": true,
  "data-source": "catalog"
}
```

Funções de evento não são incluídas nessas conversões. O Tutisella! gerencia eventos e atributos HTML em estruturas separadas.

### copyWith()

Você pode criar um novo objeto alterando determinadas propriedades de um objeto `Attributes` existente.

```dart
final updatedAttributes = attributes.copyWith(
  placeholder: HtmlPlaceholder('Nome do autor'),
  required: HtmlRequired.no,
);
```

Essa operação não modifica o objeto `attributes` original.

## 5. O que são eventos?

Em aplicações web, determinadas ações realizadas pelo usuário ou pelo navegador são chamadas de **event**, ou **evento** em português.

O clique em um botão, o pressionamento de uma tecla no teclado, a rolagem da página ou o envio de um formulário podem ser citados como exemplos disso.

No Tutisella!, podemos escutar eventos com funções Dart.

Vamos analisar o exemplo mais simples usando um botão.

```dart
Block.button(
  text: 'Clique em mim',
  onClick: (details) {
    print('O botão foi clicado.');
  },
)
```

Sempre que o usuário clicar no botão, a função fornecida ao parâmetro `onClick` será executada.

Também podemos definir o mesmo comportamento através de `Attributes`.

```dart
Block.button(
  text: 'Clique em mim',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('O botão foi clicado.');
    }),
  ),
)
```

Definir eventos por meio de `Attributes` também nos permite criar interações em métodos do Block que não oferecem diretamente o parâmetro de evento correspondente.

Por exemplo, podemos detectar quando um parágrafo é clicado.

```dart
Block.p(
  'Clique neste texto.',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('O parágrafo foi clicado.');
    }),
  ),
)
```

Se você estiver projetando um componente que executa uma ação do usuário, deve preferir elementos HTML adequados ao seu propósito, como `Block.button`, considerando a acessibilidade pelo teclado.

## 6. A classe EventDetails

No Tutisella!, o tipo base das funções de evento é definido da seguinte forma.

```dart
typedef EventCallback = void Function(EventDetails details);
```

Quando um evento ocorre, o Tutisella! envia um objeto `EventDetails` para a respectiva função.

Esse objeto nos permite acessar diversos dados, como o tipo do evento, o elemento onde ele ocorreu, coordenadas do mouse e informações do teclado.

```dart
Block.button(
  id: 'save-button',
  text: 'Salvar',
  onClick: (details) {
    print(details.type);
    print(details.id);
    print(details.clientX);
    print(details.clientY);
  },
)
```

Uma possível saída é a seguinte.

```text
click
save-button
425
280
```

### Propriedades mais usadas de EventDetails

| Propriedade | Descrição |
|---|---|
| `type` | O tipo do evento que ocorreu. |
| `id` | O identificador do elemento ao qual o ouvinte de evento está conectado. |
| `target` | O alvo onde o evento começou. |
| `currentTarget` | O alvo ao qual o ouvinte de evento está conectado. |
| `value` | O valor atual do campo de entrada de destino. |
| `checked` | O estado de marcação do elemento de destino. |
| `key` | O valor da tecla pressionada no teclado. |
| `code` | O código da tecla física no teclado. |
| `clientX` | Coordenada horizontal em relação à área de visualização. |
| `clientY` | Coordenada vertical em relação à área de visualização. |
| `pageX` | Coordenada horizontal em relação ao documento. |
| `pageY` | Coordenada vertical em relação ao documento. |
| `button` | O botão do mouse correspondente. |
| `ctrlKey` | Indica se a tecla Ctrl está pressionada. |
| `shiftKey` | Indica se a tecla Shift está pressionada. |
| `altKey` | Indica se a tecla Alt está pressionada. |
| `timeStamp` | Informação de tempo em que o evento ocorreu. |

Nem todo evento fornece todas as propriedades. Por exemplo, em um evento de teclado, as coordenadas do mouse podem não existir. Por esse motivo, muitas propriedades são definidas como nullable.

[Ver código-fonte | EventDetails e EventCallback](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/event_details.dart)

## 7. A diferença entre Target e CurrentTarget

Em estruturas de Block aninhadas, é importante entender corretamente os conceitos de `target` e `currentTarget`.

Vamos analisar o exemplo abaixo.

```dart
Block.button(
  id: 'save-button',
  contents: [
    Block.span(
      'Salvar',
      id: 'save-text',
    ),
  ],
  onClick: (details) {
    print(details.target.id);
    print(details.currentTarget.id);
  },
)
```

Neste exemplo, há um elemento `span` dentro de um botão.

```text
button (save-button)
└── span (save-text)
```

Quando o usuário clica diretamente sobre o texto, a seguinte saída é obtida.

```text
save-text
save-button
```

Isso acontece porque o evento começou no elemento `span` e chegou ao ouvinte de evento presente no elemento pai, `button`.

| Propriedade | Valor |
|---|---|
| `details.target.id` | `save-text` |
| `details.currentTarget.id` | `save-button` |
| `details.id` | `save-button` |

A propagação de um evento a partir do elemento onde começou em direção aos seus elementos pais é chamada de **Event Bubbling**.

### Lendo as propriedades do elemento de destino

`target` e `currentTarget` são objetos do tipo `EventTargetDetails`.

```dart
onClick: (details) {
  print(details.currentTarget.tag);
  print(details.currentTarget.text);
  print(details.currentTarget.className);
  print(details.currentTarget.disabled);
  print(details.currentTarget.clientWidth);
  print(details.currentTarget.clientHeight);
},
```

Você também pode ler propriedades do navegador que não possuem um equivalente pronto usando o método `get<T>()`.

```dart
final title = details.currentTarget.get<String>('title');
```

Também é possível acessar atributos de dados personalizados.

```dart
final bookId = details.currentTarget.get<String>(
  'dataset.bookId',
);
```

Essa expressão lê o valor do atributo `data-book-id` no HTML.

[MDN | Event.currentTarget](https://developer.mozilla.org/en-US/docs/Web/API/Event/currentTarget)

## 8. Eventos de mouse

Os eventos de mouse nos permitem acompanhar os movimentos do cursor e as ações realizadas pelo usuário com os botões do mouse.

| Evento | Quando ocorre |
|---|---|
| `onClick` | Quando o elemento é clicado |
| `onMouseEnter` | Quando o mouse entra na área do elemento |
| `onMouseLeave` | Quando o mouse sai da área do elemento |
| `onMouseMove` | Quando o mouse se move sobre o elemento |
| `onMouseDown` | Quando o botão do mouse é pressionado |
| `onMouseUp` | Quando o botão do mouse é solto |
| `onMouseOver` | Quando o mouse passa sobre o elemento ou seus elementos filhos |
| `onMouseOut` | Quando o mouse sai da área do respectivo alvo |
| `onWheel` | Quando a roda do mouse é movida |

Agora vamos criar um exemplo que detecta quando o cursor do mouse passa sobre um botão.

```dart
Page(
  path: '/',
  builder: (data) => [
    Block.button(
      text: 'Detalhes do livro',
      attributes: Attributes(
        onMouseEnter: HtmlOnMouseEnter((details) {
          State('info').setText('Visualizar os detalhes do livro.');
        }),
        onMouseLeave: HtmlOnMouseLeave((details) {
          State('info').setText('');
        }),
      ),
    ),
    Block.p(
      '',
      id: 'info',
    ),
  ],
)
```

Quando o mouse passa sobre o botão, a descrição é exibida. Quando sai do botão, a descrição é removida.

Aqui, usando a classe `State`, alteramos apenas o texto do componente com o identificador `info`.

### A diferença entre MouseEnter e MouseOver

O evento `mouseenter` ocorre quando se entra nos limites de um elemento e não se propaga para os elementos pais.

Já o evento `mouseover` pode se propagar. A transição entre elementos filhos pode fazer com que o ouvinte no elemento pai seja executado novamente.

Se você deseja detectar quando o cursor passa sobre um cartão composto por componentes aninhados, geralmente é mais adequado usar `onMouseEnter` e `onMouseLeave`.

[MDN | Comparação entre MouseEnter e MouseOver](https://developer.mozilla.org/en-US/docs/Web/API/Element/mouseenter_event)

## 9. Eventos de teclado

Usando eventos de teclado, você pode verificar qual tecla o usuário pressionou e se teclas modificadoras estão pressionadas.

```dart
Block.inputText(
  id: 'search',
  placeholder: 'Buscar livro',
  attributes: Attributes(
    onKeyDown: HtmlOnKeyDown((details) {
      if (details.key == 'Enter') {
        final query = details.value;

        print('Livro a buscar: $query');
      }
    }),
  ),
)
```

Quando o usuário pressiona a tecla Enter no campo de texto, podemos iniciar a operação de busca.

Também podemos verificar o uso combinado de várias teclas.

```dart
onKeyDown: HtmlOnKeyDown((details) {
  if (details.ctrlKey == true &&
      details.key?.toLowerCase() == 's') {
    details.preventDefault();

    print('Operação de salvamento iniciada.');
  }
}),
```

Neste exemplo, quando o usuário pressiona Ctrl + S, o comportamento padrão do evento que chega ao ouvinte é bloqueado e nossa própria ação é executada.

| Propriedade | Função |
|---|---|
| `onKeyDown` | É executado quando uma tecla é pressionada. |
| `onKeyUp` | É executado quando uma tecla é solta. |
| `details.key` | Retorna o valor produzido pela tecla. |
| `details.code` | Retorna o código da tecla física. |
| `details.repeat` | Indica que o evento está se repetindo porque a tecla está sendo mantida pressionada. |

## 10. Eventos de formulário e entrada

Em aplicações nas quais recebemos dados do usuário, alguns dos eventos que encontraremos com mais frequência são `onInput`, `onChange` e `onSubmit`.

### OnInput

É executado quando o valor do campo de entrada é alterado pelo usuário.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Nome de usuário',
  onInput: (details) {
    print(details.value);
  },
)
```

Se o usuário digitar os caracteres `D`, `a`, `r` e `t` em sequência, as seguintes saídas serão obtidas.

```text
D
Da
Dar
Dart
```

Esse evento pode ser usado em operações de busca em tempo real, contadores de caracteres e validação instantânea.

### OnChange

É executado quando a alteração em um campo de entrada é confirmada pelo navegador. O momento em que o evento ocorre depende do elemento HTML utilizado.

```dart
Block.inputText(
  placeholder: 'Endereço de e-mail',
  onChange: (details) {
    print('Novo valor: ${details.value}');
  },
)
```

Em campos de texto, geralmente ocorre quando o usuário altera o valor e o campo perde o foco.

### OnSubmit

É executado quando um formulário é enviado.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final username = State('username').getValue();

    print('Nome de usuário: $username');
  },
  contents: [
    Block.formLabel(
      'Nome de usuário',
      forId: 'username',
    ),
    Block.inputText(
      id: 'username',
      isRequired: true,
    ),
    Block.submit('Enviar'),
  ],
)
```

Usando `preventDefault()`, bloqueamos o comportamento padrão de envio de formulário do navegador. Assim, podemos processar os dados do formulário dentro do nosso código Dart.

## 11. Controlando o comportamento dos eventos

A classe `EventDetails` oferece três métodos importantes para controlar os comportamentos padrão e os modos de propagação dos eventos.

### preventDefault()

Impede o comportamento padrão que seria executado pelo navegador para um evento cancelável.

```dart
details.preventDefault();
```

Por exemplo, pode ser usado para impedir o envio HTTP padrão de um formulário.

### stopPropagation()

Interrompe a propagação do evento para outros elementos.

```dart
Block(
  tag: 'div',
  onClick: (details) {
    print('Área externa clicada.');
  },
  contents: [
    Block.button(
      text: 'Excluir',
      onClick: (details) {
        details.stopPropagation();

        print('Botão de exclusão clicado.');
      },
    ),
  ],
)
```

Quando o usuário clica no botão de exclusão, apenas a mensagem abaixo é exibida.

```text
Botão de exclusão clicado.
```

Se `stopPropagation()` não tivesse sido usado, o evento de clique também chegaria ao ouvinte do elemento pai.

### stopImmediatePropagation()

Interrompe a propagação do evento e impede a execução de outros ouvintes de evento no mesmo alvo que ainda não tenham sido executados.

```dart
details.stopImmediatePropagation();
```

| Método | Bloqueia o comportamento padrão | Interrompe a propagação |
|---|---|---|
| `preventDefault()` | Sim, se o evento for cancelável | Não |
| `stopPropagation()` | Não | Sim |
| `stopImmediatePropagation()` | Não | Sim |

Para mais detalhes, você pode consultar a documentação correspondente do navegador.

- [MDN | preventDefault](https://developer.mozilla.org/en-US/docs/Web/API/Event/preventDefault)
- [MDN | stopPropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopPropagation)
- [MDN | stopImmediatePropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopImmediatePropagation)

## 12. Alterando atributos em tempo de execução

Após a criação de um Block, você pode utilizar a classe `State` para ler ou alterar seus atributos.

Primeiro, vamos definir um botão.

```dart
Block.button(
  id: 'save-button',
  text: 'Salvar',
  disabled: true,
)
```

### Lendo os atributos atuais

```dart
final attributes = State('save-button').getAttributes();

print(attributes);
```

Podemos verificar se um atributo específico está presente.

```dart
final isDisabled = State('save-button')
    .getAttributes()
    .containsKey('disabled');

print(isDisabled);
```

No HTML, a presença de atributos booleanos como `disabled` indica que o respectivo recurso está ativo.

Por isso, ao verificar o atributo `disabled`, é adequado checar se o atributo está presente.

### Atualizando atributos

```dart
State('save-button').setAttributes(
  Attributes(
    disabled: .no,
    title: HtmlTitle('Agora você já pode salvar.'),
  ),
);
```

Há também um método mais curto para alterar o estado de ativação do botão.

```dart
State('save-button').setEnabled(true);
```

### Atualizando eventos

Você pode alterar os ouvintes de evento presentes em um Block em tempo de execução.

```dart
State('save-button').setEvents({
  'click': (details) {
    print('Nova ação de clique executada.');
  },
  'mouseenter': (details) {
    print('O mouse está sobre o botão.');
  },
});
```

`setEvents()` substitui o conjunto atual de eventos pelo novo conjunto de eventos fornecido.

Para remover todos os ouvintes de evento, você pode enviar uma coleção vazia.

```dart
State('save-button').setEvents({});
```

Os métodos de `State` usados nessas operações trabalham com os elementos no navegador. Portanto, o respectivo Block precisa estar criado e acessível.

[Ver código-fonte | Operações de State](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)

## 13. Exemplo prático: Botão de favorito

Agora vamos reunir os recursos que aprendemos para criar uma interface onde podemos alternar o estado de favorito de um livro.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Çalıkuşu'),

      Block.button(
        id: 'favorite',
        text: 'Favorito',
        attributes: Attributes(
          ariaPressed: .falseValue,

          dataAttributes: {
            'book-id': HtmlDataValue.text('42'),
          },

          onMouseEnter: HtmlOnMouseEnter((details) {
            State('hint').setText(
              'Clique para alterar o status de favorito.',
            );
          }),

          onMouseLeave: HtmlOnMouseLeave((details) {
            State('hint').setText('');
          }),

          onClick: HtmlOnClick((details) {
            final button = State('favorite');
            final attributes = button.getAttributes();

            final selected =
                attributes['aria-pressed'] == 'true';

            button.setAttributes(
              Attributes(
                ariaPressed: HtmlAriaPressed.fromBool(
                  !selected,
                ),
              ),
            );

            State('result').setText(
              selected
                  ? 'Removido dos favoritos.'
                  : 'Adicionado aos favoritos.',
            );
          }),
        ),
      ),

      Block.p('', id: 'hint'),

      Block.p(
        'Ainda não selecionado.',
        id: 'result',
      ),
    ],
  ),
];
```

Vamos analisar as ações que realizamos nesta aplicação.

1. Anexamos o número do livro ao botão usando `dataAttributes`.
2. Definimos o estado inicial do botão usando `ariaPressed`.
3. Detectamos quando o cursor do mouse passou sobre o botão usando `onMouseEnter`.
4. Removemos o texto explicativo usando `onMouseLeave`.
5. Capturamos a ação de clique do usuário usando `onClick`.
6. Lemos o estado atual de favorito usando `getAttributes()`.
7. Alteramos o estado do botão usando `setAttributes()`.
8. Informamos o resultado da operação ao usuário usando `setText()`.

O atributo `aria-pressed` é usado para informar às tecnologias assistivas o estado de botões que podem ser ativados e desativados.

Neste exemplo, a informação de favorito é mantida apenas na interface atual. Se você quiser que a informação seja persistente, deverá usar um sistema de armazenamento ou um serviço de servidor.

[MDN | Atributo aria-pressed](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-pressed)

## 14. Como os eventos funcionam nos bastidores?

Você pode estar se perguntando como as funções Dart que definimos no Tutisella! são transferidas para o documento HTML.

Vamos analisar o Block abaixo.

```dart
Block.button(
  id: 'example',
  text: 'Clique',
  onClick: (details) {
    print('Clicado.');
  },
)
```

Quando o servidor converte esse componente para o formato HTML, ele gera uma saída semelhante à abaixo.

```html
<button
  id="example"
  type="button"
  data-tutisella-id="0"
>
  Clique
</button>
```

Você pode perceber que não há um atributo `onclick` dentro do HTML.

O Tutisella! armazena as funções de evento em uma coleção separada dos atributos HTML.

A propriedade `events` presente na classe `Attributes` funciona basicamente com a lógica abaixo.

```dart
Map<String, EventCallback> get events => {
  if (onClick != null)
    'click': onClick!.callback,

  if (onMouseEnter != null)
    'mouseenter': onMouseEnter!.callback,

  if (onMouseLeave != null)
    'mouseleave': onMouseLeave!.callback,
};
```

Quando o JavaScript do lado do cliente é executado, o Tutisella! avalia a árvore de Block, encontra os respectivos elementos HTML e conecta os ouvintes de evento por meio do mecanismo `addEventListener()` do navegador.

Podemos simplificar e representar esse processo da seguinte maneira.

```text
Attributes
    │
    ├── toMap()
    │     └── Atributos HTML
    │
    └── events
          └── Funções de evento Dart
                    │
                    ▼
            O cliente é iniciado
                    │
                    ▼
          O elemento HTML é encontrado
          com data-tutisella-id
                    │
                    ▼
            addEventListener()
                    │
                    ▼
             Ação do usuário
                    │
                    ▼
          EventDetails é criado
                    │
                    ▼
          A função Dart é executada
```

Quando a interface é reavaliada, o Tutisella! também verifica as conexões de eventos existentes. Ele atualiza as funções dos ouvintes que continuam em uso e remove as conexões que não são mais utilizadas.

Esse mecanismo evita que o mesmo evento seja conectado várias vezes desnecessariamente durante atualizações da interface.

- [Ver código-fonte | Geração de atributos HTML](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/html_attribute_value.dart)
- [Ver código-fonte | Geração da coleção de eventos](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/attributes/attributes.dart#L1016-L1131)
- [Ver código-fonte | Conexão de eventos aos elementos HTML](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/state/reactive_web.dart#L168-L297)

## Resumo

No Tutisella!, a estrutura, a aparência, os atributos e as interações do usuário de um componente são gerenciados por meio de diferentes classes relacionadas entre si.

| Classe | Responsabilidade |
|---|---|
| `Block` | Estrutura e conteúdo do componente |
| `Decoration` | Propriedades CSS do componente |
| `Attributes` | Atributos HTML e definições de eventos |
| `EventDetails` | Informações sobre o evento que ocorreu |
| `EventTargetDetails` | Propriedades do alvo relacionado ao evento |
| `State` | Leitura e atualização do componente em tempo de execução |

Usando essas estruturas em conjunto, você pode desenvolver componentes que respondem às interações do usuário, conseguem atualizar seu próprio estado e aproveitam os recursos do navegador.
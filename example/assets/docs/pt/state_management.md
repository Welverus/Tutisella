# Gerenciamento de Estado

Uma aplicação é uma estrutura que conversa com o usuário. O usuário clica em um botão, digita algo, faz uma seleção e espera que a tela mude de acordo com isso. A alteração ao longo do tempo dos dados exibidos na tela é chamada de **estado**.

No Tutisella!, existem duas ferramentas para gerenciar o estado.

| Ferramenta | O que faz? |
|---|---|
| `setState()` | Reavalia a página inteira e atualiza apenas as partes que mudaram. |
| `State('id')` | Modifica um único bloco diretamente por meio do seu identificador. |

Nesta seção, você aprenderá como ambas funcionam, quando escolher cada uma e os erros mais comuns.

## 1. Onde o estado é armazenado?

No Tutisella!, o estado não é armazenado em uma classe especial, mas em variáveis comuns do Dart.

```dart
int counter = 0;
```

Essa variável é definida fora da função `builder`. Assim, ela mantém seu valor quando a página é redesenhada.

> As variáveis de estado vivem na memória do navegador. Quando a página é totalmente recarregada, elas retornam ao valor inicial. O servidor não vê esses valores. Para dados persistentes, consulte a seção [Sessão e Armazenamento](/docs/storage).

### Não defina a variável dentro do builder

Este é o erro mais comum.

```dart
Page(
  path: '/',
  builder: (data) {
    int counter = 0;
    return [
      .p('Valor: $counter'),
      .button(
        text: 'Incrementar',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

Nesse código, o contador nunca aumenta. Porque quando `setState()` é chamado, o `builder` é executado novamente e `counter` é redefinido do zero a cada vez. Mova a variável para fora do `builder`.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .p('Valor: $counter'),
      .button(
        text: 'Incrementar',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

## 2. Como o setState() funciona?

Quando `setState()` é chamado, acontece o seguinte, nesta ordem.

1. A função `builder` da página é executada novamente.
2. A nova interface gerada é comparada com a interface atual no navegador.
3. Apenas os elementos, atributos e textos que mudaram são atualizados.
4. As funções de evento são registradas novamente com os novos valores.

A página não é recarregada e nenhuma requisição é enviada ao servidor. Tudo acontece no navegador.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .column(
        gap: .px(12),
        contents: [
          .h1('Contador'),
          .p('Valor atual: $counter'),
          .button(
            text: 'Incrementar',
            onClick: (details) {
              counter++;
              setState();
            },
          ),
        ],
      ),
    ];
  },
)
```

Aqui, apenas o texto `Valor atual` é atualizado. O título e o botão permanecem como estão.

### As funções de evento permanecem sempre atualizadas

Toda vez que `setState()` é chamado, as funções de evento também são renovadas. Por isso, uma função de evento sempre enxerga o valor mais recente das variáveis.

## 3. Qual elemento é qual?

Ao comparar a nova interface com a antiga, o navegador precisa saber quem é cada elemento. O Tutisella! faz isso de duas maneiras.

- Se você deu um `id` ao bloco, a correspondência é feita por esse identificador.
- Se você não deu um `id`, a posição e o estilo do bloco na estrutura são usados.

Na maioria das vezes, a segunda opção é suficiente. Porém, em estruturas onde itens podem ser adicionados e removidos, como listas, é mais seguro atribuir um `id` fixo a cada item.

```dart
List<String> tasks = ['Comprar leite', 'Escrever código'];

.column(
  contents: [
    for (final task in tasks)
      .p(task, id: 'task-$task'),
  ],
)
```

Os valores de `id` devem ser únicos na página.

### Campos de entrada

Quando o usuário digita algo em um campo de entrada, `setState()` não apaga esse texto. O campo só é atualizado quando o valor de `value` dentro do `builder` muda.

```dart
String name = '';

.inputText(
  id: 'name',
  placeholder: 'Seu nome',
  onInput: (details) {
    name = details.value;
  },
),
.p('Olá $name'),
```

Mesmo sem chamar `setState()` enquanto o usuário digita, você mantém a variável atualizada. Se precisar, basta chamar ao clicar em um botão.

## 4. A classe State

Às vezes, você quer alterar apenas um único lugar. Para isso, é desnecessário reavaliar a página inteira. `State` altera um bloco diretamente por meio do seu identificador.

```dart
.inputText(
  id: 'comment',
  placeholder: 'Escreva um comentário',
  onInput: (details) {
    State('counter').setText('${details.value.length} / 200');
  },
),
.p('0 / 200', id: 'counter'),
```

A cada letra que o usuário digita, apenas o texto de `counter` muda. O `builder` não é executado novamente.

> `State` funciona apenas em blocos que receberam um `id`. Uma chamada para um bloco cujo identificador não é encontrado não gera erro, simplesmente não faz nada.

### Operações de modificação

| Método | Descrição |
|---|---|
| `setText(texto)` | Altera o texto e limpa os blocos filhos. |
| `setDecoration(decoration)` | Adiciona o novo estilo ao estilo atual. |
| `setAttributes(attributes)` | Atualiza os atributos. `id` não pode ser alterado. |
| `setContents(lista)` | Substitui todos os blocos filhos. |
| `setBlock(bloco)` | Substitui o bloco inteiro por um novo. |
| `setValue(valor)` | Altera o valor do campo de entrada. |
| `setChecked(marcado)` | Marca ou desmarca a caixa de seleção. |
| `setEnabled(ativo)` | Habilita ou desabilita o bloco. |
| `setVisible(visivel)` | Exibe ou oculta o bloco. |
| `setEvents(eventos)` | Substitui as funções de evento. |
| `addContent(bloco)` | Adiciona um novo bloco filho ao final. |
| `removeContent(id)` | Remove o bloco filho com o identificador informado. |
| `clearContents()` | Remove todos os blocos filhos. |
| `remove()` | Remove o bloco da página. |
| `reset()` | Reverte todas as alterações feitas com `State`. |

Não é possível atribuir um valor não vazio com `setValue` a um campo de seleção de arquivo (`file`). Isso é uma exigência de segurança dos navegadores.

### Operações de leitura

| Método | Valor retornado |
|---|---|
| `getText()` | O texto do bloco. |
| `getValue()` | O valor do campo de entrada. |
| `getChecked()` | O estado da caixa de seleção. |
| `getDecoration()` | Os valores CSS em linha do bloco. |
| `getAttributes()` | Os atributos do bloco. |
| `getWidth()` | Largura, em pixels. |
| `getHeight()` | Altura, em pixels. |
| `exists()` | O bloco existe na página? |

Se o bloco não for encontrado, os métodos de leitura retornam `null`.

### Foco e rolagem

| Método | Descrição |
|---|---|
| `focus()` | Coloca o foco no bloco. |
| `blur()` | Remove o foco. |
| `scrollTo()` | Rola até o bloco ficar na área visível. |

```dart
.button(
  text: 'Ir para o campo com erro',
  onClick: (details) {
    State('email').scrollTo();
    State('email').focus();
  },
)
```

### Alterações de State são persistentes

Esse é o comportamento mais importante que você precisa conhecer ao usar `State`.

As alterações feitas com `State` também são preservadas nas chamadas seguintes de `setState()`. Não importa o que o `builder` produza, a alteração de `State` é aplicada por cima dele.

```dart
String title = 'Olá';

Page(
  path: '/',
  builder: (data) => [
    .h1(title, id: 'title'),
    .button(
      text: 'Alterar',
      onClick: (details) {
        State('title').setText('Alterado!');
      },
    ),
    .button(
      text: 'Redesenhar',
      onClick: (details) {
        title = 'Novo título';
        setState();
      },
    ),
  ],
)
```

Quando você clica primeiro em "Alterar" e depois em "Redesenhar", o título ainda permanece como `Alterado!`. A alteração de `State` prevalece sobre a variável `title`.

Para reverter as alterações, use `reset()`.

```dart
State('title').reset();
```

`reset()` apaga todas as alterações de `State` daquele bloco e atualiza a página com `setState()`. Quando o bloco deixa de aparecer na saída do `builder`, as alterações armazenadas para ele também são apagadas automaticamente.

## 5. Qual devo escolher?

| Situação | Recomendação |
|---|---|
| Vários lugares dependem dos mesmos dados. | `setState()` |
| Uma lista, bloco condicional ou estrutura da página está mudando. | `setState()` |
| Apenas um único texto ou estilo está mudando. | `State` |
| Uma operação executada a cada tecla pressionada. | `State` |
| Ler o valor de um campo de entrada. | `State(...).getValue()` |
| Focar ou rolar até um bloco. | `State` |

Uma regra simples: se você guarda os dados em uma variável, use `setState()`; se está alterando um único ponto na tela instantaneamente, use `State`.

Você pode combinar os dois na mesma página. No entanto, se gerenciar o mesmo bloco tanto com `State` quanto com uma variável do `builder`, a alteração de `State` prevalecerá. Procure gerenciar cada bloco de uma única maneira.

## 6. Exemplo prático: Lista de tarefas

```dart
import 'package:tutisella/tutisella.dart';

List<String> tasks = [];

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          gap: .px(12),
          decoration: Decoration(
            maxWidth: .px(420),
          ),
          contents: [
            .h1('Tarefas'),
            .inputText(
              id: 'task-input',
              placeholder: 'Nova tarefa',
            ),
            .button(
              text: 'Adicionar',
              onClick: (details) {
                final text = State('task-input').getValue();
                if (text == null || text.trim().isEmpty) {
                  return;
                }
                tasks.add(text.trim());
                State('task-input').setValue('');
                setState();
              },
            ),
            .p('Há ${tasks.length} tarefas', id: 'summary'),
            for (int i = 0; i < tasks.length; i++)
              .row(
                id: 'task-$i',
                gap: .px(8),
                contents: [
                  .p(tasks[i]),
                  .button(
                    text: 'Excluir',
                    onClick: (details) {
                      tasks.removeAt(i);
                      setState();
                    },
                  ),
                ],
              ),
          ],
        ),
      ];
    },
  ),
];
```

Observe que, neste exemplo, as duas ferramentas são usadas juntas.

- Como a lista de tarefas fica em uma variável, foi usado `setState()`.
- O valor do campo de entrada foi lido e limpo com `State`. Porque isso não é um dado armazenado, mas uma ação instantânea de interface.

## 7. Estruturas de Overlay

Notificações e janelas abertas com `showToast`, `showModal` e `showDialog` não desaparecem quando `setState()` é chamado. Essas estruturas são preservadas quando a página é redesenhada.

Para mais detalhes, consulte a seção [Toast, Modal e Dialog](/docs/toast-modal-dialog).

## 8. Quando a página muda

`setState()` funciona apenas para a página que está aberta no momento. Se o usuário mudou para outra página, uma chamada atrasada de `setState()` vinda da página antiga é ignorada silenciosamente. Assim, temporizadores ou operações pendentes não corrompem a página errada.

A mesma regra também se aplica ao `State`.

## 9. Comportamento no servidor

`setState()` e `State` só fazem sentido no navegador.

- No servidor, `setState()` não faz nada.
- No servidor, os métodos de `State` não fazem nada, e os métodos de leitura retornam `null`.

Por isso, faça essas chamadas em funções de evento ou dentro de `pageStarted`. Para entender a separação entre servidor e cliente, consulte a seção [Comunicação entre Servidor e Cliente](/docs/server-and-client).

## 10. Erros comuns

**O contador não aumenta.**
Você definiu a variável dentro do `builder`. Ela é reiniciada a cada redesenho. Mova a variável para fora do `builder`.

**A variável mudou, mas a tela não mudou.**
Você esqueceu de chamar `setState()`. A variável sozinha não atualiza a interface.

**A chamada de `State` não faz nada.**
Você não deu um `id` ao bloco, o `id` foi escrito errado ou o bloco não está na página naquele momento. Você pode verificar com `State('id').exists()`.

**O `builder` muda, mas a tela não muda.**
Você fez anteriormente uma alteração naquele bloco usando `State`. A alteração é persistente. Limpe-a com `reset()`.

**Os itens da lista estão ficando misturados.**
Dê um `id` fixo e único aos itens.

**A página está travando.**
Você chamou `setState()` dentro do `builder`. Cada redesenho dispara um novo redesenho. `setState()` só deve ser chamado em funções de evento ou em operações assíncronas.

**Estou chamando `setState()` com muita frequência e a página ficou lenta.**
Cada chamada executa a função `builder`. Se você alterou várias variáveis, atualize todas primeiro e depois faça uma única chamada a `setState()`. Para pequenas atualizações repetidas com frequência, use `State`.

## Resumo

| Informação | Descrição |
|---|---|
| Onde fica o estado? | Em variáveis Dart fora do `builder`. |
| `setState()` | Executa o `builder` novamente e atualiza apenas as diferenças. |
| `State('id')` | Altera ou lê diretamente um único bloco. |
| `State` é persistente | É aplicado por cima da saída do `builder` e apagado com `reset()`. |
| `id` é importante | É necessário para correspondência e para `State`. |
| Apenas no navegador | No servidor, essas chamadas não têm efeito. |
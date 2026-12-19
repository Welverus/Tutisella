# Formulários, Tabelas e Listas

Grande parte das aplicações web baseia-se em coletar dados do usuário, apresentar esses dados de forma organizada e listá-los em itens. Para isso, o Tutisella! oferece os blocos `Form`, `Table` e `ListView`, que correspondem diretamente à estrutura HTML.

| Classe | Atalhos | Para que serve? |
|---|---|---|
| `Form` | `.form`, `.fieldset`, `.legend`, `.formLabel`, `.output` | Coleta, agrupamento e validação de dados do usuário. |
| `Table` | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` | Tabelas de dados compostas por linhas e colunas. |
| `ListView` | `.unordered`, `.ordered`, `.item`, `.description` | Listas não ordenadas, ordenadas e de descrição. |

## 1. Formulários

Para criar um formulário, utiliza-se `Block.form(...)` ou `.form(...)`. Dentro dele são inseridos campos de entrada, rótulos e o botão de envio.

### Componentes de formulário

| Bloco | Descrição |
|---|---|
| `.form(...)` | Contêiner do formulário (`method` padrão `'post'`). |
| `.fieldset(...)` | Agrupa campos relacionados; pode ser desativado em conjunto com `disabled`. |
| `.legend(...)` | Define um título para o grupo `fieldset`. |
| `.formLabel(...)` | Associa um rótulo a um campo de entrada usando `forId`. |
| `.output(...)` | Exibe o resultado de um cálculo ou operação. |
| `.submit(...)` | Botão que envia o formulário (`type="submit"`). |
| `.reset(...)` | Botão que redefine o formulário (`type="reset"`). |

### Exemplo prático: Formulário de cadastro

Para evitar o recarregamento da página no navegador, chama-se `details.preventDefault()` dentro de `onSubmit`. Os valores são lidos com `State('id').getValue()` ou enviados ao servidor com `Client.send()`.

```dart
.form(
  onSubmit: (details) async {
    details.preventDefault();
    final name = State('full-name').getValue() ?? '';
    final email = State('user-email').getValue() ?? '';
    final role = State('user-role').getValue() ?? 'member';
    final accepted = State('terms').getChecked() ?? false;
    if (name.trim().isEmpty) {
      showWarningToast('Nome e sobrenome não podem ficar em branco.');
      State('full-name').focus();
      return;
    }
    if (!accepted) {
      showWarningToast('Você deve aceitar os termos.');
      return;
    }
    final result = await Client.send('/api/register', {
      'name': name.trim(),
      'email': email.trim(),
      'role': role,
    });
    if (result != null && result['ok'] == true) {
      showSuccessToast('Cadastro concluído.');
    } else {
      showErrorToast('Ocorreu um erro durante o cadastro.');
    }
  },
  contents: [
    .fieldset(
      contents: [
        .legend('Informações da Conta'),
        .column(
          gap: .px(12),
          contents: [
            .formLabel('Nome Completo', forId: 'full-name'),
            .inputText(
              id: 'full-name',
              name: 'name',
              placeholder: 'Seu nome e sobrenome',
              isRequired: true,
            ),
            .formLabel('E-mail', forId: 'user-email'),
            .email(
              id: 'user-email',
              name: 'email',
              placeholder: 'exemplo@site.com',
              isRequired: true,
            ),
            .formLabel('Função', forId: 'user-role'),
            .select(
              id: 'user-role',
              name: 'role',
              contents: [
                .option('Membro', value: 'member', selected: true),
                .option('Autor', value: 'author'),
                .option('Administrador', value: 'admin'),
              ],
            ),
            .row(
              gap: .px(8),
              crossAlignment: .center,
              contents: [
                .checkbox(id: 'terms', name: 'terms', isRequired: true),
                .formLabel('Aceito os termos de uso', forId: 'terms'),
              ],
            ),
            .row(
              gap: .px(8),
              contents: [
                .submit('Cadastrar'),
                .reset('Limpar'),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
)
```

### Agrupamento de lista de seleção (.optionGroup)

Para dividir listas `.select(...)` longas por categorias, você pode usar `.optionGroup`.

```dart
.select(
  id: 'city',
  contents: [
    .optionGroup(
      label: 'Mármara',
      contents: [
        .option('Istambul', value: '34'),
        .option('Bursa', value: '16'),
      ],
    ),
    .optionGroup(
      label: 'Anatólia Central',
      contents: [
        .option('Ancara', value: '06'),
        .option('Konya', value: '42'),
      ],
    ),
  ],
)
```

### Cálculo em tempo real e .output()

```dart
.row(
  gap: .px(8),
  crossAlignment: .center,
  contents: [
    .number(
      id: 'price',
      value: 100,
      min: 0,
      onInput: (details) {
        final raw = num.tryParse(details.value) ?? 0;
        State('total-out').setText('Com IVA: ${(raw * 1.2).toStringAsFixed(2)} TL');
      },
    ),
    .output(
      id: 'total-out',
      forId: 'price',
      value: 'Com IVA: 120.00 TL',
    ),
  ],
)
```

## 2. Tabelas

As tabelas são construídas por meio de `Table.create` (`.table`). Você pode informar os parâmetros `headers`, `rows`, `footer` e `caption` em um único lugar.

### Componentes de tabela

| Bloco | Equivalente HTML | Descrição |
|---|---|---|
| `.table(...)` | `table` | `rows` é obrigatório. `headers`, `footer` e `caption` são opcionais. |
| `.tableRow(...)` | `tr` | Uma linha da tabela. Suporta `onClick`. |
| `.tableHeader(...)` | `th` | Célula de cabeçalho (`scope`, `colSpan`, `rowSpan`). |
| `.tableCell(...)` | `td` | Célula de dados (`colSpan`, `rowSpan`, `onClick`). |
| `.tableHead(...)` | `thead` | Quando você quiser envolver manualmente com `thead`. |
| `.tableBody(...)` | `tbody` | Quando você quiser envolver manualmente com `tbody`. |
| `.tableFoot(...)` | `tfoot` | Quando você quiser envolver manualmente com `tfoot`. |

### Exemplo prático: Tabela de produtos

```dart
.table(
  caption: 'Resumo Mensal de Vendas',
  headers: [
    .tableRow(
      contents: [
        .tableHeader('Produto', scope: 'col'),
        .tableHeader('Quantidade', scope: 'col'),
        .tableHeader('Valor', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      onClick: (details) => showInfoToast('Linha do caderno selecionada.'),
      contents: [
        .tableCell(text: 'Caderno'),
        .tableCell(text: '12'),
        .tableCell(text: '600 TL'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'Caneta'),
        .tableCell(text: '30'),
        .tableCell(text: '450 TL'),
      ],
    ),
  ],
  footer: [
    .tableRow(
      contents: [
        .tableHeader('Total', scope: 'row', colSpan: 2),
        .tableCell(text: '1050 TL'),
      ],
    ),
  ],
)
```

Dentro de `.tableCell`, você pode colocar não apenas `text`, mas também botões, ícones ou outros blocos com o parâmetro `contents`.

```dart
.tableCell(
  contents: [
    .button(
      text: 'Editar',
      onClick: (details) {
        details.stopPropagation();
        print('Editar clicado.');
      },
    ),
  ],
)
```

Se a própria linha também tiver `onClick`, chame `details.stopPropagation()` para que o botão dentro da célula não dispare o clique da linha.

## 3. Listas (ListView)

O Tutisella! oferece três tipos de lista: não ordenada (`ul`), ordenada (`ol`) e lista de definição (`dl`).

### Lista não ordenada (.unordered)

```dart
.unordered(
  contents: [
    .item(text: 'Dart SDK'),
    .item(text: 'Pacote Tutisella'),
    .item(
      contents: [
        .link('/docs/quick-started', text: 'Início Rápido'),
      ],
    ),
  ],
)
```

### Lista ordenada (.ordered)

`start` define o número inicial, `type` define o formato de numeração (`'1'`, `'a'`, `'A'`, `'i'`, `'I'`), e `reversed` define a ordenação inversa.

```dart
.ordered(
  start: 1,
  type: '1',
  contents: [
    .item(text: 'Crie o projeto'),
    .item(text: 'Adicione as páginas em app.dart'),
    .item(text: 'Inicie o servidor'),
  ],
)
```

### Item de lista clicável

Cada `.item(...)` pode receber seu próprio evento `onClick`.

```dart
String selectedItem = 'Ainda não selecionado';

.column(
  gap: .px(8),
  contents: [
    .p('Seleção: $selectedItem'),
    .unordered(
      contents: [
        for (final name in ['Maçã', 'Pera', 'Banana'])
          .item(
            id: 'fruit-$name',
            text: name,
            decoration: Decoration(cursor: .pointer),
            onClick: (details) {
              selectedItem = name;
              setState();
            },
          ),
      ],
    ),
  ],
)
```

### Lista de descrição (.description)

Para exibir pares de termo e descrição, utilizam-se `.description`, `.term` e `.definition`.

```dart
.description(
  contents: [
    .term('Page'),
    .definition('Representa um único endereço na aplicação e seu conteúdo.'),
    .term('Block'),
    .definition('É o bloco de construção básico de cada parte da interface exibida na página.'),
  ],
)
```

## 4. Servidor e cliente

Todos os blocos de formulário, tabela e lista são gerados no servidor como tags HTML válidas. Já eventos como `onSubmit`, `onInput`, `onChange` e `onClick` são executados no navegador.

## 5. Erros frequentes

**Ao clicar no botão de envio, a página recarrega por completo.**
Ao definir `onSubmit` dentro de `.form`, você esqueceu de chamar `details.preventDefault()` na primeira linha. Por padrão, o navegador envia o formulário com uma nova requisição de página.

**Ao clicar no texto de `.formLabel`, o campo de entrada não recebe foco.**
Certifique-se de que o valor de `forId` em `.formLabel` seja exatamente igual ao `id` do campo de entrada correspondente.

**Ao clicar no botão dentro de uma célula da tabela, o evento `onClick` da linha também é executado.**
Chame `details.stopPropagation()` no manipulador `onClick` do botão na célula.

**Os cabeçalhos da tabela não estão alinhados com as colunas.**
Certifique-se de que a quantidade de células das linhas em `headers` seja igual à quantidade de células em `rows` (ou às somas de `colSpan`).

## Resumo

| Necessidade | Usar |
|---|---|
| Criar um formulário e gerenciar o envio | `.form`, `onSubmit` + `details.preventDefault()` |
| Rotular e agrupar campos | `.formLabel`, `.fieldset`, `.legend`, `.output` |
| Criar caixa de seleção e grupos | `.select`, `.option`, `.optionGroup` |
| Criar tabela | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` |
| Montar lista ordenada ou não ordenada | `.ordered`, `.unordered`, `.item` |
| Listar termos e descrições | `.description`, `.term`, `.definition` |

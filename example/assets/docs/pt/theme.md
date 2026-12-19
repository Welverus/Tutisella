# Tema

Em uma aplicação web, definir manualmente as mesmas cores e a mesma tipografia para cada título, botão e cartão é cansativo e dificulta a manutenção. Quando quiser mudar uma cor, você acaba tendo que atualizar dezenas de arquivos.

Tutisella! resolve esse problema com a classe `TutisellaTheme`. Você pode gerenciar o plano de fundo da página, a cor principal, as fontes, o modo claro ou escuro e a aparência compartilhada de todos os blocos básicos em um só lugar.

## 1. Criar um tema e aplicá-lo à página

Na forma mais básica, você pode definir um tema e passá-lo para a página por meio do parâmetro `theme`.

```dart
import 'package:tutisella/tutisella.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  onPrimary: Color(0x171717),
  surface: Color(0x171717),
  secondSurface: Color(0x262626),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

Em seguida, você pode usar esse tema nas páginas que desejar.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Página Inicial'),
    .p('As cores do tema são aplicadas automaticamente.'),
    .button(text: 'Continuar'),
  ],
)
```

Você pode definir o tema em um arquivo compartilhado ou dentro de `app.dart` e aplicá-lo a todas as suas páginas. Assim, uma única alteração de cor se reflete em toda a aplicação.

## 2. Parâmetros de cor

`TutisellaTheme` oferece oito parâmetros básicos de cor que compõem o esquema de cores da aplicação.

| Parâmetro | Tipo | Descrição |
|---|---|---|
| `background` | `Color?` | Cor de fundo da página. |
| `primary` | `Color?` | Cor principal de destaque. Usada em botões e links. |
| `onPrimary` | `Color?` | Cor do texto sobre a cor principal de destaque. |
| `surface` | `Color?` | Cor de fundo de cartões, janelas e notificações. |
| `secondSurface` | `Color?` | Fundo de áreas secundárias, blocos de código e linhas destacadas. |
| `textColor` | `Color?` | Cor principal do texto. |
| `secondaryTextColor` | `Color?` | Cor de textos auxiliares e marcadores de posição. |
| `borderColor` | `Color?` | Cor de bordas e linhas divisórias. |

Esses valores são adicionados à página como variáveis CSS. Se você não informar nenhum valor, Tutisella! utiliza os valores padrão que se adaptam tanto ao modo claro quanto ao modo escuro.

| Parâmetro | Variável CSS gerada |
|---|---|
| `background` | `--tutisella-background` |
| `primary` | `--tutisella-primary` |
| `onPrimary` | `--tutisella-on-primary` |
| `surface` | `--tutisella-surface` |
| `secondSurface` | `--tutisella-second-surface` |
| `textColor` | `--tutisella-text` |
| `secondaryTextColor` | `--tutisella-secondary-text` |
| `borderColor` | `--tutisella-border` |

Se quiser, você também pode usar essas variáveis diretamente dentro de um `Decoration` personalizado.

## 3. Modo escuro e modo claro

Em Tutisella!, existem duas configurações que controlam o modo claro e escuro: `colorScheme` em `TutisellaTheme` e `isDarkTheme` em `Page`.

### ColorScheme

`colorScheme` informa ao navegador e às cores padrão em qual esquema de cores a página deve funcionar.

| Valor | Descrição |
|---|---|
| `.dark` | Força o modo escuro. Ativo por padrão. |
| `.light` | Força o modo claro. |
| `.lightDark` | Alterna de acordo com a preferência do sistema operacional do usuário. |
| `.normal` | Usa o comportamento padrão do navegador. |
| `.onlyLight` | Aplica apenas o modo claro. |
| `.onlyDark` | Aplica apenas o modo escuro. |

### isDarkTheme

O parâmetro `isDarkTheme` na classe `Page` tem o valor padrão `true`. Quando a página é marcada como escura, os metadados correspondentes para o navegador e extensões de modo escuro são adicionados à seção `head` do documento HTML.

Se estiver configurando um tema claro, você deve atualizar `colorScheme` e `isDarkTheme` juntos.

```dart
final lightTheme = TutisellaTheme(
  background: Color(0xFFFFFF),
  primary: Color(0x111111),
  onPrimary: Color(0xFFFFFF),
  surface: Color(0xF5F5F5),
  textColor: Color(0x111111),
  secondaryTextColor: Color(0x666666),
  borderColor: Color(0xE5E5E5),
  colorScheme: .light,
);

Page(
  path: '/',
  isDarkTheme: false,
  theme: lightTheme,
  builder: (_) => [
    .h1('Tema Claro'),
    .p('A página é exibida no esquema de cores claro.'),
  ],
)
```

Para se adaptar à preferência do sistema do usuário, você pode definir `colorScheme: .lightDark` e aproveitar as transições de cores claro/escuro integradas de Tutisella! sem precisar definir cores manualmente.

## 4. Fontes

Tutisella! fornece por padrão as fontes `Geist Sans`, `Geist Mono` e `Poppins` de forma integrada. Não é necessário nenhum endereço externo para elas.

Para alterar a fonte geral da página, você pode usar o parâmetro `fontFamily`.

```dart
final theme = TutisellaTheme(
  fontFamily: .sansSerif,
);
```

Se quiser especificar o nome de uma fonte personalizada, você pode usar `FontFamily.named`. Para definir várias fontes com opções alternativas, existe `FontFamily.fallbacks`.

```dart
final theme = TutisellaTheme(
  fontFamily: .fallbacks([
    .named('Ubuntu Mono'),
    .monospace,
  ]),
);
```

Se você for usar uma fonte que não está instalada no sistema, não se esqueça de carregá-la na página usando `imports`.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
  ],
  theme: TutisellaTheme(
    fontFamily: .fallbacks([
      .named('Ubuntu Mono'),
      .monospace,
    ]),
  ),
  builder: (_) => [
    .h1('Fonte Personalizada'),
  ],
)
```

Para carregar um arquivo de fonte local, você pode usar `Import.localFont('NomeDaFonte', 'fonts/font.woff2')`.

### Valores predefinidos de FontFamily

| Valor | Equivalente |
|---|---|
| `FontFamily.systemUi` | Fonte do sistema operacional |
| `FontFamily.sansSerif` | Fonte sem serifa padrão |
| `FontFamily.serif` | Fonte com serifa |
| `FontFamily.monospace` | Fonte monoespaçada |
| `FontFamily.uiSansSerif` | Fonte sem serifa de interface |
| `FontFamily.uiSerif` | Fonte com serifa de interface |
| `FontFamily.uiMonospace` | Fonte monoespaçada de interface |
| `FontFamily.uiRounded` | Fonte arredondada de interface |

## 5. Estilizar blocos em massa

Além das cores, você pode personalizar individualmente a aparência de todos os títulos, botões ou campos de entrada por meio de `TutisellaTheme`.

```dart
final theme = TutisellaTheme(
  primary: Colors.turquoise,
  onPrimary: Color(0x0A0A0A),
  h1: Decoration(
    fontSize: .px(40),
    letterSpacing: .px(-1),
  ),
  button: Decoration(
    borderRadius: .px(10),
    padding: .symmetric(vertical: 10, horizontal: 20),
  ),
  input: Decoration(
    borderRadius: .px(8),
  ),
);
```

Os estilos definidos aqui são aplicados com seletores de baixa prioridade. Ou seja, quando você passa o parâmetro `decoration` diretamente para qualquer bloco, o estilo próprio do bloco sempre sobrescreve o estilo do tema.

### Campos personalizáveis

| Categoria | Parâmetros |
|---|---|
| Geral | `body`, `text` |
| Textos | `h1`, `h2`, `h3`, `h4`, `h5`, `h6`, `paragraph` |
| Mídia | `image`, `video`, `audio` |
| Formulário e Interação | `button`, `input`, `checkbox`, `radio`, `range`, `select`, `textarea`, `form`, `label` |
| Tabela | `table`, `tableHeader`, `tableRow`, `tableCell` |
| Navegação e Lista | `link`, `navigation`, `list`, `listItem` |
| Janelas e Cartões | `dialog`, `modal`, `toast`, `popup`, `card` |

### Regras CSS personalizadas (cssRules)

Onde os campos predefinidos não forem suficientes, você pode usar o mapa `cssRules` para nomes de classes ou seletores.

```dart
final theme = TutisellaTheme(
  cssRules: {
    '.ozel-kart': Decoration(
      backgroundColor: Color(0x1E1E1E),
      padding: .px(16),
      borderRadius: .px(12),
    ),
    '.ozel-kart:hover': Decoration(
      borderColor: Colors.turquoise,
    ),
  },
);
```

### Desativar os estilos padrão (useDefaults)

Por padrão, Tutisella! carrega um conjunto moderno de estilos básicos e fontes padrão para `button`, `input`, `h1`, `p` e classes de janelas. Se você quiser construir toda a sua estrutura CSS do zero, pode definir `useDefaults: false`.

```dart
final rawTheme = TutisellaTheme(
  useDefaults: false,
);
```

Quando `useDefaults: false` está definido, as fontes padrão e os estilos prontos de componentes não são adicionados à página. Apenas as variáveis de cor, os estilos de componentes e as `cssRules` definidos por você são gerados.

## 6. Temas e textos dos seletores

Se você utiliza seletores de data, hora, cor ou valor, também pode vincular a aparência e as configurações de idioma deles ao tema.

```dart
final theme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 12,
  ),
  pickerTexts: PickerTexts(
    cancel: 'Cancelar',
    confirm: 'Selecionar',
  ),
  pickerSettings: PickerSettings(
    language: 'pt',
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| Parâmetro | Tipo | Descrição |
|---|---|---|
| `pickerTheme` | `PickerTheme` | Define as cores, fontes e raios de borda dos seletores. |
| `pickerTexts` | `PickerTexts` | Personaliza textos como cancelar, confirmar, nomes de meses e dias. |
| `pickerSettings` | `PickerSettings` | Configura idioma, formato de 24 horas, primeiro dia da semana e ordem da data. |

## 7. Erros comuns

**Criei um tema claro, mas os campos de formulário ou a barra de rolagem continuam escuros.**
Certifique-se de definir tanto `isDarkTheme: false` em `Page` quanto `colorScheme: .light` em `TutisellaTheme`.

**A fonte personalizada não carrega.**
`FontFamily.named` apenas informa ao navegador qual fonte procurar. Se a fonte não for integrada, lembre-se de adicioná-la à página com `Import.googleFont(...)` ou `Import.localFont(...)`.

**Mudei a cor do botão no tema, mas meu botão não mudou.**
Se você definiu `backgroundColor` no parâmetro `decoration` do próprio botão, essa cor sobrescreve o estilo do tema. Para que o estilo geral seja aplicado, remova o fundo personalizado no bloco.

**Tenho que escrever o tema repetidamente em cada página.**
Defina um único objeto ou getter `TutisellaTheme` e passe esse mesmo objeto para o parâmetro `theme` de todas as suas páginas.

## Resumo

| Necessidade | O que usar |
|---|---|
| Definir as cores da aplicação | `background`, `primary`, `surface`, `textColor` |
| Escolher modo escuro ou claro | `colorScheme` e `Page.isDarkTheme` |
| Alterar a fonte | `fontFamily` e, se necessário, `Page.imports` |
| Estilizar todos os títulos ou botões | Campos de `Decoration` como `h1`, `button`, `input` |
| Escrever regras de seletores personalizadas | `cssRules` |
| Desativar os estilos integrados | `useDefaults: false` |
| Ajustar os seletores ao tema | `pickerTheme`, `pickerTexts`, `pickerSettings` |
# Estilo e Decoration

Não importa apenas o que uma página ou um bloco exibe, mas também como ele aparece na tela. Escrever textos CSS brutos para cada elemento gera erros de digitação e elimina a verificação de tipos.

Para isso, o Tutisella! oferece uma classe `Decoration` tipada e previsível. Da largura à sombra, das cores à barra de rolagem, você pode escrever todas as propriedades CSS diretamente no Dart, com suporte a preenchimento automático.

## 1. Como aplicar o Decoration?

O `Decoration` pode ser usado tanto na classe `Page` quanto em todos os componentes `Block`.

```dart
Block.column(
  decoration: Decoration(
    width: .px(360),
    padding: .px(20),
    backgroundColor: Color(0x171717),
    border: .of(width: 1, color: Color(0x262626)),
    borderRadius: .px(12),
  ),
  contents: [
    .h2('Cartão em Destaque'),
    .p('Todas as propriedades de estilo são definidas com tipagem.'),
  ],
)
```

> Quando a notação abreviada com ponto (`.px`, `.of`, `.center`) é usada, o Dart infere automaticamente o tipo CSS esperado a partir do parâmetro.

### Métodos básicos de estilo

| Método | Retorno | Descrição |
|---|---|---|
| `copyWith(...)` | `Decoration` | Altera os campos especificados e gera uma nova cópia. |
| `merge(other)` | `Decoration` | Combina dois objetos `Decoration` atualizando as regras brutas em conflito. |
| `toMap()` | `Map<String, String>` | Retorna as propriedades CSS geradas como um mapa de chave e valor. |
| `toCss()` | `String` | Gera o texto CSS combinado para o atributo `style` inline. |

## 2. Unidades de medida e espaçamento

Campos como largura, altura, margem e tamanho de fonte possuem sua própria classe de valor tipada e oferecem construtores de medida em comum.

```dart
Decoration(
  width: .percent(100),
  maxWidth: .px(960),
  minHeight: .vh(60),
  padding: .symmetric(vertical: 16, horizontal: 24),
  margin: .only(top: 12, bottom: 24),
  gap: .rem(1.5),
)
```

### Principais unidades suportadas

| Construtor | Equivalente CSS | Área de uso |
|---|---|---|
| `.px(16)` | `16px` | Medida fixa em pixels |
| `.pxResponsive(...)` | `16px` | Medida em pixels adaptada ao dispositivo |
| `.percent(50)` | `50%` | Porcentagem em relação ao contêiner |
| `.vw(80)` / `.vh(100)` | `80vw` / `100vh` | Largura e altura da janela de visualização |
| `.dvw(100)` / `.dvh(100)` | `100dvw` / `100dvh` | Unidades dinâmicas da janela de visualização móvel |
| `.em(1.2)` / `.rem(1)` | `1.2em` / `1rem` | Medidas baseadas no tamanho da fonte |
| `.ch(60)` / `.pt(12)` | `60ch` / `12pt` | Largura de caractere e unidade em pontos |

Em campos de quatro direções como `Margin` e `Padding`, também existem os atalhos `.symmetric(vertical: ..., horizontal: ...)` e `.only(top: ..., right: ..., bottom: ..., left: ...)`.

## 3. Cores (Color e Colors)

A classe `Color` é diretamente compatível com todas as propriedades que aceitam cor, como fundo, texto, borda, sombra e contorno.

```dart
Decoration(
  color: Colors.turquoise,
  backgroundColor: Color(0x0A0A0A),
  borderColor: Color.rgba(255, 255, 255, 0.12),
)
```

### Formas de criar Color

| Uso | Descrição |
|---|---|
| `Color(0x0A0A0A)` | Gera uma cor a partir de um valor inteiro hexadecimal de 24 bits. |
| `Color.fromHex('#00D2D3')` | Lê um código hexadecimal em texto (3, 4, 6 ou 8 dígitos). |
| `Color.rgb(0, 210, 211)` | Cria com os canais vermelho, verde e azul (entre 0 e 255). |
| `Color.rgba(0, 210, 211, 0.5)` | Cria uma cor adicionando transparência (`0.0` a `1.0`). |
| `Color.fromARGB(255, 0, 210, 211)` | Usa o formato inteiro clássico de 0-255 com canal alfa. |
| `Color.hsl(180, 100, 41)` | Gera com valores de matiz, saturação e luminosidade. |
| `Colors.turquoise` | Seleciona uma das constantes de cores CSS padrão nomeadas. |

> Quando um código hexadecimal inválido ou um valor de canal fora do intervalo é fornecido, o Tutisella!, em vez de lançar um erro, registra um aviso no log e retorna `Colors.transparent` com segurança.

## 4. Gradientes (Gradient)

Para criar transições multicoloridas em fundos ou sobre textos, usa-se o parâmetro `gradient`.

```dart
Decoration(
  gradient: Gradient.linear(
    [Colors.turquoise, Color(0x3B82F6)],
    angle: 135,
  ),
)
```

| Construtor | Descrição |
|---|---|
| `Gradient.linear(colors, {angle = 180})` | Cria uma transição de cor linear com o ângulo especificado. |
| `Gradient.radial(colors)` | Cria uma transição de cor circular do centro para fora. |
| `Gradient.conic(colors, {angle = 0})` | Cria uma transição cônica angular no sentido horário. |

O `Gradient` exige pelo menos duas cores. Quando apenas uma cor é fornecida ou a lista está vazia, ele emite um aviso e desativa o gradiente. Quando aplicado sobre imagens (`img`), atua como uma camada de filtro e sua intensidade pode ser ajustada com `imageOpacity`.

## 5. Borda, sombra, desfoque e movimento

As propriedades compostas frequentemente usadas para cartões, janelas pop-up e botões interativos também são tipadas.

```dart
Decoration(
  border: .of(width: 2, style: .solid, color: Colors.turquoise),
  borderRadius: .px(16),
  boxShadow: .combine([
    .offset(x: 0, y: 12, blur: 28, color: Color.rgba(0, 0, 0, 0.35)),
  ]),
  backdropFilter: .blur(12),
  transform: .rotate(-2),
  transition: .seconds(0.25),
)
```

| Propriedade | Auxiliar frequente | Descrição |
|---|---|---|
| `border` | `Border.of(width:, style:, color:)` | Define espessura, estilo da linha e cor em uma única linha. |
| `boxShadow` | `BoxShadow.offset(...)` / `.combine([...])` | Define sombra de caixa única ou múltipla. |
| `backdropFilter` | `BackdropFilter.blur(10)` | Desfoca o plano de fundo ou ajusta o brilho. |
| `transform` | `Transform.rotate`, `.translateX`, `.translateY` | Gira ou desloca o elemento. |
| `transition` | `Transition.seconds(0.2)` / `.easeInOut` | Proporciona transição suave nas mudanças de estado. |

## 6. Barra de rolagem personalizada (ScrollBar)

Com `scrollBar`, você pode ocultar a barra de rolagem da página ou de um bloco rolável, ou adaptar a cor dela ao seu tema.

```dart
Decoration(
  overflowY: .scroll,
  scrollBar: ScrollBar(
    visible: true,
    width: .px(8),
    color: Color(0x404040),
    hoverColor: Colors.turquoise,
    backgroundColor: Color(0x121212),
    borderRadius: .px(8),
  ),
)
```

Para ocultar completamente a barra de rolagem, basta passar `ScrollBar(visible: false)`.

## 7. Regras CSS brutas (raw)

Você pode usar o mapa `raw` nos casos em que ainda não deseja escrever com um construtor específico ou precisa adicionar uma nova regra CSS específica do navegador.

```dart
Decoration(
  padding: .px(16),
  raw: {
    'aspect-ratio': '16 / 9',
    'scroll-snap-align': 'start',
  },
)
```

As regras que você escreve em `raw` são adicionadas ao estilo inline final. No entanto, escrever os estilos usados regularmente com parâmetros tipados sempre que possível permite detectar erros mais cedo.

## 8. Erros comuns

**Passei o valor numérico da medida diretamente, mas não foi aceito.**
Em vez de `width: 100`, você deve usar construtores que especificam a unidade de medida, como `width: .px(100)` ou `width: .percent(100)`.

**Passei `margin` negativo, mas `padding` não aceita.**
De acordo com o padrão CSS, `margin` pode receber valores negativos, enquanto em campos como `padding`, `width` e `height`, o menor valor é limitado a `0`. Se você passar um valor negativo, o Tutisella! emite um aviso e usa `0`.

**O gradiente ou a sombra não aparecem.**
Certifique-se de ter passado pelo menos 2 cores para o `Gradient` e, para o `BoxShadow`, de que os valores de desfoque (`blur`) ou posição (`x`, `y`) tenham um valor significativo diferente de `0`.

**Adicionei o campo `raw` com `copyWith`, mas as regras antigas foram apagadas.**
O `copyWith` substitui o antigo mapa `raw` pelo novo fornecido. Para combinar as regras brutas de dois objetos `Decoration` sem perdê-las, use o método `merge()`.

## Resumo

| Necessidade | Use |
|---|---|
| Definir tamanho e espaçamento | `.px()`, `.percent()`, `.vw()`, `.vh()`, `.symmetric()`, `.only()` |
| Definir pixels conforme a tela | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| Definir cores | `Color(...)`, `Color.rgba(...)`, `Colors` |
| Adicionar fundo multicolorido | `Gradient.linear`, `Gradient.radial`, `Gradient.conic` |
| Aplicar borda e sombra | `Border.of(...)`, `BoxShadow.offset(...)` |
| Ocultar a barra de rolagem | `ScrollBar(visible: false)` |
| Escrever CSS bruto não suportado | `Decoration(raw: {...})` |

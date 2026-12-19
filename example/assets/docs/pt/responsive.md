# Design Responsivo

Quando você projeta uma aplicação web apenas para telas largas de computador, usuários de celular ou tablet encontram textos transbordando e menus quebrados.

O Tutisella! oferece em conjunto a unidade de medida `pxResponsive` e a estrutura reativa `Page.info` para que você gerencie o tamanho do dispositivo sem escrever media queries CSS extras.

## 1. Como os pontos de quebra da tela são definidos?

O Tutisella! divide o tipo de dispositivo em três grupos analisando a largura do navegador (`window.innerWidth`).

| Propriedade | Condição (navegador) | Padrão do servidor |
|---|---|---|
| `Page.info.isMobile` | `width < 768` | `false` |
| `Page.info.isTablet` | `width >= 768` e `width < 1024` | `false` |
| `Page.info.isDesktop` | `width >= 1024` | `true` |

Além disso, também é possível ler informações de orientação e toque.

```dart
final info = Page.info;
if (info.isPortrait) {
  print('Tela vertical: ${info.width}x${info.height}');
}
```

## 2. Medida responsiva em uma linha com pxResponsive

Todas as classes CSS baseadas em pixels, como `Margin`, `Padding`, `Width`, `Height`, `FontSize` e `Gap`, oferecem suporte ao construtor `.pxResponsive(...)`.

```dart
Block.column(
  decoration: Decoration(
    width: .pxResponsive(
      isDesktop: 960,
      isTablet: 680,
      isMobile: 340,
    ),
    padding: .pxResponsive(
      isDesktop: 32,
      isMobile: 16,
    ),
    gap: .pxResponsive(
      isDesktop: 24,
      isTablet: 16,
      isMobile: 12,
    ),
  ),
  contents: [
    .h1(
      'Título Responsivo',
      decoration: Decoration(
        fontSize: .pxResponsive(isDesktop: 48, isTablet: 36, isMobile: 26),
      ),
    ),
    .p('As medidas são atualizadas automaticamente quando o tamanho da tela muda.'),
  ],
)
```

### Ordem de herança de valores

Você não precisa informar todos os três parâmetros. Se nenhum valor for fornecido para um dispositivo, o Tutisella! usa outro valor seguindo uma ordem de prioridade definida e retorna `0` se nenhum for informado.

| Dispositivo ativo | Ordem de busca |
|---|---|
| Celular (`isMobile`) | `isMobile` -> `isTablet` -> `isDesktop` -> `0` |
| Tablet (`isTablet`) | `isTablet` -> `isMobile` -> `isDesktop` -> `0` |
| Desktop (`isDesktop`) | `isDesktop` -> `isTablet` -> `isMobile` -> `0` |

Por exemplo, se você informar apenas `isDesktop: 32` e `isMobile: 16`, no tablet será buscado primeiro `isTablet`; como está vazio, ele assumirá o valor de `isMobile` (`16`). Se você informar apenas `isMobile: 12`, `12` será usado em todos os dispositivos.

## 3. Alterar o layout com Page.info

Você pode alterar não apenas as medidas, mas também diretamente a estrutura de componentes de acordo com a largura da tela. Posicionar lado a lado (`row`) no desktop cartões que ficam um abaixo do outro (`column`) no celular é o exemplo mais comum disso.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;
    final items = [
      _cartao('Instalação Rápida'),
      _cartao('Idioma Único Dart'),
      _cartao('SEO Automático'),
    ];
    if (info.isMobile) {
      return [
        .column(gap: .px(12), contents: items),
      ];
    }
    return [
      .row(mainAlignment: .center, gap: .px(20), contents: items),
    ];
  },
)
```

> No momento em que `Page.info` é lido dentro de `builder`, o Tutisella! registra essa dependência. Quando a janela do navegador é redimensionada (`resize` ou `orientationchange`), a página é redesenhada automaticamente.

## 4. Todas as propriedades disponíveis em Page.info

| Propriedade | Tipo | Descrição |
|---|---|---|
| `width` / `height` | `int` | Largura e altura da área de visualização em pixels. |
| `screenWidth` / `screenHeight` | `int` | Largura e altura da tela física do dispositivo. |
| `devicePixelRatio` | `double` | Taxa de densidade de pixels da tela. |
| `isMobile` / `isTablet` / `isDesktop` | `bool` | Classe do dispositivo de acordo com a largura da tela. |
| `isLandscape` / `isPortrait` | `bool` | Orientação horizontal ou vertical da tela. |
| `isTouch` | `bool` | Se o dispositivo oferece suporte a entrada por toque. |
| `prefersDarkMode` | `bool` | Preferência do usuário pelo modo escuro. |
| `prefersReducedMotion` | `bool` | Preferência por movimento reduzido. |
| `isOnline` / `isVisible` / `isFocused` | `bool` | Conexão de rede, visibilidade da aba e estado de foco. |

## 5. Comportamento no servidor e no cliente

Quando a primeira resposta HTML é gerada no servidor, a largura real da tela do navegador ainda não é conhecida. Por isso, no lado do servidor, `Page.info` funciona com valores padrão (`width: 1024`, `height: 768`, `isDesktop: true`).

Quando a página é aberta no navegador, o cliente mede a largura real da tela. Se a primeira renderização e o tamanho do navegador forem diferentes, a interface é atualizada rapidamente.

> Usar medidas flexíveis como `.percent(90)`, `maxWidth: .px(500)` ou `.pxResponsive(...)` em vez de cálculos fixos com pixels grandes no servidor reduz ao mínimo o salto na abertura inicial.

## 6. Erros frequentes

**Reduzi a janela, mas `Page.info.isMobile` não mudou.**
Leia o valor de `Page.info` de forma atualizada dentro da função `builder` ou `schema`, em vez de armazená-lo em uma variável global fora da página.

**A interface de celular não é desenhada no servidor.**
Como a largura da tela não é conhecida durante a requisição no servidor, o HTML inicial é sempre gerado com o padrão de desktop; quando o cliente carrega, ele muda para o tamanho real do dispositivo.

**Não consegui passar um valor em porcentagem para `pxResponsive`.**
`pxResponsive` foi projetado apenas para valores em pixels. Para porcentagens ou unidades de viewport, use `.percent(...)`, `.vw(...)` ou a abordagem `Page.info.isMobile ? .percent(90) : .px(500)`.

## Resumo

| Necessidade | Use |
|---|---|
| Definir medida em pixels por dispositivo | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| Desenhar uma árvore de blocos diferente no celular | `if (Page.info.isMobile)` |
| Obter a largura em tempo real | `Page.info.width` |
| Verificar o modo escuro do sistema | `Page.info.prefersDarkMode` |
| Verificar a preferência de movimento reduzido | `Page.info.prefersReducedMotion` |
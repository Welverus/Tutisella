# Classe de Animação

Quando os usuários percebem que uma interface mudou, fazer a mudança avançar de forma suave em vez de repentina oferece uma experiência mais agradável e compreensível. Um menu que se abre, um aviso que desaparece ou um cartão que desliza do lugar são bons exemplos disso.

O Tutisella! usa o próprio sistema de animação do navegador para esse tipo de movimento. Nenhuma biblioteca adicional é necessária. Todo o sistema de animação é composto por duas camadas.

| Camada | Quando usar? |
|---|---|
| Blocos animados | Quando você quer que a interface faça uma transição suave ao mudar um valor. |
| Função `animate()` | Quando você quer mover um bloco quadro a quadro por conta própria. |

Ambas as camadas usam a classe `Motion`. Vamos conhecê-la primeiro.

> Efeitos de partículas e física são explicados na seção [Programação de Jogos](/docs/game). Esta página foca em animações de interface.

## 1. A classe Motion

`Motion` define quanto tempo um movimento vai durar e como ele vai acelerar e desacelerar.

```dart
const Motion(
  duration: Duration(milliseconds: 300),
  easing: 'ease-in-out',
)
```

| Parâmetro | Tipo | Descrição |
|---|---|---|
| `duration` | `Duration` | Duração do movimento. O padrão é 300 milissegundos. |
| `easing` | `String` | Curva de aceleração. Pode ser qualquer curva CSS. |

### Movimentos prontos

Na maioria dos casos, você não precisará escrever a curva manualmente.

| Movimento | Duração | Descrição |
|---|---|---|
| `Motion()` | 300 ms | Transição de uso geral, suave no início e no fim. |
| `Motion.linear()` | 300 ms | Avança em velocidade constante. |
| `Motion.smooth()` | 300 ms | Igual a `Motion()`. |
| `Motion.fast()` | 200 ms | Começa rápido, termina suave. |
| `Motion.easeIn()` | 300 ms | Começa devagar. |
| `Motion.easeOut()` | 300 ms | Termina devagar. |
| `Motion.spring()` | cerca de 700 ms | Para balançando levemente como uma mola. |
| `Motion.elastic()` | cerca de 700 ms | Um movimento de mola intenso. |
| `Motion.bounce()` | cerca de 750 ms | Para quicando. |

Você pode alterar a duração dos movimentos prontos.

```dart
Motion.fast(duration: Duration(milliseconds: 120))
```

### Mola, elástico e quique

Esses três movimentos recebem velocidade e força em vez de duração.

```dart
Motion.spring(speed: 1.5, bounce: 0.5)
Motion.elastic(speed: 1)
Motion.bounce(speed: 1, strength: 0.8)
```

| Parâmetro | Intervalo | Descrição |
|---|---|---|
| `speed` | 0.1 a 10 | Quanto maior, mais curto é o movimento. |
| `bounce` | 0 a 1 | Define o quanto a mola oscila. |
| `strength` | 0 a 1 | Define a intensidade do quique. |

Valores fora do intervalo são limitados automaticamente.

### Escrevendo sua própria curva

Você pode fornecer uma curva CSS diretamente.

```dart
Motion.custom(
  easing: 'cubic-bezier(0.2, 0, 0, 1)',
  duration: Duration(milliseconds: 400),
)
```

Você também pode definir a curva como uma função Dart. `Motion.sampled` mede sua função em intervalos definidos e a converte em uma curva que o navegador entende.

```dart
Motion.sampled(
  duration: Duration(milliseconds: 500),
  curve: (t) => t * t,
)
```

`t` é o progresso do movimento. Ele assume valores entre 0 e 1. O parâmetro `samples` define o número de medições. O padrão é 48 e é mantido entre 2 e 120.

## 2. Blocos animados

Este é o método mais fácil. Você altera um valor e o Tutisella! faz a transição sozinho.

```dart
import 'package:tutisella/tutisella.dart';

bool visible = true;

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(16),
          contents: [
            .animatedOpacity(
              opacity: visible ? 1 : 0,
              motion: Motion.smooth(),
              content: .h1('Olá!'),
            ),
            .button(
              text: 'Mostrar / Ocultar',
              onClick: (details) {
                visible = !visible;
                setState();
              },
            ),
          ],
        ),
      ];
    },
  ),
];
```

Ao clicar no botão, o valor de `visible` muda e `setState()` reavalia a interface. O título não desaparece de repente, ele esmaece ao longo de 300 milissegundos.

Os blocos animados envolvem seu conteúdo com uma `div` e definem uma transição para a propriedade CSS correspondente. Por isso, você pode colocar qualquer outro bloco que quiser dentro deles.

### Parâmetros comuns

Todos os blocos animados têm parâmetros comuns.

| Parâmetro | Descrição |
|---|---|
| `id` | Identificador do bloco. É opcional. |
| `content` | Conteúdo que vai se mover. É obrigatório. |
| `motion` | Duração e curva da transição. O padrão é `Motion()`. |

### Lista de blocos

| Bloco | Propriedade alterada | Parâmetros específicos |
|---|---|---|
| `animatedOpacity` | Opacidade | `opacity` (entre 0 e 1) |
| `animatedScale` | Escala | `scale`, `origin` |
| `animatedRotation` | Rotação | `turns` (número de voltas completas), `origin` |
| `animatedSlide` | Deslizamento | `x`, `y` (em pixels) |
| `animatedPadding` | Espaçamento interno | `padding`, `top`, `right`, `bottom`, `left` |
| `animatedContainer` | Várias propriedades CSS | `decoration`, `properties` |
| `animatedPositioned` | Posição e tamanho | `left`, `right`, `top`, `bottom`, `width`, `height` |
| `animatedAlign` | Alinhamento | `x`, `y` (entre -1 e 1), `decoration` |
| `animatedSwitcher` | Troca de conteúdo | `switchKey` |
| `animatedSize` | Tamanho | `animateWidth` |
| `animatedCrossFade` | Transição entre dois conteúdos | `showSecond`, `first`, `second` |

Alguns exemplos.

```dart
.animatedScale(
  scale: hovered ? 1.2 : 1,
  motion: Motion.spring(),
  content: .p('Me aumente'),
)
```

```dart
.animatedRotation(
  turns: opened ? 0.5 : 0,
  content: .span('▼'),
)
```

```dart
.animatedSlide(
  x: 0,
  y: shown ? 0 : 40,
  motion: Motion.easeOut(),
  content: .p('Vem de baixo'),
)
```

O valor de `turns` é o número de voltas completas. 0.5 significa meia volta, ou seja, 180 graus.

### animatedContainer

Este bloco recebe um `Decoration` e faz a transição suave das propriedades CSS que mudarem.

```dart
.animatedContainer(
  decoration: Decoration(
    width: .px(selected ? 200 : 100),
    height: .px(100),
    backgroundColor: selected ? Colors.turquoise : Color(0x444444),
  ),
  motion: Motion.smooth(),
  content: .p('Caixa'),
)
```

Por padrão, largura, altura, cores, bordas, sombra, espaçamentos, opacidade e propriedades de transformação são monitorados. Se quiser monitorar apenas propriedades específicas, use o parâmetro `properties`.

```dart
.animatedContainer(
  properties: ['background-color'],
  decoration: Decoration(
    backgroundColor: active ? Colors.turquoise : Color(0x444444),
  ),
  content: .p('Apenas transição de cor'),
)
```

### animatedAlign

Os valores de `x` e `y` ficam entre -1 e 1. `(-1, -1)` é o canto superior esquerdo, `(0, 0)` é o centro e `(1, 1)` é o canto inferior direito.

```dart
.animatedAlign(
  x: right ? 1 : -1,
  y: 0,
  decoration: Decoration(
    width: .px(300),
    height: .px(80),
  ),
  content: .p('Ponto'),
)
```

## 3. Animando a troca de conteúdo

Algumas transições não se resumem a um único valor. Existem três blocos especiais para isso.

### animatedSwitcher

O conteúdo é atualizado suavemente quando `switchKey` muda.

```dart
.animatedSwitcher(
  switchKey: 'sayfa-$pageIndex',
  motion: Motion.fast(),
  content: .p('Página $pageIndex'),
)
```

Enquanto a chave permanecer igual, a animação não é executada mesmo que o conteúdo mude. Gere a chave com um valor que identifique o conteúdo.

### animatedSize

Quando o conteúdo aumenta ou diminui, o tamanho não salta de repente, ele se adapta suavemente. Por padrão, apenas a altura é animada.

```dart
.animatedSize(
  motion: Motion.smooth(),
  animateWidth: false,
  content: .column(
    contents: [
      .p('Título'),
      if (expanded) .p('A descrição detalhada aparece aqui.'),
    ],
  ),
)
```

### animatedCrossFade

Enquanto um dos dois conteúdos esmaece, o outro aparece. Ambos compartilham o mesmo espaço.

```dart
.animatedCrossFade(
  showSecond: loggedIn,
  first: .p('Entrar'),
  second: .p('Bem-vindo!'),
  motion: Motion.smooth(),
)
```

O conteúdo oculto não pode ser clicado e também fica oculto para leitores de tela.

## 4. Movimento quadro a quadro com animate()

Os blocos animados fazem a transição entre dois estados. Para movimentos mais complexos, use a função `animate()`. Por exemplo, uma caixa que sacode ou um cartão que desliza para dentro da tela.

`animate()` encontra um bloco pelo seu identificador (`id`). Por isso, você deve dar um `id` ao bloco que vai mover.

```dart
.column(
  contents: [
    .p('Me sacuda', id: 'kutu'),
    .button(
      text: 'Sacudir',
      onClick: (details) {
        animate(
          'kutu',
          motion: Motion(duration: Duration(milliseconds: 400)),
          frames: [
            MotionFrame(styles: {'transform': 'translateX(0)'}),
            MotionFrame(styles: {'transform': 'translateX(-12px)'}),
            MotionFrame(styles: {'transform': 'translateX(12px)'}),
            MotionFrame(styles: {'transform': 'translateX(0)'}),
          ],
        );
      },
    ),
  ],
)
```

Aqui você não precisa chamar `setState()`. `animate()` não recria a interface, ele move diretamente o elemento existente no navegador.

### MotionFrame

Cada quadro define os valores CSS naquele instante.

| Parâmetro | Tipo | Descrição |
|---|---|---|
| `styles` | `Map<String, String>` | Propriedades e valores CSS. É obrigatório. |
| `offset` | `double?` | Posição do quadro dentro do movimento. 0 é o início, 1 é o fim. |
| `easing` | `String?` | Curva do trecho seguinte a este quadro. |

Se `offset` não for informado, os quadros são distribuídos em intervalos iguais. Você deve fornecer pelo menos dois quadros. Se fornecer menos, a animação não começa.

```dart
frames: [
  MotionFrame(offset: 0, styles: {'opacity': '0'}),
  MotionFrame(offset: 0.8, styles: {'opacity': '1'}),
  MotionFrame(offset: 1, styles: {'opacity': '1'}),
]
```

### Parâmetros de animate()

| Parâmetro | Padrão | Descrição |
|---|---|---|
| `id` | obrigatório | Identificador do bloco que vai se mover. |
| `frames` | obrigatório | Lista de `MotionFrame`. |
| `motion` | `Motion()` | Duração e curva. |
| `delay` | zero | Tempo de espera antes de começar. |
| `repeat` | `1` | Número de repetições. `0` significa repetição infinita. |
| `direction` | `normal` | Direção do movimento. |
| `keepEnd` | `false` | Se `true`, permanece no último quadro quando o movimento termina. |
| `respectReducedMotion` | `true` | Pula a animação se o usuário preferir reduzir o movimento. |

### Direção

| Valor | Significado |
|---|---|
| `MotionDirection.normal` | Do início ao fim. |
| `MotionDirection.reverse` | Do fim ao início. |
| `MotionDirection.alternate` | Ida e volta em sequência. |
| `MotionDirection.alternateReverse` | Primeiro volta, depois ida. |

Uma caixa que respira infinitamente é escrita assim.

```dart
animate(
  'kutu',
  motion: Motion.smooth(duration: Duration(seconds: 1)),
  repeat: 0,
  direction: .alternate,
  frames: [
    MotionFrame(styles: {'scale': '1'}),
    MotionFrame(styles: {'scale': '1.1'}),
  ],
);
```

### Permanecer no último quadro após o término do movimento

Por padrão, quando o movimento termina, o elemento retorna ao seu estado anterior. Se quiser que ele permaneça no estado final, use `keepEnd: true`.

```dart
animate(
  'kart',
  keepEnd: true,
  frames: [
    MotionFrame(styles: {'opacity': '0', 'translate': '0 24px'}),
    MotionFrame(styles: {'opacity': '1', 'translate': '0 0'}),
  ],
);
```

### Nova animação no mesmo bloco

Quando uma nova chamada a `animate()` é feita em um bloco, a animação anterior nesse bloco é cancelada. Duas animações não entram em conflito ao mesmo tempo.

## 5. Controle com MotionPlayer

`animate()` retorna um `MotionPlayer`. Você pode guardá-lo para gerenciar a animação. Como a função retorna um `Future`, ela é aguardada com `await`.

```dart
MotionPlayer? oyuncu;

.button(
  text: 'Iniciar',
  onClick: (details) async {
    oyuncu = await animate('kutu', frames: kareler, repeat: 0);
  },
),
.button(
  text: 'Pausar',
  onClick: (details) => oyuncu?.pause(),
),
```

| Membro | Descrição |
|---|---|
| `finished` | `Future<bool>` que é concluído quando a animação termina. Retorna `true` no término normal e `false` no cancelamento. |
| `isPlaying` | Indica se a animação está em execução no momento. |
| `pause()` | Pausa a animação. |
| `resume()` | Continua de onde parou. |
| `reverse()` | Inverte a direção. |
| `cancel()` | Cancela a animação. O elemento volta ao estado anterior. |
| `finish()` | Pula imediatamente para o último quadro. |
| `seek(tempo)` | Vai para o instante especificado. |
| `setSpeed(velocidade)` | Altera a velocidade de reprodução. 1 é normal, 2 é o dobro. |

Se você quiser fazer algo quando uma animação terminar, basta aguardar o valor de `finished`.

```dart
final oyuncu = await animate('kutu', frames: kareler);
final bitti = await oyuncu?.finished ?? false;
if (bitti) {
  print('Animação concluída.');
}
```

### Parando um único bloco

```dart
stopAnimation('kutu');
stopAllAnimations();
```

`stopAnimation` cancela a animação de um bloco, e `stopAllAnimations` cancela todas as animações da página.

## 6. Movimento sobre uma curva com MotionPath

`MotionPath.quadratic` gera quadros prontos para um caminho curvo entre o ponto inicial e o final. O ponto de controle define para qual direção a curva vai se dobrar.

```dart
animate(
  'top',
  motion: Motion.easeOut(duration: Duration(milliseconds: 800)),
  frames: MotionPath.quadratic(
    startX: 0,
    startY: 0,
    controlX: 120,
    controlY: -160,
    endX: 240,
    endY: 0,
  ),
);
```

As coordenadas estão em pixels e são calculadas em relação à posição atual do bloco. Com `samples`, você pode definir o número de quadros da curva. O padrão é 32 e é mantido entre 2 e 120.

## 7. Movimento sequencial e simultâneo com MotionTimeline

Para executar várias animações de forma organizada, usa-se `MotionTimeline`. Cada etapa é uma função que inicia uma animação.

### Sequencial

```dart
final zaman = MotionTimeline([
  () => animate('a', frames: [
    MotionFrame(styles: {'opacity': '0'}),
    MotionFrame(styles: {'opacity': '1'}),
  ]),
  () => animate('b', frames: [
    MotionFrame(styles: {'opacity': '0'}),
    MotionFrame(styles: {'opacity': '1'}),
  ]),
]);
await zaman.play();
```

Quando `a` termina, `b` começa.

### Simultâneo

```dart
await zaman.play(parallel: true);
```

Todas as etapas começam ao mesmo tempo.

`play()` retorna um `Future<bool>`. Se todas as etapas forem concluídas sem interrupção, retorna `true`. Se alguma for cancelada ou não for encontrada, retorna `false`. Se você chamar `play()` novamente enquanto a linha do tempo já estiver em execução, retorna `false` imediatamente.

| Membro | Descrição |
|---|---|
| `play({parallel})` | Inicia a linha do tempo. |
| `pause()` | Pausa as etapas em execução. |
| `resume()` | Continua as que foram pausadas. |
| `cancel()` | Cancela a linha do tempo e as etapas em execução. |

## 8. Preferência de redução de movimento

Alguns usuários ativam a opção "reduzir movimento" em seus sistemas operacionais porque se sentem desconfortáveis com conteúdo em movimento. O Tutisella! respeita essa preferência.

- Chamadas a `animate()`, quando a opção está ativada, são aplicadas de uma só vez, sem duração e sem atraso.
- Transições de `animatedSwitcher` e `animatedSize` são puladas.

Se uma animação carrega informação e precisa ser vista em qualquer situação, você pode passar `respectReducedMotion: false`. Porém, faça isso apenas quando for realmente necessário.

## 9. Servidor e cliente

As animações rodam no navegador.

- Os valores iniciais dos blocos animados são gerados como HTML no servidor.
- `animate()`, `stopAnimation()` e `stopAllAnimations()` não fazem nada no servidor. `animate()` retorna `null` no servidor.

Por isso, chame a função `animate()` dentro de funções de evento ou dentro de `pageStarted`. Se você chamá-la durante a construção da página, ou seja, dentro de `builder`, nada acontecerá porque o elemento ainda não existe no navegador.

```dart
Page(
  path: '/',
  pageStarted: () {
    animate(
      'baslik',
      frames: [
        MotionFrame(styles: {'opacity': '0', 'translate': '0 16px'}),
        MotionFrame(styles: {'opacity': '1', 'translate': '0 0'}),
      ],
    );
  },
  builder: (data) => [
    .h1('Bem-vindo', id: 'baslik'),
  ],
)
```

## 10. Erros comuns

**A animação não toca de jeito nenhum.**
Certifique-se de que o valor de `id` passado para `animate()` seja o mesmo do `id` no bloco. Um identificador não encontrado não gera erro, apenas retorna `null`.

**A transição não aparece no bloco animado.**
Certifique-se de chamar `setState()` depois de alterar o valor. Além disso, verifique se o parâmetro correto está mudando, como `opacity` para `animatedOpacity` ou `scale` para `animatedScale`.

**Ao terminar a animação, volta ao estado anterior.**
Use `keepEnd: true`.

**Passei um único quadro e a animação não começou.**
São necessários pelo menos dois `MotionFrame`.

**O movimento está muito brusco.**
Em vez de `Motion.spring()`, tente `Motion.smooth()` ou `Motion.easeOut()`. Manter a duração entre 200 e 400 milissegundos é suficiente para a maioria das interfaces.

**As animações não aparecem para alguns usuários.**
A opção de reduzir movimento pode estar ativada no sistema operacional do usuário. Esse é o comportamento esperado.

# Programação de Jogos

Além de sites e interfaces de usuário, você também pode desenvolver jogos 2D de navegador dentro do Tutisella!.

O Tutisella! oferece vários mecanismos que você pode precisar no processo de desenvolvimento de jogos, como superfície de desenho, ciclo de jogo, controles de teclado, suporte a tela sensível ao toque, cálculos de física, detecção de colisão e efeitos de partículas.

Nesta seção, examinaremos como esses mecanismos funcionam e desenvolveremos um jogo jogável usando o que aprendemos.

## 1. Arquitetura de jogos do Tutisella!

Ao desenvolver um jogo web, precisamos de um modelo de funcionamento diferente das interfaces de usuário comuns.

Em uma aplicação web normal, a interface geralmente é atualizada como resultado de uma interação do usuário ou alteração de dados. Já em um jogo, as posições, estados físicos e imagens dos objetos são avaliados continuamente.

O sistema de jogos do Tutisella! oferece as seguintes estruturas para realizar essas operações.

| Classe ou função | Função |
|---|---|
| `Block.gameSurface()` | Cria a superfície do jogo. |
| `startGame()` | Inicia o ciclo de jogo. |
| `GameLoop` | Gerencia o ciclo de jogo e as entradas do usuário. |
| `GameCanvas` | Realiza as operações de desenho bidimensional. |
| `PhysicsWorld` | Gerencia a simulação física. |
| `PhysicsBody` | Representa os objetos físicos do jogo. |
| `PhysicsCollision` | Transporta informações de colisão. |
| `ParticleEmitter` | Cria efeitos de partículas. |
| `getGame()` | Acessa um ciclo de jogo já iniciado. |
| `stopGame()` | Interrompe o jogo especificado. |
| `stopAllGames()` | Interrompe todos os ciclos de jogo. |

Essas estruturas estão incluídas no pacote Tutisella!. Você não precisa instalar nenhuma biblioteca de jogos adicional para desenvolver um jogo bidimensional básico.

## 2. Criando a superfície do jogo

Primeiro, precisamos criar uma área onde o nosso jogo será exibido.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
)
```

O método `gameSurface()` cria um elemento HTML `canvas` no navegador.

O Canvas é um elemento HTML no qual podemos desenhar programaticamente por meio de JavaScript.

| Parâmetro | Tipo | Padrão | Descrição |
|---|---|---|---|
| `id` | `String` | Obrigatório | Define o identificador da superfície do jogo. |
| `width` | `int` | `800` | Define a largura da área de desenho. |
| `height` | `int` | `600` | Define a altura da área de desenho. |
| `decoration` | `Decoration?` | `null` | Define a aparência CSS da superfície do jogo. |

Assim como em outras estruturas Block, você também pode personalizar a aparência da superfície do jogo.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
  decoration: Decoration(
    borderRadius: .px(16),
  ),
)
```

Por padrão, o Tutisella! aplica as seguintes propriedades CSS à superfície do jogo.

```css
display: block;
max-width: 100%;
height: auto;
touch-action: none;
```

Essas propriedades ajudam a superfície do jogo a se adaptar a telas estreitas e a gerenciar interações por toque.

### Sistema de coordenadas

No Canvas, o ponto de origem do sistema de coordenadas é o canto superior esquerdo.

```text
(0, 0) ──────────────────────► X
   │
   │
   │           (400, 300)
   │                ●
   │
   │
   ▼
   Y                       (800, 600)
```

- Conforme o valor de `x` aumenta, o objeto se move para a direita.
- Conforme o valor de `x` diminui, o objeto se move para a esquerda.
- Conforme o valor de `y` aumenta, o objeto se move para baixo.
- Conforme o valor de `y` diminui, o objeto se move para cima.

O centro de uma superfície de jogo com dimensões 800 × 600 é a coordenada `(400, 300)`.

[Ver código-fonte | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

[MDN | Canvas API](https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API)

## 3. Iniciando nosso primeiro jogo

Depois de criar a superfície do jogo, podemos iniciar o ciclo de jogo com a função `startGame()`.

Você pode usar o exemplo abaixo dentro do `app.dart`.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: () {
      startGame(
        'my-game',

        update: (game, delta) {
          // Lógica do jogo
        },

        draw: (game) {
          final canvas = game.canvas;

          canvas.clear('#171717');

          canvas.circle(
            400,
            300,
            40,
            color: '#40E0D0',
          );
        },
      );
    },

    builder: (data) => [
      Block.gameSurface(
        id: 'my-game',
        width: 800,
        height: 600,
      ),
    ],
  ),
];
```

Ao executar este exemplo, você verá um círculo turquesa no centro de um fundo escuro.

Observe que chamamos a função `startGame()` dentro de `pageStarted`.

O sistema de jogos precisa do elemento Canvas no navegador. Como `pageStarted` é executado após a página ser preparada no lado do cliente, ele é um ponto adequado para iniciar o ciclo de jogo.

Como a função `builder` pode ser executada várias vezes, você não deve iniciar o ciclo de jogo diretamente dentro de `builder`.

## 4. Como funciona o ciclo de jogo?

Um dos conceitos fundamentais da programação de jogos é o **Game Loop**, em português **Ciclo de Jogo**.

Enquanto um jogo estiver em execução, geralmente as seguintes operações se repetem.

```text
O jogo é iniciado
       │
       ▼
Ler entradas do usuário
       │
       ▼
Atualizar a lógica do jogo
       │
       ▼
Realizar cálculos de física
       │
       ▼
Avaliar colisões
       │
       ▼
Desenhar a imagem
       │
       └──────► Repetir o ciclo
```

O Tutisella! organiza essas operações por meio de duas funções principais.

```dart
startGame(
  'my-game',
  update: (game, delta) {},
  draw: (game) {},
);
```

### Update

A função `update` é responsável por atualizar o estado do jogo.

Dentro desta função, você pode realizar as seguintes operações.

- Movimentação do jogador.
- Avaliação das entradas de teclado e tela sensível ao toque.
- Atualização das posições dos inimigos.
- Avanço da simulação física.
- Cálculos de pontuação e vidas.
- Verificação das condições de vitória ou derrota do jogo.

### Draw

A função `draw` é responsável por desenhar o estado atual do jogo.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.circle(
    playerX,
    playerY,
    20,
    color: '#FFFFFF',
  );
},
```

Se o Canvas não for limpo antes de cada desenho, os objetos desenhados nos quadros anteriores podem permanecer sobre a superfície.

Em alguns efeitos visuais, esse comportamento pode ser usado intencionalmente.

### Parâmetros de StartGame

```dart
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
})
```

| Parâmetro | Descrição |
|---|---|
| `id` | Identificador da superfície do jogo. |
| `update` | Função que atualiza a lógica do jogo. |
| `draw` | Função que gera a imagem do jogo. |
| `updatesPerSecond` | Número alvo de atualizações lógicas por segundo. |
| `maxStepsPerFrame` | Número máximo de atualizações que podem ser realizadas em um quadro de imagem. |

O valor de `updatesPerSecond` deve estar entre 1 e 240, e o valor de `maxStepsPerFrame` deve estar entre 1 e 30.

Quando uma configuração inválida é usada ou o elemento Canvas não é encontrado, `startGame()` pode retornar `null`.

[Ver código-fonte | Ciclo de jogo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart)

## 5. Delta Time e FPS

Um dos erros mais comuns na programação de jogos é vincular a quantidade de movimento diretamente ao número de quadros exibidos.

Vamos analisar o código abaixo.

```dart
double playerX = 0;

draw: (game) {
  playerX += 5;
},
```

O jogador se moverá 5 unidades a cada quadro desenhado.

| FPS | Distância percorrida em um segundo |
|---|---|
| 30 FPS | 150 unidades |
| 60 FPS | 300 unidades |
| 120 FPS | 600 unidades |

Nesse caso, o jogo rodará em velocidades diferentes em dispositivos com diferentes taxas de atualização de exibição.

Para resolver esse problema, podemos usar cálculos de movimento baseados no tempo.

```dart
double playerX = 0;
double speed = 300;

update: (game, delta) {
  playerX += speed * delta;
},
```

A relação matemática que usamos aqui é bastante simples.

```text
Distância = Velocidade × Tempo
```

A variável `speed` representa a distância que queremos percorrer por segundo, e `delta` representa a duração em segundos do passo de atualização.

### Passo de tempo fixo no Tutisella!

O Tutisella! usa a abordagem de **Fixed Timestep**, ou seja, passo de tempo fixo, em seu ciclo de jogo.

Na configuração padrão, o objetivo é realizar 120 atualizações lógicas por segundo.

```text
delta = 1 / 120

delta ≈ 0.008333 segundos
```

Múltiplas operações de `update` podem ser executadas em um único quadro de imagem.

```text
Exibição a 60 FPS
120 atualizações/segundo

Quadro 1 → Update → Update → Draw
Quadro 2 → Update → Update → Draw
Quadro 3 → Update → Update → Draw
```

Essa representação ilustra condições ideais de temporização. O número real de atualizações depende da temporização do navegador e do desempenho do sistema.

O Tutisella! limita o tempo processado e o número de atualizações em um único quadro para evitar que atualizações acumuladas em atrasos longos sejam executadas de forma descontrolada.

O agendamento dos quadros de imagem é feito por meio do mecanismo `requestAnimationFrame()` do navegador.

[Ver código-fonte | Algoritmo de passo de tempo fixo](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L255-L283)

[MDN | requestAnimationFrame](https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame)

## 6. Classe GameLoop

O parâmetro `game` que usamos nas funções `update` e `draw` é um objeto `GameLoop`.

```dart
update: (GameLoop game, double delta) {
  // ...
},
```

Por meio desse objeto, podemos acessar o estado de execução do jogo, informações de tempo e entradas do usuário.

| Propriedade | Tipo | Descrição |
|---|---|---|
| `canvas` | `GameCanvas` | A superfície de desenho do jogo. |
| `isRunning` | `bool` | Estado de execução do ciclo de jogo. |
| `fps` | `double` | Estimativa suavizada da taxa de exibição. |
| `elapsed` | `double` | Tempo total decorrido na simulação. |
| `delta` | `double` | Tempo decorrido entre os últimos quadros de imagem. |
| `pointerX` | `double` | Coordenada horizontal do ponteiro. |
| `pointerY` | `double` | Coordenada vertical do ponteiro. |
| `pointerDown` | `bool` | Estado indicando se o ponteiro está pressionado. |
| `keyDown()` | `bool` | Indica se a tecla especificada está pressionada. |

Por exemplo, podemos exibir na tela as informações de FPS e tempo do jogo.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.text(
    'FPS: ${game.fps.toStringAsFixed(0)}',
    20,
    30,
  );

  canvas.text(
    'Tempo: ${game.elapsed.toStringAsFixed(1)}',
    20,
    60,
  );
},
```

> O `delta` passado para a função `update` e `game.delta` representam valores diferentes. Em cálculos de movimento e física, você deve usar o passo de tempo fixo fornecido à função `update`.

[Ver código-fonte | GameLoop e GameCanvas](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart)

## 7. Desenhando com GameCanvas

`GameCanvas` é a classe do Tutisella! que realiza as operações de desenho bidimensional.

```dart
final canvas = game.canvas;
```

### Limpando o fundo

```dart
canvas.clear('#171717');
```

Você também pode limpar a superfície sem informar nenhuma cor.

```dart
canvas.clear();
```

### Desenhando um retângulo

```dart
canvas.rectangle(
  100,
  150,
  200,
  80,
  color: '#2196F3',
);
```

Os parâmetros representam, respectivamente, `x`, `y`, largura e altura.

No desenho de retângulos, as coordenadas indicam o canto superior esquerdo.

### Desenhando um círculo

```dart
canvas.circle(
  400,
  300,
  50,
  color: '#FF9800',
);
```

Os parâmetros representam, respectivamente, as coordenadas do centro e o raio.

### Desenhando uma linha

```dart
canvas.line(
  100,
  100,
  500,
  300,
  color: '#FFFFFF',
  width: 4,
);
```

Os dois primeiros valores indicam o ponto inicial e os outros dois indicam o ponto final.

### Desenhando texto

```dart
canvas.text(
  'Pontuação: 150',
  20,
  40,
  color: '#FFFFFF',
  font: 'bold 24px Arial',
);
```

### Lendo as dimensões da superfície de desenho

```dart
final width = canvas.width;
final height = canvas.height;
```

Assim, você pode posicionar seus desenhos sem depender de uma resolução específica.

```dart
canvas.circle(
  canvas.width / 2,
  canvas.height / 2,
  30,
  color: '#40E0D0',
);
```

### Operações de transformação

O GameCanvas também oferece suporte aos seguintes métodos de transformação.

| Método | Função |
|---|---|
| `save()` | Salva o estado atual de desenho. |
| `restore()` | Restaura o estado de desenho salvo. |
| `translate(x, y)` | Move o ponto de origem do sistema de coordenadas. |
| `rotate(radians)` | Rotaciona o sistema de coordenadas em radianos. |
| `scale(x, y)` | Escala o sistema de coordenadas. |
| `opacity(value)` | Define a transparência dos desenhos. |

Por exemplo, vamos criar um quadrado que gira continuamente.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.save();

  canvas.translate(
    canvas.width / 2,
    canvas.height / 2,
  );

  canvas.rotate(game.elapsed);

  canvas.rectangle(
    -40,
    -40,
    80,
    80,
    color: '#40E0D0',
  );

  canvas.restore();
},
```

Usando `save()` e `restore()`, evitamos que as operações de transformação afetem os desenhos realizados posteriormente.

## 8. Controles de teclado

Para movimentar um personagem em um jogo por meio do teclado, podemos utilizar o método `keyDown()`.

```dart
double playerX = 400;
double playerY = 300;

const speed = 250.0;
```

Vamos alterar a posição do jogador dentro de `update`.

```dart
update: (game, delta) {
  if (game.keyDown('ArrowLeft')) {
    playerX -= speed * delta;
  }

  if (game.keyDown('ArrowRight')) {
    playerX += speed * delta;
  }

  if (game.keyDown('ArrowUp')) {
    playerY -= speed * delta;
  }

  if (game.keyDown('ArrowDown')) {
    playerY += speed * delta;
  }
},
```

Em seguida, vamos desenhar o jogador.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.circle(
    playerX,
    playerY,
    20,
    color: '#40E0D0',
  );
},
```

O Tutisella! acompanha as entradas de teclado por meio dos valores `KeyboardEvent.code` do navegador.

| Tecla | Código utilizado |
|---|---|
| A | `KeyA` |
| D | `KeyD` |
| W | `KeyW` |
| S | `KeyS` |
| Espaço | `Space` |
| Enter | `Enter` |
| Escape | `Escape` |
| Seta para a esquerda | `ArrowLeft` |
| Seta para a direita | `ArrowRight` |
| Seta para cima | `ArrowUp` |
| Seta para baixo | `ArrowDown` |

Os eventos de teclado são vinculados à superfície do jogo. Por isso, para usar os controles de teclado, o elemento Canvas precisa estar focado.

Clicar ou tocar na superfície do jogo faz com que ela receba foco automaticamente.

Se desejar, você também pode conceder o foco programaticamente.

```dart
State('my-game').focus();
```

### Mantendo o jogador na área do jogo

Para evitar que o jogador saia da tela, podemos usar o método `clamp()` do Dart.

```dart
const radius = 20.0;

playerX = playerX.clamp(
  radius,
  game.canvas.width - radius,
).toDouble();

playerY = playerY.clamp(
  radius,
  game.canvas.height - radius,
).toDouble();
```

Dessa forma, todo o jogador é mantido dentro dos limites da superfície do jogo.

## 9. Controles de mouse e tela sensível ao toque

O Tutisella! gerencia dispositivos apontadores como mouse, tela sensível ao toque e caneta por meio do mecanismo Pointer Events.

```dart
update: (game, delta) {
  if (game.pointerDown) {
    playerX = game.pointerX;
    playerY = game.pointerY;
  }
},
```

Neste exemplo, o jogador é movido para a coordenada correspondente quando o usuário pressiona o botão do mouse ou toca na tela.

| Propriedade | Descrição |
|---|---|
| `pointerX` | Posição horizontal do ponteiro na superfície do jogo |
| `pointerY` | Posição vertical do ponteiro na superfície do jogo |
| `pointerDown` | Indica se o ponteiro está pressionado |

O Tutisella! converte as coordenadas do ponteiro para a resolução real de desenho do Canvas.

Por exemplo, considere uma superfície de jogo com 800 pixels de largura que está sendo exibida com 400 pixels de largura via CSS.

Quando o usuário toca no centro horizontal da área exibida, o valor de `pointerX` será aproximadamente `400`.

Assim, você não precisa realizar separadamente a conversão de coordenadas em diferentes tamanhos de tela.

[Ver código-fonte | Gerenciamento de teclado e ponteiro](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L167-L253)

## 10. Sistema de física

O Tutisella! oferece um sistema de física capaz de realizar cálculos de movimento, gravidade, atrito, ricochete e colisão entre objetos bidimensionais do jogo.

No centro desse sistema existem duas classes principais.

- `PhysicsWorld`
- `PhysicsBody`

### PhysicsWorld

`PhysicsWorld` representa o ambiente de simulação onde os objetos físicos estão localizados.

```dart
final world = PhysicsWorld(
  gravityX: 0,
  gravityY: 980,
  collisionIterations: 3,
);
```

| Parâmetro | Padrão | Descrição |
|---|---|---|
| `gravityX` | `0` | Aceleração horizontal da gravidade |
| `gravityY` | `980` | Aceleração vertical da gravidade |
| `collisionIterations` | `3` | Número de iterações de resolução de colisão |
| `onCollision` | `null` | Função chamada quando ocorre uma colisão |

### PhysicsBody

`PhysicsBody` representa um objeto que participa da simulação física.

Vamos criar um objeto retangular.

```dart
final player = PhysicsBody(
  id: 'player',
  x: 200,
  y: 100,
  width: 50,
  height: 80,
  mass: 1,
);
```

Para criar um objeto circular, podemos usar o construtor `PhysicsBody.circle()`.

```dart
final ball = PhysicsBody.circle(
  id: 'ball',
  x: 400,
  y: 100,
  radius: 25,
  bounce: 0.8,
);
```

Nos objetos físicos, os valores `x` e `y` representam o centro do objeto. Esse detalhe é especialmente importante ao desenhar retângulos.

### Propriedades do objeto físico

| Propriedade | Descrição |
|---|---|
| `x`, `y` | Coordenadas do centro do objeto |
| `width`, `height` | Dimensões do objeto |
| `velocityX`, `velocityY` | Velocidade horizontal e vertical |
| `accelerationX`, `accelerationY` | Aceleração horizontal e vertical |
| `mass` | Massa do objeto |
| `gravity` | Multiplicador que determina o efeito da gravidade sobre o objeto |
| `bounce` | Coeficiente de ricochete após a colisão |
| `friction` | Coeficiente de atrito durante o contato |
| `drag` | Resistência ao movimento |
| `fixed` | Impede que o objeto seja movido pelos cálculos de física. |
| `solid` | Controla a aplicação de resposta física às colisões. |
| `speed` | Magnitude instantânea da velocidade do objeto |
| `left`, `right` | Limites horizontais do objeto |
| `top`, `bottom` | Limites verticais do objeto |

### Adicionando objetos ao mundo físico

```dart
world.add(player);
world.add(ball);
```

Para realizar as atualizações físicas dos objetos, você deve chamar o método `step()` no ciclo de jogo.

```dart
update: (game, delta) {
  world.step(delta);
},
```

Para exibir os objetos físicos, podemos utilizar o método `GameCanvas.body()`.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.body(
    player,
    color: '#2196F3',
  );

  canvas.body(
    ball,
    color: '#FF9800',
  );
},
```

O sistema de física calcula as posições dos objetos. Já as cores e a forma como esses objetos serão exibidos são definidas pela função de desenho.

## 11. Gravidade e colisão

Vamos criar uma simulação física simples.

Nosso objetivo é criar uma bola que cai sob o efeito da gravidade e quica ao atingir o chão.

```dart
void startSimulation() {
  final world = PhysicsWorld(
    gravityY: 980,
  );

  final ball = PhysicsBody.circle(
    x: 400,
    y: 100,
    radius: 30,
    bounce: 0.85,
    velocityX: 150,
  );

  world.add(ball);

  world.addBounds(
    width: 800,
    height: 600,
    bounce: 1,
  );

  startGame(
    'my-game',

    update: (game, delta) {
      world.step(delta);
    },

    draw: (game) {
      final canvas = game.canvas;

      canvas.clear('#171717');

      canvas.body(
        ball,
        color: '#FF9800',
      );
    },
  );
}
```

Podemos chamar essa função quando a página for iniciada.

```dart
Page(
  path: '/',
  pageStarted: startSimulation,
  builder: (data) => [
    Block.gameSurface(
      id: 'my-game',
      width: 800,
      height: 600,
    ),
  ],
)
```

O método `addBounds()` adiciona quatro objetos de limite fixos ao redor do mundo físico.

```text
┌──────────────────────────┐
│                          │
│          ●               │
│          ↓               │
│          ↓               │
│                          │
│                          │
└──────────────────────────┘
```

Quando a bola atinge o chão, o sistema de física detecta a colisão e atualiza sua velocidade de acordo com o coeficiente de ricochete.

### Ouvindo colisões

```dart
final world = PhysicsWorld(
  onCollision: (collision) {
    print(collision.first.id);
    print(collision.second.id);
  },
);
```

O objeto `PhysicsCollision` carrega as seguintes informações.

| Propriedade | Descrição |
|---|---|
| `first` | Primeiro objeto participante da colisão |
| `second` | Segundo objeto participante da colisão |
| `normalX` | Componente horizontal da normal de contato |
| `normalY` | Componente vertical da normal de contato |
| `depth` | Quantidade de penetração entre os objetos |

O sistema de física do Tutisella! oferece suporte às seguintes combinações de formas.

- Retângulo – Retângulo
- Círculo – Círculo
- Círculo – Retângulo

O sistema de física atual trabalha com retângulos alinhados aos eixos. Ele não calcula colisões físicas de polígonos rotacionados.

### Diferença entre Solid e Fixed

```dart
final platform = PhysicsBody(
  x: 400,
  y: 550,
  width: 300,
  height: 30,
  fixed: true,
);
```

`fixed: true` nos permite criar uma plataforma que não se move como resultado de forças físicas.

```dart
final coin = PhysicsBody.circle(
  x: 300,
  y: 200,
  radius: 15,
  gravity: 0,
  solid: false,
);
```

Quando `solid: false` é usado, o contato pode ser detectado, mas impede-se que os objetos se empurrem fisicamente para longe um do outro.

Esse recurso é útil para criar objetos coletáveis, pontos de controle e áreas de gatilho.

> Objetos que continuam em contato entre si podem gerar notificações de colisão em múltiplos passos de física. Nos cálculos de pontuação, você deve evitar que o mesmo objeto seja contado repetidamente.

[Ver código-fonte | Sistema de física](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart)

[MDN | Detecção de colisão 2D](https://developer.mozilla.org/en-US/docs/Games/Techniques/2D_collision_detection)

## 12. Controlando objetos físicos

A classe `PhysicsBody` oferece vários métodos para gerenciar objetos programaticamente.

### Alterando a posição do objeto

```dart
player.moveTo(400, 300);
```

### Definindo a velocidade do objeto

```dart
player.setVelocity(200, 0);
```

### Adicionando à velocidade atual

```dart
player.push(0, -350);
```

Essa operação cria uma mudança súbita de velocidade para cima. Por exemplo, pode ser usada para fazer um personagem pular.

### Aplicando força

```dart
player.applyForce(500, 0);
```

`applyForce()` converte a força aplicada em aceleração de acordo com a massa do objeto.

```text
Aceleração = Força / Massa
```

O sistema de física zera os valores de aceleração acumulados após cada operação `step()`. Se você quiser aplicar uma força contínua, deve repetir a operação correspondente dentro de `update`.

### Parando o objeto

```dart
player.stop();
```

Essa operação zera as velocidades e acelerações atuais. Se a gravidade estiver ativada, o objeto poderá se mover novamente no próximo passo de física.

### Encontrando um objeto em um ponto específico

```dart
final selected = world.bodyAt(
  game.pointerX,
  game.pointerY,
);
```

Você também pode verificar se um objeto contém uma coordenada específica.

```dart
if (player.contains(game.pointerX, game.pointerY)) {
  print('O ponteiro está sobre o jogador.');
}
```

## 13. Efeitos de partículas com ParticleEmitter

Nos jogos, sistemas de partículas são usados para criar explosões, faíscas, confetes e efeitos visuais semelhantes.

O Tutisella! oferece a classe `ParticleEmitter` para essa finalidade.

```dart
final particles = ParticleEmitter(
  capacity: 1000,
);
```

`capacity` define o número máximo de partículas que podem estar ativas ao mesmo tempo.

### Criando partículas

```dart
particles.emit(
  x: 400,
  y: 300,
  count: 50,
  speed: 200,
  spread: 360,
  gravity: 100,
  lifetime: 1.5,
  size: 5,
  colors: [
    '#FF9800',
    '#FFEB3B',
    '#FFFFFF',
  ],
);
```

| Parâmetro | Descrição |
|---|---|
| `x`, `y` | Posição inicial das partículas |
| `count` | Número de partículas a serem criadas |
| `speed` | Limite superior da velocidade inicial |
| `direction` | Direção de propagação, em graus |
| `spread` | Ângulo de propagação, em graus |
| `gravity` | Aceleração vertical |
| `lifetime` | Limite superior do tempo de vida da partícula em segundos |
| `size` | Limite superior do tamanho da partícula |
| `colors` | Cores que podem ser utilizadas |

Para que as partículas se movam, você deve chamar o método `update`, e para que sejam exibidas, deve chamar o método `draw`.

```dart
startGame(
  'my-game',

  update: (game, delta) {
    particles.update(delta);
  },

  draw: (game) {
    game.canvas.clear('#171717');

    particles.draw(game.canvas);
  },
);
```

### Efeito de explosão pronto

```dart
particles.explosion(
  400,
  300,
  count: 100,
);
```

### Efeito de confete pronto

```dart
particles.confetti(
  400,
  300,
  count: 80,
);
```

### Limpando as partículas

```dart
particles.clear();
```

O Tutisella! armazena as partículas cujo tempo de vida expirou em um pool de objetos para poder reutilizá-las posteriormente.

Essa abordagem é chamada de **Object Pooling** e ajuda a reduzir o custo de memória causado pela criação contínua de novos objetos.

[Ver código-fonte | ParticleEmitter](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart)

## 14. Pausando e gerenciando o jogo

Você pode acessar um ciclo de jogo já iniciado usando a função `getGame()`.

```dart
final game = getGame('my-game');
```

Se não houver nenhum jogo com o identificador correspondente, `null` será retornado.

### Pausar

```dart
game?.pause();
```

### Retomar

```dart
game?.resume();
```

### Parar completamente

```dart
game?.stop();
```

Como alternativa, você também pode parar o jogo pelo identificador dele.

```dart
stopGame('my-game');
```

### Parar todos os jogos

```dart
stopAllGames();
```

Um jogo pausado com `pause()` pode ser retomado com `resume()`. Já `stop()` encerra o ciclo de jogo e remove os respectivos ouvintes de eventos. Para iniciar novamente um jogo parado, é necessário chamar `startGame()`.

Podemos conectar essas operações a componentes Block comuns.

```dart
Block.button(
  text: 'Pausar',
  onClick: (_) {
    getGame('my-game')?.pause();
  },
)
```

```dart
Block.button(
  text: 'Continuar',
  onClick: (_) {
    getGame('my-game')?.resume();

    State('my-game').focus();
  },
)
```

O Tutisella! interrompe o ciclo anterior quando um novo jogo é iniciado com o mesmo identificador de jogo.

Além disso, durante as transições de página dentro da aplicação, ele limpa automaticamente os ciclos de jogo existentes.

## 15. Exemplo prático: Caça à Luz

Vamos desenvolver um pequeno jogo usando os recursos que aprendemos até agora.

As regras do nosso jogo serão as seguintes.

- O jogador controla a plataforma na parte inferior da tela.
- Ele tenta capturar as esferas de luz que caem de cima.
- Cada esfera capturada concede um ponto.
- Cada esfera perdida faz perder uma vida.
- Conforme a pontuação aumenta, a velocidade inicial das esferas aumenta.
- O jogador possui três vidas.
- Um efeito de partículas é gerado a cada captura bem-sucedida.

Você pode usar o código abaixo diretamente dentro de `app.dart`.

```dart
import 'dart:math';

import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: startRound,

    builder: (_) => [
      Block.h1('Caça à Luz'),

      Block.p(
        'Mova-se com as setas ou arraste '
        'o dedo na tela.',
      ),

      Block.gameSurface(
        id: 'arena',
        width: 640,
        height: 360,
      ),

      Block.button(
        text: 'Reiniciar',
        onClick: (_) => startRound(),
      ),
    ],
  ),
];

void startRound() {
  final random = Random();

  final sparks = ParticleEmitter(
    capacity: 100,
  );

  var score = 0;
  var lives = 3;
  var started = false;

  final paddle = PhysicsBody(
    x: 320,
    y: 326,
    width: 100,
    height: 16,
    fixed: true,
  );

  final light = PhysicsBody.circle(
    x: 320,
    y: 56,
    radius: 12,
    velocityY: 60,
    solid: false,
  );

  void drop() {
    light.moveTo(
      16 + random.nextDouble() * 608,
      56,
    );

    light.velocityY = 60.0 + min(score, 10) * 8;
  }

  final world = PhysicsWorld(
    gravityY: 160,

    onCollision: (_) {
      score++;

      sparks.emit(
        x: light.x,
        y: light.y,
        count: 16,
        direction: -90,
        spread: 140,
        lifetime: 0.4,
        colors: const [
          '#FFD166',
          '#FFFFFF',
        ],
      );

      drop();
    },
  )
    ..add(paddle)
    ..add(light);

  startGame(
    'arena',

    update: (game, dt) {
      if (lives == 0) return;

      if (!started) {
        started =
            game.pointerDown || game.keyDown('Space');

        return;
      }

      if (game.keyDown('ArrowLeft')) {
        paddle.x -= 520 * dt;
      }

      if (game.keyDown('ArrowRight')) {
        paddle.x += 520 * dt;
      }

      if (game.pointerDown) {
        paddle.x = game.pointerX;
      }

      paddle.x = paddle.x
          .clamp(50.0, 590.0)
          .toDouble();

      world.step(dt);

      sparks.update(dt);

      if (light.top > game.canvas.height) {
        lives--;

        drop();
      }
    },

    draw: (game) {
      final canvas = game.canvas;

      canvas.clear('#101A32');

      canvas.text(
        'Pontuação: $score',
        20,
        28,
      );

      canvas.text(
        'Vidas: $lives',
        550,
        28,
      );

      if (lives == 0) {
        canvas.text(
          'Fim de jogo! Pontuação: $score',
          215,
          180,
          font: '22px sans-serif',
        );

        game.pause();

        return;
      }

      if (!started) {
        canvas.text(
          'Toque ou pressione espaço para começar.',
          150,
          180,
        );
      }

      canvas.body(
        paddle,
        color: '#54E4CF',
      );

      canvas.circle(
        light.x,
        light.y,
        19,
        color: '#FFD16633',
      );

      canvas.body(
        light,
        color: '#FFD166',
      );

      sparks.draw(canvas);
    },
  );
}
```

### Princípio de funcionamento do jogo

A plataforma controlada pelo jogador foi definida como `fixed: true`.

```dart
final paddle = PhysicsBody(
  x: 320,
  y: 326,
  width: 100,
  height: 16,
  fixed: true,
);
```

Dessa forma, a plataforma não é afetada pela gravidade. Nós mesmos alteramos sua posição de acordo com as entradas de teclado e ponteiro.

Já na esfera de luz, foi utilizado `solid: false`.

```dart
solid: false,
```

Essa propriedade nos permite detectar o contato entre a esfera e a plataforma enquanto evita que ocorra um ricochete físico.

Como existem apenas dois objetos no mundo físico, toda colisão que ocorre significa uma captura bem-sucedida.

```dart
onCollision: (_) {
  score++;

  drop();
},
```

Com a função `drop()`, movemos a esfera para uma nova posição inicial.

```dart
light.moveTo(
  16 + random.nextDouble() * 608,
  56,
);
```

Conforme o jogador ganha pontos, aumentamos a velocidade inicial da esfera.

```dart
light.velocityY = 60.0 + min(score, 10) * 8;
```

Como resultado desse cálculo, são obtidos os seguintes valores de velocidade.

| Pontuação | Velocidade inicial |
|---|---|
| 0 | 60 |
| 1 | 68 |
| 5 | 100 |
| 10 | 140 |
| 20 | 140 |

A função `min()` limita o aumento da velocidade. Assim, evitamos que o jogo fique rápido demais a ponto de se tornar incontrolável nas fases avançadas.

Por fim, quando toda a esfera ultrapassa a parte inferior da área do jogo, reduzimos a vida do jogador.

```dart
if (light.top > game.canvas.height) {
  lives--;

  drop();
}
```

Quando o número de vidas chega a zero, a mensagem de fim de jogo é desenhada e o ciclo de jogo é pausado.

O botão Reiniciar chama novamente a função `startRound()`, criando um novo estado de jogo.

## 16. Desempenho ao desenvolver jogos

Em jogos em tempo real, centenas de cálculos e operações de desenho podem ser realizados em um segundo.

Por esse motivo, algumas operações que têm custo pequeno em aplicações web comuns podem causar problemas significativos de desempenho dentro do ciclo de jogo.

### Evite criar novos objetos a cada quadro

O uso abaixo cria um novo objeto a cada passo de atualização.

```dart
update: (game, delta) {
  final player = PhysicsBody(
    x: 100,
    y: 100,
  );
},
```

É mais adequado criar o objeto fora do ciclo de jogo e atualizar seus valores existentes.

```dart
final player = PhysicsBody(
  x: 100,
  y: 100,
);

startGame(
  'my-game',

  update: (game, delta) {
    player.x += 100 * delta;
  },

  draw: (game) {
    game.canvas.clear('#171717');
    game.canvas.body(player);
  },
);
```

### Não chame setState a cada quadro

```dart
update: (game, delta) {
  setState();
},
```

Esse uso pode fazer com que toda a página seja reavaliada desnecessariamente.

Você deve desenhar os objetos do jogo que mudam continuamente por meio de `GameCanvas`.

Já as informações presentes em componentes Block comuns, como pontuação ou inventário, podem ser atualizadas apenas quando seus valores mudarem.

### Limite os cálculos de física

Conforme o número de objetos adicionados ao mundo físico aumenta, o custo dos cálculos de colisão também pode aumentar.

Ao determinar os candidatos à colisão, o Tutisella! ordena os objetos de acordo com seus limites horizontais e descarta antecipadamente alguns pares de objetos que não podem colidir entre si.

Ainda assim, é importante remover do mundo físico os objetos que não são mais utilizados.

```dart
world.remove(enemy);
```

Para remover todos os objetos, você pode usar o método abaixo.

```dart
world.clear();
```

### Defina a frequência de atualização conforme sua necessidade

```dart
startGame(
  'my-game',
  updatesPerSecond: 60,
  maxStepsPerFrame: 5,

  update: (game, delta) {
    world.step(delta);
  },

  draw: (game) {
    // Desenhos
  },
);
```

Uma frequência de atualização mais alta pode melhorar a simulação física de objetos que se movem rapidamente. Em contrapartida, o custo de processamento aumenta.

A implementação atual de `PhysicsWorld.step()` no Tutisella! avalia um único passo de física como no máximo `1 / 30` de segundo. Você deve considerar esse limite ao definir a frequência de atualização em jogos baseados em física.

### Compartilhando o estado do jogo com o servidor

Se você estiver desenvolvendo um jogo online ou uma tabela de classificação, lembre-se de que as pontuações enviadas pelo cliente podem ser alteradas pelo usuário.

```dart
await Client.send(
  '/api/game/score',
  {
    'score': score,
  },
);
```

Essa requisição envia ao servidor apenas a pontuação informada pelo cliente. Ela não comprova que a pontuação foi realmente obtida de acordo com as regras do jogo.

Em jogos competitivos, você deve criar mecanismos adicionais no lado do servidor para verificar de forma confiável as regras críticas do jogo, as pontuações e as recompensas.

## 17. Códigos-fonte

O sistema de jogos do Tutisella! está localizado principalmente no diretório `lib/src/utils/animation/`.

| Arquivo-fonte | Responsabilidade |
|---|---|
| [game_surface.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart) | Criação do elemento HTML Canvas |
| [game_types.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart) | GameLoop, GameCanvas e tipos de eventos |
| [game_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart) | Ciclo de jogo, desenho e entradas do usuário |
| [physics.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart) | Simulação física e cálculos de colisão |
| [particles.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart) | Sistema de partículas e pool de objetos |
| [animation_server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animation_server.dart) | Equivalentes de jogo e animação no ambiente de servidor |

## Resumo

Ao desenvolver um jogo com o Tutisella!, você pode aplicar basicamente o seguinte fluxo de trabalho.

1. Crie uma superfície de jogo com `Block.gameSurface()`.
2. Prepare os objetos do jogo dentro de `pageStarted`.
3. Inicie o ciclo de jogo com `startGame()`.
4. Avalie as entradas do usuário e a lógica do jogo dentro de `update`.
5. Se estiver usando física, avance a simulação com `PhysicsWorld.step()`.
6. Desenhe o mundo do jogo por meio de `GameCanvas` dentro de `draw`.
7. Quando necessário, crie efeitos visuais com `ParticleEmitter`.
8. Gerencie o ciclo de jogo com os métodos `pause()`, `resume()` e `stop()`.

Usando esses mecanismos, você pode desenvolver jogos de plataforma, jogos de reflexo, quebra-cabeças baseados em física, simulações educacionais e diversos jogos bidimensionais para navegador.
# Início Rápido

Bem-vindo ao guia de início rápido do Tutisella!. Nesta seção, você vai preparar o ambiente de desenvolvimento, criar sua primeira aplicação web e aprender os princípios básicos de funcionamento do Tutisella!.

Ao longo do guia, vamos criar uma página web simples, estilizar a aparência da página e desenvolver um contador que responde às interações do usuário.

## 1. Requisitos

Para usar o Tutisella!, basta ter o [Dart SDK](https://dart.dev/get-dart) instalado no seu computador. Não é necessário instalar Flutter, Node.js ou qualquer ambiente adicional de desenvolvimento web.

Antes de começar, verifique a versão do Dart pelo terminal.

```bash
dart --version
```

Para o Tutisella!, você deve usar no mínimo a versão 3.14.2 do Dart.

Se você ainda não está familiarizado com a linguagem de programação Dart, recomendamos consultar a documentação [Introdução à linguagem Dart](https://dart.dev/language).

## 2. Crie seu primeiro projeto

Abra o terminal e execute os comandos abaixo em sequência.

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
```

Com esses comandos, respectivamente:

1. Criamos um novo projeto Dart chamado `my_app`.
2. Entramos no diretório do projeto criado.
3. Adicionamos o pacote Tutisella! às dependências do projeto.

Você pode ter notado que usamos o modelo `console`, mesmo estando desenvolvendo uma aplicação web. O motivo é que nossa aplicação é iniciada por meio de um servidor HTTP em Dart. O Tutisella! se encarrega de gerar as saídas HTML, CSS e JavaScript de que o navegador precisa.

Para saber mais sobre a criação de projetos e o gerenciamento de pacotes no Dart, consulte as documentações de [dart create](https://dart.dev/tools/dart-create) e [dart pub add](https://dart.dev/tools/pub/cmd/pub-add).

## 3. Preparando a estrutura do projeto

Você verá que um arquivo chamado `my_app.dart` foi criado no diretório `bin` do projeto. Crie um novo arquivo chamado `app.dart` no mesmo diretório.

Os arquivos que utilizaremos nesta etapa são os seguintes.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
└── pubspec.yaml
```

| Arquivo | Função |
|---|---|
| `my_app.dart` | É o ponto de entrada da aplicação. O servidor é iniciado aqui. |
| `app.dart` | É o arquivo onde as páginas e a interface do usuário são definidas. |
| `pubspec.yaml` | Contém as informações do projeto, requisitos do SDK e dependências. |

Ao compilar os códigos que serão executados no lado do cliente, o Tutisella! procura o arquivo `app.dart` no diretório onde está o arquivo de entrada. Por isso, o nome e a localização do arquivo são importantes.

## 4. Configurando o servidor

Substitua o conteúdo atual do arquivo `bin/my_app.dart` pelo código abaixo.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

Em aplicações Dart, o ponto onde o programa começa a ser executado é a função `main()`. Aqui, criamos um objeto `Tutisella` e iniciamos a aplicação com o método `init()`.

Vamos analisar os parâmetros que utilizamos.

| Parâmetro | Descrição |
|---|---|
| `pages` | É a função que retorna as páginas presentes na aplicação. |
| `isDebugMode` | Ativa o modo de desenvolvimento. |
| `systemLanguage` | Define o idioma das mensagens de sistema geradas pelo framework. |

Aqui ainda não definimos a função `pages`. Criaremos essa função na próxima etapa.

## 5. Crie sua primeira página

Adicione o código abaixo ao arquivo `bin/app.dart`.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.h1('Olá, Mundo!'),
        Block.p('Bem-vindo à minha primeira aplicação Tutisella.'),
      ];
    },
  ),
];
```

Neste exemplo, encontramos três conceitos fundamentais do Tutisella!.

### Page

`Page` representa uma página web. Propriedades como o endereço, o conteúdo, o tema, as informações de SEO e o ciclo de vida da página são gerenciadas por meio desta classe.

A expressão `path: '/'` indica que a página criada será exibida no endereço raiz da aplicação.

### Builder

`builder` é a função que gera o conteúdo da página. Ela recebe como parâmetro os dados passados para a página e retorna uma `List<Block>`.

O Tutisella! executa essa função sempre que a página precisa ser construída ou reavaliada.

### Block

`Block` é a unidade básica de construção que compõe a interface do usuário. Títulos, parágrafos, botões, imagens e elementos de layout são todos objetos Block.

Por exemplo, o código Dart abaixo:

```dart
Block.h1('Olá, Mundo!')
```

Corresponde basicamente à seguinte estrutura no lado do HTML.

```html
<h1>Olá, Mundo!</h1>
```

O Tutisella! também gera automaticamente as informações de identificador e estilo necessárias para que os componentes possam ser gerenciados.

## 6. Execute a aplicação

Execute o comando abaixo no diretório raiz do projeto.

```bash
dart run bin/my_app.dart
```

Na primeira execução, o Tutisella! verifica as dependências, compila os códigos do cliente para JavaScript e inicia o servidor HTTP.

Quando o processo for concluído, acesse [http://localhost:8884](http://localhost:8884) no seu navegador.

Você já deve conseguir visualizar o título e o parágrafo que criou.

Enquanto o modo de desenvolvimento estiver ativo, o Tutisella! monitora as alterações nos arquivos Dart. Quando os códigos do cliente forem recompilados com sucesso, a página no navegador será recarregada. Para que as alterações no lado do servidor sejam aplicadas, pode ser necessário reiniciar a aplicação.

## 7. Organizando a interface

Ao criar uma página web, precisamos definir a aparência dos componentes e como eles serão posicionados uns em relação aos outros.

No Tutisella!, para operações de layout são utilizados os métodos de Block que criam disposições como `Row`, `Column` e `Grid`, enquanto para propriedades visuais é utilizada a classe `Decoration`.

Vamos atualizar o nosso arquivo `app.dart` da seguinte forma.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          decoration: Decoration(
            minHeight: .vh(100),
            backgroundColor: Color(0x171717),
          ),
          contents: [
            Block.h1(
              'Olá, Mundo!',
              decoration: Decoration(
                color: Colors.turquoise,
                fontSize: .px(36),
              ),
            ),
            Block.p(
              'Minha primeira aplicação Tutisella.',
              decoration: Decoration(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ];
    },
  ),
];
```

Neste exemplo, usamos `Block.column()` para organizar os componentes verticalmente.

- `mainAlignment` define o alinhamento no eixo principal.
- `crossAlignment` define o alinhamento no eixo transversal.
- `gap` define o espaçamento entre os componentes.
- `contents` contém os subcomponentes.
- `decoration` define as propriedades visuais do componente.

A expressão `.px(12)` representa 12 pixels, e `.vh(100)` representa toda a altura da área de visualização do navegador.

O sistema de layout do Tutisella! utiliza recursos de CSS. Para entender melhor os comportamentos de posicionamento, será útil consultar sobre [CSS Flexbox](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_flexible_box_layout/Basic_concepts_of_flexbox) e [unidades de comprimento em CSS](https://developer.mozilla.org/en-US/docs/Web/CSS/length).

## 8. Interação do usuário e gerenciamento de estado

Agora vamos criar um contador simples cujo valor aumenta cada vez que o usuário clica em um botão.

Substitua o conteúdo do arquivo `app.dart` pelo código abaixo.

```dart
import 'package:tutisella/tutisella.dart';

int counter = 0;

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          decoration: Decoration(
            minHeight: .vh(100),
          ),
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
  ),
];
```

Cada vez que você clica no botão, as seguintes operações acontecem.

1. O navegador gera um evento de clique.
2. A função `onClick` é executada.
3. O valor da variável `counter` é incrementado em um.
4. `setState()` faz com que a interface seja reavaliada.
5. O Tutisella! aplica as alterações necessárias aos elementos HTML no navegador.

Durante essas operações, não é necessário recarregar a página inteira nem enviar uma nova requisição HTTP ao servidor.

Como o valor do contador é mantido na memória do navegador, ele volta ao valor inicial quando a página é totalmente recarregada.

### Por que deixamos de escrever Block?

Você deve ter notado que no último exemplo usamos `.column()` em vez de `Block.column()` e `.h1()` em vez de `Block.h1()`.

Esse uso é possível graças ao recurso [Dot Shorthands](https://dart.dev/language/dot-shorthands) do Dart. Nos casos em que o Dart consegue inferir o tipo de dado esperado a partir do contexto, não precisamos escrever novamente o nome da classe.

Portanto, as duas expressões abaixo produzem o mesmo resultado.

```dart
Block title = Block.h1('Olá!');
```

```dart
Block title = .h1('Olá!');
```

## 9. Como o Tutisella! funciona nos bastidores?

Até agora, escrevendo apenas código Dart, criamos tanto um servidor HTTP quanto uma interface web interativa.

Para que isso seja possível, o Tutisella! avalia a aplicação em dois ambientes de execução diferentes.

### Lado do servidor

Quando o navegador solicita uma página, o servidor encontra o objeto `Page` correspondente. Ele executa a função `builder` da página para gerar a árvore de Block e converte essa árvore em saída HTML e CSS.

Essa abordagem é chamada de [Renderização no Lado do Servidor (SSR)](https://web.dev/articles/rendering-on-the-web).

### Lado do cliente

O Tutisella! compila os códigos Dart que precisam ser executados no navegador para JavaScript. O navegador executa esses códigos para gerenciar interações do usuário, alterações de estado e transições de página.

Quando ocorre uma alteração na interface, o Tutisella! compara a estrutura DOM atual com a estrutura recém-gerada e realiza as atualizações necessárias.

Devido a essa arquitetura, as bibliotecas que você usa dentro de `app.dart` precisam ser compatíveis tanto com o ambiente do servidor quanto com o do navegador. Conexões com banco de dados, chaves privadas e operações específicas do servidor devem ser mantidas no lado do servidor.

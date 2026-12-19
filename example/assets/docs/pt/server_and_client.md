# Comunicação entre Servidor e Cliente

Ao desenvolver aplicações com Tutisella!, escrevemos o código tanto do lado do servidor quanto do lado do cliente utilizando a linguagem de programação Dart. No entanto, esses códigos são executados em ambientes distintos e com diferentes níveis de permissão.

O servidor pode se conectar ao banco de dados, acessar o sistema de arquivos e utilizar chaves de API privadas. Já o cliente é executado no navegador do usuário e é responsável por gerenciar a interface de usuário.

Compreender corretamente os limites entre esses dois ambientes de execução é fundamental para desenvolver uma aplicação Tutisella! segura e sustentável.

Nesta seção, analisaremos como o código do cliente é compilado, como o servidor e o cliente se comunicam e como as informações privadas devem ser protegidas.

## 1. O que são servidor e cliente?

Uma das arquiteturas mais utilizadas em aplicações web é chamada de **Client-Server Architecture**, que em português corresponde à **Arquitetura Cliente-Servidor**.

Nessa arquitetura, o cliente solicita um serviço, enquanto o servidor avalia essa solicitação e gera uma resposta adequada.

```text
┌──────────────────────────┐
│         Cliente          │
│                          │
│  Interface de usuário    │
│  Eventos do navegador    │
│  Gestão de DOM           │
└────────────┬─────────────┘
             │
             │ Requisição HTTP
             ▼
┌──────────────────────────┐
│         Servidor         │
│                          │
│  Banco de dados          │
│  Autorização             │
│  Lógica de negócio       │
└────────────┬─────────────┘
             │
             │ Resposta HTTP
             ▼
          Cliente
```

Dentro do Tutisella!, podemos classificar as responsabilidades desses dois ambientes da seguinte maneira.

| Operação | Servidor | Cliente |
|---|---|---|
| Gerar o documento HTML inicial | Sim | Não |
| Reavaliar a interface de usuário | Sim | Sim |
| Ouvir cliques em botões | Não | Sim |
| Conectar diretamente ao banco de dados no servidor | Sim | Não |
| Armazenar chaves de API privadas | Sim | Não |
| Gerenciar o histórico do navegador | Não | Sim |
| Acessar o sistema de arquivos do servidor | Sim | Não |
| Verificar permissões do usuário | Sim | Não é confiável |
| Acessar dados do IndexedDB no navegador | Não | Sim |

**Você deve sempre ter em mente que os códigos executados no lado do cliente podem ser inspecionados, modificados e falsificados pelo usuário.**

## 2. Arquitetura de funcionamento do Tutisella!

Ao criar um projeto Tutisella!, nos deparamos com a seguinte estrutura de arquivos.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
├── assets/
└── pubspec.yaml
```

Aqui, dois arquivos Dart diferentes assumem papéis importantes.

### my_app.dart

É o ponto de entrada da aplicação no lado do servidor.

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

Este arquivo é executado sobre a Dart VM.

Conexões com banco de dados, serviços do servidor, configurações privadas e o gerenciamento de requisições HTTP podem ser organizados por meio deste arquivo.

### app.dart

É o arquivo que define as páginas e a interface de usuário da aplicação.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Olá, Mundo!'),
      Block.button(
        text: 'Clique',
        onClick: (details) {
          print('Botão clicado.');
        },
      ),
    ],
  ),
];
```

Há um detalhe muito importante aqui.

**O arquivo `app.dart` é utilizado tanto pelo servidor quanto pelo cliente.**

O servidor utiliza as definições de página deste arquivo para gerar o documento HTML. O cliente, por sua vez, utiliza a versão compilada para JavaScript dessas mesmas definições de página para gerenciar as interações da interface.

```text
                     app.dart
                        │
             ┌──────────┴──────────┐
             ▼                     ▼
         Dart VM              JavaScript
             │                     │
             ▼                     ▼
     Geração de HTML         Gestão de DOM
    Criação de página      Gestão de eventos
  Operações de servidor  Atualização de interface
```

Por esse motivo, o `app.dart` e todas as suas dependências incluídas na compilação do cliente devem ser adequados para execução no ambiente do navegador.

## 3. Como os códigos do cliente são compilados?

Vamos imaginar que executamos a aplicação Tutisella! com o seguinte comando.

```bash
dart run bin/my_app.dart
```

A função `main()` é executada e o método `Tutisella().init()` é chamado.

Durante esse processo, o Tutisella! inicia seu próprio processo de compilação para gerar o arquivo JavaScript que será utilizado no lado do cliente.

As operações de compilação do cliente no Tutisella! são realizadas pela função `compileClient()`.

### Passo 1 | Localização do arquivo app.dart

Primeiramente, o Tutisella! identifica o diretório onde o arquivo de entrada da aplicação está localizado.

No código-fonte, essa operação é realizada da seguinte forma.

```dart
final directory = File.fromUri(Platform.script).parent;
final app = File("${directory.path}/app.dart");
```

Em seguida, ele verifica se o arquivo `app.dart` existe.

Caso esse arquivo não seja encontrado, o processo de compilação é interrompido.

É por isso que o arquivo `app.dart` deve estar no mesmo diretório que o arquivo de entrada.

### Passo 2 | Criação de um arquivo de entrada temporário

Para que códigos Dart possam ser compilados para JavaScript, é necessário um ponto de entrada pertencente ao cliente.

O Tutisella! gera esse ponto de entrada automaticamente.

O conteúdo simplificado do arquivo temporário gerado é o seguinte.

```dart
import 'package:tutisella/client.dart';

import '../app.dart';

void main() {
  initClient(
    pages,
    buildId: '...',
  );
}
```

Aqui, o arquivo de entrada do servidor da aplicação, `my_app.dart`, não é importado.

A compilação do cliente é realizada a partir de `app.dart` e das dependências de que ele necessita.

### Passo 3 | Verificação das dependências

Antes do processo de compilação, o Tutisella! analisa as dependências de arquivos nos lados do servidor e do cliente.

Ele busca identificar bibliotecas incompatíveis com o ambiente do cliente e arquivos compartilhados não permitidos.

Analisaremos esse processo em detalhes nos próximos tópicos.

### Passo 4 | Geração da saída JavaScript

Quando a verificação de dependências é concluída com sucesso, o compilador JavaScript do Dart SDK é executado.

O equivalente simplificado em linha de comando da operação realizada pelo Tutisella! é o seguinte.

```bash
dart compile js main.dart -o main.js
```

Após a conclusão da compilação, verifica-se se os arquivos-fonte não foram alterados durante o processo e a saída aprovada é movida para o seguinte local.

```text
build/
└── main.js
```

Você não precisa executar essas etapas manualmente. O Tutisella! gerencia todo o processo de forma automática.

[Ver código-fonte | compileClient](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

[Dart | Processos de compilação para JavaScript](https://dart.dev/tools/dart-compile)

## 4. Quais códigos são enviados ao navegador?

Vamos imaginar que temos a seguinte estrutura de projeto.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── database.dart
│   ├── authentication.dart
│   └── configuration.dart
└── app/
    ├── home_page.dart
    ├── profile_page.dart
    └── components/
        └── profile_card.dart
```

Suponha que nosso arquivo de entrada do servidor tenha as seguintes dependências.

```dart
// my_app.dart

import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/database.dart';
import 'server/authentication.dart';
import 'server/configuration.dart';
```

Já o nosso arquivo `app.dart` utiliza as seguintes dependências.

```dart
// app.dart

import 'package:tutisella/tutisella.dart';

import 'app/home_page.dart';
import 'app/profile_page.dart';
```

Nesse caso, a relação de dependências ficará geralmente da seguinte forma.

```text
my_app.dart
├── server/database.dart
├── server/authentication.dart
├── server/configuration.dart
└── app.dart
    ├── app/home_page.dart
    └── app/profile_page.dart
        └── app/components/profile_card.dart
```

O compilador do cliente avalia as dependências acessíveis por meio de `app.dart` e selecionadas para o cliente.

| Arquivo | Faz parte do escopo da compilação do cliente? |
|---|---|
| `my_app.dart` | Não |
| `server/database.dart` | Não |
| `server/authentication.dart` | Não |
| `server/configuration.dart` | Não |
| `app.dart` | Sim |
| `app/home_page.dart` | Sim |
| `app/profile_page.dart` | Sim |
| `app/components/profile_card.dart` | Sim |

Esta tabela é válida para a estrutura de dependências que criamos acima.

O simples fato de um arquivo estar em um diretório chamado `server` não garante segurança por si só. O fator determinante é por quais códigos o arquivo é importado.

Por exemplo, o uso abaixo está incorreto.

```dart
// app.dart

import 'server/database.dart';
```

Da mesma forma, uma dependência indireta também pode gerar problemas.

```text
app.dart
└── profile_page.dart
    └── profile_card.dart
        └── database.dart
```

Mesmo que `app.dart` não importe o arquivo `database.dart` diretamente, esse arquivo acaba sendo alcançado por meio da cadeia de dependências.

## 5. DependencyCheck e verificação de segurança

O Tutisella! utiliza um mecanismo de verificação de dependências chamado `DependencyCheck` para reduzir o risco de códigos exclusivos do servidor serem incluídos acidentalmente na compilação do cliente.

Esse mecanismo analisa os códigos-fonte Dart por meio de AST.

### O que é AST?

AST é a sigla para **Abstract Syntax Tree**, que pode ser traduzida para o português como Árvore Sintática Abstrata.

Ela permite representar estruturalmente o código-fonte escrito em uma linguagem de programação.

Por exemplo, vamos considerar o seguinte código Dart.

```dart
import 'database.dart';

void main() {
  connectDatabase();
}
```

Uma representação AST bastante simplificada desse código pode ser pensada da seguinte forma.

```text
CompilationUnit
├── ImportDirective
│   └── database.dart
└── FunctionDeclaration
    ├── main
    └── MethodInvocation
        └── connectDatabase
```

Durante a verificação de dependências, o Tutisella! analisa especialmente as seguintes diretivas Dart.

- `import`
- `export`
- `part`
- Importações e exportações condicionais

Após essa análise, são geradas listas de dependências pertencentes ao servidor e ao cliente.

```text
Dependências do servidor
         │
         ├── database.dart
         ├── authentication.dart
         └── book.dart
                   │
                   └── Dependência compartilhada
                   │
Dependências do cliente
         │
         ├── book.dart
         ├── home_page.dart
         └── profile_page.dart
```

O Tutisella! compara as duas listas de dependências levando em consideração suas próprias dependências compartilhadas do framework e os arquivos permitidos.

Se um conflito não permitido for detectado, o processo de compilação é cancelado.

Além disso, bibliotecas do SDK que não podem ser utilizadas no cliente também são verificadas.

Por exemplo, a biblioteca abaixo não pode ser utilizada em códigos do cliente porque concede acesso ao sistema de arquivos do servidor e aos recursos do sistema operacional.

```dart
import 'dart:io';
```

> A verificação de dependências é um mecanismo auxiliar do ponto de vista de segurança. Ela não consegue identificar automaticamente se uma variável contém uma senha ou uma chave de API. A responsabilidade de manter dados sensíveis no ambiente correto pertence ao desenvolvedor.

[Ver código-fonte | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 6. Usando código compartilhado com SharedFiles

Em alguns casos, podemos precisar dos mesmos modelos de dados ou funções auxiliares tanto no lado do servidor quanto no lado do cliente.

Por exemplo, vamos considerar a seguinte classe Dart que representa um livro.

```dart
class Book {
  final String id;
  final String title;
  final String author;

  const Book({
    required this.id,
    required this.title,
    required this.author,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'author': author,
  };

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
    );
  }
}
```

Vamos supor que armazenamos essa classe no seguinte local.

```text
bin/
├── my_app.dart
├── app.dart
└── shared/
    └── book.dart
```

Podemos autorizar esse arquivo, que usaremos tanto no servidor quanto no cliente, por meio de `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

Os caminhos dos arquivos são avaliados em relação ao diretório onde o arquivo de entrada do servidor está localizado.

### Quais arquivos podem ser compartilhados?

| Conteúdo do arquivo | É adequado compartilhar? |
|---|---|
| Modelos de dados | Sim |
| Cálculos matemáticos | Sim |
| Funções de formatação de data | Sim |
| Funções gerais de validação | Sim |
| Valores constantes públicos | Sim |
| Credenciais de conexão com banco de dados | Não |
| Chaves de API privadas | Não |
| Chaves secretas usadas para criptografia | Não |
| Serviços de autenticação exclusivos do servidor | Não |

O parâmetro `sharedFiles` permite o uso compartilhado de um arquivo. Ele não oculta nem criptografa as informações contidas no arquivo.

Ao encontrar um erro de dependência, antes de adicionar o arquivo diretamente à lista `sharedFiles`, você deve inspecionar seu conteúdo e suas dependências.

## 7. Como o mesmo pacote funciona em dois ambientes diferentes?

Você deve ter notado que utilizamos o seguinte pacote tanto no servidor quanto no cliente.

```dart
import 'package:tutisella/tutisella.dart';
```

Mas como o mesmo pacote gerencia recursos em dois ambientes de execução tão diferentes entre si?

Para isso, o Tutisella! utiliza o recurso **Conditional Exports** do Dart, ou seja, exportações condicionais.

Por exemplo, no código-fonte, a classe `Client` é exportada da seguinte forma.

```dart
export 'src/utils/network/client_server.dart'
    if (dart.library.js_interop)
        'src/utils/network/client_web.dart';
```

Arquivos diferentes são selecionados de acordo com o ambiente de compilação.

```text
                 Client
                    │
        ┌───────────┴───────────┐
        ▼                       ▼
    Servidor                Navegador
        │                       │
client_server.dart       client_web.dart
```

No lado do navegador, `Client.send()` realiza uma requisição HTTP real.

Já a implementação no lado do servidor informa que esse método só pode ser utilizado no navegador e retorna `null`.

Uma abordagem semelhante também é utilizada nas seguintes estruturas.

- `Navigator`
- `State`
- `Session`
- `Assets`
- `TutisellaDB`
- Sistemas de Picker
- Sistemas de animação

Graças a esse mecanismo, é possível selecionar implementações adequadas aos diferentes ambientes de execução por meio da mesma interface Dart.

[Ver código-fonte | Exportações condicionais do Tutisella!](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart)

[Dart | Importações e exportações condicionais](https://dart.dev/tools/pub/create-packages#conditionally-importing-and-exporting-library-files)

## 8. O que acontece na primeira requisição de página?

Vamos imaginar que um usuário visita nosso site pela primeira vez.

```text
http://localhost:8884/profile
```

O navegador envia uma requisição HTTP para o endereço correspondente.

O servidor avalia a requisição, encontra a página apropriada e executa a função `builder` para gerar o documento HTML.

Esse método é chamado de **Server-Side Rendering (SSR)**.

```text
Navegador
    │
    │ GET /profile
    ▼
Servidor Tutisella!
    │
    ├── handle()
    ├── Correspondência de página
    ├── builder(data)
    ├── Block.toHTML()
    └── Documento HTML
            │
            ▼
        Navegador
```

Após receber o documento HTML, o navegador carrega o arquivo JavaScript contido nele.

```html
<script defer src="/main.js"></script>
```

Na aplicação real, o identificador de compilação também pode ser adicionado ao endereço do arquivo.

Quando o JavaScript é executado, o Tutisella! realiza os processos de inicialização no lado do cliente.

1. Verifica os identificadores de compilação do documento HTML e da saída JavaScript.
2. Lê os dados da página enviados pelo servidor.
3. Reavalia a estrutura de Block da página atual.
4. Vincula os ouvintes de eventos aos elementos HTML correspondentes.
5. Inicializa o sistema de navegação.
6. Executa a função `pageStarted`, caso exista.

O processo de tornar interativo no lado do cliente um documento HTML gerado no servidor é geralmente descrito pelo conceito de **hydration**.

### Por que a função builder é executada mais de uma vez?

Vamos analisar o exemplo abaixo.

```dart
Page(
  path: '/',
  builder: (data) {
    print('Construindo página.');

    return [
      Block.h1('Página Inicial'),
    ];
  },
)
```

Essa função pode ser executada tanto quando o servidor gera o documento HTML quanto quando o cliente prepara a interface.

Além disso, ela pode ser reavaliada durante chamadas a `setState()` e transições de página dentro da aplicação.

Por isso, dentro de `builder`, você deve evitar realizar operações que causem efeitos colaterais, como as listadas abaixo.

- Inserir um novo registro no banco de dados.
- Iniciar um processo de pagamento.
- Enviar um e-mail.
- Criar continuamente novos temporizadores.
- Enviar uma requisição HTTP a cada reavaliação.

A responsabilidade principal da função `builder` é construir a interface de usuário a partir dos dados existentes.

[Ver código-fonte | Geração de HTML no lado do servidor](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

[Ver código-fonte | Mecanismo de inicialização do cliente](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart)

[Ver código-fonte | Cliente reativo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 9. Transferindo dados do servidor para o cliente

Para passar dados obtidos no servidor para uma página, podemos utilizar o método `Server.getPage()`.

```dart
handle: (request) async {
  if (request.url.path == 'profile') {
    return Server.getPage(
      '/profile',
      data: {
        'username': 'JeaFriday',
        'level': 15,
      },
    );
  }

  return null;
},
```

Em seguida, podemos utilizar esses dados dentro de `app.dart`.

```dart
Page(
  path: '/profile',
  builder: (data) => [
    Block.h1(data['username']),
    Block.p('Nível: ${data['level']}'),
  ],
)
```

Mas como esses dados são transferidos entre o servidor e o cliente?

O Tutisella! primeiro converte o objeto `data` fornecido à página para o formato JSON.

```dart
final json = jsonEncode(data);
```

Em seguida, aplica as codificações UTF-8 e Base64.

```dart
final encodedData = base64Encode(
  utf8.encode(json),
);
```

O valor obtido é adicionado à seção `head` do documento HTML.

```html
<meta
  name="tutisella-page-data"
  content="..."
>
```

Quando o cliente é inicializado, esse dado é lido, decodificado e convertido novamente em um objeto Dart `Map`.

```dart
final data = jsonDecode(
  utf8.decode(
    base64Decode(encodedData),
  ),
);
```

Dessa forma, o servidor e o cliente conseguem construir a interface com base nos mesmos dados da página.

### Base64 é seguro?

**Base64 é um método de codificação. Ele não oferece sigilo criptográfico.**

Dados em Base64 enviados ao navegador podem ser facilmente decodificados.

O uso abaixo gera um problema grave de segurança.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'senha-secreta',
    'privateApiKey': 'chave-secreta',
  },
);
```

Mesmo que você exiba apenas o valor `username` dentro de `builder`, os outros campos também serão incluídos no documento HTML.

Por isso, você deve enviar apenas os campos dos quais o cliente realmente precisa.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': user.username,
    'profileImage': user.profileImage,
  },
);
```

Além disso, os dados enviados devem ser conversíveis para o formato JSON.

## 10. Enviando requisições ao servidor com Client.send

Depois que o usuário visita a página, pode ser necessário se comunicar novamente com o servidor.

Por exemplo:

- Consultar a disponibilidade de estoque de um produto.
- Atualizar informações do usuário.
- Adicionar um livro aos favoritos.
- Realizar o login de um usuário.
- Buscar resultados de pesquisa.

O Tutisella! oferece três métodos principais para essas operações.

| Método | Ambiente de execução | Função |
|---|---|---|
| `Client.send()` | Cliente | Envia dados JSON para o servidor. |
| `Server.read()` | Servidor | Valida a requisição HTTP e lê os dados. |
| `Server.reply()` | Servidor | Gera uma resposta em formato JSON. |

O fluxo de comunicação ocorre da seguinte forma.

```text
Cliente                            Servidor
   │                                  │
   │ Client.send()                    │
   │─────────────────────────────────►│
   │          HTTP POST               │
   │                                  │
   │                          Server.read()
   │                                  │
   │                           Operações
   │                                  │
   │                         Server.reply()
   │◄─────────────────────────────────│
   │         Resposta JSON            │
   │                                  │
   ▼                                  ▼
Atualizar interface
```

### Client.send()

```dart
final result = await Client.send(
  '/api/books/find',
  {
    'id': '42',
  },
);
```

Essa operação envia uma requisição HTTP `POST` para a mesma origem.

O corpo da requisição está no formato JSON.

```json
{
  "id": "42"
}
```

O Tutisella! gera automaticamente os cabeçalhos HTTP necessários.

```http
Content-Type: application/json; charset=utf-8
Accept: application/json
X-Tutisella-Request: 1
```

### Server.read()

A requisição que chega ao servidor pode ser lida dentro de `handle`.

```dart
final data = await Server.read(request);

if (data == null) return null;

final id = data['id'];
```

`Server.read()` retorna `null` quando a validação falha. O Tutisella! prepara automaticamente a resposta de erro correspondente.

### Server.reply()

É usado para enviar ao cliente o resultado da operação realizada no servidor.

```dart
return Server.reply({
  'success': true,
  'title': 'Çalıkuşu',
});
```

No lado do cliente, uma resposta bem-sucedida é obtida como um `Map<String, dynamic>`.

```dart
if (result != null) {
  print(result['title']);
}
```

Em respostas HTTP com falha, erros de conexão ou respostas JSON inválidas, `Client.send()` registra o erro e retorna `null`.

[Ver código-fonte | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

[Ver código-fonte | Server.read e Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

## 11. Exemplo prático: Consulta de estoque de livro

Vamos imaginar que estamos desenvolvendo uma aplicação de venda de livros.

No servidor, são mantidos o título do livro, seu identificador e a quantidade total disponível no depósito.

Queremos que o usuário possa saber se o livro está disponível em estoque. Porém, a quantidade exata de livros no depósito é uma informação interna do negócio.

Vamos analisar o compartilhamento de dados entre servidor e cliente por meio desse exemplo.

### Servidor | my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const book = (
  id: '42',
  title: 'Çalıkuşu',
  stock: 7,
);

Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}

Future<Response?> handleRequest(Request request) async {
  if (request.url.path.isEmpty) {
    if (request.method != 'GET' &&
        request.method != 'HEAD') {
      return Response(
        405,
        headers: {'Allow': 'GET, HEAD'},
      );
    }

    return Server.getPage(
      '/',
      data: {
        'id': book.id,
        'title': book.title,
      },
    );
  }

  if (request.url.path != 'api/stock') {
    return null;
  }

  final body = await Server.read(request);

  if (body == null) return null;

  final id = body['id'];

  if (id is! String || id.isEmpty) {
    return Server.reply(
      {'error': 'Número de livro inválido.'},
      statusCode: 400,
    );
  }

  if (id != book.id) {
    return Server.reply(
      {'error': 'Livro não encontrado.'},
      statusCode: 404,
    );
  }

  return Server.reply({
    'available': book.stock > 0,
  });
}
```

### Cliente | app.dart

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1(data['title'] as String),

      Block.button(
        text: 'Verificar estoque',
        onClick: (details) async {
          final result = await Client.send(
            '/api/stock',
            {
              'id': data['id'],
            },
          );

          if (result == null) {
            State('status').setText(
              'Não foi possível obter as informações de estoque.',
            );

            return;
          }

          State('status').setText(
            result['available'] == true
                ? 'Em estoque.'
                : 'Fora de estoque.',
          );
        },
      ),

      Block.p(
        '',
        id: 'status',
      ),
    ],
  ),
];
```

### Vamos analisar o fluxo de dados

Quando o usuário visita a página inicial, o servidor envia os seguintes dados da página.

```json
{
  "id": "42",
  "title": "Çalıkuşu"
}
```

Quando o usuário clica no botão de consulta de estoque, o cliente envia os seguintes dados.

```json
{
  "id": "42"
}
```

O servidor avalia a quantidade em estoque que possui internamente.

```dart
book.stock > 0
```

Em seguida, envia ao cliente apenas o resultado da operação.

```json
{
  "available": true
}
```

Neste exemplo, estabelecemos uma separação intencional entre as informações que o servidor possui e as informações às quais o cliente tem acesso.

| Informação | Servidor | Cliente |
|---|---|---|
| Número do livro | `42` | `42` |
| Título do livro | Çalıkuşu | Çalıkuşu |
| Quantidade em estoque | `7` | Não enviada |
| Disponibilidade em estoque | `true` | `true` |

Em uma aplicação real, no lugar da variável `book`, pode ser utilizado um registro obtido de um banco de dados. O princípio básico da comunicação continuará o mesmo.

## 12. Como devemos armazenar informações privadas?

Ao desenvolver uma aplicação, você pode precisar de informações privadas como as seguintes.

- Nome de usuário e senha do banco de dados
- Chaves de API privadas
- Credenciais de acesso a serviços de e-mail
- Chaves do sistema de pagamento
- Chaves de assinatura e criptografia

Essas informações não devem ser incluídas na compilação do cliente.

### Uso incorreto

```dart
// app.dart

const apiKey = 'PRIVATE_API_KEY';
```

Se esse valor for utilizado em alguma operação no lado do cliente, ele poderá ser incluído na saída JavaScript.

Definir a variável como privada também não resolve esse problema.

```dart
const _apiKey = 'PRIVATE_API_KEY';
```

O caractere `_` em Dart fornece restrição de acesso em nível de biblioteca. Ele não garante o sigilo de um valor dentro da aplicação compilada.

### Usando variáveis de ambiente do servidor

Você pode obter informações privadas a partir do ambiente de execução do servidor.

```dart
// server/configuration.dart

import 'dart:io';

class ServerConfig {
  static String? get apiKey {
    return Platform.environment['PRIVATE_API_KEY'];
  }
}
```

Você deve utilizar este arquivo apenas no lado do servidor.

```dart
// my_app.dart

import 'server/configuration.dart';
```

Antes de realizar uma chamada de serviço, você pode verificar a configuração necessária.

```dart
final apiKey = ServerConfig.apiKey;

if (apiKey == null || apiKey.isEmpty) {
  return Server.reply(
    {'error': 'Serviço indisponível.'},
    statusCode: 503,
  );
}
```

O cliente informa ao seu próprio servidor a operação que deseja executar. O servidor utiliza a chave privada necessária para se comunicar com o serviço externo e envia ao cliente apenas o resultado que deve ser compartilhado.

```text
Navegador
    │
    │ Solicitação de operação
    ▼
Servidor Tutisella!
    │
    │ Chave de API privada
    ▼
Serviço externo
    │
    │ Resposta do serviço
    ▼
Servidor Tutisella!
    │
    │ Resultado compartilhável
    ▼
Navegador
```

[Dart | Platform.environment](https://api.dart.dev/dart-io/Platform/environment.html)

### Atenção ao diretório assets

O diretório `assets` em um projeto Tutisella! armazena recursos públicos que serão servidos ao navegador.

```text
assets/
├── images/
├── fonts/
├── docs/
└── config.json
```

Por exemplo, o arquivo `config.json` pode ser acessado pelo seguinte endereço.

```text
http://localhost:8884/assets/config.json
```

Por esse motivo, você não deve armazenar arquivos de configuração privados, backups de banco de dados, arquivos `.env` ou chaves secretas no diretório `assets`.

O fato de você ler um arquivo apenas no servidor com `Assets.readFile()` ou `Assets.readJson()` não torna esse arquivo privado.

## 13. Confiar nos dados vindos do cliente

Um dos princípios de segurança mais importantes na comunicação entre servidor e cliente é validar todos os dados provenientes do cliente.

Vamos imaginar que a seguinte requisição seja enviada em uma aplicação de compras.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'price': 500,
    'quantity': 1,
  },
);
```

O usuário pode modificar essa requisição enviada a partir do navegador.

Um servidor que aceita a veracidade do preço com base apenas no valor enviado pelo cliente pode processar transações com valores incorretos.

Uma abordagem mais adequada é o cliente informar o produto que deseja comprar e a quantidade.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'quantity': 1,
  },
);
```

O servidor, por sua vez, realiza as seguintes etapas por conta própria.

1. Verifica a identidade do usuário.
2. Busca o produto correspondente no banco de dados.
3. Valida a quantidade solicitada.
4. Obtém o preço atualizado de uma fonte de dados confiável.
5. Verifica a disponibilidade em estoque.
6. Calcula o valor total.
7. Verifica a permissão do usuário para a operação.
8. Realiza a operação quando as condições necessárias são atendidas.

O mesmo princípio também se aplica a papéis de usuário e permissões de acesso.

```dart
if (isAdmin) {
  // Exibir o painel administrativo
}
```

Ocultar um botão administrativo no lado do cliente não significa que a operação correspondente no servidor esteja bloqueada para usuários não autorizados.

**A decisão de autorização deve sempre ser tomada pelo servidor.**

## 14. Controles de comunicação do Tutisella!

Dentro do Tutisella!, `Client.send()` e `Server.read()` operam de acordo com regras específicas de comunicação.

| Controle | Comportamento padrão |
|---|---|
| Método HTTP | `POST` |
| Tipo de conteúdo | `application/json` |
| Corpo da requisição | Objeto JSON |
| Limite de tamanho da requisição no cliente | 1 MiB |
| Limite de tamanho de leitura no servidor | 1 MiB |
| Tempo limite no cliente | 20 segundos |
| Tempo limite de leitura no servidor | 10 segundos |
| Origem da requisição no cliente | Mesma origem |
| Redirecionamentos HTTP | Rejeitados por `Client.send()`. |

Alguns erros de validação no lado do servidor são representados pelos seguintes códigos de status HTTP.

| Código HTTP | Descrição |
|---|---|
| `400` | JSON ou estrutura de dados inválida |
| `403` | Origem de requisição não permitida ou cabeçalho de requisição ausente |
| `404` | Operação correspondente não encontrada |
| `405` | Método HTTP não suportado |
| `408` | Tempo de leitura da requisição excedido |
| `413` | Tamanho da requisição excedeu o limite |
| `415` | Tipo de conteúdo não suportado |
| `500` | Erro inesperado do servidor |

Esses controles organizam a transferência de dados e rejeitam determinadas requisições inválidas.

No entanto, a presença do cabeçalho `X-Tutisella-Request` ou o fato de a requisição ter a estrutura JSON esperada não comprova a identidade do usuário.

Operações de autenticação, gerenciamento de sessão, permissões de acesso e validação de dados específicos da aplicação devem ser realizadas separadamente.

## 15. Arquitetura de projeto recomendada

À medida que sua aplicação Tutisella! cresce, organizar os códigos do servidor, do cliente e os códigos compartilhados em diretórios separados facilitará o processo de desenvolvimento.

```text
my_app/
│
├── bin/
│   ├── my_app.dart
│   ├── app.dart
│   │
│   ├── server/
│   │   ├── configuration.dart
│   │   ├── database.dart
│   │   ├── handle.dart
│   │   ├── authentication.dart
│   │   └── services/
│   │       ├── book_service.dart
│   │       └── user_service.dart
│   │
│   ├── app/
│   │   ├── pages/
│   │   │   ├── home_page.dart
│   │   │   └── profile_page.dart
│   │   ├── components/
│   │   │   └── book_card.dart
│   │   └── services/
│   │       └── book_client.dart
│   │
│   └── shared/
│       └── models/
│           ├── book.dart
│           └── public_user.dart
│
├── assets/
│   ├── images/
│   ├── fonts/
│   └── docs/
│
├── build/
└── pubspec.yaml
```

Esta estrutura de diretórios é uma recomendação arquitetural. O Tutisella! não obriga você a organizar todos os subdiretórios da aplicação dessa maneira.

O importante é gerenciar corretamente as dependências entre os arquivos.

```text
         Servidor            Cliente
            │                   │
            │                   │
            └────────┬──────────┘
                     ▼
           Códigos Compartilhados
```

Códigos compartilhados podem ser utilizados tanto pelo servidor quanto pelo cliente. Os códigos pertencentes ao cliente não devem importar dependências exclusivas do servidor.

## Resumo

O Tutisella! permite que você desenvolva aplicações tanto no servidor quanto no cliente utilizando a mesma linguagem de programação. Contudo, existe uma fronteira clara de segurança entre os dois ambientes de execução.

Ao desenvolver uma aplicação Tutisella!, você deve adotar os seguintes princípios.

1. Lembre-se de que o arquivo `app.dart` é utilizado tanto no servidor quanto no cliente.
2. Execute operações exclusivas do servidor no arquivo de entrada ou nos módulos do servidor.
3. Não inclua informações secretas nas dependências do cliente.
4. Utilize o parâmetro `sharedFiles` apenas para arquivos que você pretende compartilhar intencionalmente.
5. Considere que todos os dados enviados por `Server.getPage()` e `Server.reply()` podem ser lidos pelo usuário.
6. Valide no lado do servidor os dados provenientes do cliente.
7. Tome decisões de autenticação e autorização no servidor.
8. Mantenha apenas arquivos compartilháveis no diretório `assets`.
9. Não inclua informações sensíveis em mensagens de erro ou registros de log.
10. Em ambiente de produção, realize a comunicação entre cliente e servidor por meio de HTTPS.

## Códigos-fonte

Se você quiser analisar mais detalhadamente a arquitetura de servidor e cliente do Tutisella!, pode consultar os arquivos-fonte abaixo.

| Recurso | Responsabilidade |
|---|---|
| [initialize.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart) | Inicialização do servidor e gerenciamento de requisições HTTP |
| [compile.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart) | Compilação de códigos Dart para JavaScript |
| [compile_debug.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart) | Recompilação em modo de desenvolvimento |
| [dependency_check.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart) | Verificação de dependências baseada em AST |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | Geração de HTML e transferência de dados da página |
| [client.dart](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart) | Inicialização do cliente e sistema de logs |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | Interface do cliente e gestão de DOM |
| [server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart) | Leitura e resposta de requisições HTTP |
| [client_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart) | Envio de dados do navegador para o servidor |
| [tutisella.dart](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart) | Exportações condicionais específicas da plataforma |

# Interceptação com Handle

Ao visitar um site na internet, o seu navegador envia uma requisição HTTP para o servidor correspondente. O servidor processa essa requisição e retorna uma resposta HTTP.

Essa resposta pode ser um documento HTML, dados JSON, uma imagem, um arquivo ou simplesmente texto.

Quando você define uma `Page` no Tutisella!, operações como o processamento das requisições recebidas e a geração do documento HTML correspondente são realizadas automaticamente.

No entanto, em alguns casos, você pode querer consultar informações no banco de dados antes que a página seja gerada, verificar as permissões do usuário ou retornar diretamente uma resposta de API.

Você pode realizar essas operações com a função `handle`.

## 1. O que é o Handle?

`handle` é uma função que permite processar, em nível de aplicação, as requisições HTTP recebidas pelo servidor do Tutisella!.

Ela é passada como parâmetro para o método `Tutisella().init()` ao iniciar a sua aplicação.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      print(request.url.path);

      return null;
    },
  );
}
```

Neste exemplo, imprimimos no console do servidor o endereço de cada requisição que chega à função `handle`.

Ao visitar `http://localhost:8884/about` no seu navegador, você verá uma saída semelhante a esta no console.

```text
about
main.js
```

Lembre-se de que, ao visitar uma página web, o navegador pode enviar múltiplas requisições HTTP. Arquivos JavaScript, imagens e outros recursos podem ser obtidos por meio de requisições HTTP separadas.

### Definição da função Handle

No código-fonte do Tutisella!, `handle` é definido da seguinte forma.

```dart
FutureOr<Response?> Function(Request request)? handle
```

Podemos extrair quatro conclusões importantes dessa definição.

- O uso de `handle` é opcional.
- Ele recebe um objeto `Request` como parâmetro.
- Pode ser executado de forma síncrona ou assíncrona.
- Pode retornar um objeto `Response` ou `null`.

[Ver código-fonte | Configuração do servidor Tutisella!](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Request e Response

O Tutisella! utiliza o pacote [Shelf](https://pub.dev/packages/shelf) do ecossistema Dart para o gerenciamento de requisições e respostas HTTP.

Por esse motivo, você pode usar as classes `Request` e `Response` diretamente através do Tutisella!.

### Request

`Request` representa a requisição HTTP enviada do cliente para o servidor.

Considere que o seguinte endereço foi visitado.

```text
http://localhost:8884/books/42?lang=tr&view=detail
```

Podemos acessar diversas informações sobre essa requisição da seguinte forma.

```dart
handle: (request) async {
  print(request.method);
  print(request.url.path);
  print(request.url.pathSegments);
  print(request.url.queryParameters);
  print(request.requestedUri);
  print(request.headers);

  return null;
},
```

| Propriedade | Valor de exemplo |
|---|---|
| `request.method` | `GET` |
| `request.url.path` | `books/42` |
| `request.url.pathSegments` | `[books, 42]` |
| `request.url.queryParameters` | `{lang: tr, view: detail}` |
| `request.requestedUri` | `http://localhost:8884/books/42?lang=tr&view=detail` |
| `request.headers` | Cabeçalhos da requisição HTTP |

Há um detalhe importante ao qual você deve prestar atenção aqui.

O valor de `request.url.path` não começa com o caractere `/`. Já o valor de `path` que usamos na classe `Page` começa com o caractere `/`.

```dart
// Request
request.url.path == 'books/42'

// Page
Page(path: '/books/42')
```

Em uma requisição feita para a página inicial, `request.url.path` será uma `String` vazia.

[Dart Shelf | Documentação de Request](https://pub.dev/documentation/shelf/latest/shelf/Request-class.html)

### Response

`Response` representa a resposta HTTP que o servidor enviará ao cliente.

Vamos criar um exemplo simples.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Olá, Mundo!');
  }

  return null;
},
```

Agora, ao visitar `http://localhost:8884/hello`, você verá o seguinte texto.

```text
Olá, Mundo!
```

Não precisamos definir nenhuma `Page` para essa operação.

A classe `Response` oferece vários métodos construtores correspondentes a diferentes códigos de status HTTP.

| Uso | Código HTTP | Descrição |
|---|---|---|
| `Response.ok()` | `200` | A requisição foi processada com sucesso. |
| `Response.movedPermanently()` | `301` | O recurso foi movido permanentemente. |
| `Response.found()` | `302` | O cliente é redirecionado para outro endereço. |
| `Response.badRequest()` | `400` | Requisição inválida. |
| `Response.forbidden()` | `403` | Sem permissão de acesso. |
| `Response.notFound()` | `404` | Recurso não encontrado. |
| `Response.internalServerError()` | `500` | Ocorreu um erro interno no servidor. |

Você também pode criar uma resposta HTTP personalizada.

```dart
return Response(
  201,
  body: 'Registro criado com sucesso.',
  headers: {
    'Content-Type': 'text/plain; charset=utf-8',
  },
);
```

[Dart Shelf | Documentação de Response](https://pub.dev/documentation/shelf/latest/shelf/Response-class.html)

## 3. O que significa return null?

Para compreender o princípio de funcionamento da função `handle`, precisamos entender o papel da instrução `return null`.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Olá!');
  }

  return null;
},
```

Neste exemplo, respondemos por conta própria à requisição enviada para o endereço `/hello`. O processamento das demais requisições é deixado para o Tutisella!.

| Valor retornado | Comportamento |
|---|---|
| `Response` | A resposta HTTP preparada é enviada ao cliente. |
| `Server.getPage()` | A página correspondente é gerada e uma resposta HTTP é retornada. |
| `Server.reply()` | Uma resposta HTTP em formato JSON é retornada. |
| `null` | O fluxo padrão do Tutisella! continua para requisições HTTP normais. |

Por exemplo, o uso abaixo pode impedir o funcionamento da aplicação.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Olá!');
  }

  return Response.notFound('Não encontrado.');
},
```

Isso acontece porque enviamos uma resposta `404` para todos os endereços diferentes de `/hello`. Isso inclui nossas páginas registradas, o arquivo `/main.js` e os recursos servidos através de `/assets/`.

Para as requisições que você não trata de forma específica, você geralmente deve usar `return null`.

> Em requisições especiais do Tutisella! enviadas via `Client.send()` que não possuem correspondência, o servidor gera automaticamente uma resposta de erro JSON com o código de status `404`.

## 4. Verificando métodos HTTP

Ao avaliar uma requisição HTTP, além do endereço, também podemos verificar com qual método a requisição foi enviada.

| Método HTTP | Finalidade geral de uso |
|---|---|
| `GET` | Ler um recurso |
| `POST` | Enviar dados ou criar um novo recurso |
| `PUT` | Atualizar um recurso por completo |
| `PATCH` | Atualizar um recurso parcialmente |
| `DELETE` | Excluir um recurso |
| `HEAD` | Obter os cabeçalhos de resposta de um recurso |

É possível realizar diferentes operações através do mesmo endereço.

```dart
handle: (request) async {
  if (request.url.path == 'api/books') {
    switch (request.method) {
      case 'GET':
        return Response.ok('Livros listados.');

      case 'POST':
        return Response.ok('Solicitação de adição de livro recebida.');

      default:
        return Response(
          405,
          headers: {'Allow': 'GET, POST'},
        );
    }
  }

  return null;
},
```

Neste exemplo, o endereço `/api/books` aceita apenas os métodos `GET` e `POST`.

Quando um método não suportado é utilizado, uma resposta `405 Method Not Allowed` é enviada.

## 5. Retornando uma página com Server.getPage

Imagine que queremos criar uma página de detalhes de um livro.

Quando o usuário visitar o endereço `/books/42`, queremos que o servidor encontre o livro correspondente e gere uma página usando as informações do livro.

Primeiro, vamos definir nossa página em `app.dart`.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/books/:id',
    builder: (data) {
      return [
        .h1(data['title'] as String),
        .p(data['author'] as String),
        .p('Número do livro: ${data['routeParams']['id']}'),
      ];
    },
  ),
];
```

Agora vamos criar uma fonte de dados de exemplo no arquivo onde iniciamos nossa aplicação.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const books = {
  '42': {
    'title': 'Çalıkuşu',
    'author': 'Reşat Nuri Güntekin',
  },
  '43': {
    'title': 'Kürk Mantolu Madonna',
    'author': 'Sabahattin Ali',
  },
};

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      final parts = request.url.pathSegments;

      if (parts.length == 2 && parts.first == 'books') {
        if (request.method != 'GET' &&
            request.method != 'HEAD') {
          return Response(
            405,
            headers: {'Allow': 'GET, HEAD'},
          );
        }

        final id = parts[1];
        final book = books[id];

        if (book == null) {
          return Response.notFound('Livro não encontrado.');
        }

        return Server.getPage(
          '/${request.url.path}',
          data: book,
        );
      }

      return null;
    },
  );
}
```

Agora, ao visitar o endereço `/books/42`, o seguinte conteúdo será gerado.

```text
Çalıkuşu
Reşat Nuri Güntekin
Número do livro: 42
```

### O que aconteceu nos bastidores?

1. O navegador enviou uma requisição HTTP para o endereço `/books/42`.
2. A função `handle` avaliou o endereço da requisição.
3. O valor `42` foi obtido através de `pathSegments`.
4. O livro correspondente foi encontrado na fonte de dados.
5. As informações do livro foram passadas para o método `Server.getPage()`.
6. O Tutisella! localizou a página `/books/:id`.
7. A função `builder` da página foi executada.
8. O documento HTML gerado foi enviado ao navegador.

Como resultado dessas etapas, o objeto `data` recebido pela função `builder` passa a ter a seguinte estrutura.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin",
  "routeParams": {
    "id": "42"
  }
}
```

Nós enviamos os valores `title` e `author`. Já o campo `routeParams` foi gerado automaticamente pelo Tutisella! a partir do endereço dinâmico da página.

Em uma aplicação real, você pode usar um banco de dados, sistema de arquivos ou serviço externo no lugar da variável `books` do nosso exemplo.

[Ver código-fonte | Server.getPage](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[Ver código-fonte | Geração da página](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

## 6. Retornar página e fazer redirecionamento

Há uma regra importante à qual você deve prestar atenção ao usar `Server.getPage()`.

O Tutisella! exige que o endereço da requisição recebida corresponda ao endereço da página que se deseja gerar.

Por exemplo, para uma requisição enviada para `/books/42`, o uso abaixo está correto.

```dart
return Server.getPage(
  '/books/42',
  data: book,
);
```

No entanto, os usos abaixo causam incompatibilidade de endereço.

```dart
return Server.getPage('/books/:id');
```

```dart
return Server.getPage('/404');
```

Nesse caso, o Tutisella! retorna uma resposta com o código de status `400`.

Ao trabalhar com endereços dinâmicos, você pode usar o caminho da requisição atual.

```dart
return Server.getPage(
  '/${request.url.path}',
  data: book,
);
```

Se você quiser realmente redirecionar o usuário para outro endereço, pode utilizar redirecionamentos HTTP.

```dart
handle: (request) async {
  if (request.url.path == 'old-profile') {
    return Response.found('/profile');
  }

  return null;
},
```

Após receber a resposta `302`, o navegador envia uma nova requisição para o endereço `/profile`.

[Ver código-fonte | Validação do endereço da página](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L164-L183)

## 7. Lendo parâmetros de Query

Parâmetros de Query são informações adicionais enviadas após o caractere `?` dentro de uma URL.

```text
/search?q=dart&page=2&limit=10
```

Você pode acessar esses parâmetros através de `request.url.queryParameters`.

```dart
handle: (request) async {
  if (request.url.path == 'search') {
    final params = request.url.queryParameters;

    final query = params['q'] ?? '';
    final page = int.tryParse(params['page'] ?? '') ?? 1;
    final limit = int.tryParse(params['limit'] ?? '') ?? 10;

    return Server.getPage(
      '/search',
      data: {
        'query': query,
        'page': page,
        'limit': limit,
      },
    );
  }

  return null;
},
```

Em seguida, podemos usar esses dados na página correspondente.

```dart
Page(
  path: '/search',
  builder: (data) => [
    .h1('Resultados da Pesquisa'),
    .p('Termo pesquisado: ${data['query']}'),
    .p('Página: ${data['page']}'),
    .p('Limite de resultados: ${data['limit']}'),
  ],
)
```

Os parâmetros de Query são obtidos como `String`. Ao trabalhar com valores numéricos, você deve fazer a conversão de tipo e também validar os intervalos de valores aceitáveis.

## 8. Criando uma resposta JSON com Server.reply

Você pode criar seus próprios serviços de API dentro do Tutisella!.

O método `Server.reply()` converte o objeto `Map<String, dynamic>` fornecido para o formato JSON e o envia ao cliente com os cabeçalhos HTTP apropriados.

```dart
handle: (request) async {
  if (request.url.path == 'api/status' &&
      request.method == 'GET') {
    return Server.reply({
      'success': true,
      'message': 'O servidor está em execução.',
      'version': '1.0.0',
    });
  }

  return null;
},
```

Ao visitar `/api/status`, recebemos a seguinte resposta JSON.

```json
{
  "success": true,
  "message": "O servidor está em execução.",
  "version": "1.0.0"
}
```

Você também pode definir o código de status HTTP por conta própria.

```dart
return Server.reply(
  {
    'success': false,
    'error': 'Livro não encontrado.',
  },
  statusCode: 404,
);
```

Por padrão, `Server.reply()` utiliza o código de status `200` e gera os seguintes cabeçalhos HTTP.

```http
Content-Type: application/json; charset=utf-8
Cache-Control: no-store
X-Content-Type-Options: nosniff
```

## 9. Recebendo dados do cliente com Server.read

O Tutisella! oferece três métodos compatíveis entre si para realizar a troca de dados baseada em JSON entre cliente e servidor.

| Método | Ambiente de execução | Função |
|---|---|---|
| `Client.send()` | Cliente | Envia dados para o servidor. |
| `Server.read()` | Servidor | Valida a requisição recebida e lê os dados JSON. |
| `Server.reply()` | Servidor | Envia uma resposta JSON para o cliente. |

Vamos preparar um serviço de consulta de livros usando a fonte de dados `books` que criamos no nosso exemplo anterior de livros.

### Lado do servidor

```dart
handle: (request) async {
  if (request.url.path == 'api/books/find') {
    final body = await Server.read(request);

    if (body == null) return null;

    final id = body['id'];

    if (id is! String || id.isEmpty) {
      return Server.reply(
        {'error': 'Número de livro inválido.'},
        statusCode: 400,
      );
    }

    final book = books[id];

    if (book == null) {
      return Server.reply(
        {'error': 'Livro não encontrado.'},
        statusCode: 404,
      );
    }

    return Server.reply(book);
  }

  return null;
},
```

### Lado do cliente

```dart
Block.button(
  text: 'Buscar livro',
  onClick: (details) async {
    final result = await Client.send(
      '/api/books/find',
      {'id': '42'},
    );

    if (result == null) return;

    print(result['title']);
    print(result['author']);
  },
)
```

Quando o botão é clicado, o cliente envia uma requisição `POST` para o servidor. O servidor valida a requisição, encontra o livro correspondente e retorna o resultado em formato JSON.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin"
}
```

Durante essa operação, não é necessário recarregar a página.

Quando a requisição falha ou o servidor retorna um código de status HTTP sem sucesso, `Client.send()` registra o erro e retorna `null`.

### Quais verificações o Server.read realiza?

`Server.read()` executa diversas validações antes de ler os dados recebidos.

| Verificação | Comportamento padrão |
|---|---|
| Método HTTP | Apenas `POST` é aceito. |
| Tipo de conteúdo | Deve ser `application/json`. |
| Cabeçalho de requisição Tutisella! | Verifica a presença de `X-Tutisella-Request: 1`. |
| Origem da requisição | São realizadas verificações de origem e mesma origem. |
| Tamanho máximo dos dados | 1 MiB |
| Tempo limite | 10 segundos |
| Estrutura dos dados | Deve ser um objeto JSON. |

Você pode alterar alguns parâmetros conforme a sua necessidade.

```dart
final body = await Server.read(
  request,
  maxBytes: 524288,
  timeout: const Duration(seconds: 5),
);
```

Quando a validação falha, o valor de `Server.read()` torna-se `null`. O Tutisella! prepara automaticamente a resposta de erro HTTP correspondente.

Por isso, após a operação de leitura, você deve fazer a verificação abaixo.

```dart
if (body == null) return null;
```

Essas verificações não substituem operações de autenticação ou autorização de usuários.

[Ver código-fonte | Server.read e Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[Ver código-fonte | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

## 10. Como o Handle funciona nos bastidores?

Podemos simplificar e representar a ordem geral de processamento de requisições do servidor Tutisella! da seguinte maneira.

```text
Requisição HTTP
    │
    ├── Verificação de integridade
    │
    ├── Fila de requisições
    │
    ├── Gerenciamento de sessão
    │
    ├── Serviços internos do Tutisella!
    │
    ├── Server.dispatch()
    │       │
    │       └── handle(request)
    │               │
    │               ├── Response -> Enviar resposta
    │               │
    │               └── null -> Fluxo padrão
    │
    ├── Arquivos de configuração de publicação
    │
    ├── /assets/
    │
    ├── /main.js
    │
    └── Correspondência de páginas e geração de HTML
```

Serviços internos do Tutisella!, como envio de arquivos, registros do cliente e verificação da versão de desenvolvimento, podem ser avaliados antes da função `handle`.

Já o processamento das requisições em nível de aplicação é gerenciado pelo método `Server.dispatch()`.

Esse método utiliza o mecanismo [Zone](https://api.dart.dev/dart-async/Zone-class.html) do Dart para criar um contexto de execução específico para cada requisição.

Assim, métodos estáticos como `Server.getPage()` e `Server.read()` conseguem acessar as informações referentes à requisição que está sendo processada no momento.

Além disso, quando ocorre um erro não capturado dentro de `handle`, `Server.dispatch()` registra o erro e tenta gerar uma resposta de erro HTTP adequada.

[Ver código-fonte | Algoritmo de Server.dispatch](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/network/server.dart#L124-L156)

## 11. Organizando o código do servidor

À medida que a sua aplicação cresce, definir todas as operações diretamente dentro de `init()` pode dificultar a legibilidade do código.

Você pode mover a função `handle` para um arquivo separado.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── handle.dart
│   ├── books.dart
│   └── authentication.dart
└── app/
    └── pages/
        ├── home.dart
        └── books.dart
```

### server/handle.dart

```dart
import 'package:tutisella/tutisella.dart';

Future<Response?> handleRequest(Request request) async {
  final path = request.url.path;

  if (path == 'api/status') {
    return Server.reply({
      'online': true,
    });
  }

  return null;
}
```

### my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/handle.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}
```

Dessa forma, você pode gerenciar as operações do servidor e a interface do usuário em arquivos diferentes.

## 12. Cuidados em relação à segurança

A função `handle` é executada no lado do servidor. Portanto, conexões com banco de dados, chaves de API privadas, operações de autenticação e autorização podem ser realizadas aqui ou em arquivos usados exclusivamente pelo servidor.

No entanto, você não deve esquecer que todos os dados enviados para o cliente podem ser inspecionados pelo usuário.

Por exemplo, o uso abaixo não é seguro.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'senha-secreta',
    'apiKey': 'chave-api-secreta',
  },
);
```

O Tutisella! converte os dados passados para a página para o formato JSON, codifica em Base64 e os adiciona ao documento HTML gerado.

Base64 não é um método de criptografia. Mesmo um dado que você não exibe na interface pode ser lido pelo usuário.

Você deve enviar apenas as informações de que o cliente precisa.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
  },
);
```

Além disso, você deve observar as seguintes regras.

- Valide no lado do servidor todos os dados vindos do cliente.
- Verifique se o usuário tem permissão para realizar a operação correspondente.
- Não envie informações sensíveis através de `Server.reply()` ou `Server.getPage()`.
- Não importe arquivos exclusivos do servidor a partir de `app.dart`.
- Não exiba diretamente ao usuário erros de banco de dados ou detalhes internos de erro.

O Tutisella! também possui um mecanismo que verifica as dependências do servidor e do cliente durante a compilação.

[Ver código-fonte | Verificação de dependências](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## Resumo

`handle` permite gerenciar programaticamente as requisições HTTP da sua aplicação Tutisella!.

| Necessidade | Método que pode ser utilizado |
|---|---|
| Obter o endereço da requisição | `request.url.path` |
| Obter os segmentos do endereço | `request.url.pathSegments` |
| Ler parâmetros de Query | `request.url.queryParameters` |
| Obter o método HTTP | `request.method` |
| Retornar resposta de texto | `Response.ok()` |
| Gerar uma página | `Server.getPage()` |
| Ler dados JSON | `Server.read()` |
| Retornar resposta JSON | `Server.reply()` |
| Redirecionar para outro endereço | `Response.found()` |
| Manter o fluxo padrão | `return null` |

Com essa estrutura, dentro da mesma aplicação Tutisella!, você pode criar páginas web dinâmicas, realizar operações em banco de dados e desenvolver seus próprios serviços de API HTTP.

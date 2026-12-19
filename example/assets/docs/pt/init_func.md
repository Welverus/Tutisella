# Função de Inicialização

O ponto onde uma aplicação Dart começa a ser executada é a função `main()`. Já nas aplicações Tutisella!, criamos um objeto `Tutisella` dentro dessa função e chamamos o método `init()`.

O método `init()` assume diversas tarefas, desde a configuração da aplicação até a compilação do código do cliente, passando pela inicialização do servidor HTTP e pelo gerenciamento das requisições recebidas.

Nesta seção, vamos analisar os parâmetros do método `init()` e os processos que ocorrem durante a inicialização da aplicação.

## 1. Iniciar a aplicação

A forma mais básica de iniciar uma aplicação Tutisella! é a seguinte.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(pages);
}
```

Nesse uso, o Tutisella! utiliza os valores padrão para todas as opções de configuração.

Durante o processo de desenvolvimento, geralmente recomendamos usar a configuração abaixo.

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

`init()` é um método assíncrono que retorna `Future<void>`. Se você quiser aguardar a conclusão do processo de inicialização, pode usar `await`.

```dart
Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

[Ver código-fonte | Classe Tutisella e método init](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Parâmetros de Init

A definição do método `init()` no código-fonte é a seguinte.

```dart
Future<void> init(
  List<Page> Function() pages, {
  PrintLang systemLanguage = PrintLang.enEN,
  List<String> languages = const [],
  String? defaultLanguage,
  bool iWorkJustDesign = false,
  bool isDebugMode = false,
  List<String> sharedFiles = const [],
  Seo seo = const Seo(),
  Map<String, dynamic> manifestData = const {},
  bool generateDocker = true,
  String? dockerImage,
  FileUpload? fileUpload,
  int maxConcurrentRequests = 100,
  int maxQueuedRequests = 1000,
  Duration requestQueueTimeout = const Duration(seconds: 5),
  bool gzipEnabled = true,
  int gzipLevel = 6,
  int gzipMinSize = 1024,
  FutureOr<Response?> Function(Request request)? handle,
  Function(String e)? onClientError,
  Function(String log)? onClientLOG,
})
```

Apenas o primeiro desses parâmetros é obrigatório. Os demais parâmetros podem ser configurados de acordo com as necessidades da aplicação.

| Parâmetro | Padrão | Função |
|---|---|---|
| `pages` | Obrigatório | É a função que fornece as páginas da aplicação. |
| `systemLanguage` | `.enEN` | Define o idioma das mensagens do sistema. |
| `languages` | `[]` | Idiomas suportados pela aplicação. Uma lista vazia desativa o roteamento multilíngue. |
| `defaultLanguage` | `null` | Idioma padrão da aplicação. Se omitido ou não suportado, será usado o primeiro idioma da lista. |
| `iWorkJustDesign` | `false` | É uma opção de configuração legada voltada para o uso da compilação anterior. |
| `isDebugMode` | `false` | Controla o modo de desenvolvimento. |
| `sharedFiles` | `[]` | Define os arquivos cujo compartilhamento entre servidor e cliente é permitido. |
| `seo` | `Seo()` | Define a configuração geral de SEO da aplicação. |
| `manifestData` | `{}` | Personaliza o manifesto da aplicação web. |
| `generateDocker` | `true` | Controla a geração dos arquivos de configuração do Docker. |
| `dockerImage` | `null` | Define a imagem base do Docker. |
| `fileUpload` | `null` | Configura o sistema de upload de arquivos. |
| `maxConcurrentRequests` | `100` | Define o número de requisições que podem ser processadas simultaneamente. |
| `maxQueuedRequests` | `1000` | Define o número de requisições que podem aguardar na fila. |
| `requestQueueTimeout` | `5 segundos` | Define o tempo que uma requisição pode aguardar na fila. |
| `gzipEnabled` | `true` | Controla a compressão Gzip. |
| `gzipLevel` | `6` | Define o nível de compressão. |
| `gzipMinSize` | `1024` | Define o tamanho mínimo da resposta em bytes para compressão. |
| `handle` | `null` | É usado para processar as requisições HTTP recebidas. |
| `onClientError` | `null` | Captura os erros reportados pelo cliente. |
| `onClientLOG` | `null` | Captura os demais registros de log enviados pelo cliente. |

## 3. Função pages

O primeiro parâmetro do método `init()` tem o seguinte tipo.

```dart
List<Page> Function() pages
```

Essa expressão representa uma função que não recebe nenhum parâmetro e retorna `List<Page>`.

Ela pode ser definida dentro de `app.dart` conforme abaixo.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      .h1('Página Inicial'),
    ],
  ),
  Page(
    path: '/about',
    builder: (data) => [
      .h1('Sobre Nós'),
    ],
  ),
];
```

Há um detalhe importante ao qual você deve prestar atenção aqui.

```dart
Tutisella().init(pages);
```

O uso acima está correto.

```dart
Tutisella().init(pages());
```

Já este uso causa uma incompatibilidade de tipos.

| Expressão | Tipo |
|---|---|
| `pages` | `List<Page> Function()` |
| `pages()` | `List<Page>` |

A expressão `pages` representa a própria função, enquanto `pages()` representa a lista obtida como resultado da execução da função.

O Tutisella! recebe a própria função para poder reconstruir a lista de páginas sempre que necessário.

Por esse motivo, você deve evitar operações dentro de `pages()` que queira que sejam executadas apenas uma vez, como estabelecer uma conexão com o banco de dados ou criar arquivos.

Além disso, ao compilar o código do cliente, o Tutisella! importa o arquivo `app.dart` no diretório onde está o arquivo de entrada e utiliza a função `pages` contida nele. Portanto, o nome desse arquivo, sua localização e o nome da função são importantes.

[Dart | Funções e tipos de função](https://dart.dev/language/functions)

[Ver código-fonte | Compilador do cliente](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

## 4. Modos de desenvolvimento e publicação

O Tutisella! possui dois modos principais de execução. O parâmetro `isDebugMode` determina qual modo será utilizado.

### Modo de desenvolvimento

```dart
Tutisella().init(
  pages,
  isDebugMode: true,
);
```

Quando o modo de desenvolvimento está ativado, o Tutisella! monitora as alterações que ocorrem nos arquivos Dart do projeto.

Quando uma alteração é detectada, o código do cliente é recompilado. Quando a compilação é bem-sucedida, o navegador detecta a nova versão e atualiza a página.

Esse mecanismo é chamado de **Live Reload**.

O Tutisella! verifica alterações nos arquivos em intervalos de 500 milissegundos.

Para que as alterações feitas no `handle` do lado do servidor, na configuração de `init()` ou em outros códigos do servidor sejam aplicadas, é necessário reiniciar a aplicação.

### Modo de publicação

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
);
```

O modo de publicação é o modo de execução padrão. O código do cliente é compilado, os arquivos de distribuição são preparados e, se ativado, as saídas de páginas estáticas são geradas.

| Recurso | Modo de desenvolvimento | Modo de publicação |
|---|---|---|
| `isDebugMode` | `true` | `false` |
| Endereço do servidor | `127.0.0.1` | `0.0.0.0` |
| Porta | `8884` | `8884` |
| Compilação para JavaScript | Sim | Sim |
| Recompilação automática | Sim | Não |
| Live Reload | Sim | Não |
| Geração de páginas estáticas | Não | Opcional |
| Geração de arquivos Docker | Não | Opcional |
| `noindex` obrigatório | Sim | Não |

O endereço `0.0.0.0` faz com que o servidor escute em todas as interfaces de rede IPv4 disponíveis. Por isso, no modo de publicação, a acessibilidade da aplicação pela rede depende do seu firewall e da configuração de rede.

### iWorkJustDesign

```dart
iWorkJustDesign: true,
```

Esse parâmetro continua presente no código-fonte atual. No entanto, na aplicação atual, por motivos de segurança, não é mais permitido reutilizar a compilação JavaScript anterior.

Mesmo que o parâmetro seja ativado, uma nova compilação é realizada no modo de publicação.

[Ver código-fonte | DebugCompiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart)

## 5. Idioma do sistema

`systemLanguage` define em qual idioma as mensagens do sistema geradas pelo Tutisella! serão exibidas.

```dart
Tutisella().init(
  pages,
  systemLanguage: PrintLang.trTR,
);
```

As opções de idioma disponíveis são as seguintes.

| Valor | Idioma |
|---|---|
| `PrintLang.trTR` | Turco |
| `PrintLang.enEN` | Inglês |

Você também pode usar da seguinte forma aproveitando o recurso de abreviação contextual do Dart.

```dart
systemLanguage: .trTR,
```

Esse parâmetro afeta mensagens de compilação, avisos, notificações de erro e outros logs do sistema suportados.

Já o idioma do conteúdo do seu site pode ser definido com o parâmetro `language` da classe `Seo`.

## 6. Configuração de SEO e Manifest

O Tutisella! permite definir, por meio de `init()`, as informações comuns de SEO que serão válidas em todas as páginas da aplicação.

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteUrl: 'https://example.com',
    siteName: 'Minha Biblioteca',
    title: 'Minha Biblioteca',
    description: 'Minha coleção pessoal de livros.',
    language: 'tr',
    locale: 'tr_TR',
    author: 'JeaFriday',
    favicon: '/assets/images/favicon.png',
    faviconType: 'image/png',
  ),
);
```

As informações definidas aqui compõem a configuração geral de SEO da aplicação.

Se uma página possuir informações de SEO próprias, o Tutisella! mescla a configuração geral com a configuração da página. Os valores definidos no nível da página têm prioridade.

### Manifest

O manifesto de aplicação web é um documento JSON que fornece aos navegadores informações como nome da aplicação, ícones, endereço inicial e modo de exibição.

```dart
Tutisella().init(
  pages,
  manifestData: {
    'name': 'Minha Biblioteca',
    'short_name': 'Biblioteca',
    'start_url': '/',
    'display': 'standalone',
    'background_color': '#FFFFFF',
    'theme_color': '#171717',
  },
);
```

O Tutisella! gera os valores básicos necessários para o manifesto a partir da configuração de SEO. Os valores fornecidos em `manifestData` sobrescrevem os respectivos campos padrão.

Durante o processo de inicialização, os seguintes arquivos são criados automaticamente.

```text
build/
├── main.js
├── manifest.json
├── robots.txt
└── sitemap.xml
```

| Arquivo | Função |
|---|---|
| `main.js` | Contém o código Dart compilado que será executado no navegador. |
| `manifest.json` | Contém as informações de manifesto da aplicação web. |
| `robots.txt` | Contém as regras voltadas aos rastreadores de mecanismos de busca. |
| `sitemap.xml` | Contém os endereços das páginas fornecidos aos mecanismos de busca. |

[Ver código-fonte | Configuração de SEO](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

[Ver código-fonte | Geração de arquivos de distribuição](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/deployment_files.dart)

## 7. SharedFiles e verificação de dependências

Nas aplicações Tutisella!, o código Dart pode ser executado em dois ambientes diferentes.

- Código Dart executado no servidor.
- Código Dart compilado para JavaScript e executado no navegador.

Os recursos que esses dois ambientes podem acessar são diferentes entre si. Por exemplo, incluir uma conexão de banco de dados ou uma chave de API privada usada no servidor dentro do código do cliente pode causar um problema grave de segurança.

Durante a compilação, o Tutisella! analisa as dependências do servidor e do cliente para detectar compartilhamentos de arquivos não permitidos.

No entanto, você pode querer utilizar alguns arquivos em ambos os ambientes.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   └── database.dart
└── shared/
    └── book.dart
```

Por exemplo, imagine que em `book.dart` exista um modelo de dados que usaremos tanto no servidor quanto no cliente.

```dart
class Book {
  final String title;
  final String author;

  const Book({
    required this.title,
    required this.author,
  });
}
```

Podemos permitir explicitamente o compartilhamento desse arquivo entre os dois ambientes.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

Os caminhos de arquivo são resolvidos em relação ao diretório onde se encontra o arquivo de entrada da aplicação.

Você deve garantir que os arquivos adicionados em `sharedFiles` sejam adequados para execução no ambiente do navegador e não contenham informações sensíveis.

[Ver código-fonte | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 8. Fila de requisições e concorrência

Muitas requisições HTTP podem ser enviadas simultaneamente para um servidor web. Para controlar o consumo de recursos do servidor, há um mecanismo de fila de requisições integrado ao Tutisella!.

```dart
Tutisella().init(
  pages,
  maxConcurrentRequests: 100,
  maxQueuedRequests: 1000,
  requestQueueTimeout: const Duration(seconds: 5),
);
```

Nessa configuração, o servidor processa no máximo 100 requisições simultaneamente.

Quando a capacidade de processamento está cheia, novas requisições entram na fila. No máximo 1000 requisições podem aguardar na fila.

Quando a fila está cheia ou o tempo de espera de uma requisição ultrapassa 5 segundos, o servidor retorna a resposta `503 Service Unavailable`.

```text
Requisições HTTP Recebidas
         │
         ▼
  Capacidade de processamento
         │
    ┌────┴────┐
    │         │
Disponível  Cheia
    │         │
    ▼         ▼
Processar  Enfileirar
              │
         ┌────┴────┐
         │         │
     Capacidade  Tempo esgotado
      liberada   ou fila cheia
         │         │
         ▼         ▼
     Processar    503
```

`requestQueueTimeout` limita apenas o tempo passado na fila. Não limita o tempo total de execução de uma requisição que já começou a ser processada.

Você pode definir esses valores de acordo com a capacidade de processamento do servidor, a quantidade de memória e as operações realizadas pela aplicação.

[Ver código-fonte | RequestQueue](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/request_queue.dart)

## 9. Compressão Gzip

Gzip é um método de compressão usado para reduzir o tamanho dos dados transferidos via HTTP.

Ele vem ativado por padrão no Tutisella!.

```dart
Tutisella().init(
  pages,
  gzipEnabled: true,
  gzipLevel: 6,
  gzipMinSize: 1024,
);
```

| Parâmetro | Descrição |
|---|---|
| `gzipEnabled` | Ativa ou desativa a compressão. |
| `gzipLevel` | Define o nível de compressão. |
| `gzipMinSize` | Define o tamanho mínimo da resposta que pode ser comprimida. |

Conteúdos como HTML, CSS, JavaScript, JSON, XML e SVG são adequados para compressão.

Antes de comprimir uma resposta, o Tutisella! verifica o suporte a Gzip do navegador, o tipo de conteúdo, o tamanho da resposta e diversos cabeçalhos HTTP.

Por exemplo, na configuração padrão, respostas menores que 1024 bytes não são comprimidas. Requisições que contêm cabeçalhos de cookies ou autorização também ficam fora do escopo da compressão.

[Ver código-fonte | GzipMiddleware](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/gzip.dart)

## 10. Requisições HTTP e logs do cliente

Por meio de `init()`, você pode capturar as requisições que chegam ao servidor e os registros de log enviados pelo cliente.

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    if (request.url.path == 'api/status') {
      return Server.reply({
        'online': true,
      });
    }

    return null;
  },
  onClientError: (error) {
    print('Erro do cliente: $error');
  },
  onClientLOG: (log) {
    print('Log do cliente: $log');
  },
);
```

### handle

Permite processar requisições HTTP recebidas no nível da aplicação. Por meio dessa função, você pode renderizar páginas, retornar respostas de API e realizar autorização de usuários.

### onClientError

Permite capturar os erros reportados ao servidor pelo sistema de logs do cliente do Tutisella!.

### onClientLOG

Permite capturar registros de log que não sejam erros enviados pelo cliente ao servidor.

Usando essas funções, você pode criar seu próprio sistema de registro de logs ou conectar sua aplicação a um serviço externo de monitoramento de erros.

## 11. Configuração de Docker e upload de arquivos

O Tutisella! pode gerar automaticamente os arquivos de configuração necessários para que a aplicação seja executada em ambiente Docker.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
);
```

Em condições adequadas no modo de publicação, os seguintes arquivos são gerados.

```text
my_app/
├── .dockerignore
├── Dockerfile
└── docker-compose.yml
```

O Tutisella! não sobrescreve arquivos de configuração do Docker já existentes.

Por padrão, é selecionada uma imagem Docker compatível com a versão do Dart SDK utilizada. Se desejar, você pode definir a imagem base manualmente.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Se você não quiser que os arquivos do Docker sejam gerados automaticamente, pode definir o parâmetro `generateDocker` como `false`.

### FileUpload

O parâmetro `fileUpload` é usado para configurar o mecanismo interno de upload e entrega de arquivos do Tutisella!.

Como seu valor padrão é `null`, o sistema de upload de arquivos vem desativado inicialmente.

Esse parâmetro aceita um objeto `FileUpload`. O diretório de upload de arquivos e as regras de acesso são configurados por meio da classe correspondente.

[Ver código-fonte | FileUpload](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/file_upload_server.dart)

## 12. Como o Init funciona em segundo plano?

Quando chamamos o método `Tutisella().init()`, uma série de etapas de preparação é executada.

Podemos simplificar e representar esse processo da seguinte forma.

```text
main()
  │
  └── Tutisella().init()
          │
          ├── Definir o idioma do sistema
          ├── Validar os valores de configuração
          ├── Criar a fila de requisições
          ├── Preparar a configuração de SEO
          ├── Preparar os recursos estáticos
          ├── Iniciar o sistema de upload de arquivos
          ├── Gerar o identificador de compilação
          ├── Verificar dependências
          ├── Compilar o código do cliente para JavaScript
          ├── Gerar os arquivos de distribuição
          ├── Gerar páginas estáticas, se necessário
          ├── Preparar os manipuladores de requisições HTTP
          ├── Configurar o gerenciamento de sessão
          ├── Configurar a compressão Gzip
          └── Iniciar o servidor HTTP
```

Quando a inicialização é concluída com sucesso, a aplicação passa a atender na porta `8884`.

O Tutisella! também oferece um endereço interno de verificação de integridade para que você possa verificar se o servidor está em execução.

```text
http://localhost:8884/_tutisella/health
```

Se o servidor estiver em execução, uma requisição `GET` enviada para esse endereço retornará a seguinte resposta.

```text
OK
```

Esse endereço pode ser usado especialmente em verificações de saúde do Docker e em sistemas de monitoramento de servidor.

[Ver código-fonte | Algoritmo de inicialização do Tutisella!](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L24-L256)

## 13. Exemplo de configuração inicial

Vamos reunir parte dos recursos que aprendemos para criar uma configuração inicial para uma aplicação de biblioteca.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

Future<void> main() async {
  await Tutisella().init(
    pages,

    // Configuração geral
    systemLanguage: .trTR,
    isDebugMode: true,

    // SEO
    seo: const Seo(
      siteName: 'Minha Biblioteca',
      title: 'Minha Biblioteca',
      description: 'Minha coleção pessoal de livros.',
      language: 'tr',
      locale: 'tr_TR',
    ),

    // Manifest
    manifestData: {
      'name': 'Minha Biblioteca',
      'short_name': 'Biblioteca',
      'theme_color': '#171717',
    },

    // Gerenciamento de requisições
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: const Duration(seconds: 5),

    // Compressão
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,

    // Requisições HTTP
    handle: (request) async {
      if (request.url.path == 'api/status' &&
          request.method == 'GET') {
        return Server.reply({
          'online': true,
        });
      }

      return null;
    },

    // Logs do cliente
    onClientError: (error) {
      print('Erro do cliente: $error');
    },
    onClientLOG: (log) {
      print('Log do cliente: $log');
    },
  );
}
```

Você não precisa definir todos esses parâmetros em todas as aplicações. O Tutisella! fornece valores padrão para as opções não utilizadas.

Ao desenvolver uma aplicação pequena, você pode começar com os parâmetros `pages`, `isDebugMode` e `systemLanguage`, e aproveitar as demais opções de configuração à medida que as necessidades da aplicação crescerem.

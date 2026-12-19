# Publicação

Durante o desenvolvimento, você quer testar suas páginas rapidamente; na publicação, velocidade, segurança, compactação, proteção contra sobrecarga e portabilidade se tornam prioridade.

O Tutisella! separa os modos de desenvolvimento e produção por meio dos parâmetros de `Tutisella().init()`; ele mesmo prepara a compilação, a exportação estática, a compactação, a fila de requisições e os arquivos do Docker.

## 1. Modo de desenvolvimento e produção (isDebugMode)

Por padrão, `isDebugMode` tem o valor `false`. As principais diferenças entre os dois modos são:

| Recurso | `isDebugMode: true` | `isDebugMode: false` |
|---|---|---|
| Endereço de escuta | `127.0.0.1:8884` | `0.0.0.0:8884` |
| Compilação do cliente | Monitora alterações e recarrega ao vivo | Gera JS totalmente otimizado (`build/main.js`) |
| `robots.txt` | Bloqueia todo o rastreamento (`Disallow: /`) | Gerado de acordo com as regras de `Seo` |
| `/sitemap.xml` | Retorna `404` | Servido se `siteUrl` estiver definido |
| Cookies de `Session` | Funcionam sobre HTTP | Protegidos com `Secure` e `__Host-` |
| Geração do Docker | Não é feita | É feita se `generateDocker: true` |
| Exportação estática | Não é feita | Gera páginas com `exportStatic: true` |

> Se `TUTISELLA_CONTAINER=1` estiver definido como variável de ambiente, o Tutisella! entra automaticamente em modo de produção, mesmo que `isDebugMode: true` esteja escrito no código.

## 2. Exemplo de inicialização em produção

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: false,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'MeuApp',
      language: 'pt',
    ),
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: Duration(seconds: 5),
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,
    generateDocker: true,
  );
}
```

O servidor responde na porta `8884` em ambos os modos e oferece um endereço de verificação de saúde independente da fila: `GET /_tutisella/health` (resposta: `200 OK`).

## 3. Compilação e sharedFiles

No modo de produção, quando `Tutisella().init()` é iniciado, o código dentro de `app.dart` é compilado para JavaScript e gravado no arquivo `build/main.js`.

Antes da compilação, o Tutisella! realiza uma auditoria de dependências. Se você vincular um pacote exclusivo de servidor (como `dart:io`, `shelf` ou driver de banco de dados) às páginas do lado do cliente, a compilação será interrompida por segurança.

Se você tiver arquivos auxiliares que precisam ser compartilhados tanto pelo servidor quanto pelo cliente, deverá informá-los por meio de `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

Os caminhos são resolvidos a partir do diretório do arquivo de entrada. Com `bin/my_app.dart`, use `app/shared/models.dart` para o arquivo `bin/app/shared/models.dart`.

## 4. Exportação estática (build/static)

Para ambientes de hospedagem sem servidor (CDNs ou servidores de arquivos estáticos), você pode gerar suas páginas antecipadamente como HTML. Para isso, basta passar `exportStatic: true` nas páginas desejadas.

```dart
Page(
  path: '/about',
  exportStatic: true,
  seo: const Seo(
    title: 'Sobre Nós',
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Sobre Nós'),
  ],
)
```

No modo de produção (`isDebugMode: false`), ao iniciar o servidor, a pasta `build/static/` é criada automaticamente e nela são colocados:

- `index.html` para cada página selecionada (por exemplo, `/about/index.html`)
- `main.js`, `manifest.json`, `robots.txt`, `sitemap.xml`
- As pastas `assets/` e `/_tutisella/assets/`

### Restrições

- Rotas dinâmicas como `/docs/:id` não podem ser exportadas estaticamente.
- Endereços de página que comecem com `/assets` ou `/_tutisella` não podem ser exportados estaticamente.
- Em páginas estáticas, `handle`, `Session`, `Client.send()` e `FileUpload` baseados no servidor não funcionam; no entanto, as interações no navegador (`setState`, `State`, animações, `Navigator`) continuam funcionando.

Você pode enviar a pasta `build/static` gerada diretamente para qualquer serviço de hospedagem estática.

## 5. Publicação com Docker

Quando `isDebugMode: false` e `generateDocker: true` (padrão), o Tutisella! cria automaticamente na raiz do projeto os seguintes três arquivos:

- `.dockerignore`
- `Dockerfile`
- `docker-compose.yml`

> Se esses arquivos já existirem, o Tutisella! não os sobrescreve; suas próprias edições são preservadas.

O `Dockerfile` gerado automaticamente:
- Usa por padrão a imagem `dart:<sdk>-sdk` compatível com a versão do Dart SDK no sistema (você pode alterá-la com `dockerImage`, se quiser).
- Define a variável de ambiente `TUTISELLA_CONTAINER=1`.
- Executa a aplicação com o usuário não root `tutisella` e expõe a porta `8884`.

O `docker-compose.yml` gerado automaticamente:
- Define a porta `8884` pronta para ser exposta externamente (`expose`).
- Se você tiver usado `FileUpload`, conecta a pasta de uploads ao volume persistente `uploads` (`volume`).
- Realiza verificação de saúde automática pelo endereço `/_tutisella/health`.

```bash
docker compose up -d --build
```

Se você tiver seu próprio proxy reverso (Nginx, Caddy, etc.), pode redirecionar para a porta `8884` ou abri-la diretamente adicionando a linha `ports: ["8884:8884"]` no `docker-compose.yml`.

### Regras de imagem personalizada e diretório de upload

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Para a geração automática do Docker, seu arquivo de inicialização deve estar dentro da pasta do projeto. Além disso, o caminho de `FileUpload.directory` não deve estar dentro de pastas do sistema como `bin`, `lib`, `assets` ou `build`.

## 6. Compactação (Gzip)

O Tutisella! compacta as respostas automaticamente para reduzir o tráfego de rede e fazer com que as páginas abram mais rápido.

| Parâmetro | Padrão | Descrição |
|---|---|---|
| `gzipEnabled` | `true` | Ativa ou desativa a compactação. |
| `gzipLevel` | `6` | Nível de compactação. |
| `gzipMinSize` | `1024` | Respostas menores que este tamanho em bytes não são compactadas. |

Por motivos de segurança e compatibilidade, respostas que contenham os cabeçalhos `cookie`, `set-cookie`, `authorization` ou `range`, bem como requisições `HEAD`, não são compactadas.

## 7. Fila de requisições

Para evitar que o servidor caia durante picos repentinos de tráfego, as requisições recebidas passam por uma camada de fila.

| Parâmetro | Padrão | Descrição |
|---|---|---|
| `maxConcurrentRequests` | `100` | Número máximo de requisições processadas simultaneamente. |
| `maxQueuedRequests` | `1000` | Número máximo de requisições que podem aguardar na fila. |
| `requestQueueTimeout` | `5 segundos` | Tempo máximo que uma requisição aguarda na fila. |

Se a fila encher ou o tempo de espera for excedido, o código de status `503` e o cabeçalho `Retry-After: 1` são enviados ao cliente. Se um desses três valores for fornecido de forma inválida (como `maxConcurrentRequests < 1`), o servidor não inicia.

## 8. Lista de verificação antes de publicar

- Defina o valor de `isDebugMode` como `false` (ou use `TUTISELLA_CONTAINER=1`).
- Defina uma `siteUrl` válida dentro do `Seo` global.
- Se estiver usando `FileUpload`, revise `origin` e os controles de acesso (`onAuthorize`, `onApprove`, `onAccess`).
- Coloque a aplicação atrás de um proxy reverso que forneça HTTPS (especialmente para os cookies de `Session` e `__Host-`).

## 9. Erros frequentes

**Iniciei o servidor, mas não consigo acessá-lo de fora.**
O parâmetro `isDebugMode: true` pode ter ficado ativado. No modo de desenvolvimento, o servidor escuta apenas em `127.0.0.1`. Para produção, defina `isDebugMode: false`.

**Fiz alterações nos arquivos do Docker; eles serão redefinidos ao reiniciar?**
Não. O `DeploymentFiles` cria o arquivo apenas se ele não existir. Ele não toca nos arquivos `.dockerignore`, `Dockerfile` ou `docker-compose.yml` existentes.

**A pasta `build/static` não foi criada.**
Certifique-se de que `isDebugMode: false` está definido e de que você passou `exportStatic: true` em pelo menos uma página.

**Estou recebendo erro de dependência ao compilar `app.dart`.**
Algum arquivo ou pacote pertencente ao servidor vazou para o lado do cliente. Mantenha o código exclusivo de servidor em um arquivo separado e adicione os modelos de dados compartilhados à lista `sharedFiles`.

## Resumo

| Necessidade | Use |
|---|---|
| Mudar para o modo de produção | `isDebugMode: false` |
| Incluir arquivos compartilhados na compilação | `sharedFiles: [...]` |
| Gerar saída HTML estática | `exportStatic: true` na página |
| Gerar arquivos do Docker | `generateDocker: true`, `dockerImage` |
| Compactação de respostas | `gzipEnabled`, `gzipLevel`, `gzipMinSize` |
| Proteção contra tráfego e carga | `maxConcurrentRequests`, `maxQueuedRequests`, `requestQueueTimeout` |
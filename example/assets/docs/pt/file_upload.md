# Upload de Arquivos

Receber uma imagem, documento ou outro arquivo do dispositivo de um usuário e armazená-lo no servidor exige atenção à segurança. O tamanho do arquivo, a extensão, quem pode enviar e quem pode baixar devem ser sempre verificados.

O Tutisella! divide o processo de upload de arquivos em duas partes.

| Parte | Onde executa? | O que faz? |
|---|---|---|
| `FileUpload` | Servidor | Aplica regras, verifica permissões e armazena os arquivos em disco. |
| `pickFile()` | Cliente (navegador) | Permite que o usuário selecione um arquivo, envia para o servidor e retorna o endereço do arquivo. |

> Se você quiser apenas ler o arquivo na memória do navegador sem enviá-lo ao servidor, use as funções `showFilePicker`, `showFilesPicker` e `showImagePicker` na seção [Seletores](/docs/pickers).

## 1. Configurando o FileUpload no servidor

Para ativar o upload de arquivos, você precisa passar um objeto `FileUpload` dentro de `Tutisella().init()`.

```dart
import 'package:tutisella/tutisella.dart';

void main(List<String> arguments) {
  final uploads = FileUpload(
    directory: '.uploads',
    allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    maxFileSize: 5 * 1024 * 1024,
    onAuthorize: (request) {
      return true;
    },
    onApprove: (request, file) {
      return UploadApproval(
        access: .public,
        data: {'uploadedBy': 'guest'},
      );
    },
  );

  Tutisella().init(
    pages,
    fileUpload: uploads,
  );
}
```

Quando o servidor é iniciado, `uploads` é preparado automaticamente, expondo o endereço `POST /_tutisella/upload` para upload e o endereço `GET /_tutisella/files/<id>` para download.

> `FileUpload` deve estar apenas no código do servidor (`main`). Ele não deve ser colocado no código do cliente onde as páginas e os eventos são escritos.

### Parâmetros de FileUpload

| Parâmetro | Padrão | Descrição |
|---|---|---|
| `onAuthorize` | obrigatório | Define se o upload é permitido assim que a requisição chega. |
| `onApprove` | obrigatório | Aprova ou rejeita o salvamento permanente após o arquivo ser lido temporariamente. |
| `onAccess` | `null` | Verificação de permissão de download para arquivos condicionais (`conditional`). |
| `directory` | `'.uploads'` | Pasta onde os arquivos serão armazenados. |
| `origin` | `null` | Endereço de origem esperado (`https://ornek.com`). Se vazio, a origem da requisição é usada. |
| `maxFileSize` | 20 MB | Tamanho máximo em bytes de um único arquivo. |
| `maxTotalSize` | 1 GB | Limite total em bytes de todos os arquivos enviados. |
| `maxFiles` | `10000` | Número máximo de arquivos que podem ser armazenados. |
| `maxConcurrentUploads` | `4` | Número máximo de uploads que podem ser processados ao mesmo tempo. |
| `uploadTimeout` | 120 segundos | Tempo limite para a requisição de upload. |
| `allowedExtensions` | `[]` | Extensões permitidas. Se vazio, todas as extensões não bloqueadas são aceitas. |
| `blockedExtensions` | `FileRules.defaultBlocked` | Lista de extensões proibidas. |

O caminho de `directory` não pode estar dentro ou acima de `assets` ou de pastas de arquivos públicos. Se houver conflito, o servidor não iniciará.

## 2. Fluxo de segurança em três etapas

Cada upload e acesso passa por três verificações.

### 1) onAuthorize

Executa no momento em que o navegador envia a requisição de upload, antes que o corpo do arquivo seja lido. Você pode fazer a verificação de sessão, cookie ou cabeçalho aqui. Se você retornar `false`, a requisição é rejeitada imediatamente com `403`.

```dart
onAuthorize: (request) {
  final token = request.headers['authorization'];
  return token != null && token.isNotEmpty;
},
```

### 2) onApprove

Executa após o arquivo ser colocado na área temporária. Você recebe um objeto `UploadCandidate`.

| Membro | Tipo | Descrição |
|---|---|---|
| `name` | `String` | Nome do arquivo. |
| `size` | `int` | Tamanho do arquivo em bytes. |
| `mimeType` | `String` | Tipo detectado a partir do conteúdo do arquivo. |
| `extension` | `String` | Extensão em letras minúsculas. |
| `read()` | `Stream<List<int>>` | Lê o conteúdo do arquivo como um fluxo. |

Retorne `UploadApproval` para aprovar ou `null` para rejeitar.

```dart
onApprove: (request, file) {
  if (!file.mimeType.startsWith('image/')) {
    return null;
  }
  return UploadApproval(
    access: .conditional,
    data: {'originalName': file.name},
  );
},
```

O mapa `data` dentro de `UploadApproval` é armazenado como metadados junto ao arquivo.

### 3) onAccess

Faz o controle de acesso quando um arquivo é baixado ou exibido.

`UploadApproval` oferece dois modos de acesso:

| Acesso | Comportamento |
|---|---|
| `FileAccess.public` | Qualquer pessoa que conheça o endereço do arquivo pode acessá-lo. |
| `FileAccess.conditional` | É o modo padrão. Durante o download, `onAccess` é chamado. |

> `UploadApproval` usa `FileAccess.conditional` por padrão. Se você quiser que o arquivo seja diretamente público, especifique `access: .public`; caso contrário, defina `onAccess` obrigatoriamente. Se `onAccess` não for definido, o acesso aos arquivos condicionais será negado.

```dart
onAccess: (request, file) {
  return file.data['owner'] == 'ali';
},
```

## 3. Regras de arquivos (FileRules)

`FileRules` fornece proteção integrada para nomes e extensões de arquivos.

- A lista `FileRules.defaultBlocked` bloqueia por padrão arquivos executáveis e de pacotes (`exe`, `apk`, `msi`, `bat`, `sh`, `ps1`, `jar`, `dll`, etc.).
- O nome do arquivo não pode ser vazio, não pode exceder 200 caracteres, não pode terminar com ponto e não pode conter `/` ou `\`.
- O Tutisella! também rejeita arquivos executáveis disfarçados verificando os primeiros bytes do conteúdo do arquivo.
- Para imagens (`png`, `jpeg`, `gif`, `webp`), ele determina por conta própria o tipo de conteúdo real a partir dos bytes do arquivo.

## 4. Usando pickFile() no cliente

Para o usuário selecionar um arquivo no navegador e enviá-lo ao servidor, `pickFile()` é chamado.

```dart
String? uploadedUrl;

Page(
  path: '/',
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .button(
          text: 'Enviar Imagem',
          onClick: (details) async {
            final url = await pickFile(
              allowedExtensions: ['png', 'jpg', 'webp'],
              maxFileSize: 5 * 1024 * 1024,
            );
            if (url == null) {
              showErrorToast('Não foi possível enviar o arquivo.');
              return;
            }
            uploadedUrl = url;
            setState();
          },
        ),
        if (uploadedUrl != null)
          .image(uploadedUrl!, width: 240),
      ],
    ),
  ],
)
```

Quando o upload é bem-sucedido, `pickFile()` retorna um endereço no formato `/_tutisella/files/<32-karakter-kimlik>`. Se o usuário cancelar a seleção, se não atender às regras ou se o servidor rejeitar, ele retorna `null`.

### Parâmetros de pickFile

| Parâmetro | Padrão | Descrição |
|---|---|---|
| `allowedExtensions` | `[]` | Extensões permitidas no seletor de arquivos. |
| `blockedExtensions` | `FileRules.defaultBlocked` | Extensões que não podem ser selecionadas. |
| `maxFileSize` | `null` | Limite máximo em bytes no lado do cliente. |
| `timeout` | 150 segundos | Tempo limite da requisição de upload. |

As verificações `allowedExtensions` e `maxFileSize` no lado do cliente fornecem feedback rápido ao usuário. O limite real de segurança são sempre as configurações de `FileUpload` no servidor.

## 5. Gerenciando arquivos enviados no servidor

Por meio do objeto `FileUpload`, você pode ler, criar ou excluir os arquivos salvos no servidor.

```dart
final file = uploads.get(url);
if (file != null) {
  print('${file.name} - ${file.size} bytes');
}
```

### Propriedades de UploadedFile

| Membro | Tipo | Descrição |
|---|---|---|
| `id` | `String` | Identificador único de 32 caracteres. |
| `url` | `String` | Endereço de acesso `/_tutisella/files/<id>`. |
| `name` | `String` | Nome original do arquivo. |
| `extension` | `String` | Extensão em letras minúsculas. |
| `size` | `int` | Tamanho em bytes. |
| `mimeType` | `String` | Tipo de conteúdo verificado. |
| `createdAt` | `DateTime` | Momento do upload. |
| `access` | `FileAccess` | Tipo de acesso (`public` ou `conditional`). |
| `data` | `Map<String, dynamic>` | Metadados salvos dentro de `onApprove`. |

### Métodos de gerenciamento

Vários métodos aceitam tanto o `id` isolado quanto a `url` completa (`/ _tutisella/files/<id>`).

| Método | Descrição |
|---|---|
| `get(idOrUrl)` | Retorna as informações do `UploadedFile` salvo. |
| `getAll()` | Retorna a lista de todos os arquivos. |
| `exists(idOrUrl)` | Verifica se o arquivo existe. |
| `getSize(idOrUrl)` | Retorna o tamanho em bytes de um único arquivo. |
| `getTotalSize()` | Retorna o espaço total utilizado em bytes. |
| `getCount()` | Retorna o número de arquivos salvos. |
| `openRead(idOrUrl)` | Abre o conteúdo do arquivo como `Stream<List<int>>`. |
| `create(name:, bytes:, approval:)` | Salva um novo arquivo diretamente de dentro do servidor. |
| `remove(idOrUrl)` | Exclui o arquivo do disco e dos registros. |
| `removeWhere(condition)` | Exclui os arquivos que atendem à condição e retorna a quantidade excluída. |
| `removeAll()` | Exclui todos os arquivos enviados. |

Por exemplo, para limpar arquivos com mais de 30 dias:

```dart
final sinir = DateTime.now().subtract(Duration(days: 30));
await uploads.removeWhere((file) => file.createdAt.isBefore(sinir));
```

## 6. Erros comuns

**O arquivo foi enviado, mas recebo `403` ao acessar a imagem ou o endereço.**
`UploadApproval()` usa `access: .conditional` por padrão. Se você quiser que o arquivo seja público, passe `access: .public`; se for restrito, defina `onAccess` dentro de `FileUpload`.

**Selecionei um arquivo com `pickFile()`, mas retornou `null`.**
Pode ser por um dos seguintes motivos:
- O usuário cancelou a janela do arquivo.
- A extensão está fora de `allowedExtensions` ou dentro de `blockedExtensions`.
- O tamanho excedeu o limite de `maxFileSize`.
- `fileUpload` não foi definido no servidor ou `onAuthorize` / `onApprove` rejeitou.

**Passei `allowedExtensions` e `blockedExtensions` ao mesmo tempo e o seletor não abriu.**
Se todas as extensões permitidas também estiverem na lista de bloqueadas, não sobra nenhum tipo para selecionar e `pickFile()` retorna `null` imediatamente.

**Coloquei a pasta `.uploads` dentro de `assets/` e o servidor não iniciou.**
Por questões de segurança, o diretório de upload não pode entrar em conflito com a pasta pública `assets`. Use um nome de pasta separado como `.uploads`.

## Resumo

| Necessidade | Use |
|---|---|
| Ativar o sistema de upload no servidor | `Tutisella().init(pages, fileUpload: FileUpload(...))` |
| Definir quem pode fazer upload | `onAuthorize` |
| Inspecionar o arquivo e escolher o tipo de acesso | `onApprove` e `UploadApproval` |
| Conceder permissão de download condicional | `onAccess` |
| Selecionar e enviar um arquivo pelo navegador | `pickFile()` |
| Ler arquivos apenas no navegador | `showFilePicker()`, `showImagePicker()` |
| Ler ou excluir arquivos salvos | `get`, `openRead`, `remove`, `removeWhere` |
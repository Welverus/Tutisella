# Segurança e Isolamento

O maior risco de escrever código de servidor e de cliente em Dart dentro do mesmo projeto é que chaves secretas do servidor, drivers de banco de dados ou lógicas administrativas acabem misturados ao arquivo JavaScript do cliente.

O Tutisella! não deixa esse vazamento ao acaso. Antes de iniciar a aplicação, ele analisa estaticamente toda a árvore de dependências e cancela a compilação quando encontra uma interseção perigosa.

## 1. Como funciona a auditoria de dependências?

Quando `Tutisella().init(...)` é executado, o compilador gera duas árvores de dependências separadas:

1. **Árvore do servidor:** Começa no arquivo de entrada principal (`main`) e varre todas as importações do servidor, exceto `app.dart`.
2. **Árvore do cliente:** Varre os arquivos alcançáveis a partir do arquivo `app.dart`, que será compilado para o navegador, e de todas as suas importações.

Se houver interseção de um arquivo entre essas duas árvores ou se uma biblioteca Dart proibida for usada no lado do cliente, um erro `[SECURITY]` é exibido no console e o servidor não é iniciado.

### Principais bibliotecas proibidas no cliente

Bibliotecas do SDK que não podem ser executadas no ambiente do navegador ou que ultrapassam a fronteira de segurança são bloqueadas:

- `dart:io` (sistema de arquivos, sockets, variáveis de ambiente)
- `dart:isolate` e `dart:ffi`
- `shelf`, `shelf_static` e drivers de banco de dados escritos apenas para o servidor

```text
SERVER: bin/my_app.dart -> bin/server/db.dart
CLIENT: bin/app.dart -> bin/server/db.dart
[SECURITY] Arquivo conflitante: .../bin/server/db.dart
[SECURITY] Falha na auditoria de segurança. Compilação cancelada.
```

## 2. Arquivos conflitantes e `sharedFiles`

Em alguns casos, tanto o servidor quanto o cliente podem precisar usar o mesmo arquivo de dados puros (por exemplo, uma lista de códigos de idioma suportados ou um arquivo `enum` fixo).

Se um arquivo assim for importado em ambos os lados, a auditoria de dependências o rejeitará por padrão. Para informar que o arquivo é realmente um recurso compartilhado seguro, você pode usar o parâmetro `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'constants/langs.dart',
  ],
);
```

O caminho de arquivo escrito em `sharedFiles` é resolvido em relação ao arquivo de entrada.

> Adicione à lista `sharedFiles` apenas constantes puras, modelos ou classes auxiliares. Não coloque nesta lista nenhum arquivo que contenha `dart:io` ou guarde informações secretas.

Além disso, durante a compilação, verifica-se novamente com a etapa `verifyUnchanged` que os arquivos analisados não foram alterados no disco; se o caminho ou o conteúdo do arquivo mudar no momento da compilação, a operação é cancelada.

## 3. Segurança do sistema de arquivos e de caminhos

### Proteção de `Assets.readFile`

`Assets.readFile` e `Assets.readJson` só podem ler arquivos dentro da pasta `assets/` na raiz do projeto.

- Caminhos que contêm os caracteres `..`, `.`, `\` ou `:` são rejeitados imediatamente.
- No servidor, após a resolução dos links simbólicos, verifica-se novamente se o caminho real do arquivo permanece dentro do diretório `assets/`.

### Proteção de `FileUpload`

Ao aceitar arquivos do usuário, arquivos executáveis perigosos são bloqueados por padrão (extensões como `apk`, `exe`, `sh`, `bat`, `dll`, `jar` e semelhantes).

Além disso, não é permitido que a pasta de upload entre em conflito com diretórios públicos ou sensíveis como `assets/`, `bin/` ou `build/`; se houver conflito, o servidor não inicia.

## 4. Proteções de rede, sessão e injeção

O Tutisella! já vem com medidas padrão contra ataques web comuns:

| Camada | Proteção aplicada |
|---|---|
| `Session` | `HttpOnly`, `SameSite=Lax`, `Secure` em produção e prefixo `__Host-tutisella-`. |
| `Client.send` e `Server.read` | Obrigatoriedade de `same-origin`, validação de `X-Tutisella-Request: 1`, limites de tamanho e de tempo. |
| HTML e `Import` | Escapes HTML específicos (`HtmlEscape`) e codificação segura de texto CSS. |
| Limite de taxa de log | O endpoint `/_tutisella/log` limita a quantidade de logs por segundo por navegador. |

## 5. Erros comuns

**Estou recebendo o erro `[SECURITY] Biblioteca proibida no cliente: dart:io`.**
`app.dart` ou um arquivo de página/esquema importado por ele está usando `dart:io` direta ou indiretamente. Siga a cadeia de importação impressa no console e mova o código do servidor para a pasta `server/`.

**Recebi o erro `[SECURITY] Arquivo conflitante`, mas não há código de servidor dentro do arquivo.**
Se você tiver um arquivo de constantes usado por ambos os lados, adicione-o à lista `Tutisella().init(..., sharedFiles: ['dosya_yolu.dart'])`.

**Se eu colocar minha chave de API secreta dentro de `if (!Page.info.isBrowser)` em `app.dart`, ela fica oculta?**
Não. Todo o código dentro de `app.dart` é compilado para dentro de `main.js` e pode ser lido por qualquer pessoa que abra o navegador. Mantenha chaves secretas apenas em `my_app.dart` e na pasta `server/`.

**Defini `assets/uploads` como pasta de upload, mas o servidor não abriu.**
`assets/` é uma pasta estática diretamente aberta para fora. Para proteger os arquivos enviados pelos usuários, defina uma pasta separada na raiz do projeto, como `uploads`.

## Resumo

| Necessidade | Solução |
|---|---|
| Separar código de servidor e de cliente | Manter o código do servidor em `server/` e a interface em `app/` |
| Compartilhar constantes comuns seguras | `Tutisella().init(..., sharedFiles: ['...'])` |
| Proteger chaves secretas | Usar apenas em `handle` ou em serviços do servidor |
| Garantir segurança no upload | Definir diretório de upload separado e regras de extensão com `FileUpload` |
| Proteger endpoints JSON | Usar `Client.send` e `Server.read` |

# Erros Frequentes

Muitos dos erros encontrados durante o desenvolvimento decorrem da separação entre servidor e cliente no Tutisella! e de seu modelo de execução reativo. Nesta página, você encontra as mensagens de erro mais comuns e suas soluções organizadas por tópico.

## 1. Erros de compilação e segurança

### `Você deve definir suas páginas dentro de app.dart.`

O compilador procura um arquivo `app.dart` ao lado do seu arquivo de entrada (como `bin/example.dart`) e uma função `pages()` dentro dele. Coloque o arquivo `app.dart` na mesma pasta que o seu arquivo de entrada e exporte a função `List<Page> pages()`.

### `[SECURITY] Arquivo conflitante` e `Falha na verificação de segurança`

Isso significa que o mesmo arquivo foi importado tanto pelo servidor (`main`) quanto pelo cliente (`app.dart`). O Tutisella! interrompe a compilação para evitar que informações confidenciais do servidor vazem para o navegador.

- Se o arquivo for usado apenas no servidor, remova a importação de `app.dart` ou das páginas.
- Se o arquivo for um modelo de dados ou auxiliar usado em ambos os lados, adicione-o à lista `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

Os caminhos são resolvidos a partir do diretório do arquivo de entrada. Com `bin/my_app.dart`, use `app/shared/models.dart` para o arquivo `bin/app/shared/models.dart`.

### Erro de `dart:io` ou `shelf` no lado do cliente

O `app.dart` e as páginas são compilados para JavaScript. Não é possível usar `dart:io`, `shelf`, `File` ou `FileUpload` nesses arquivos. Mova as operações de servidor para dentro de `handle` e chame-as a partir do navegador com `Client.send(...)`.

## 2. Erros de estado e interface

### O contador não incrementa ou a variável não atualiza

Você definiu a variável de estado dentro da função `builder`. A cada chamada de `setState()`, o `builder` é executado do zero e a variável é reiniciada. Mova a variável para fora de `builder`.

### A variável mudou, mas a tela não atualizou

Você esqueceu de chamar `setState()` após a alteração. Apenas atualizar a variável não atualiza a tela.

### `State('id')` não faz nada

- Você pode não ter passado o parâmetro `id` para o bloco.
- O `id` informado pode estar escrito errado ou o bloco pode não estar na página no momento. Verifique com `State('id').exists()`.

### Chamei `setState()`, mas o texto que alterei com `State` não volta ao original

As alterações feitas via `State` são persistentes e têm precedência sobre a saída de `builder`. Chame `State('id').reset()` para retornar o bloco ao seu estado inicial.

### A página congela ou o navegador trava

Você chamou `setState()` diretamente dentro de `builder`. Isso inicia um loop infinito de redesenho. `setState()` só deve ser chamado após cliques de botão, eventos de entrada ou operações assíncronas dentro de `pageStarted`.

### Ao enviar o formulário, a página inteira é recarregada

Você esqueceu de adicionar `details.preventDefault()` na primeira linha do manipulador `onSubmit` dentro de `.form`.

## 3. Erros de servidor, requisição e navegação

### `getPage só pode ser usado dentro de handle.`

O `Server.getPage(...)` só pode ser chamado de dentro de `Tutisella().init(..., handle: (request) { ... })`.

### `O caminho da requisição e da página não coincidem.` (`400`)

Ao chamar `Server.getPage('/baska-yol')` dentro de `handle`, esse caminho deve coincidir com o endereço da requisição recebida. Para redirecionar para outro endereço, use `Navigator.goPage('/baska-yol')` no navegador ou um redirecionamento HTTP (`Response.found(...)`).

### `[NAVIGATOR] Navigator só pode ser usado no navegador.`

Você chamou métodos como `Navigator.goPage` ou `Navigator.backPage` no código do servidor ou durante a execução de `builder`. Use-os apenas dentro de eventos de clique ou em `pageStarted`.

### `As versões da página e do JavaScript não coincidem.`

Uma página HTML antiga que ficou aberta no navegador está em conflito com o novo `main.js` compilado. Faça uma atualização forçada no navegador (`Ctrl + Shift + R`).

## 4. Erros de sessão e armazenamento

### `Session.setSession` não grava no navegador

Por motivos de segurança, `Session.setSession` e `Session.removeSession` funcionam apenas em requisições `POST`, `PUT`, `PATCH` e `DELETE`. A sessão não é gravada ao abrir uma página com `GET`. Envie uma requisição `POST` a partir do cliente com `Client.send(...)` e grave dentro de `handle`.

### `Session.getSession` sempre retorna `null` no navegador

Os cookies de `Session` são marcados como `HttpOnly`; o código no navegador não consegue ler esse cookie. Leia o valor no servidor dentro de `handle` e envie para a página com `Server.getPage(..., data: ...)`.

### `TutisellaDB` retorna vazio no servidor e exibe um aviso

O `TutisellaDB` usa o banco de dados `IndexedDB` do navegador e não funciona no servidor. Leia os dados dentro de `pageStarted` e reflita na tela com `setState()`.

## 5. Upload de arquivos e recursos

### Recebo `403` ao acessar um arquivo enviado

O `UploadApproval()` usa `FileAccess.conditional` por padrão. Se o arquivo deve ser público, passe `UploadApproval(access: .public)`; se for condicional, adicione a função `onAccess` dentro de `FileUpload`.

### `pickFile()` ou `showFilePicker()` retornou `null`

- O usuário pode ter cancelado a janela.
- A extensão do arquivo está fora de `allowedExtensions` ou está em `FileRules.defaultBlocked`.
- O tamanho do arquivo ultrapassou o limite de `maxFileSize`.
- `FileUpload` não está definido no servidor, ou `onAuthorize` / `onApprove` rejeitou.

### `O diretório de upload conflita com os diretórios de arquivos públicos.`

Você informou `assets` ou uma pasta dentro de `assets` como `FileUpload.directory`. Use um nome de pasta separado, como `.uploads`.

### `Assets.read` ou o arquivo de imagem não foi encontrado

Os arquivos estáticos do projeto devem ficar na pasta `assets/` na raiz do projeto. Ao usar na página, informe `Assets.get('images/logo.png')` sem o prefixo `assets/` ou passe diretamente o caminho `/assets/...`.

## 6. SEO, exportação estática e publicação

### `/sitemap.xml` retorna `404`

`isDebugMode: true` está ativado ou uma `siteUrl` válida (`https://...`) não foi definida no `Seo` global.

### `robots.txt` sempre contém `Disallow: /`

Quando `isDebugMode: true`, os mecanismos de busca são bloqueados automaticamente. Defina `isDebugMode: false` em produção.

### `build/static` não foi gerado

`isDebugMode: false` deve estar definido e `exportStatic: true` deve estar configurado nas páginas a serem exportadas. Rotas dinâmicas (`/docs/:id`) não podem ser exportadas estaticamente.

### Não é possível acessar o servidor pela rede ou de outro dispositivo

Quando `isDebugMode: true`, o servidor escuta apenas em `127.0.0.1`. Use `isDebugMode: false` para acesso externo.

## Resumo

| Sintoma | Primeiro lugar para verificar |
|---|---|
| Compilação interrompida (`SECURITY`) | Vazamento de arquivo do servidor para o cliente e `sharedFiles` |
| Interface não atualiza | Variável fora de `builder` e `setState()` |
| `Session` não é gravada | Requisição `POST` e `Client.send()` |
| `403` no arquivo | `FileAccess.public` ou `onAccess` |
| Problema de sitemap e publicação | `isDebugMode: false` e `Seo.siteUrl` |

# Sessão e Armazenamento

Os dados mantidos em variáveis são perdidos quando a página é totalmente recarregada. Para preservar o estado de login do usuário, guardar o carrinho de compras ou lembrar a preferência de tema, você precisa de armazenamento persistente.

O Tutisella! oferece dois sistemas distintos para isso.

| Sistema | Onde funciona? | Para que serve? |
|---|---|---|
| `Session` | Servidor | Informações de login, chave de sessão e dados seguros específicos do usuário. |
| `TutisellaDB` | Cliente (navegador) | Preferências, cache, rascunhos e dados que devem permanecer no navegador. |

## 1. Session no lado do servidor

O `Session` funciona por meio de cookies HTTP (`Cookie`). Os dados são armazenados com as proteções `HttpOnly` e `SameSite=Lax`; ou seja, o código JavaScript no navegador não consegue acessar esses valores.

### Operações básicas

```dart
Session.setSession('user', 'ali', duration: Duration(days: 7));
final user = Session.getSession('user');
Session.removeSession('user');
```

| Método | Retorno | Descrição |
|---|---|---|
| `Session.isAvailable` | `bool` | Estamos atualmente dentro de uma requisição de servidor válida? |
| `Session.getSession(key)` | `String?` | Lê o valor da sessão. Retorna `null` se não existir. |
| `Session.setSession(key, value, {duration})` | `bool` | Grava o valor da sessão. Retorna `true` se for bem-sucedido. |
| `Session.removeSession(key)` | `bool` | Remove o valor da sessão. Retorna `true` se for bem-sucedido. |

Se `duration` não for informado, a sessão permanece válida até o usuário fechar o navegador. Se for informado, deve ser de pelo menos 1 segundo.

### Regras importantes de segurança

O `Session` aplica regras rígidas para evitar o uso incorreto.

- **A gravação e a remoção funcionam apenas em requisições `POST`, `PUT`, `PATCH` e `DELETE`.** Se você chamar `setSession` ou `removeSession` em requisições `GET`, como na abertura de uma página, a operação é rejeitada e retorna `false`.
- **A leitura (`getSession`) funciona em todas as requisições.** Durante uma requisição de página, você pode chamar `getSession` dentro de `handle` e repassar o resultado para a página com `Server.getPage(..., data: ...)`.
- **É feita a verificação de mesma origem.** Não é permitido que requisições vindas de outro site alterem a sessão.
- **Regras para a chave:** A chave pode conter apenas letras, números, `_` e `-`, e deve ter entre 1 e 100 caracteres.
- **Limite de tamanho:** O cookie gerado pode ter no máximo 4096 bytes. Mantenha dados grandes no banco de dados do servidor, e não no cookie; armazene apenas uma chave de sessão no cookie.
- **Ambiente de produção:** Quando `isDebugMode: false`, os cookies são enviados com `Secure` e o prefixo `__Host-tutisella-` (válido em conexões HTTPS). No modo de desenvolvimento (`isDebugMode: true`), a exigência de `Secure` é removida para que funcione localmente em `http://localhost`.

### Exemplo: Fluxo de login

Exemplo de abertura, leitura e encerramento de sessão dentro de `handle` no servidor:

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/login') {
      final body = await Server.read(request);
      if (body == null) {
        return Server.reply({'ok': false}, statusCode: 400);
      }
      if (body['user'] == 'ali' && body['pass'] == '1234') {
        final saved = Session.setSession('user', 'ali', duration: Duration(days: 7));
        if (!saved) {
          return Server.reply({'ok': false}, statusCode: 403);
        }
        return Server.reply({'ok': true});
      }
      return Server.reply({'ok': false}, statusCode: 401);
    }
    if (path == '/api/logout') {
      if (request.method != 'POST') {
        return Server.reply({'ok': false}, statusCode: 405);
      }
      final removed = Session.removeSession('user');
      if (!removed) {
        return Server.reply({'ok': false}, statusCode: 403);
      }
      return Server.reply({'ok': true});
    }
    if (path == '/profile') {
      final user = Session.getSession('user');
      if (user == null) {
        return Server.getPage('/login');
      }
      return Server.getPage('/profile', data: {'user': user});
    }
    return null;
  },
);
```

Os resultados de `setSession` e `removeSession` são verificados. Operações rejeitadas retornam `403` com `ok: false`; uma resposta de sucesso só é enviada quando a operação retorna `true`.

No cliente, uma requisição `POST` é enviada ao servidor a partir do botão de login com `Client.send`.

```dart
.button(
  text: 'Entrar',
  onClick: (details) async {
    final result = await Client.send('/api/login', {
      'user': 'ali',
      'pass': '1234',
    });
    if (result != null && result['ok'] == true) {
      await Navigator.goPage('/profile');
    } else {
      showErrorToast('Falha no login.');
    }
  },
)
```

> O cabeçalho de cache das respostas que usam `Session` é definido automaticamente como `private, no-store`. Assim, a página privada de um usuário nunca é servida a outro a partir do cache.

> Faça a validação de segurança sempre no servidor. Mantenha o valor do cookie significativo apenas em conjunto com o seu mecanismo de autenticação.

## 2. TutisellaDB no lado do navegador

O `TutisellaDB` é uma ferramenta de armazenamento persistente que funciona sobre o banco de dados `IndexedDB` integrado do navegador. Mesmo que a página seja recarregada ou que o navegador seja fechado e aberto novamente, os dados permanecem no dispositivo do usuário.

### Inicialização e lógica de caixas

Os dados são organizados em duas camadas: `box` (caixa) e `tag` (etiqueta).

```dart
final db = TutisellaDB('my_app');
```

Se nenhum nome de banco de dados for informado, `'default'` é usado por padrão. Como todas as operações são assíncronas, elas são aguardadas com `await`.

### Gravação e leitura de dados

```dart
await db.add(
  box: 'settings',
  tag: 'theme',
  value: 'dark',
);

final theme = await db.get(
  box: 'settings',
  tag: 'theme',
);
```

Como `value`, você pode armazenar todos os tipos básicos conversíveis para JSON (`String`, `int`, `double`, `bool`, `List`, `Map`). Se você chamar `add` novamente com os mesmos `box` e `tag`, o valor anterior será sobrescrito.

### Todos os métodos

| Método | Retorno | Descrição |
|---|---|---|
| `add(box:, tag:, value:)` | `Future<void>` | Adiciona ou atualiza um registro. |
| `get(box:, tag:)` | `Future<dynamic>` | Lê um único registro. Retorna `null` se não existir. |
| `getBox(box:)` | `Future<Map<String, dynamic>>` | Retorna todas as etiquetas e valores da caixa. |
| `contains(box:, tag:)` | `Future<bool>` | Verifica se uma determinada etiqueta existe na caixa. |
| `existsBox(box:)` | `Future<bool>` | Verifica se existe pelo menos um registro na caixa. |
| `remove(box:, tag:)` | `Future<void>` | Remove um único registro da caixa. |
| `removeBox(box:)` | `Future<void>` | Remove uma caixa inteira. |
| `clear()` | `Future<void>` | Limpa todos os dados do banco de dados. |

### Exemplo: Lembrar a preferência de tema

```dart
final db = TutisellaDB('app');
String activeMode = 'dark';

Page(
  path: '/',
  pageStarted: () async {
    final saved = await db.get(box: 'prefs', tag: 'mode');
    if (saved is String) {
      activeMode = saved;
      setState();
    }
  },
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .p('Modo ativo: $activeMode'),
        .button(
          text: 'Alternar Modo',
          onClick: (details) async {
            activeMode = activeMode == 'dark' ? 'light' : 'dark';
            await db.add(box: 'prefs', tag: 'mode', value: activeMode);
            setState();
          },
        ),
      ],
    ),
  ],
)
```

## 3. Separação entre servidor e cliente

Os dois sistemas operam em ambientes opostos.

| Chamada | No servidor | No cliente |
|---|---|---|
| Leitura de `Session` | Lê a partir do cookie. | Retorna `null`. |
| Gravação ou remoção de `Session` | Grava na requisição `POST/PUT/PATCH/DELETE`. | Registra um aviso no log e retorna `false`. |
| Métodos de `TutisellaDB` | Registra um aviso no log e retorna um valor vazio. | Funciona sobre o `IndexedDB` do navegador. |

Por isso, use as chamadas de `Session` dentro de `handle` (ou em código específico do servidor) e as chamadas de `TutisellaDB` em funções de evento ou dentro de `pageStarted`.

## 4. Erros comuns

**Chamei `Session.setSession` dentro de `handle`, mas não foi gravado no navegador.**
Você pode estar tentando gravar dentro de uma requisição `GET`, como na navegação de página. A gravação e a remoção só são permitidas em requisições `POST`, `PUT`, `PATCH` ou `DELETE`. Envie uma requisição `POST` do navegador com `Client.send(...)` e grave no servidor.

**No navegador, `Session.getSession` sempre retorna `null`.**
Os cookies do `Session` são marcados como `HttpOnly` e ficam bloqueados para o código do navegador. Leia o valor no servidor e envie-o ao cliente por meio dos dados da página (`data`) ou com `Server.reply`.

**Salvei um valor com `TutisellaDB`, mas ele não aparece quando a página abre.**
Quando o `builder` é executado pela primeira vez no servidor, ele não consegue acessar o banco de dados do navegador. Leia o dado salvo dentro de `pageStarted` e, em seguida, atualize a interface com `setState()`.

**Passei uma classe Dart personalizada para o `TutisellaDB` e recebi um erro.**
Os valores são armazenados como JSON. Converta sua própria classe para o formato `Map<String, dynamic>` antes de salvá-la.

**Passei `duration: Duration.zero`, mas a sessão não foi removida.**
Em `setSession`, a duração deve ser de pelo menos 1 segundo. Para remover a sessão, use `Session.removeSession('chave')`.

## Resumo

| Necessidade | O que usar |
|---|---|
| Ler sessão no servidor | `Session.getSession(key)` |
| Gravar sessão no servidor com requisição `POST` | `Session.setSession(key, value, duration: ...)` |
| Encerrar sessão no servidor | `Session.removeSession(key)` |
| Armazenar dados persistentes no navegador | `add` e `get` no `TutisellaDB` |
| Obter ou remover todos os dados de uma caixa | `getBox`, `removeBox`, `clear` |
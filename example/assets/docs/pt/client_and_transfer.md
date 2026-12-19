# Requisições JSON e Gerenciamento de Erros

Para cada interação, não é necessário recarregar a página nem retornar uma `Page` totalmente nova. Para enviar um formulário em segundo plano, adicionar uma curtida, buscar resultados de pesquisa ou iniciar sessão, você pode enviar dados JSON diretamente do cliente para o servidor e receber uma resposta.

Para isso, o Tutisella! oferece `Client.send` no navegador, além de `Server.read` e `Server.reply` no servidor.

## 1. Enviar requisições do cliente (`Client.send`)

`Client.send` envia com segurança uma requisição `POST` em JSON do navegador para o seu próprio servidor e decodifica o objeto JSON retornado pelo servidor.

```dart
.button(
  text: 'Salvar',
  onClick: (details) async {
    final res = await Client.send('/api/profile', {
      'name': 'Ada',
      'role': 'Desenvolvedora',
    });
    if (res != null && res['ok'] == true) {
      showSuccessToast('Perfil atualizado.');
    } else {
      showErrorToast('Não foi possível concluir a operação.');
    }
  },
)
```

### Parâmetros

| Parâmetro | Tipo | Padrão | Descrição |
|---|---|---|---|
| `path` | `String` | Obrigatório | Caminho no servidor de mesma origem que começa com `/`. |
| `data` | `Map<String, dynamic>` | Obrigatório | Mapa de dados que será enviado como JSON. |
| `timeout` | `Duration` | `20 segundos` | Se a requisição não terminar no tempo especificado, ela é cancelada (`408`). |
| `maxBytes` | `int` | `1048576` (1 MB) | Tamanho máximo em bytes do corpo JSON enviado. |

> `Client.send` não permite enviar requisições para endereços externos (`https://...` ou `//...`) e adiciona automaticamente o cabeçalho `X-Tutisella-Request: 1` à requisição enviada.

## 2. Ler e responder à requisição no servidor

Dentro de `handle` no servidor, usa-se `Server.read(request)` para ler o corpo JSON recebido e `Server.reply(...)` para retornar uma resposta JSON.

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/profile') {
      final body = await Server.read(request);
      if (body == null) {
        return null;
      }
      final name = body['name']?.toString().trim() ?? '';
      if (name.isEmpty) {
        return Server.reply({'error': 'O nome não pode ficar vazio.'}, statusCode: 400);
      }
      return Server.reply({'ok': true, 'savedName': name});
    }
    return null;
  },
);
```

### O que `Server.read` verifica automaticamente?

Ao ser chamado, `Server.read` não apenas lê o corpo, mas também executa verificações básicas de segurança e formato:

- Exige que o método da requisição seja `POST` (caso contrário, `405`).
- Valida o cabeçalho `X-Tutisella-Request: 1` e a origem `same-origin` (se não corresponder, `403`).
- Exige que o cabeçalho `Content-Type` seja `application/json` (caso contrário, `415`).
- Impede que o tamanho do corpo exceda o limite `maxBytes` e que o tempo de leitura ultrapasse `timeout` (`413` e `408`).
- Exige que o corpo JSON seja um objeto `Map<String, dynamic>` (caso contrário, `400`).

Se uma dessas regras for violada, `Server.read` retorna `null` e, durante a saída de `handle`, o Tutisella! envia automaticamente a resposta JSON `{"error": "..."}` com o código de status HTTP correspondente.

### Parâmetros de `Server.read` e `Server.reply`

| Método | Parâmetro | Padrão | Descrição |
|---|---|---|---|
| `Server.read` | `maxBytes` | `1048576` (1 MB) | Maior corpo JSON aceito. |
| `Server.read` | `timeout` | `10 segundos` | Tempo limite de leitura do fluxo. |
| `Server.read` | `allowedOrigin` | `null` | Validação de um endereço de origem personalizado, se desejado. |
| `Server.reply` | `data` | Obrigatório | Mapa JSON a ser escrito no corpo da resposta. |
| `Server.reply` | `statusCode` | `200` | Código de status HTTP. |

## 3. Tratar erros com valores de retorno

Uma função de serviço pode retornar `null` em caso de falha. A função chamadora verifica o resultado e retorna uma mensagem de erro e um status HTTP com `Server.reply`; `return` encerra a operação.

```dart
import 'package:tutisella/tutisella.dart';

Future<Map<String, dynamic>?> loadUser(String id) async {
  if (id.isEmpty) return null;
  return {'id': id, 'name': 'Ada'};
}

Future<Response?> handleUser(Request request) async {
  if (request.url.path != 'api/user') return null;
  final user = await loadUser(request.url.queryParameters['id'] ?? '');
  if (user == null) {
    return Server.reply({'error': 'O ID do usuário é obrigatório.'}, statusCode: 400);
  }
  return Server.reply(user);
}
```

Passe `handleUser` para `init()` como `handle: handleUser`. Se `id` estiver vazio em uma requisição para `/api/user`, o manipulador retornará uma mensagem de erro com status `400`. Para outros caminhos, `null` permite que o roteamento normal continue. Assim, os erros da aplicação são tratados explicitamente sem lançar exceções.

## 4. O que acontece quando `Client.send` retorna erro?

Se o servidor retornar um código HTTP diferente de `2xx` ou se a conexão de rede for interrompida, `Client.send` não lança exceção; ele registra um log de erro no console do cliente no formato `[STATUS] mensagem` e retorna `null`. Dessa forma, você pode exibir uma notificação segura ao usuário com a verificação `if (res == null)`.

## 5. Servidor e cliente

`Client.send` só faz sentido no navegador; se chamado no servidor, emite um aviso e retorna `null`. Já `Server.read` e `Server.reply` só podem ser usados no lado do servidor, dentro de `handle`.

Se uma requisição `X-Tutisella-Request: 1` não for atendida por nenhum ramo de `handle` e retornar `null`, o servidor retornará automaticamente uma resposta JSON `{"error": "Operação não encontrada."}` com código de status `404`.

## Resumo

| Necessidade | Use |
|---|---|
| Enviar JSON do navegador para o servidor | `await Client.send('/api/yol', {...})` |
| Ler o corpo JSON no servidor | `await Server.read(request)` |
| Retornar uma resposta JSON do servidor | `Server.reply({...}, statusCode: 200)` |
| Sair da operação com erro HTTP | `return Server.reply({'error': 'O ID do usuário é obrigatório.'}, statusCode: 400);` |

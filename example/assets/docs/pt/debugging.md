# Depuração

Ver o que o código executado no navegador produz, ser avisado imediatamente quando ocorre um erro e não precisar atualizar a página manualmente a cada alteração de código afeta diretamente a velocidade de desenvolvimento.

O Tutisella! envia erros do navegador e saídas de `print()` diretamente para o terminal do servidor; além disso, no modo de desenvolvimento, monitora os arquivos e atualiza a página automaticamente.

| Ferramenta | Função |
|---|---|
| `isDebugMode: true` | Monitora os arquivos, recompila automaticamente e atualiza o navegador. |
| `onClientLOG` | Captura no servidor os logs de `print()` vindos do navegador. |
| `onClientError` | Captura no servidor erros não tratados no navegador. |
| `systemLanguage` | Define o idioma dos logs do framework (`trTR` ou `enEN`). |

## 1. Modo de desenvolvimento (isDebugMode)

Durante o desenvolvimento local, você pode passar `isDebugMode: true` dentro de `Tutisella().init()`.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

Quando `isDebugMode: true` está ativado, os seguintes recursos entram em ação:

- **Monitoramento de arquivos:** O Tutisella! verifica os arquivos `.dart` do projeto a cada 500 milissegundos. Quando uma alteração é detectada, ele recompila o código do cliente.
- **Recarregamento ao vivo:** Quando a compilação é bem-sucedida, o número da versão aumenta. As abas abertas no navegador detectam isso via `/_tutisella/version` e recarregam a página automaticamente.
- **Proteção contra erros:** Se você cometer um erro normal de compilação, um erro em vermelho é exibido no terminal, mas o `main.js` anterior que estava funcionando é preservado. Se a auditoria de dependências falhar, o fornecimento de JavaScript é interrompido por segurança (`503`).
- **Proteção contra mecanismos de busca:** `noindex` é adicionado às páginas e `robots.txt` bloqueia todo o rastreamento.

> Ao publicar em produção, não se esqueça de definir `isDebugMode: false`. Além disso, se a variável de ambiente `TUTISELLA_CONTAINER=1` estiver definida, `isDebugMode` torna-se `false` automaticamente.

## 2. Logs do cliente e print()

Toda chamada `print(...)` escrita no lado do navegador (funções de evento, `pageStarted`, etc.) e avisos internos do framework são enviados automaticamente do navegador ao servidor via `navigator.sendBeacon('/_tutisella/log', ...)`.

```dart
.button(
  text: 'Testar',
  onClick: (details) {
    print('Botão clicado.');
  },
)
```

Quando essa linha é executada, ela aparece com a etiqueta `[CLIENT]` tanto no console de desenvolvedor do navegador quanto no terminal do servidor.

### Prefixos de log

Os logs enviados pelo cliente são exibidos no terminal com cores diferentes de acordo com seu prefixo:

| Prefixo | Exibição no terminal do servidor |
|---|---|
| `[ERROR] ` | Erro em vermelho (`[CLIENT]`) |
| `[WARNING] ` | Aviso em amarelo (`[CLIENT]`) |
| `[INFO] ` | Informação em azul/ciano (`[CLIENT]`) |
| `[SUCCESS] ` | Sucesso em verde (`[CLIENT]`) |
| Texto simples sem prefixo | Log de cliente em azul (`[CLIENT]`) |

### Limites de log

O servidor aplica três limites para proteger o endpoint de logs contra sobrecarga:

- Um único log pode ter no máximo `8192` bytes. Se ultrapassar, retorna `413`.
- São aceitos no máximo `100` logs por segundo. Se o limite for excedido, retorna `429`.
- Apenas requisições `POST` vindas da mesma origem (`same-origin`) são aceitas.

### Comportamento em páginas estáticas

Se a página tiver sido gerada estaticamente com `exportStatic: true`, não há um servidor Tutisella! por trás dela. Por isso, o navegador não envia requisições `sendBeacon`; apenas registra erros iniciados por `[ERROR] ` no próprio console de erros do navegador (`console.error`).

## 3. onClientLOG e onClientError

Você pode querer não apenas imprimir os logs e erros vindos do navegador no terminal, mas também salvá-los em um arquivo, enviar notificações ou gravá-los no banco de dados. Para isso, use os callbacks `onClientLOG` e `onClientError`.

```dart
import 'dart:io';
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    onClientLOG: (log) {
      File('client.log').writeAsStringSync(
        '${DateTime.now()} $log\n',
        mode: FileMode.append,
      );
    },
    onClientError: (error) {
      File('client_errors.log').writeAsStringSync(
        '${DateTime.now()} ERRO: $error\n',
        mode: FileMode.append,
      );
    },
  );
}
```

### Erros não capturados

O lado do cliente é executado dentro de `runZonedGuarded`. Ou seja, se um erro não capturado for lançado durante o clique em um botão ou em uma operação assíncrona, a aplicação não falha silenciosamente; o erro é encaminhado ao servidor com o prefixo `[ERROR] ...` e `onClientError` é disparado.

No texto recebido em `onClientError`, a parte inicial `[ERROR] ` é removida automaticamente.

## 4. Idioma de saída do framework (PrintLang)

As saídas no terminal e as mensagens de erro do Tutisella! podem estar em turco ou em inglês. O idioma padrão é `PrintLang.enEN`. Para saídas em turco, passe `systemLanguage: .trTR`.

```dart
Tutisella().init(
  pages,
  systemLanguage: .trTR,
);
```

## 5. Resolução de problemas passo a passo

1. **A página no navegador está em branco ou desatualizada:** Verifique se há algum erro de compilação em vermelho no terminal do servidor. Quando a compilação falha, o `DebugCompiler` não gera a nova saída.
2. **As alterações na página não aparecem:** Verifique se `isDebugMode: true` está ativado. Além disso, certifique-se de que o arquivo editado está realmente sendo usado por `app.dart`.
3. **Erro de incompatibilidade de versão:** Se você vir `As versões da página e do JavaScript não correspondem` no console do navegador, faça uma atualização forçada da página (`Ctrl + Shift + R`). O HTML e o `main.js` em cache podem pertencer a compilações diferentes.
4. **Nada acontece ao clicar no botão:** Veja se aparece alguma linha de erro vermelha com `[CLIENT]` no terminal e verifique a aba Rede (`Network`) nas ferramentas de desenvolvedor do navegador.

## 6. Erros frequentes

**`onClientLOG` foi executado, mas `onClientError` não foi disparado.**
Escrever `print('Erro: ...')` não conta como erro e vai para `onClientLOG`. `onClientError` só é disparado quando chega um erro realmente lançado (ou um log com o prefixo `[ERROR] `).

**Vejo as saídas de `print` no terminal, mas elas não aparecem no navegador.**
O `print` funciona em dois lugares diferentes: quando o `builder` é executado pela primeira vez no servidor, ele aparece apenas no terminal do servidor. O `print` executado dentro de funções de evento aparece tanto no console do navegador quanto no terminal do servidor.

**Fiz uma alteração, mas o `DebugCompiler` não detectou.**
O `DebugCompiler` monitora apenas arquivos com extensão `.dart` (exceto pastas como `build`, `assets` e diretórios iniciados com `.`). Quando arquivos HTML, JSON ou de recursos (`assets`) forem alterados, pode ser necessário reiniciar o servidor.

**Escrevi código exclusivo de servidor dentro de `onClientLOG` e `onClientError`, há algum problema?**
Como esses dois callbacks estão dentro de `Tutisella().init()`, eles são executados apenas no servidor. Você pode realizar operações de escrita em arquivo e banco de dados aqui com segurança.

## Resumo

| Necessidade | Use |
|---|---|
| Compilação automática e recarregamento ao vivo | `isDebugMode: true` |
| Definir as mensagens do framework em turco | `systemLanguage: .trTR` |
| Processar os logs do cliente | `onClientLOG: (log) { ... }` |
| Capturar os erros do cliente | `onClientError: (error) { ... }` |
| Enviar logs do navegador para o servidor | `print(...)` nos eventos do cliente |
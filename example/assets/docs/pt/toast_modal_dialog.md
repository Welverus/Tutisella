# Toast, Modal e Dialog

Não é preciso alterar o layout da página para mostrar o resultado de uma ação ao usuário, abrir um menu de opções na parte inferior ou exibir uma janela de confirmação no centro da tela. O Tutisella! oferece esses recursos como camadas flutuantes sobre a página.

| Ferramenta | Quando usar? |
|---|---|
| `showToast` | Para exibir avisos curtos, notificações de sucesso ou de erro. |
| `showModal` | Para exibir uma lista de botões ou ações que abre pela parte inferior da tela. |
| `showDialog` | Para abrir uma janela de confirmação ou informação com conteúdo personalizado no centro da tela. |

Essas três estruturas não desaparecem quando `setState()` é chamado e mantêm sua posição na página atual. Também é possível atribuir um `id` aos blocos internos e atualizá-los com `State`.

## 1. Notificações Toast

Para mensagens rápidas, você pode usar as funções auxiliares prontas.

```dart
.button(
  text: 'Salvar',
  onClick: (details) {
    showSuccessToast('Alterações salvas.');
  },
)
```

Existem quatro tipos prontos de notificação. Cada um aparece com uma faixa colorida na borda esquerda.

| Função | Cor | Uso |
|---|---|---|
| `showSuccessToast` | Verde | Operação bem-sucedida |
| `showErrorToast` | Vermelho | Situação de erro |
| `showWarningToast` | Laranja | Aviso |
| `showInfoToast` | Azul | Informação geral |

Todas elas aceitam os parâmetros `position` e `duration`.

```dart
showErrorToast(
  'Não foi possível estabelecer a conexão.',
  position: .topRight,
  duration: Duration(seconds: 3),
);
```

### Toast com conteúdo personalizado

Use `showToast` para exibir qualquer `Block` no lugar de texto ou para controlar todas as configurações.

```dart
showToast(
  content: .row(
    gap: .px(8),
    contents: [
      .p('Arquivo enviado.'),
      .button(
        text: 'Desfazer',
        onClick: (details) {
          print('Desfeito.');
        },
      ),
    ],
  ),
  position: .bottomRight,
  duration: Duration(seconds: 6),
);
```

| Parâmetro | Padrão | Descrição |
|---|---|---|
| `content` | obrigatório | Bloco que aparecerá dentro da notificação. |
| `position` | `bottomCenter` | Posição na tela. |
| `duration` | 5 segundos | Tempo para fechamento automático. |
| `animationDuration` | 400 ms | Duração da animação de abertura e fechamento. |
| `autoDismiss` | `true` | Define se fecha automaticamente ao terminar o tempo. |
| `swipeToDismiss` | `true` | Define se pode ser fechada deslizando para o lado. |
| `pauseOnHover` | `true` | Define se o tempo pausa ao passar o mouse por cima. |
| `showCloseButton` | `true` | Define se o botão de fechar aparece à direita. |
| `decoration` | `null` | Propriedades CSS adicionais da caixa de notificação. |
| `onTap` | `null` | Executado ao clicar na notificação. |
| `onClose` | `null` | Executado quando a notificação fecha completamente. |

### Posições da notificação (ToastPosition)

| Valor | Posição |
|---|---|
| `ToastPosition.topLeft` | Superior esquerda |
| `ToastPosition.topCenter` | Superior central |
| `ToastPosition.topRight` | Superior direita |
| `ToastPosition.bottomLeft` | Inferior esquerda |
| `ToastPosition.bottomCenter` | Inferior central |
| `ToastPosition.bottomRight` | Inferior direita |

### Fechar a notificação por código

`showToast` e os auxiliares prontos retornam o identificador da notificação (`String?`). Com esse identificador, você pode fechar a notificação quando quiser.

```dart
final toastId = showInfoToast(
  'Carregando...',
  duration: Duration(seconds: 30),
);

removeToast(toastId);
```

Para fechar todas as notificações da página de uma só vez, use `removeAllToasts()`.

## 2. Modal (Menu inferior)

`showModal` é um menu de opções que desliza para cima a partir da parte inferior da tela. É especialmente adequado para listas de ações.

```dart
.button(
  text: 'Ações',
  onClick: (details) async {
    final secim = await showModal(
      title: 'Ações do Arquivo',
      buttons: [
        modalButton(
          'Editar',
          result: 'edit',
        ),
        modalButton(
          'Excluir',
          result: 'delete',
          decoration: Decoration(color: Color(0xEF4444)),
        ),
      ],
    );
    if (secim == 'delete') {
      showWarningToast('Exclusão selecionada.');
    }
  },
)
```

`showModal` retorna um `Future`. Conforme o botão pressionado, o valor `result` desse botão é retornado. Se o usuário clicar fora ou fechar com a tecla `Esc`, retorna `null`.

### modalButton

`modalButton` cria um botão pronto e compatível para usar dentro do modal. Ao ser clicado, fecha o modal com o valor `result` e executa a função `onTap`, se houver.

| Parâmetro | Tipo | Descrição |
|---|---|---|
| `text` | `String` | Texto do botão. Obrigatório. |
| `icon` | `Block?` | Ícone ou bloco exibido à esquerda do texto. |
| `decoration` | `Decoration?` | Configurações visuais adicionais. |
| `onTap` | `Function?` | Ação extra executada ao clicar. |
| `result` | `dynamic` | Valor de retorno de `showModal`. |

### Parâmetros de showModal

| Parâmetro | Padrão | Descrição |
|---|---|---|
| `title` | obrigatório | Título na parte superior do menu. |
| `buttons` | obrigatório | Lista de blocos ordenados dentro do menu. |
| `decoration` | `null` | Propriedades CSS adicionais do corpo do menu. |
| `titleDecoration` | `null` | Propriedades CSS adicionais do texto do título. |
| `maxHeight` | `70` | Altura máxima do menu (porcentagem da tela, entre 10 e 100). |
| `dismissible` | `true` | Define se fecha ao clicar no plano de fundo. |
| `closeOnEscape` | `true` | Define se fecha com a tecla `Esc`. |
| `animationDuration` | 300 ms | Duração da animação de abertura e fechamento. |

Se você estiver usando seu próprio botão personalizado, pode chamar `closeModal(deger)` para fechar o modal.

```dart
closeModal('ok');
```

## 3. Dialog (Janela central)

`showDialog` é uma janela de conteúdo livre exibida no centro da página. É usada para pedir confirmação, mostrar avisos ou conter um formulário.

```dart
.button(
  text: 'Excluir Conta',
  onClick: (details) async {
    final onay = await showDialog(
      label: 'Confirmação de Exclusão',
      content: .column(
        gap: .px(16),
        decoration: Decoration(
          width: .px(320),
        ),
        contents: [
          .h3('Tem certeza?'),
          .p('Esta ação não pode ser desfeita.'),
          .row(
            gap: .px(8),
            contents: [
              .button(
                text: 'Cancelar',
                onClick: (details) => closeDialog(false),
              ),
              .button(
                text: 'Sim, Excluir',
                decoration: Decoration(backgroundColor: Color(0xEF4444)),
                onClick: (details) => closeDialog(true),
              ),
            ],
          ),
        ],
      ),
    );
    if (onay == true) {
      showSuccessToast('Conta excluída.');
    }
  },
)
```

`showDialog` também retorna um `Future`. O valor enviado com `closeDialog(deger)` chega como resultado de `await showDialog(...)`. Se o usuário fechar a janela por conta própria, retorna `null`.

### Parâmetros de showDialog

| Parâmetro | Padrão | Descrição |
|---|---|---|
| `content` | obrigatório | Bloco que aparecerá dentro da janela. |
| `dismissible` | `true` | Define se fecha ao clicar no plano de fundo. |
| `closeOnEscape` | `true` | Define se fecha com a tecla `Esc`. |
| `animationDuration` | 200 ms | Duração da animação de abertura e fechamento. |
| `label` | `'Dialog'` | Rótulo de acessibilidade para leitores de tela. |

> Enquanto um Modal ou Dialog estiver aberto, a rolagem da página de fundo é bloqueada automaticamente. O bloqueio é removido quando a janela fecha.

## 4. Estilização compartilhada com o tema

Por meio de `TutisellaTheme`, você pode definir em um só lugar o estilo padrão de todas as notificações, modais e diálogos.

```dart
final theme = TutisellaTheme(
  toast: Decoration(
    borderRadius: .px(14),
  ),
  modal: Decoration(
    backgroundColor: Color(0x141414),
  ),
  dialog: Decoration(
    borderRadius: .px(16),
    padding: .px(24),
  ),
);
```

## 5. Redução de movimento e transições de página

- Se a opção de reduzir movimento estiver ativada no sistema operacional do usuário, as animações de abertura de Modal e Dialog acontecem sem duração.
- Ao navegar para outra página com `Navigator`, todas as janelas abertas de Toast, Modal e Dialog são fechadas automaticamente.

## 6. Servidor e cliente

Essas janelas e notificações funcionam apenas no navegador.

- Se `showToast`, `showModal` e `showDialog` forem chamados no lado do servidor, um registro de aviso é gravado no log e eles retornam `null`.
- `removeToast`, `removeAllToasts`, `closeModal` e `closeDialog` não fazem nada no servidor.

Por isso, use essas funções apenas em eventos do lado do navegador, como cliques, envio de formulários ou `pageStarted`.

## 7. Erros comuns

**Chamei `showDialog` ou `showModal`, mas a linha seguinte foi executada antes de a janela fechar.**
Para aguardar o resultado, você deve adicionar `await` antes da chamada e `async` na função do evento.

**Em vez de acionar apenas o botão de fechar dentro de `showToast`, o evento de clique da notificação inteira também foi disparado.**
O botão de fechar integrado interrompe a propagação do evento por conta própria. Se você colocou seu próprio botão dentro de `content` e definiu `onTap`, chame `details.stopPropagation()` dentro do botão.

**Não quero que a janela feche quando o usuário clicar fora dela.**
Em uma janela de confirmação obrigatória, passe `dismissible: false` e `closeOnEscape: false`. Controle o fechamento apenas pelos seus próprios botões por meio de `closeDialog(...)` ou `closeModal(...)`.

**Chamei dentro de `builder`, mas nada apareceu.**
`builder` é executado no servidor e durante a renderização. Para exibir notificações ou janelas, use funções de evento ou o ciclo de vida `pageStarted`.

## Resumo

| Necessidade | Use |
|---|---|
| Notificação rápida de status | `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Notificação personalizável | `showToast`, `removeToast`, `removeAllToasts` |
| Menu de opções na parte inferior | `showModal`, `modalButton`, `closeModal` |
| Janela personalizada no centro | `showDialog`, `closeDialog` |
| Definir estilo global pelo tema | `TutisellaTheme(toast: ..., modal: ..., dialog: ...)` |
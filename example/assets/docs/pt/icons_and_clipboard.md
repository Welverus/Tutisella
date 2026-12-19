# Ícones e Área de Transferência

Você não precisa adicionar arquivos externos ou pacotes de fontes para cada ícone na interface. O Tutisella! oferece mais de 1500 ícones vetoriais prontos integrados e uma classe `Clipboard` simples para acessar a área de transferência do navegador.

| Ferramenta | Para que serve? |
|---|---|
| `Icons` e `.icon()` | Exibe ícones vetoriais prontos (`svg`). |
| `Clipboard` | Copia texto para a área de transferência, lê texto dela e limpa a área de transferência. |

## 1. Ícones (Icons)

Para exibir um ícone, usa-se `Block.icon(...)` ou abreviadamente `.icon(...)`.

```dart
.icon(
  Icons.user,
  size: 28,
  color: Colors.turquoise,
)
```

| Parâmetro | Padrão | Descrição |
|---|---|---|
| `icon` | obrigatório | Ícone `IconData` escolhido da classe `Icons`. |
| `id` | `null` | Identificador do bloco. |
| `weight` | `.regular` | Espessura e estilo do ícone (`IconWeight`). |
| `size` | `24` | Largura e altura (em pixels). |
| `color` | `null` | Cor do ícone. Se vazio, herda a cor do texto do bloco pai. |
| `label` | `null` | Descrição de acessibilidade para leitores de tela. |
| `decoration` | `null` | Propriedades CSS adicionais. |
| `attributes` | `null` | Atributos HTML e eventos. |
| `onClick` | `null` | Evento de clique. |

> Se você não especificar `color`, o ícone usa `currentColor`. Ou seja, quando colocado dentro de um botão ou texto, ele assume automaticamente a cor do elemento onde está.

### Pesos do ícone (IconWeight)

Cada ícone vem em seis pesos e estilos diferentes.

| Valor | Descrição |
|---|---|
| `IconWeight.regular` | Espessura de linha padrão (padrão). |
| `IconWeight.thin` | Linha fina. |
| `IconWeight.light` | Linha leve. |
| `IconWeight.bold` | Linha grossa. |
| `IconWeight.fill` | Preenchido. |
| `IconWeight.duotone` | Dois tons (preenchimento semitransparente). |

```dart
.row(
  gap: .px(12),
  contents: [
    .icon(Icons.heart, weight: .thin),
    .icon(Icons.heart, weight: .regular),
    .icon(Icons.heart, weight: .bold),
    .icon(Icons.heart, weight: .fill, color: Color(0xEF4444)),
    .icon(Icons.heart, weight: .duotone, color: Colors.turquoise),
  ],
)
```

### Usando ícones dentro de um botão

Você pode colocar ícones e texto dentro de `.button(...)` usando `contents`.

```dart
.button(
  contents: [
    .icon(Icons.trash, size: 18),
    .span('Excluir'),
  ],
  onClick: (details) {
    print('Excluído.');
  },
)
```

### Acessibilidade

Se o ícone for apenas decorativo, `label` pode ser deixado em branco (fica oculto para leitores de tela). Se o ícone tiver significado próprio (por exemplo, um botão composto apenas por um ícone), você precisa informar `label`.

```dart
.icon(
  Icons.magnifyingGlass,
  size: 20,
  label: 'Buscar',
)
```

## 2. Área de Transferência (Clipboard)

A classe `Clipboard` permite escrever texto na área de transferência do sistema do usuário, ler texto dela e limpá-la.

| Método | Retorno | Descrição |
|---|---|---|
| `Clipboard.copy(text)` | `Future<bool>` | Copia o texto informado para a área de transferência. Retorna `true` se tiver sucesso. |
| `Clipboard.paste()` | `Future<String?>` | Lê o texto da área de transferência. Retorna `null` se falhar. |
| `Clipboard.clear()` | `Future<bool>` | Limpa a área de transferência com texto vazio. |

### Copiando para a área de transferência

```dart
bool copied = false;

Page(
  path: '/',
  builder: (data) => [
    .button(
      contents: [
        .icon(copied ? Icons.check : Icons.copy, size: 18),
        .span(copied ? 'Copiado' : 'Copiar Link'),
      ],
      onClick: (details) async {
        final ok = await Clipboard.copy('https://welverus.com');
        if (ok) {
          copied = true;
          setState();
          showSuccessToast('Copiado para a área de transferência.');
        } else {
          showErrorToast('Permissão de cópia negada.');
        }
      },
    ),
  ],
)
```

### Lendo e limpando a área de transferência

```dart
.row(
  gap: .px(8),
  contents: [
    .button(
      contents: [
        .icon(Icons.clipboard, size: 18),
        .span('Colar'),
      ],
      onClick: (details) async {
        final text = await Clipboard.paste();
        if (text != null) {
          State('code-input').setValue(text);
        }
      },
    ),
    .button(
      text: 'Limpar Área de Transferência',
      onClick: (details) async {
        await Clipboard.clear();
        showInfoToast('Área de transferência limpa.');
      },
    ),
  ],
)
```

### Permissões do navegador e regras de segurança

Os navegadores aplicam as seguintes regras para proteger a área de transferência:

- O acesso à área de transferência só funciona em conexões seguras (`https://` ou `http://localhost` para desenvolvimento local).
- Quando `Clipboard.paste()` é chamado, o navegador solicita ao usuário permissão para ler a área de transferência. Se o usuário recusar, retorna `null`.
- Chame as operações da área de transferência dentro de uma interação direta, como um botão clicado pelo usuário, e não na abertura da página.

## 3. Servidor e cliente

- **Ícones** são gerados no servidor diretamente como código HTML SVG e funcionam em ambos os lados.
- **Área de Transferência (`Clipboard`)** funciona apenas no navegador. Se chamada no servidor, um log de aviso é registrado; retorna `false` para `copy` e `clear`, e `null` para `paste`.

## 4. Erros comuns

**`Clipboard.copy` ou `paste` sempre retorna `false` / `null`.**
O site pode estar aberto via `http://` em um domínio não local, ou o usuário pode ter recusado a permissão da área de transferência. Use `http://localhost:8884` localmente, `https://` em produção e faça a chamada diretamente dentro de um evento de clique.

**A cor do ícone não combina com o botão ou com o texto.**
Se você informou o parâmetro `color` manualmente, ele sobrescreve a cor do bloco pai. Deixe o parâmetro `color` vazio para acompanhar a cor do bloco pai.

**Não encontro o ícone que procuro em `Icons`.**
O Tutisella! usa o conjunto de ícones Phosphor. Os nomes dos ícones estão no formato camelCase começando com letra minúscula (`magnifyingGlass`, `house`, `arrowRight`).

## Resumo

| Necessidade | Use |
|---|---|
| Exibir um ícone na tela | `.icon(Icons.user, size: 24)` |
| Escolher o estilo do ícone | `weight: .bold`, `.fill`, `.duotone` |
| Copiar texto para a área de transferência | `await Clipboard.copy('texto')` |
| Ler texto da área de transferência | `await Clipboard.paste()` |
| Esvaziar a área de transferência | `await Clipboard.clear()` |

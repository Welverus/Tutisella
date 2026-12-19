# Seletores

Para obter uma cor, data, hora, duração, número, seleção de lista ou arquivo do usuário, você não precisa criar uma janela do zero. O Tutisella! oferece seletores prontos que abrem com uma única chamada de função para todas essas seleções.

Cada seletor retorna um `Future`. Quando o usuário confirma a seleção, o valor escolhido é retornado; se cancelar ou fechar a janela, retorna `null`.

## 1. Lista de seletores

| Categoria | Função | Tipo retornado |
|---|---|---|
| Cor | `showColorPicker` | `Color?` |
| Data | `showDatePicker` | `DateTime?` |
| Intervalo de datas | `showDateRangePicker` | `DateTimeRange?` |
| Data e hora | `showDateTimePicker` | `DateTime?` |
| Hora | `showTimePicker` | `TimeOfDay?` |
| Duração | `showDurationPicker` | `Duration?` |
| Número | `showNumberPicker` | `num?` |
| Item único | `showItemPicker<T>` | `T?` |
| Múltiplos itens | `showMultiItemPicker<T>` | `List<T>?` |
| Arquivo único | `showFilePicker` | `PickedFile?` |
| Múltiplos arquivos | `showFilesPicker` | `List<PickedFile>?` |
| Imagem | `showImagePicker` | `PickedFile?` |

> Todos os seletores são aguardados com `await`. Por isso, você deve chamá-los dentro de uma função de evento `async`.

## 2. Seletor de cor

`showColorPicker` permite que o usuário escolha uma cor a partir da paleta de cores ou dos canais de cor.

```dart
.button(
  text: 'Selecionar Cor',
  onClick: (details) async {
    final color = await showColorPicker(
      initialColor: Colors.turquoise,
      enableAlpha: true,
    );
    if (color != null) {
      State('preview').setDecoration(
        Decoration(backgroundColor: color),
      );
    }
  },
)
```

| Parâmetro | Padrão | Descrição |
|---|---|---|
| `initialColor` | `null` | Cor inicial. |
| `enableAlpha` | `true` | Exibe o ajuste de transparência (alfa). |

## 3. Seletores de data, intervalo de datas e hora

### Seletor de data

`firstDate` e `lastDate` são obrigatórios. Eles limitam o intervalo de datas selecionável.

```dart
final date = await showDatePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
);
```

Para desativar determinados dias, você pode usar `selectableDayPredicate`. Por exemplo, para bloquear os fins de semana:

```dart
final workDay = await showDatePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  selectableDayPredicate: (day) {
    return day.weekday != DateTime.saturday && day.weekday != DateTime.sunday;
  },
);
```

### Seletor de intervalo de datas

Para selecionar um intervalo entre duas datas, usa-se `showDateRangePicker`. O valor retornado é do tipo `DateTimeRange`.

```dart
final range = await showDateRangePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
);
if (range != null) {
  print('${range.start} - ${range.end}');
  print('Total de dias: ${range.duration.inDays}');
}
```

### Seletor de data e hora

Para obter tanto o dia quanto a hora em uma única janela, usa-se `showDateTimePicker`.

```dart
final dateTime = await showDateTimePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  use24HourFormat: true,
);
```

### Seletor de hora

Para obter apenas a hora e os minutos, usa-se `showTimePicker`. O valor retornado é do tipo `TimeOfDay`.

```dart
final time = await showTimePicker(
  initialTime: TimeOfDay(hour: 9, minute: 30),
  use24HourFormat: true,
);
if (time != null) {
  print(time.format());
}
```

Com `TimeOfDay`, você pode acessar a hora (`hour`), os minutos (`minute`), o total de minutos (`totalMinutes`) e o texto formatado (`format(use24HourFormat: true)`). `TimeOfDay.now()` retorna a hora atual.

## 4. Seletores de duração, número e lista

### Seletor de duração

Para obter uma duração em horas, minutos ou segundos, usa-se `showDurationPicker`.

```dart
final duration = await showDurationPicker(
  initialDuration: Duration(minutes: 15),
  maxHours: 24,
);
```

### Seletor de número

Para selecionar um número dentro de um intervalo e passo específicos, usa-se `showNumberPicker`.

```dart
final count = await showNumberPicker(
  title: 'Selecionar Quantidade',
  initialValue: 1,
  min: 1,
  max: 20,
  step: 1,
);
```

### Seletores de item único e múltiplos itens

Para selecionar um único item de qualquer lista, usa-se `showItemPicker`; para selecionar vários itens, usa-se `showMultiItemPicker`.

```dart
final city = await showItemPicker<String>(
  title: 'Selecionar Cidade',
  items: ['São Paulo', 'Rio de Janeiro', 'Belo Horizonte', 'Curitiba'],
  initialValue: 'São Paulo',
  searchable: true,
);
```

Se você estiver usando suas próprias classes na lista, pode definir como cada item será exibido na tela com `labelBuilder`.

```dart
final selectedTags = await showMultiItemPicker<String>(
  title: 'Etiquetas',
  items: ['Dart', 'Web', 'Servidor', 'Jogo'],
  initialValues: ['Dart'],
  searchable: true,
  labelBuilder: (item) => '#$item',
);
```

Quando `searchable: true` é informado, uma caixa de pesquisa é exibida acima da lista.

## 5. Seletores de arquivo e imagem

Existem três funções para selecionar arquivos pelo navegador. Elas retornam o arquivo selecionado como objetos `PickedFile` que podem ser lidos diretamente na memória.

```dart
final file = await showFilePicker(
  allowedExtensions: ['pdf', 'txt'],
  maxFileSize: 5 * 1024 * 1024,
);
if (file != null) {
  final bytes = await file.readBytes();
  print('${file.name} (${bytes.length} bytes)');
}
```

Para selecionar vários arquivos, usa-se `showFilesPicker`.

```dart
final files = await showFilesPicker(
  allowedExtensions: ['png', 'jpg'],
  maxFiles: 5,
  maxFileSize: 2 * 1024 * 1024,
);
```

Para aceitar apenas arquivos de imagem, existe `showImagePicker`.

```dart
final image = await showImagePicker(
  maxFileSize: 4 * 1024 * 1024,
);
```

### Propriedades de PickedFile

| Membro | Tipo | Descrição |
|---|---|---|
| `name` | `String` | Nome do arquivo. |
| `mimeType` | `String` | Tipo do arquivo informado pelo navegador. |
| `size` | `int` | Tamanho do arquivo em bytes. |
| `extension` | `String` | Extensão do arquivo (em letras minúsculas). |
| `readBytes()` | `Future<Uint8List>` | Lê o conteúdo do arquivo como um array de bytes. |

> `showFilePicker`, `showFilesPicker` e `showImagePicker` apenas leem o arquivo do dispositivo do usuário. Para enviá-lo ao servidor, use a função `pickFile` na seção [Upload de Arquivos](/docs/file-upload).

Se a extensão do arquivo não estiver na lista permitida, se o tamanho exceder o limite `maxFileSize` ou se mais arquivos do que `maxFiles` forem selecionados, um log de aviso será registrado e o resultado retornará `null`.

## 6. Personalização: Tema, textos e configurações

Todos os seletores, exceto os seletores de arquivo, aceitam os parâmetros `dismissible`, `theme`, `texts` e `settings`.

### Configuração específica para uma chamada

```dart
final date = await showDatePicker(
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
  dismissible: false,
  theme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 16,
  ),
  texts: PickerTexts(
    title: 'Data de Nascimento',
    cancel: 'Cancelar',
    confirm: 'Selecionar',
  ),
  settings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
  ),
);
```

### Aplicar a toda a página com tema

Em vez de repetir as mesmas configurações de aparência e idioma em cada seletor, você pode colocá-las dentro de `TutisellaTheme`.

```dart
final appTheme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    backgroundColor: Color(0x141414),
    textColor: Color(0xFAFAFA),
  ),
  pickerTexts: PickerTexts(
    cancel: 'Cancelar',
    confirm: 'OK',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    dateFormat: .dayMonthYear,
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| Classe | Para que serve? |
|---|---|
| `PickerTheme` | Cores, fonte, tamanhos, arredondamento de cantos e regras adicionais de `styles`. |
| `PickerTexts` | Traduções de `title`, `cancel`, `confirm`, `months`, `weekdays` e `messages`. |
| `PickerSettings` | `language`, `dateFormat`, `mondayFirst`, `use24HourFormat`, `dismissible`. |

Se a configuração `language` começar com `'tr'` (ou se o idioma HTML da página for turco), o primeiro dia da semana será definido como segunda-feira por padrão.

## 7. Servidor e cliente

Os seletores funcionam apenas no navegador. Quando chamados no servidor, registram um log de aviso e retornam `null`.

Por isso, use os seletores apenas em funções de evento ou no ciclo de vida do cliente.

## 8. Erros frequentes

**Selecionei um arquivo, mas `showFilePicker` retornou `null`.**
O arquivo selecionado pode não estar na lista `allowedExtensions` ou pode ter excedido o limite `maxFileSize`. Além disso, também retorna `null` quando o usuário cancela a janela.

**Os itens da minha lista de classe personalizada não estão sendo exibidos corretamente.**
Informe `labelBuilder` em `showItemPicker` ou `showMultiItemPicker` para indicar qual texto deve ser exibido para cada item.

**Quero que o seletor não feche quando o usuário clicar fora.**
Passe `dismissible: false`. Assim, o usuário só poderá sair pelos botões Cancelar ou Confirmar.

**O seletor de hora está abrindo no formato de 12 horas.**
Passe `use24HourFormat: true` ou defina para toda a aplicação por meio de `PickerSettings`.

## Resumo

| Necessidade | Use |
|---|---|
| Seleção de cor | `showColorPicker` |
| Seleção de data ou intervalo | `showDatePicker`, `showDateRangePicker` |
| Seleção de data e hora | `showDateTimePicker`, `showTimePicker` |
| Seleção de duração e número | `showDurationPicker`, `showNumberPicker` |
| Seleção de lista | `showItemPicker`, `showMultiItemPicker` |
| Ler arquivo ou imagem do dispositivo | `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| Formatar todos os seletores em conjunto | `pickerTheme`, `pickerTexts`, `pickerSettings` dentro de `TutisellaTheme` |
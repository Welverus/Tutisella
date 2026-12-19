# 상태 관리

애플리케이션은 사용자와 대화하는 구조입니다. 사용자가 버튼을 누르거나 무언가를 입력하거나 선택을 하면 화면이 그에 따라 바뀌기를 기대합니다. 화면에 표시되는 데이터가 시간에 따라 변하는 것을 **상태**라고 합니다.

Tutisella!에는 상태를 관리하기 위한 두 가지 도구가 있습니다.

| 도구 | 역할 |
|---|---|
| `setState()` | 페이지 전체를 다시 평가하고 변경된 부분만 업데이트합니다. |
| `State('id')` | 단일 블록을 ID를 통해 직접 변경합니다. |

이 장에서는 두 도구가 어떻게 동작하는지, 언제 무엇을 선택해야 하는지, 그리고 자주 발생하는 실수에 대해 알아봅니다.

## 1. 상태는 어디에 저장하나요?

Tutisella!에서 상태는 별도의 특수 클래스가 아니라 일반 Dart 변수에 저장됩니다.

```dart
int counter = 0;
```

이 변수는 `builder` 함수 바깥에 정의됩니다. 그래야 페이지가 다시 그려질 때도 값이 유지됩니다.

> 상태 변수는 브라우저 메모리에 존재합니다. 페이지를 완전히 새로고침하면 초기값으로 돌아갑니다. 서버는 이 값을 볼 수 없습니다. 영구 데이터를 저장하려면 [세션 및 저장소](/docs/storage) 장을 참고하세요.

### builder 내부에 변수 정의하기

가장 흔히 하는 실수입니다.

```dart
Page(
  path: '/',
  builder: (data) {
    int counter = 0;
    return [
      .p('Değer: $counter'),
      .button(
        text: 'Artır',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

이 코드에서는 카운터가 절대 증가하지 않습니다. `setState()`가 호출될 때마다 `builder`가 다시 실행되어 `counter`가 매번 0으로 새로 정의되기 때문입니다. 변수를 `builder` 바깥으로 옮기세요.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .p('Değer: $counter'),
      .button(
        text: 'Artır',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

## 2. setState()는 어떻게 동작하나요?

`setState()`가 호출되면 다음 순서로 동작합니다.

1. 페이지의 `builder` 함수가 다시 실행됩니다.
2. 새로 생성된 UI를 브라우저의 현재 UI와 비교합니다.
3. 변경된 요소, 속성, 텍스트만 업데이트됩니다.
4. 이벤트 함수가 새로운 값으로 다시 등록됩니다.

페이지는 새로고침되지 않으며 서버로 요청을 보내지 않습니다. 모든 과정이 브라우저에서 이루어집니다.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .column(
        gap: .px(12),
        contents: [
          .h1('Sayaç'),
          .p('Mevcut değer: $counter'),
          .button(
            text: 'Artır',
            onClick: (details) {
              counter++;
              setState();
            },
          ),
        ],
      ),
    ];
  },
)
```

여기서는 `Mevcut değer` 텍스트만 업데이트됩니다. 제목과 버튼은 그대로 유지됩니다.

### 이벤트 함수는 항상 최신 상태를 유지합니다

`setState()`가 호출될 때마다 이벤트 함수도 함께 갱신됩니다. 따라서 이벤트 함수는 항상 변수의 가장 최신 값을 참조합니다.

## 3. 어떤 요소가 어떤 것인가요?

브라우저가 새 UI를 이전 UI와 매칭할 때는 각 요소가 무엇인지 알 수 있어야 합니다. Tutisella!는 이를 두 가지 방식으로 처리합니다.

- 블록에 `id`를 지정했다면 해당 ID를 기준으로 매칭합니다.
- `id`를 지정하지 않았다면 구조 내에서의 순서와 스타일을 사용합니다.

대부분의 경우 두 번째 방식만으로 충분합니다. 하지만 목록처럼 항목이 추가되거나 제거될 수 있는 구조에서는 각 항목에 고정된 `id`를 부여하는 것이 더 안전합니다.

```dart
List<String> tasks = ['Süt al', 'Kod yaz'];

.column(
  contents: [
    for (final task in tasks)
      .p(task, id: 'task-$task'),
  ],
)
```

`id` 값은 페이지 내에서 고유해야 합니다.

### 입력 필드

사용자가 입력 필드에 무언가를 입력했을 때 `setState()`는 그 내용을 지우지 않습니다. 필드는 `builder` 내부의 `value` 값이 변경되었을 때만 업데이트됩니다.

```dart
String name = '';

.inputText(
  id: 'name',
  placeholder: 'Adın',
  onInput: (details) {
    name = details.value;
  },
),
.p('Merhaba $name'),
```

사용자가 입력하는 동안 `setState()`를 호출하지 않더라도 변수를 최신 상태로 유지할 수 있습니다. 필요하다면 버튼을 눌렀을 때 호출하면 됩니다.

## 4. State 클래스

때로는 단 한 곳만 변경하고 싶을 수 있습니다. 이를 위해 페이지 전체를 다시 평가하는 것은 불필요합니다. `State`는 ID를 통해 블록을 직접 변경합니다.

```dart
.inputText(
  id: 'comment',
  placeholder: 'Yorum yaz',
  onInput: (details) {
    State('counter').setText('${details.value.length} / 200');
  },
),
.p('0 / 200', id: 'counter'),
```

사용자가 글자를 입력할 때마다 `counter` 텍스트만 변경됩니다. `builder`는 다시 실행되지 않습니다.

> `State`는 `id`가 지정된 블록에서만 동작합니다. ID를 찾을 수 없는 블록에 대해 호출해도 오류가 발생하지 않으며 아무 작업도 수행하지 않습니다.

### 변경 작업

| 메서드 | 설명 |
|---|---|
| `setText(metin)` | 텍스트를 변경하고 하위 블록을 모두 지웁니다. |
| `setDecoration(decoration)` | 기존 스타일에 새 스타일을 추가합니다. |
| `setAttributes(attributes)` | 속성을 업데이트합니다. `id`는 변경할 수 없습니다. |
| `setContents(liste)` | 하위 블록 전체를 교체합니다. |
| `setBlock(blok)` | 블록 전체를 새 블록으로 교체합니다. |
| `setValue(deger)` | 입력 필드의 값을 변경합니다. |
| `setChecked(secili)` | 체크박스를 선택하거나 해제합니다. |
| `setEnabled(acik)` | 블록을 활성화하거나 비활성화합니다. |
| `setVisible(gorunur)` | 블록을 표시하거나 숨깁니다. |
| `setEvents(olaylar)` | 이벤트 함수를 변경합니다. |
| `addContent(blok)` | 끝에 새 하위 블록을 추가합니다. |
| `removeContent(id)` | 지정된 ID의 하위 블록을 제거합니다. |
| `clearContents()` | 모든 하위 블록을 제거합니다. |
| `remove()` | 페이지에서 블록을 제거합니다. |
| `reset()` | `State`로 수행한 모든 변경 사항을 되돌립니다. |

파일 선택(`file`) 입력 필드에는 `setValue`로 비어 있지 않은 값을 설정할 수 없습니다. 이는 브라우저 보안 정책 때문입니다.

### 읽기 작업

| 메서드 | 반환값 |
|---|---|
| `getText()` | 블록의 텍스트입니다. |
| `getValue()` | 입력 필드의 값입니다. |
| `getChecked()` | 체크박스의 상태입니다. |
| `getDecoration()` | 블록의 인라인 CSS 값입니다. |
| `getAttributes()` | 블록의 속성입니다. |
| `getWidth()` | 픽셀 단위의 너비입니다. |
| `getHeight()` | 픽셀 단위의 높이입니다. |
| `exists()` | 블록이 페이지에 존재하는지 여부입니다. |

블록을 찾을 수 없는 경우 읽기 메서드는 `null`을 반환합니다.

### 포커스 및 스크롤

| 메서드 | 설명 |
|---|---|
| `focus()` | 블록에 포커스를 맞춥니다. |
| `blur()` | 포커스를 해제합니다. |
| `scrollTo()` | 블록이 화면에 보이도록 스크롤합니다. |

```dart
.button(
  text: 'Hatalı alana git',
  onClick: (details) {
    State('email').scrollTo();
    State('email').focus();
  },
)
```

### State 변경 사항은 유지됩니다

이것은 `State`를 사용할 때 알아야 할 가장 중요한 동작입니다.

`State`로 적용한 변경 사항은 이후 `setState()`가 호출되더라도 유지됩니다. `builder`가 어떤 결과를 생성하든 `State` 변경 사항이 그 위에 덮어씌워집니다.

```dart
String title = 'Merhaba';

Page(
  path: '/',
  builder: (data) => [
    .h1(title, id: 'title'),
    .button(
      text: 'Değiştir',
      onClick: (details) {
        State('title').setText('Değişti!');
      },
    ),
    .button(
      text: 'Yeniden çiz',
      onClick: (details) {
        title = 'Yeni başlık';
        setState();
      },
    ),
  ],
)
```

먼저 "Değiştir" 버튼을 누른 다음 "Yeniden çiz" 버튼을 눌러도 제목은 여전히 `Değişti!`로 유지됩니다. `State` 변경 사항이 `title` 변수보다 우선 적용되기 때문입니다.

변경 사항을 되돌리려면 `reset()`을 사용하세요.

```dart
State('title').reset();
```

`reset()`은 해당 블록의 모든 `State` 변경 사항을 삭제하고 `setState()`로 페이지를 새로 그립니다. 블록이 `builder` 출력에서 사라지면 해당 블록에 저장된 변경 사항도 자동으로 삭제됩니다.

## 5. 무엇을 선택해야 할까요?

| 상황 | 권장 사항 |
|---|---|
| 여러 곳이 동일한 데이터에 의존하는 경우 | `setState()` |
| 목록, 조건부 블록 또는 페이지 구조가 변경되는 경우 | `setState()` |
| 단일 텍스트나 스타일만 변경되는 경우 | `State` |
| 키를 입력할 때마다 실행되는 작업 | `State` |
| 입력 필드의 값을 읽는 경우 | `State(...).getValue()` |
| 블록에 포커스를 맞추거나 스크롤하는 경우 | `State` |

간단한 규칙입니다. 데이터를 변수에 보관한다면 `setState()`를, 화면의 한 부분만 즉시 변경한다면 `State`를 사용하세요.

같은 페이지에서 두 가지를 함께 사용할 수도 있습니다. 다만 같은 블록을 `State`와 `builder` 변수 양쪽으로 동시에 관리하면 `State` 변경 사항이 우선하게 됩니다. 하나의 블록은 한 가지 방식으로만 관리하도록 하세요.

## 6. 실전 예제: 할 일 목록

```dart
import 'package:tutisella/tutisella.dart';

List<String> tasks = [];

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          gap: .px(12),
          decoration: Decoration(
            maxWidth: .px(420),
          ),
          contents: [
            .h1('Görevler'),
            .inputText(
              id: 'task-input',
              placeholder: 'Yeni görev',
            ),
            .button(
              text: 'Ekle',
              onClick: (details) {
                final text = State('task-input').getValue();
                if (text == null || text.trim().isEmpty) {
                  return;
                }
                tasks.add(text.trim());
                State('task-input').setValue('');
                setState();
              },
            ),
            .p('${tasks.length} görev var', id: 'summary'),
            for (int i = 0; i < tasks.length; i++)
              .row(
                id: 'task-$i',
                gap: .px(8),
                contents: [
                  .p(tasks[i]),
                  .button(
                    text: 'Sil',
                    onClick: (details) {
                      tasks.removeAt(i);
                      setState();
                    },
                  ),
                ],
              ),
          ],
        ),
      ];
    },
  ),
];
```

이 예제에서 두 도구가 함께 사용된 점에 주목하세요.

- 할 일 목록이 변수에 저장되어 있으므로 `setState()`를 사용했습니다.
- 입력 필드의 값은 `State`로 읽고 비웠습니다. 이는 상태 데이터가 아니라 즉각적인 UI 동작이기 때문입니다.

## 7. 오버레이 구조

`showToast`, `showModal`, `showDialog`로 열린 알림과 창은 `setState()`가 호출되어도 사라지지 않습니다. 페이지가 다시 그려지는 동안에도 이러한 구조는 유지됩니다.

자세한 내용은 [Toast, Modal 및 Dialog](/docs/toast-modal-dialog) 장을 참고하세요.

## 8. 페이지가 바뀔 때

`setState()`는 현재 열려 있는 페이지에서만 동작합니다. 사용자가 다른 페이지로 이동했다면 이전 페이지에서 뒤늦게 도착한 `setState()` 호출은 조용히 무시됩니다. 덕분에 타이머나 대기 중인 작업이 잘못된 페이지를 망가뜨리지 않습니다.

`State`에도 동일한 규칙이 적용됩니다.

## 9. 서버에서의 동작

`setState()`와 `State`는 브라우저에서만 의미를 가집니다.

- 서버에서 `setState()`는 아무 작업도 하지 않습니다.
- 서버에서 `State` 메서드는 아무 작업도 하지 않으며, 읽기 메서드는 `null`을 반환합니다.

따라서 이러한 호출은 이벤트 함수 내부나 `pageStarted` 안에서 수행하세요. 서버와 클라이언트의 구분에 대해서는 [서버 및 클라이언트 통신](/docs/server-and-client) 장을 참고하세요.

## 10. 자주 발생하는 실수

**카운터가 증가하지 않습니다.**
변수를 `builder` 내부에 정의했을 가능성이 높습니다. 다시 그려질 때마다 초기화되므로 변수를 `builder` 바깥으로 옮기세요.

**변수는 바뀌었는데 화면이 바뀌지 않습니다.**
`setState()` 호출을 빠뜨렸을 것입니다. 변수만 변경해서는 UI가 자동으로 업데이트되지 않습니다.

**`State` 호출이 아무 반응도 하지 않습니다.**
블록에 `id`를 지정하지 않았거나, `id` 오타가 있거나, 현재 페이지에 해당 블록이 없을 수 있습니다. `State('id').exists()`로 확인할 수 있습니다.

**`builder`가 바뀌어도 화면이 변하지 않습니다.**
이전에 해당 블록에 `State`로 변경을 가했을 수 있습니다. 변경 사항은 유지되므로 `reset()`으로 초기화하세요.

**목록 항목이 서로 뒤섞입니다.**
항목에 고정되고 고유한 `id`를 부여하세요.

**페이지가 멈춥니다.**
`builder` 내부에서 `setState()`를 호출했을 것입니다. 그릴 때마다 다시 그리기를 유발하게 됩니다. `setState()`는 이벤트 함수나 지연 작업 내부에서만 호출해야 합니다.

**`setState()`를 너무 자주 호출해서 페이지가 느려졌습니다.**
호출할 때마다 `builder` 함수가 실행됩니다. 여러 변수를 변경했다면 먼저 모두 업데이트한 뒤 `setState()`를 한 번만 호출하세요. 자주 반복되는 작은 업데이트에는 `State`를 사용하세요.

## 요약

| 항목 | 설명 |
|---|---|
| 상태는 어디에? | `builder` 바깥의 Dart 변수에 저장합니다. |
| `setState()` | `builder`를 다시 실행하고 차이점만 업데이트합니다. |
| `State('id')` | 단일 블록을 직접 변경하거나 읽습니다. |
| `State`는 유지됨 | `builder` 출력 위에 덮어씌워지며 `reset()`으로 삭제됩니다. |
| `id`는 중요함 | 요소 매칭과 `State` 사용에 필요합니다. |
| 브라우저 전용 | 서버에서는 이 호출들이 동작하지 않습니다. |
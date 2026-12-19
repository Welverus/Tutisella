# Attributes와 이벤트

웹 페이지에 있는 컴포넌트의 외관은 `Decoration` 클래스로 관리할 수 있습니다. 하지만 컴포넌트가 사용자와 어떻게 상호작용하는지, 어떤 HTML 속성을 가지는지, 그리고 특정 상황에서 어떤 동작을 수행할지도 정의해야 합니다.

예를 들어 버튼이 클릭되었을 때 작업을 수행하거나, 텍스트 입력 필드에 작성된 값을 읽거나, 마우스 커서가 컴포넌트 위로 올라왔을 때를 감지하고 싶을 수 있습니다.

Tutisella!에서는 이러한 작업을 `Attributes` 클래스와 이벤트 함수를 통해 수행할 수 있습니다.

## 1. Attributes란 무엇인가요?

HTML에서 요소에 추가 정보와 동작을 부여하는 특성을 **attribute**, 한국어로는 **속성**이라고 합니다.

아래 HTML 코드를 살펴봅시다.

```html
<input
  type="text"
  placeholder="책 제목"
  required
  maxlength="100"
>
```

이 예제에서는 `input` 요소에 네 가지 다른 속성이 정의되어 있습니다.

| 속성 | 역할 |
|---|---|
| `type` | 입력 필드의 유형을 결정합니다. |
| `placeholder` | 필드가 비어 있을 때 표시할 설명을 지정합니다. |
| `required` | 필드를 필수로 입력하도록 지정합니다. |
| `maxlength` | 입력할 수 있는 최대 문자 수를 제한합니다. |

Tutisella!에서는 같은 구조를 다음과 같이 작성할 수 있습니다.

```dart
Block.inputText(
  attributes: Attributes(
    placeholder: HtmlPlaceholder('책 제목'),
    required: HtmlRequired.yes,
    maxLength: HtmlMaxLength(100),
  ),
)
```

Tutisella!는 HTML 속성을 Dart 클래스를 통해 표현합니다. 이를 통해 개발 환경의 자동 완성 및 타입 검사 기능을 활용할 수 있습니다.

> Tutisella! 소스 코드에서는 `Attributes` 클래스에 대해 `Attributes`라는 타입 별칭도 정의되어 있습니다. 두 클래스 이름 중 어떤 것이든 사용할 수 있습니다. 다만 Block에 있는 매개변수 이름은 `attributes`입니다.

```dart
typedef Attributes = Attributes;
```

[소스 코드 보기 | Attributes 클래스](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/attributes.dart)

## 2. 속성 정의하기

Tutisella!에는 많은 HTML 속성에 대응하는 전용 Dart 클래스가 있습니다.

| HTML 속성 | Tutisella! 대응 클래스 |
|---|---|
| `title` | `HtmlTitle` |
| `placeholder` | `HtmlPlaceholder` |
| `disabled` | `HtmlDisabled` |
| `required` | `HtmlRequired` |
| `maxlength` | `HtmlMaxLength` |
| `readonly` | `HtmlReadOnly` |
| `checked` | `HtmlChecked` |
| `alt` | `HtmlAlt` |
| `aria-label` | `HtmlAriaLabel` |
| `aria-pressed` | `HtmlAriaPressed` |

예를 들어 버튼에 설명을 추가하고 버튼을 비활성화해 봅시다.

```dart
Block.button(
  text: '저장',
  attributes: Attributes(
    title: HtmlTitle('변경 사항 저장'),
    disabled: HtmlDisabled.yes,
    ariaLabel: HtmlAriaLabel('저장'),
  ),
)
```

일부 속성은 미리 정의된 값을 제공합니다.

```dart
HtmlDisabled.yes
HtmlDisabled.no

HtmlRequired.yes
HtmlRequired.no
```

Dart의 컨텍스트 기반 축약 표기 기능을 사용하면 이러한 표현을 더 간결하게 작성할 수 있습니다.

```dart
Block.button(
  text: '저장',
  attributes: Attributes(
    disabled: .yes,
    required: .no,
  ),
)
```

속성이 해당 HTML 요소에서 지원되는지 주의해야 합니다. 예를 들어 `required` 속성은 텍스트 입력 필드에서는 의미가 있지만 일반 버튼에서는 동작하지 않습니다.

### 기본 제공 Block 매개변수

일부 기본 제공 Block 메서드는 자주 사용되는 HTML 속성을 직접 매개변수로 제공합니다.

```dart
Block.inputText(
  id: 'username',
  placeholder: '사용자 이름',
  maxLength: 30,
  isRequired: true,
)
```

이 방식의 내부에서도 해당 속성들이 생성되어 Block 객체로 전달됩니다.

[소스 코드 보기 | Block 생성 메커니즘](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

[모든 HTML 속성 살펴보기](https://github.com/Welverus/Tutisella/tree/main/lib/src/attributes)

## 3. Raw로 사용자 정의 속성 정의하기

전용 클래스가 없거나 직접 정의하고 싶은 HTML 속성은 `raw` 매개변수를 사용하여 지정할 수 있습니다.

```dart
Block(
  tag: 'article',
  text: '굴뚝새',
  attributes: Attributes(
    raw: {
      'data-book-id': '42',
      'data-category': 'novel',
      'data-price': 150,
    },
  ),
)
```

생성된 HTML 문서에서 해당 요소는 기본적으로 다음과 같은 속성을 가지게 됩니다.

```html
<article
  data-book-id="42"
  data-category="novel"
  data-price="150"
>
  굴뚝새
</article>
```

`raw` 매개변수는 `Map<String, Object?>` 타입의 값을 받습니다.

지원되는 기본 값 타입은 다음과 같습니다.

- `String`
- `num`
- `bool`
- `null`

동일한 속성이 타입이 지정된 매개변수와 `raw` 내부에 모두 정의된 경우 `Attributes.toMap()`을 생성할 때 `raw` 내부의 값이 우선 적용됩니다.

### DataAttributes

HTML의 `data-*` 속성은 요소에 애플리케이션 고유의 추가 정보를 연결할 수 있게 해줍니다.

Tutisella!는 이 목적을 위해 전용 `dataAttributes` 매개변수를 제공합니다.

```dart
Block(
  tag: 'article',
  text: '굴뚝새',
  attributes: Attributes(
    dataAttributes: {
      'book-id': HtmlDataValue.text('42'),
      'price': HtmlDataValue.number(150),
      'available': HtmlDataValue.boolean(true),
    },
  ),
)
```

이 정의의 결과로 다음과 같은 HTML 속성이 생성됩니다.

```html
data-book-id="42"
data-price="150"
data-available="true"
```

`data-*` 속성은 사용자가 볼 수 있다는 점을 잊지 마세요. 이 필드에 비밀번호, API 키 또는 기타 민감한 정보를 저장해서는 안 됩니다.

[MDN | HTML dataset 속성](https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/dataset)

## 4. 속성 검사 및 테스트하기

`Attributes` 클래스는 생성한 속성을 다양한 데이터 형식으로 확인할 수 있는 메서드를 제공합니다.

```dart
final attributes = Attributes(
  placeholder: HtmlPlaceholder('책 제목'),
  required: HtmlRequired.yes,
  raw: {
    'data-source': 'catalog',
  },
);
```

### toMap()

속성을 Dart 컬렉션으로 변환합니다.

```dart
final values = attributes.toMap();

print(values['placeholder']);
print(values['required']);
print(values.containsKey('data-source'));
```

출력:

```text
책 제목
true
true
```

이 메서드를 통해 특정 속성이 정의되어 있는지와 어떤 값을 가지고 있는지 확인할 수 있습니다.

### toHTML()

속성을 HTML에서 사용할 수 있는 문자열로 변환합니다.

```dart
print(attributes.toHTML());
```

출력:

```html
placeholder="책 제목" required data-source="catalog"
```

### toJson()

속성을 JSON 형식의 `String` 값으로 변환합니다.

```dart
print(attributes.toJson());
```

```json
{
  "placeholder": "책 제목",
  "required": true,
  "data-source": "catalog"
}
```

이벤트 함수는 이 변환에 포함되지 않습니다. Tutisella!는 이벤트와 HTML 속성을 별도의 구조로 관리합니다.

### copyWith()

기존 `Attributes` 객체의 특정 속성만 변경하여 새로운 객체를 생성할 수 있습니다.

```dart
final updatedAttributes = attributes.copyWith(
  placeholder: HtmlPlaceholder('저자 이름'),
  required: HtmlRequired.no,
);
```

이 작업은 원본 `attributes` 객체를 변경하지 않습니다.

## 5. 이벤트란 무엇인가요?

웹 애플리케이션에서 사용자나 브라우저에 의해 수행되는 특정 동작을 **event**, 한국어로는 **이벤트**라고 합니다.

버튼을 클릭하거나, 키보드에서 키를 누르거나, 페이지를 스크롤하거나, 폼을 제출하는 것이 이에 해당합니다.

Tutisella!에서는 Dart 함수로 이벤트를 수신할 수 있습니다.

가장 간단한 예제를 버튼으로 살펴봅시다.

```dart
Block.button(
  text: '클릭하세요',
  onClick: (details) {
    print('버튼이 클릭되었습니다.');
  },
)
```

사용자가 버튼을 클릭할 때마다 `onClick` 매개변수에 전달한 함수가 실행됩니다.

같은 동작을 `Attributes`를 통해서도 정의할 수 있습니다.

```dart
Block.button(
  text: '클릭하세요',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('버튼이 클릭되었습니다.');
    }),
  ),
)
```

`Attributes`를 통해 이벤트를 정의하면 해당 이벤트 매개변수를 직접 제공하지 않는 Block 메서드에서도 상호작용을 구현할 수 있습니다.

예를 들어 문단이 클릭되었을 때를 감지할 수 있습니다.

```dart
Block.p(
  '이 텍스트를 클릭하세요.',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('문단이 클릭되었습니다.');
    }),
  ),
)
```

사용자 동작을 수행하는 컴포넌트를 설계할 때는 키보드 접근성을 위해 `Block.button`처럼 목적에 맞는 HTML 요소를 사용하는 것이 좋습니다.

## 6. EventDetails 클래스

Tutisella!에서 이벤트 함수의 기본 타입은 다음과 같이 정의되어 있습니다.

```dart
typedef EventCallback = void Function(EventDetails details);
```

이벤트가 발생하면 Tutisella!는 해당 함수에 `EventDetails` 객체를 전달합니다.

이 객체를 통해 이벤트 유형, 발생한 요소, 마우스 좌표, 키보드 정보 등 다양한 데이터에 접근할 수 있습니다.

```dart
Block.button(
  id: 'save-button',
  text: '저장',
  onClick: (details) {
    print(details.type);
    print(details.id);
    print(details.clientX);
    print(details.clientY);
  },
)
```

예상 출력은 다음과 같습니다.

```text
click
save-button
425
280
```

### 자주 사용되는 EventDetails 속성

| 속성 | 설명 |
|---|---|
| `type` | 발생한 이벤트의 유형입니다. |
| `id` | 이벤트 리스너가 연결된 요소의 ID입니다. |
| `target` | 이벤트가 시작된 대상입니다. |
| `currentTarget` | 이벤트 리스너가 연결된 대상입니다. |
| `value` | 대상 입력 필드의 현재 값입니다. |
| `checked` | 대상 요소의 체크 상태입니다. |
| `key` | 키보드에서 눌린 키의 값입니다. |
| `code` | 키보드 물리 키의 코드입니다. |
| `clientX` | 뷰포트 기준 가로 좌표입니다. |
| `clientY` | 뷰포트 기준 세로 좌표입니다. |
| `pageX` | 문서 기준 가로 좌표입니다. |
| `pageY` | 문서 기준 세로 좌표입니다. |
| `button` | 해당하는 마우스 버튼입니다. |
| `ctrlKey` | Ctrl 키가 눌려 있는지 여부입니다. |
| `shiftKey` | Shift 키가 눌려 있는지 여부입니다. |
| `altKey` | Alt 키가 눌려 있는지 여부입니다. |
| `timeStamp` | 이벤트가 발생한 시간 정보입니다. |

모든 이벤트가 모든 속성을 제공하는 것은 아닙니다. 예를 들어 키보드 이벤트에는 마우스 좌표가 없을 수 있습니다. 따라서 많은 속성이 nullable로 정의되어 있습니다.

[소스 코드 보기 | EventDetails 및 EventCallback](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/event_details.dart)

## 7. Target과 CurrentTarget의 차이

중첩된 Block 구조에서는 `target`과 `currentTarget` 개념을 정확히 이해하는 것이 중요합니다.

아래 예제를 살펴봅시다.

```dart
Block.button(
  id: 'save-button',
  contents: [
    Block.span(
      '저장',
      id: 'save-text',
    ),
  ],
  onClick: (details) {
    print(details.target.id);
    print(details.currentTarget.id);
  },
)
```

이 예제에서는 버튼 안에 `span` 요소가 들어 있습니다.

```text
button (save-button)
└── span (save-text)
```

사용자가 텍스트 위를 직접 클릭하면 다음과 같은 출력이 나옵니다.

```text
save-text
save-button
```

이벤트가 `span` 요소에서 시작되어 상위 요소인 `button`에 있는 이벤트 리스너까지 전달되었기 때문입니다.

| 속성 | 값 |
|---|---|
| `details.target.id` | `save-text` |
| `details.currentTarget.id` | `save-button` |
| `details.id` | `save-button` |

이벤트가 시작된 요소에서 상위 요소로 전파되는 현상을 **Event Bubbling**이라고 합니다.

### 대상 요소의 속성 읽기

`target`과 `currentTarget`은 `EventTargetDetails` 타입의 객체입니다.

```dart
onClick: (details) {
  print(details.currentTarget.tag);
  print(details.currentTarget.text);
  print(details.currentTarget.className);
  print(details.currentTarget.disabled);
  print(details.currentTarget.clientWidth);
  print(details.currentTarget.clientHeight);
},
```

미리 정의된 대응 속성이 없는 브라우저 속성도 `get<T>()` 메서드로 읽을 수 있습니다.

```dart
final title = details.currentTarget.get<String>('title');
```

사용자 정의 데이터 속성에도 접근할 수 있습니다.

```dart
final bookId = details.currentTarget.get<String>(
  'dataset.bookId',
);
```

이 표현은 HTML에 있는 `data-book-id` 속성의 값을 읽습니다.

[MDN | Event.currentTarget](https://developer.mozilla.org/en-US/docs/Web/API/Event/currentTarget)

## 8. 마우스 이벤트

마우스 이벤트를 사용하면 사용자의 커서 움직임과 마우스 버튼으로 수행하는 작업을 추적할 수 있습니다.

| 이벤트 | 발생 시점 |
|---|---|
| `onClick` | 요소를 클릭했을 때 |
| `onMouseEnter` | 마우스가 요소 영역에 들어갔을 때 |
| `onMouseLeave` | 마우스가 요소 영역에서 벗어났을 때 |
| `onMouseMove` | 마우스가 요소 위에서 움직일 때 |
| `onMouseDown` | 마우스 버튼을 눌렀을 때 |
| `onMouseUp` | 마우스 버튼을 떼었을 때 |
| `onMouseOver` | 마우스가 요소 또는 하위 요소 위로 올라왔을 때 |
| `onMouseOut` | 마우스가 해당 대상의 영역에서 벗어났을 때 |
| `onWheel` | 마우스 휠을 움직였을 때 |

이제 마우스 커서가 버튼 위로 올라왔을 때를 감지하는 예제를 만들어 봅시다.

```dart
Page(
  path: '/',
  builder: (data) => [
    Block.button(
      text: '도서 상세 정보',
      attributes: Attributes(
        onMouseEnter: HtmlOnMouseEnter((details) {
          State('info').setText('도서의 상세 정보를 확인하세요.');
        }),
        onMouseLeave: HtmlOnMouseLeave((details) {
          State('info').setText('');
        }),
      ),
    ),
    Block.p(
      '',
      id: 'info',
    ),
  ],
)
```

마우스가 버튼 위로 올라가면 설명이 표시됩니다. 버튼에서 벗어나면 설명이 사라집니다.

여기서는 `State` 클래스를 사용하여 `info` ID를 가진 컴포넌트의 텍스트만 변경했습니다.

### MouseEnter와 MouseOver의 차이

`mouseenter` 이벤트는 요소의 경계 안으로 들어갈 때 발생하며 상위 요소로 전파되지 않습니다.

반면 `mouseover` 이벤트는 전파됩니다. 하위 요소 사이를 이동하면 상위 요소의 리스너가 다시 실행될 수 있습니다.

중첩된 컴포넌트로 이루어진 카드 위에 마우스가 올라왔는지 감지하려면 일반적으로 `onMouseEnter`와 `onMouseLeave`를 사용하는 것이 더 적합합니다.

[MDN | MouseEnter와 MouseOver 비교](https://developer.mozilla.org/en-US/docs/Web/API/Element/mouseenter_event)

## 9. 키보드 이벤트

키보드 이벤트를 사용하면 사용자가 어떤 키를 눌렀는지, 그리고 보조 키가 함께 눌려 있는지 확인할 수 있습니다.

```dart
Block.inputText(
  id: 'search',
  placeholder: '도서 검색',
  attributes: Attributes(
    onKeyDown: HtmlOnKeyDown((details) {
      if (details.key == 'Enter') {
        final query = details.value;

        print('검색할 도서: $query');
      }
    }),
  ),
)
```

사용자가 텍스트 필드에서 Enter 키를 누르면 검색 작업을 시작할 수 있습니다.

여러 키를 함께 누르는 조합도 확인할 수 있습니다.

```dart
onKeyDown: HtmlOnKeyDown((details) {
  if (details.ctrlKey == true &&
      details.key?.toLowerCase() == 's') {
    details.preventDefault();

    print('저장 작업이 시작되었습니다.');
  }
}),
```

이 예제에서는 사용자가 Ctrl + S 키를 누르면 리스너에 전달된 이벤트의 기본 동작이 차단되고 우리가 정의한 작업이 실행됩니다.

| 속성 | 역할 |
|---|---|
| `onKeyDown` | 키를 눌렀을 때 실행됩니다. |
| `onKeyUp` | 키를 떼었을 때 실행됩니다. |
| `details.key` | 키가 생성한 값을 반환합니다. |
| `details.code` | 물리 키의 코드를 반환합니다. |
| `details.repeat` | 키를 계속 누르고 있어 이벤트가 반복되는지 여부를 나타냅니다. |

## 10. 폼 및 입력 이벤트

사용자로부터 데이터를 입력받는 애플리케이션에서 가장 자주 마주치는 이벤트로는 `onInput`, `onChange`, `onSubmit` 이벤트가 있습니다.

### OnInput

입력 필드의 값이 사용자에 의해 변경될 때마다 실행됩니다.

```dart
Block.inputText(
  id: 'username',
  placeholder: '사용자 이름',
  onInput: (details) {
    print(details.value);
  },
)
```

사용자가 순서대로 `D`, `a`, `r`, `t` 문자를 입력하면 다음과 같은 출력이 나옵니다.

```text
D
Da
Dar
Dart
```

이 이벤트는 실시간 검색, 글자 수 세기, 즉시 유효성 검사 작업에 사용할 수 있습니다.

### OnChange

입력 필드의 변경 사항이 브라우저에 의해 확정되었을 때 실행됩니다. 이벤트가 발생하는 시점은 사용된 HTML 요소에 따라 달라집니다.

```dart
Block.inputText(
  placeholder: '이메일 주소',
  onChange: (details) {
    print('새 값: ${details.value}');
  },
)
```

텍스트 필드에서는 일반적으로 사용자가 값을 변경한 뒤 필드의 포커스를 잃을 때 발생합니다.

### OnSubmit

폼이 제출될 때 실행됩니다.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final username = State('username').getValue();

    print('사용자 이름: $username');
  },
  contents: [
    Block.formLabel(
      '사용자 이름',
      forId: 'username',
    ),
    Block.inputText(
      id: 'username',
      isRequired: true,
    ),
    Block.submit('전송'),
  ],
)
```

`preventDefault()`를 사용하여 브라우저의 기본 폼 제출 동작을 막았습니다. 덕분에 폼 데이터를 Dart 코드 내부에서 처리할 수 있습니다.

## 11. 이벤트 동작 제어하기

`EventDetails` 클래스는 이벤트의 기본 동작과 전파 방식을 제어할 수 있는 세 가지 중요한 메서드를 제공합니다.

### preventDefault()

취소 가능한 이벤트에서 브라우저가 수행하는 기본 동작을 막습니다.

```dart
details.preventDefault();
```

예를 들어 폼의 표준 HTTP 전송을 막기 위해 사용할 수 있습니다.

### stopPropagation()

이벤트가 다른 요소로 전파되는 것을 중단합니다.

```dart
Block(
  tag: 'div',
  onClick: (details) {
    print('바깥 영역이 클릭되었습니다.');
  },
  contents: [
    Block.button(
      text: '삭제',
      onClick: (details) {
        details.stopPropagation();

        print('삭제 버튼이 클릭되었습니다.');
      },
    ),
  ],
)
```

사용자가 삭제 버튼을 클릭하면 다음 메시지만 표시됩니다.

```text
삭제 버튼이 클릭되었습니다.
```

`stopPropagation()`을 사용하지 않았다면 클릭 이벤트가 상위 요소의 리스너에도 도달했을 것입니다.

### stopImmediatePropagation()

이벤트의 전파를 중단하고, 같은 대상에 등록되어 아직 실행되지 않은 다른 이벤트 리스너의 실행도 막습니다.

```dart
details.stopImmediatePropagation();
```

| 메서드 | 기본 동작 차단 | 전파 중단 |
|---|---|---|
| `preventDefault()` | 예, 이벤트가 취소 가능한 경우 | 아니요 |
| `stopPropagation()` | 아니요 | 예 |
| `stopImmediatePropagation()` | 아니요 | 예 |

더 자세한 내용은 해당 브라우저 문서를 참고할 수 있습니다.

- [MDN | preventDefault](https://developer.mozilla.org/en-US/docs/Web/API/Event/preventDefault)
- [MDN | stopPropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopPropagation)
- [MDN | stopImmediatePropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopImmediatePropagation)

## 12. 런타임에 속성 변경하기

Block이 생성된 후 속성을 읽거나 변경하려면 `State` 클래스를 활용할 수 있습니다.

먼저 버튼을 하나 정의해 봅시다.

```dart
Block.button(
  id: 'save-button',
  text: '저장',
  disabled: true,
)
```

### 현재 속성 읽기

```dart
final attributes = State('save-button').getAttributes();

print(attributes);
```

특정 속성이 존재하는지 확인할 수 있습니다.

```dart
final isDisabled = State('save-button')
    .getAttributes()
    .containsKey('disabled');

print(isDisabled);
```

HTML에서는 `disabled`와 같은 불리언 속성이 존재하는 것 자체가 해당 기능이 활성화되어 있음을 나타냅니다.

따라서 `disabled` 속성을 확인할 때는 해당 속성이 존재하는지 여부를 확인하는 것이 적절합니다.

### 속성 업데이트하기

```dart
State('save-button').setAttributes(
  Attributes(
    disabled: .no,
    title: HtmlTitle('이제 저장할 수 있습니다.'),
  ),
);
```

버튼의 활성화 상태를 변경하는 더 간단한 메서드도 있습니다.

```dart
State('save-button').setEnabled(true);
```

### 이벤트 업데이트하기

Block에 등록된 이벤트 리스너를 런타임에 변경할 수 있습니다.

```dart
State('save-button').setEvents({
  'click': (details) {
    print('새 클릭 동작이 실행되었습니다.');
  },
  'mouseenter': (details) {
    print('마우스가 버튼 위에 있습니다.');
  },
});
```

`setEvents()`는 기존 이벤트 집합을 전달된 새 이벤트 집합으로 교체합니다.

모든 이벤트 리스너를 제거하려면 빈 컬렉션을 전달하면 됩니다.

```dart
State('save-button').setEvents({});
```

이러한 작업에 사용되는 `State` 메서드는 브라우저의 실제 요소와 함께 동작합니다. 따라서 해당 Block이 이미 생성되어 접근 가능한 상태여야 합니다.

[소스 코드 보기 | State 작업](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)

## 13. 실전 예제: 즐겨찾기 버튼

이제 지금까지 배운 기능들을 하나로 모아 도서의 즐겨찾기 상태를 전환할 수 있는 인터페이스를 만들어 봅시다.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('굴뚝새'),

      Block.button(
        id: 'favorite',
        text: '즐겨찾기',
        attributes: Attributes(
          ariaPressed: .falseValue,

          dataAttributes: {
            'book-id': HtmlDataValue.text('42'),
          },

          onMouseEnter: HtmlOnMouseEnter((details) {
            State('hint').setText(
              '즐겨찾기 상태를 변경하려면 클릭하세요.',
            );
          }),

          onMouseLeave: HtmlOnMouseLeave((details) {
            State('hint').setText('');
          }),

          onClick: HtmlOnClick((details) {
            final button = State('favorite');
            final attributes = button.getAttributes();

            final selected =
                attributes['aria-pressed'] == 'true';

            button.setAttributes(
              Attributes(
                ariaPressed: HtmlAriaPressed.fromBool(
                  !selected,
                ),
              ),
            );

            State('result').setText(
              selected
                  ? '즐겨찾기에서 제거되었습니다.'
                  : '즐겨찾기에 추가되었습니다.',
            );
          }),
        ),
      ),

      Block.p('', id: 'hint'),

      Block.p(
        '아직 선택되지 않았습니다.',
        id: 'result',
      ),
    ],
  ),
];
```

이 예제에서 수행한 작업을 살펴봅시다.

1. `dataAttributes`로 버튼에 도서 번호를 연결했습니다.
2. `ariaPressed`로 버튼의 초기 상태를 지정했습니다.
3. `onMouseEnter`로 마우스 커서가 버튼 위로 올라왔을 때를 감지했습니다.
4. `onMouseLeave`로 안내 문구를 제거했습니다.
5. `onClick`으로 사용자의 클릭 동작을 감지했습니다.
6. `getAttributes()`로 현재 즐겨찾기 상태를 읽었습니다.
7. `setAttributes()`로 버튼의 상태를 변경했습니다.
8. `setText()`로 작업 결과를 사용자에게 알렸습니다.

`aria-pressed` 속성은 켜고 끌 수 있는 버튼의 상태를 보조 기술에 알리기 위해 사용됩니다.

이 예제에서는 즐겨찾기 정보가 현재 인터페이스 상에서만 유지됩니다. 정보를 영구적으로 저장하려면 저장소 시스템이나 서버 서비스를 사용해야 합니다.

[MDN | aria-pressed 속성](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-pressed)

## 14. 이벤트는 내부적으로 어떻게 동작하나요?

Tutisella!에서 정의한 Dart 함수가 HTML 문서에 어떻게 반영되는지 궁금할 수 있습니다.

아래 Block을 살펴봅시다.

```dart
Block.button(
  id: 'example',
  text: '클릭',
  onClick: (details) {
    print('클릭되었습니다.');
  },
)
```

서버가 이 컴포넌트를 HTML 형식으로 변환하면 다음과 비슷한 출력을 생성합니다.

```html
<button
  id="example"
  type="button"
  data-tutisella-id="0"
>
  클릭
</button>
```

HTML 안에 `onclick` 속성이 없다는 것을 알 수 있습니다.

Tutisella!는 이벤트 함수를 HTML 속성과 분리된 별도의 컬렉션에 저장합니다.

`Attributes` 클래스에 있는 `events` 속성은 기본적으로 다음과 같은 방식으로 동작합니다.

```dart
Map<String, EventCallback> get events => {
  if (onClick != null)
    'click': onClick!.callback,

  if (onMouseEnter != null)
    'mouseenter': onMouseEnter!.callback,

  if (onMouseLeave != null)
    'mouseleave': onMouseLeave!.callback,
};
```

클라이언트 측 JavaScript가 실행되면 Tutisella!는 Block 트리를 평가하여 해당 HTML 요소를 찾고, 브라우저의 `addEventListener()` 메커니즘으로 이벤트 리스너를 연결합니다.

이 과정을 단순화하면 다음과 같이 나타낼 수 있습니다.

```text
Attributes
    │
    ├── toMap()
    │     └── HTML 속성
    │
    └── events
          └── Dart 이벤트 함수
                    │
                    ▼
            클라이언트 초기화
                    │
                    ▼
          data-tutisella-id로
          HTML 요소 찾기
                    │
                    ▼
            addEventListener()
                    │
                    ▼
              사용자 동작
                    │
                    ▼
          EventDetails 생성
                    │
                    ▼
           Dart 함수 실행
```

인터페이스가 다시 평가될 때 Tutisella!는 기존 이벤트 연결도 함께 확인합니다. 계속 사용되는 리스너의 함수는 업데이트하고, 더 이상 사용되지 않는 연결은 제거합니다.

이 메커니즘은 인터페이스가 업데이트되는 동안 동일한 이벤트가 불필요하게 여러 번 중복 연결되는 것을 방지합니다.

- [소스 코드 보기 | HTML 속성 생성](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/html_attribute_value.dart)
- [소스 코드 보기 | 이벤트 컬렉션 생성](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/attributes/attributes.dart#L1016-L1131)
- [소스 코드 보기 | HTML 요소에 이벤트 연결](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/state/reactive_web.dart#L168-L297)

## 요약

Tutisella!에서는 컴포넌트의 구조, 외관, 속성, 그리고 사용자 상호작용이 서로 연관된 여러 클래스를 통해 관리됩니다.

| 클래스 | 역할 |
|---|---|
| `Block` | 컴포넌트의 구조와 콘텐츠 |
| `Decoration` | 컴포넌트의 CSS 속성 |
| `Attributes` | HTML 속성 및 이벤트 정의 |
| `EventDetails` | 발생한 이벤트에 관한 정보 |
| `EventTargetDetails` | 이벤트와 관련된 대상의 속성 |
| `State` | 런타임에 컴포넌트 읽기 및 업데이트 |

이러한 구조를 함께 활용하면 사용자 상호작용에 응답하고, 자체 상태를 업데이트하며, 브라우저 기능을 활용하는 컴포넌트를 개발할 수 있습니다.

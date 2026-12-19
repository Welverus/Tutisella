# 아이콘과 클립보드

UI에서 아이콘마다 외부 파일이나 폰트 패키지를 추가할 필요가 없습니다. Tutisella!는 1,500개 이상의 내장 벡터 아이콘과 브라우저 클립보드에 접근할 수 있는 간단한 `Clipboard` 클래스를 기본으로 제공합니다.

| 도구 | 역할 |
|---|---|
| `Icons` 및 `.icon()` | 내장 벡터 아이콘(`svg`)을 표시합니다. |
| `Clipboard` | 클립보드에 텍스트를 복사하고, 클립보드에서 텍스트를 읽고, 클립보드를 비웁니다. |

## 1. 아이콘 (Icons)

아이콘을 표시하려면 `Block.icon(...)` 또는 줄여서 `.icon(...)`을 사용합니다.

```dart
.icon(
  Icons.user,
  size: 28,
  color: Colors.turquoise,
)
```

| 매개변수 | 기본값 | 설명 |
|---|---|---|
| `icon` | 필수 | `Icons` 클래스에서 선택한 `IconData` 아이콘입니다. |
| `id` | `null` | 블록의 ID입니다. |
| `weight` | `.regular` | 아이콘의 굵기와 스타일(`IconWeight`)입니다. |
| `size` | `24` | 너비와 높이(픽셀)입니다. |
| `color` | `null` | 아이콘 색상입니다. 비어 있으면 상위 블록의 텍스트 색상을 따릅니다. |
| `label` | `null` | 스크린 리더를 위한 접근성 설명입니다. |
| `decoration` | `null` | 추가 CSS 속성입니다. |
| `attributes` | `null` | HTML 속성 및 이벤트입니다. |
| `onClick` | `null` | 클릭 이벤트입니다. |

> `color`를 지정하지 않으면 아이콘은 `currentColor`를 사용합니다. 즉, 버튼이나 텍스트 안에 넣었을 때 해당 위치의 색상을 자동으로 가져옵니다.

### 아이콘 굵기 (IconWeight)

모든 아이콘은 여섯 가지 굵기와 스타일로 제공됩니다.

| 값 | 설명 |
|---|---|
| `IconWeight.regular` | 표준 선 굵기입니다 (기본값). |
| `IconWeight.thin` | 얇은 선입니다. |
| `IconWeight.light` | 가벼운 선입니다. |
| `IconWeight.bold` | 굵은 선입니다. |
| `IconWeight.fill` | 내부가 채워진 형태입니다. |
| `IconWeight.duotone` | 두 가지 톤(반투명 채움)입니다. |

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

### 버튼 안에서 아이콘 사용하기

`.button(...)` 안에 `contents`를 사용하여 아이콘과 텍스트를 배치할 수 있습니다.

```dart
.button(
  contents: [
    .icon(Icons.trash, size: 18),
    .span('삭제'),
  ],
  onClick: (details) {
    print('삭제되었습니다.');
  },
)
```

### 접근성

아이콘이 단순한 시각적 장식 목적이라면 `label`을 비워 둘 수 있습니다(스크린 리더에서 숨겨집니다). 아이콘 자체가 독립적인 의미를 갖는 경우(예: 아이콘만으로 구성된 버튼)에는 `label`을 지정해야 합니다.

```dart
.icon(
  Icons.magnifyingGlass,
  size: 20,
  label: '검색',
)
```

## 2. 클립보드 (Clipboard)

`Clipboard` 클래스를 사용하면 사용자의 시스템 클립보드에 텍스트를 쓰거나, 클립보드에 있는 텍스트를 읽고, 클립보드를 비울 수 있습니다.

| 메서드 | 반환값 | 설명 |
|---|---|---|
| `Clipboard.copy(text)` | `Future<bool>` | 전달된 텍스트를 클립보드에 복사합니다. 성공하면 `true`를 반환합니다. |
| `Clipboard.paste()` | `Future<String?>` | 클립보드에 있는 텍스트를 읽습니다. 실패하면 `null`을 반환합니다. |
| `Clipboard.clear()` | `Future<bool>` | 클립보드를 빈 텍스트로 초기화합니다. |

### 클립보드에 복사하기

```dart
bool copied = false;

Page(
  path: '/',
  builder: (data) => [
    .button(
      contents: [
        .icon(copied ? Icons.check : Icons.copy, size: 18),
        .span(copied ? '복사됨' : '링크 복사'),
      ],
      onClick: (details) async {
        final ok = await Clipboard.copy('https://welverus.com');
        if (ok) {
          copied = true;
          setState();
          showSuccessToast('클립보드에 복사되었습니다.');
        } else {
          showErrorToast('복사 권한이 허용되지 않았습니다.');
        }
      },
    ),
  ],
)
```

### 클립보드에서 읽기 및 비우기

```dart
.row(
  gap: .px(8),
  contents: [
    .button(
      contents: [
        .icon(Icons.clipboard, size: 18),
        .span('붙여넣기'),
      ],
      onClick: (details) async {
        final text = await Clipboard.paste();
        if (text != null) {
          State('code-input').setValue(text);
        }
      },
    ),
    .button(
      text: '클립보드 비우기',
      onClick: (details) async {
        await Clipboard.clear();
        showInfoToast('클립보드가 비워졌습니다.');
      },
    ),
  ],
)
```

### 브라우저 권한 및 보안 규칙

브라우저는 클립보드를 보호하기 위해 다음 규칙을 적용합니다.

- 클립보드 접근은 보안 연결(`https://` 또는 로컬 개발 환경의 `http://localhost`)에서만 작동합니다.
- `Clipboard.paste()`가 호출되면 브라우저는 사용자에게 클립보드 읽기 권한을 요청합니다. 사용자가 거부하면 `null`을 반환합니다.
- 클립보드 작업은 페이지가 열릴 때가 아니라 사용자가 클릭한 버튼과 같은 직접적인 상호작용 내부에서 호출하세요.

## 3. 서버와 클라이언트

- **아이콘**은 서버에서 직접 SVG HTML 코드로 생성되며 양쪽 모두에서 작동합니다.
- **클립보드(`Clipboard`)**는 브라우저에서만 작동합니다. 서버에서 호출되면 경고 로그가 기록되며, `copy`와 `clear`는 `false`를, `paste`는 `null`을 반환합니다.

## 4. 자주 하는 실수

**`Clipboard.copy` 또는 `paste`가 항상 `false` / `null`을 반환합니다.**
사이트가 로컬이 아닌 도메인에서 `http://`로 열렸거나 사용자가 클립보드 권한을 거부했을 수 있습니다. 로컬에서는 `http://localhost:8884`, 운영 환경에서는 `https://`를 사용하고 클릭 이벤트 내부에서 직접 호출하세요.

**아이콘 색상이 버튼이나 텍스트와 일치하지 않습니다.**
`color` 매개변수를 직접 지정하면 상위 블록의 색상을 덮어씁니다. 상위 블록의 색상을 따르게 하려면 `color` 매개변수를 비워 두세요.

**`Icons` 안에서 원하는 아이콘을 찾을 수 없습니다.**
Tutisella!는 Phosphor 아이콘 세트를 사용합니다. 아이콘 이름은 소문자로 시작하는 카멜 케이스(`magnifyingGlass`, `house`, `arrowRight`) 형식입니다.

## 요약

| 필요한 작업 | 사용할 코드 |
|---|---|
| 화면에 아이콘 배치하기 | `.icon(Icons.user, size: 24)` |
| 아이콘 스타일 선택하기 | `weight: .bold`, `.fill`, `.duotone` |
| 텍스트를 클립보드에 복사하기 | `await Clipboard.copy('텍스트')` |
| 클립보드에서 텍스트 읽기 | `await Clipboard.paste()` |
| 클립보드 비우기 | `await Clipboard.clear()` |

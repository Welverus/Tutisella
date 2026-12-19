# 다국어 (Lang)

애플리케이션을 여러 언어로 제공하고자 할 때 텍스트를 페이지 내부에 일일이 복사해 넣으면 유지 관리가 어려워집니다. 또한 각 언어별로 별도의 페이지 경로를 설정하고, 브라우저 언어에 따라 리디렉션하며, 사이트맵(`sitemap.xml`)을 업데이트해야 합니다.

Tutisella!는 이 모든 과정을 `assets/lang/` 아래의 JSON 사전, 자동 언어 접두사 라우트, 그리고 `Lang` 클래스를 통해 하나의 시스템으로 통합합니다.

## 1. 언어 파일 준비하기

프로젝트 루트의 `assets/lang/` 폴더 안에 지원하는 각 언어 코드에 해당하는 JSON 파일을 생성합니다.

예를 들어 `assets/lang/tr.json`:

```json
{
  "nav_home": "Ana Sayfa",
  "nav_docs": "Dökümanlar",
  "welcome_user": "Hoş geldin, {name}!"
}
```

그리고 `assets/lang/en.json`:

```json
{
  "nav_home": "Home",
  "nav_docs": "Documentation",
  "welcome_user": "Welcome, {name}!"
}
```

파일 이름은 소문자 언어 코드(`tr.json`, `en.json`, `de.json`)와 일치해야 합니다.

## 2. `init()`에서 언어 활성화하기

언어를 활성화하려면 `Tutisella().init` 내부에 `languages` 및 `defaultLanguage` 매개변수를 전달합니다.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    systemLanguage: .trTR,
    defaultLanguage: 'tr',
    languages: ['tr', 'en', 'de'],
  );
}
```

| 매개변수 | 타입 | 설명 |
|---|---|---|
| `languages` | `List<String>` | 지원되는 언어 코드 목록. 비어 있으면 다국어 기능이 비활성화됩니다. |
| `defaultLanguage` | `String?` | 기본 대체 언어 코드. 지정하지 않으면 목록의 첫 번째 요소가 선택됩니다. |
| `systemLanguage` | `PrintLang` | Tutisella! 서버 및 컴파일러 콘솔 로그의 언어를 결정합니다. |

### `systemLanguage` (`PrintLang`) 옵션

개발자 콘솔 출력을 위해 다음 언어가 기본으로 지원됩니다: `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 3. 텍스트 읽기 및 언어 변경하기 (`Lang`)

페이지와 스키마 내부에서 텍스트를 읽을 때는 고정 문자열 대신 `Lang.get`을 사용하세요.

```dart
.h1(Lang.get('nav_home'))
.p(Lang.get('welcome_user', {'name': 'Ada'}))
```

활성 언어 파일에서 요청한 키를 찾을 수 없는 경우 Tutisella!는 먼저 `defaultLanguage` 사전을 확인하고, 거기에도 없으면 키 자체를 반환합니다. 이를 통해 번역 누락으로 인한 빈 화면을 방지합니다.

### 사용 가능한 `Lang` 멤버

| 멤버 | 타입 | 설명 |
|---|---|---|
| `Lang.current` | `String` | 현재 활성 언어 코드(`"tr"`, `"en"` 등). |
| `Lang.defaultCode` | `String` | 대체 언어로 정의된 기본 언어 코드. |
| `Lang.supported` | `List<String>` | 정의된 지원 언어 코드 목록. |
| `Lang.get(key, [params])` | `String` | 사전에서 번역을 읽고 `{param}` 필드를 채웁니다. |
| `Lang.set(code)` | `Future<bool>` | 브라우저에서 활성 언어를 변경하고 해당 언어 주소로 이동합니다. |

브라우저 내에서 버튼이나 선택기를 통해 언어를 변경하려면 `Lang.set`을 호출하기만 하면 됩니다:

```dart
.button(
  text: 'English',
  onClick: (details) async {
    await Lang.set('en');
  },
)
```

`Lang.set`은 현재 페이지의 경로를 유지하면서 앞부분의 언어 접두사만 업데이트합니다(예: `/tr/docs` 주소에서 `/en/docs` 주소로 이동).

## 4. 주소 리디렉션, `handle` 및 SEO

`languages` 목록이 정의되면 Tutisella!는 다음 작업을 자동으로 수행합니다:

- **자동 리디렉션:** 사용자가 언어 접두사 없이 `/` 또는 `/docs` 주소로 접속하면 브라우저의 `Accept-Language` 헤더를 확인합니다. 일치하는 첫 번째 언어(없으면 `defaultLanguage`)를 선택하여 `/tr` 또는 `/en/docs` 주소로 리디렉션합니다.
- **`handle` 호환성:** 서버 측에서 `handle`이 호출되기 전에 주소에서 앞부분의 언어 접두사가 제거됩니다. 즉 `/tr/docs/theme` 요청에서 `handle` 내부의 `request.url.pathSegments` 값은 `['docs', 'theme']`으로 바로 전달되므로 각 언어별로 별도의 `if/switch`를 작성할 필요가 없습니다.
- **SEO 및 `sitemap.xml`:** HTML 문서의 `lang` 속성이 활성 언어로 설정되며 `sitemap.xml` 출력은 각 페이지의 모든 언어에 대해 자동으로 생성됩니다.

## 5. 서버 및 클라이언트

`Lang.get`, `Lang.current`, `Lang.defaultCode` 및 `Lang.supported`는 서버와 브라우저 모두에서 동일하게 작동합니다. 활성 언어 사전은 서버에서 페이지로 안전하게 전달됩니다.

반면 `Lang.set`은 브라우저에서만 작동합니다. 서버에서 호출되면 경고 로그를 기록하고 `false`를 반환합니다.

## 6. 자주 발생하는 오류

**`assets/lang/en.json`을 생성했는데 번역이 표시되지 않습니다.**
`Tutisella().init` 내부의 `languages: ['tr', 'en']` 목록에 `'en'` 코드를 추가했는지, 그리고 JSON 파일이 유효한 JSON 객체(`{...}`)인지 확인하세요.

**`Lang.get('merhaba')`가 화면에 `'merhaba'`라고만 표시됩니다.**
해당 키가 활성 언어 파일과 기본 언어 파일 모두에서 발견되지 않았음을 의미합니다. JSON 파일의 키 철자를 확인하세요.

**`handle` 내부에서 `/tr/docs`를 잡으려고 했는데 작동하지 않습니다.**
Tutisella!는 `handle` 이전에 언어 접두사를 자동으로 제거합니다. 라우팅은 언어 코드 없이 `/docs`를 기준으로 확인해야 합니다.

**매개변수가 있는 텍스트에서 `{name}`이 바뀌지 않았습니다.**
`Lang.get('welcome_user', {'name': 'Ada'})`에 전달한 키가 JSON 파일의 중괄호 내부 이름과 정확히 일치하는지 확인하세요.

## 요약

| 요구 사항 | 사용 |
|---|---|
| 사전 파일 보관 | `assets/lang/<code>.json` |
| 다국어 활성화 | `Tutisella().init(..., languages:, defaultLanguage:)` |
| 콘솔 로그 언어 선택 | `systemLanguage: .trTR` |
| 번역 텍스트 읽기 | `Lang.get('anahtar', {'param': deger})` |
| 활성 언어 변경 | `await Lang.set('en')` |
| 활성 및 지원 언어 확인 | `Lang.current`, `Lang.supported` |

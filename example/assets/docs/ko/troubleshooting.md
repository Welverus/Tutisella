# 자주 발생하는 오류

개발 중에 마주치는 많은 오류는 Tutisella!의 서버와 클라이언트 분리 및 반응형 동작 방식 때문에 발생합니다. 이 페이지에서는 가장 흔한 오류 메시지와 해결 방법을 주제별로 확인할 수 있습니다.

## 1. 컴파일 및 보안 오류

### 페이지는 `app.dart` 내부에 정의해야 합니다

컴파일러는 시작 파일(`bin/example.dart` 등) 옆에 있는 `app.dart` 파일과 그 안의 `pages()` 함수를 찾습니다. `app.dart` 파일을 진입 파일과 같은 폴더에 두고 `List<Page> pages()` 함수를 외부에 공개하세요.

### `[SECURITY]` 충돌하는 파일 및 보안 검사 실패

동일한 파일이 서버(`main`)와 클라이언트(`app.dart`) 양쪽에서 모두 임포트되었다는 뜻입니다. Tutisella!는 민감한 서버 정보가 브라우저로 유출되는 것을 방지하기 위해 컴파일을 중단합니다.

- 파일이 서버에서만 사용된다면 `app.dart`나 페이지에서 해당 임포트를 제거하세요.
- 파일이 양쪽 모두에서 사용할 데이터 모델이나 도우미라면 `sharedFiles` 목록에 추가하세요.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

경로는 진입 파일이 위치한 디렉터리를 기준으로 해석됩니다. 진입 파일이 `bin/my_app.dart`라면 `bin/app/shared/models.dart` 파일에 대해 `app/shared/models.dart`라고 작성합니다.

### 클라이언트 측 `dart:io` 또는 `shelf` 오류

`app.dart`와 페이지들은 JavaScript로 컴파일됩니다. 이 파일들에서는 `dart:io`, `shelf`, `File` 또는 `FileUpload`를 사용할 수 없습니다. 서버 작업은 `handle` 내부로 옮기고 브라우저에서 `Client.send(...)`로 호출하세요.

## 2. 상태 및 UI 오류

### 카운터가 증가하지 않거나 변수가 업데이트되지 않음

상태 변수를 `builder` 함수 내부에 정의했을 가능성이 큽니다. `setState()`를 호출할 때마다 `builder`가 처음부터 다시 실행되어 변수가 초기화됩니다. 변수를 `builder` 밖으로 옮기세요.

### 변수는 변경되었지만 화면이 바뀌지 않음

변경 후 `setState()` 호출을 잊었을 수 있습니다. 변수만 업데이트해서는 화면이 새로고침되지 않습니다.

### `State('id')`가 아무 동작도 하지 않음

- 블록에 `id` 매개변수를 지정하지 않았을 수 있습니다.
- 지정한 `id`에 오타가 있거나 해당 블록이 현재 페이지에 없을 수 있습니다. `State('id').exists()`로 확인하세요.

### `setState()`를 호출했지만 `State`로 바꾼 텍스트가 원래대로 돌아가지 않음

`State`를 통해 적용한 변경 사항은 유지되며 `builder` 출력보다 우선 적용됩니다. 블록을 초기 상태로 되돌리려면 `State('id').reset()`을 호출하세요.

### 페이지가 멈추거나 브라우저가 응답하지 않음

`builder` 내부에서 직접 `setState()`를 호출했을 가능성이 있습니다. 이는 무한 재렌더링 루프를 일으킵니다. `setState()`는 버튼 클릭, 입력 이벤트 또는 `pageStarted` 내부의 비동기 작업 이후에만 호출해야 합니다.

### 폼을 제출하면 페이지가 완전히 새로고침됨

`.form` 내부의 `onSubmit` 핸들러 첫 줄에 `details.preventDefault()`를 추가하는 것을 잊었을 수 있습니다.

## 3. 서버, 요청 및 내비게이션 오류

### `getPage`는 `handle` 내부에서만 사용할 수 있음

`Server.getPage(...)`는 `Tutisella().init(..., handle: (request) { ... })` 내부에서만 호출할 수 있습니다.

### 요청 경로와 페이지 주소가 일치하지 않음 (`400`)

`handle` 내부에서 `Server.getPage('/baska-yol')`을 호출할 때 해당 경로는 들어온 요청의 주소와 일치해야 합니다. 다른 주소로 이동하려면 브라우저에서 `Navigator.goPage('/baska-yol')`를 사용하거나 HTTP 리다이렉트(`Response.found(...)`)를 사용하세요.

### `[NAVIGATOR]` `Navigator`는 브라우저에서만 사용할 수 있음

`Navigator.goPage`, `Navigator.backPage` 같은 메서드를 서버 코드나 `builder`가 실행되는 동안 호출했을 수 있습니다. 이러한 메서드는 클릭 이벤트나 `pageStarted` 내부에서만 사용하세요.

### 페이지와 JavaScript 버전이 일치하지 않음

브라우저에 열려 있는 오래된 HTML 페이지가 새로 컴파일된 `main.js`와 충돌하고 있다는 뜻입니다. 브라우저에서 페이지를 강력 새로고침(`Ctrl + Shift + R`)하세요.

## 4. 세션 및 저장소 오류

### `Session.setSession`이 브라우저에 기록되지 않음

`Session.setSession`과 `Session.removeSession`은 보안상 `POST`, `PUT`, `PATCH`, `DELETE` 요청에서만 동작합니다. `GET`으로 페이지를 열 때는 세션이 기록되지 않습니다. 클라이언트에서 `Client.send(...)`로 `POST` 요청을 보내고 `handle` 내부에서 기록하세요.

### 브라우저에서 `Session.getSession`이 항상 `null`을 반환함

`Session` 쿠키는 `HttpOnly`로 표시되므로 브라우저 측 코드에서는 이 쿠키를 읽을 수 없습니다. 서버의 `handle` 내부에서 값을 읽어 `Server.getPage(..., data: ...)`로 페이지에 전달하세요.

### `TutisellaDB`가 서버에서 빈 값을 반환하고 경고를 표시함

`TutisellaDB`는 브라우저의 `IndexedDB` 데이터베이스를 사용하므로 서버에서는 동작하지 않습니다. `pageStarted` 내부에서 데이터를 읽고 `setState()`로 화면에 반영하세요.

## 5. 파일 업로드 및 에셋

### 업로드된 파일에 접근하면 `403` 오류가 발생함

`UploadApproval()`은 기본적으로 `FileAccess.conditional`을 사용합니다. 파일을 전체 공개하려면 `UploadApproval(access: .public)`을 전달하고, 조건부로 허용하려면 `FileUpload` 내부에 `onAccess` 함수를 추가하세요.

### `pickFile()` 또는 `showFilePicker()`가 `null`을 반환함

- 사용자가 파일 선택 창을 취소했을 수 있습니다.
- 파일 확장자가 `allowedExtensions`에 없거나 `FileRules.defaultBlocked`에 포함되어 있습니다.
- 파일 크기가 `maxFileSize` 제한을 초과했습니다.
- `FileUpload`가 서버에 정의되어 있지 않거나 `onAuthorize` / `onApprove`에서 거부되었습니다.

### 업로드 디렉터리가 공개 파일 디렉터리와 충돌함

`FileUpload.directory`로 `assets` 또는 `assets` 내부의 폴더를 지정했을 수 있습니다. `.uploads`와 같은 별도의 폴더 이름을 사용하세요.

### `Assets.read` 또는 이미지 파일을 찾을 수 없음

프로젝트의 정적 파일은 프로젝트 루트의 `assets/` 폴더에 위치해야 합니다. 페이지에서 사용할 때는 `Assets.get('images/logo.png')`처럼 `assets/` 접두사 없이 전달하거나 `/assets/...` 주소를 직접 사용하세요.

## 6. SEO, 정적 내보내기 및 배포

### `/sitemap.xml`이 `404`를 반환함

`isDebugMode: true`가 켜져 있거나 전역 `Seo`에 유효한 `siteUrl`(`https://...`)이 정의되지 않았습니다.

### `robots.txt`에 계속 `Disallow: /`가 표시됨

`isDebugMode: true` 상태에서는 검색 엔진 크롤링을 막기 위해 자동으로 차단됩니다. 프로덕션에서는 `isDebugMode: false`로 설정하세요.

### `build/static`이 생성되지 않음

`isDebugMode: false`여야 하며 내보낼 페이지에 `exportStatic: true`가 정의되어 있어야 합니다. 동적 경로(`/docs/:id`)는 정적으로 내보낼 수 없습니다.

### 네트워크나 다른 기기에서 서버에 접속할 수 없음

`isDebugMode: true`일 때는 서버가 `127.0.0.1`에서만 수신 대기합니다. 외부 접속을 허용하려면 `isDebugMode: false`를 사용하세요.

## 요약

| 증상 | 먼저 확인할 항목 |
|---|---|
| 컴파일 중단 (`SECURITY`) | 서버 파일의 클라이언트 유출 여부 및 `sharedFiles` |
| UI가 업데이트되지 않음 | `builder` 외부 변수 및 `setState()` |
| `Session`이 기록되지 않음 | `POST` 요청 및 `Client.send()` |
| 파일 접근 시 `403` | `FileAccess.public` 또는 `onAccess` |
| Sitemap 및 배포 문제 | `isDebugMode: false` 및 `Seo.siteUrl` |

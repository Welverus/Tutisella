# 파일 업로드

사용자의 기기에서 이미지, 문서 또는 기타 파일을 받아 서버에 저장할 때는 보안에 주의해야 합니다. 파일 크기, 확장자, 업로드 권한 및 다운로드 권한을 반드시 제어해야 합니다.

Tutisella!는 파일 업로드 과정을 두 부분으로 나눕니다.

| 구성 요소 | 실행 위치 | 역할 |
|---|---|---|
| `FileUpload` | 서버 | 규칙을 적용하고 권한을 검사하며 파일을 디스크에 저장합니다. |
| `pickFile()` | 클라이언트 (브라우저) | 사용자가 파일을 선택하게 하고 서버에 업로드한 뒤 파일 주소를 반환합니다. |

> 파일을 서버로 보내지 않고 브라우저 메모리에서만 읽으려면 [선택기](/docs/pickers) 섹션의 `showFilePicker`, `showFilesPicker`, `showImagePicker` 함수를 사용하세요.

## 1. 서버에 FileUpload 설정하기

파일 업로드를 활성화하려면 `Tutisella().init()`에 `FileUpload` 객체를 전달해야 합니다.

```dart
import 'package:tutisella/tutisella.dart';

void main(List<String> arguments) {
  final uploads = FileUpload(
    directory: '.uploads',
    allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    maxFileSize: 5 * 1024 * 1024,
    onAuthorize: (request) {
      return true;
    },
    onApprove: (request, file) {
      return UploadApproval(
        access: .public,
        data: {'uploadedBy': 'guest'},
      );
    },
  );

  Tutisella().init(
    pages,
    fileUpload: uploads,
  );
}
```

서버가 시작되면 `uploads`가 자동으로 준비되며 업로드를 위한 `POST /_tutisella/upload` 주소와 다운로드를 위한 `GET /_tutisella/files/<id>` 주소를 엽니다.

> `FileUpload`는 반드시 서버 코드(`main`)에만 있어야 합니다. 페이지와 이벤트가 작성되는 클라이언트 코드에 두어서는 안 됩니다.

### FileUpload 매개변수

| 매개변수 | 기본값 | 설명 |
|---|---|---|
| `onAuthorize` | 필수 | 요청이 들어오자마자 업로드를 허용할지 결정합니다. |
| `onApprove` | 필수 | 파일을 임시로 읽은 후 영구 저장을 승인하거나 거부합니다. |
| `onAccess` | `null` | 조건부(`conditional`) 파일에 대한 다운로드 권한 검사. |
| `directory` | `'.uploads'` | 파일이 저장될 폴더. |
| `origin` | `null` | 예상되는 출처 주소 (`https://ornek.com`). 비어 있으면 요청의 출처가 사용됩니다. |
| `maxFileSize` | 20 MB | 단일 파일의 최대 바이트 크기. |
| `maxTotalSize` | 1 GB | 업로드된 모든 파일의 총 바이트 제한. |
| `maxFiles` | `10000` | 저장할 수 있는 최대 파일 수. |
| `maxConcurrentUploads` | `4` | 동시에 처리할 수 있는 최대 업로드 수. |
| `uploadTimeout` | 120초 | 업로드 요청의 제한 시간. |
| `allowedExtensions` | `[]` | 허용된 확장자. 비어 있으면 차단되지 않은 모든 확장자가 허용됩니다. |
| `blockedExtensions` | `FileRules.defaultBlocked` | 금지된 확장자 목록. |

`directory` 경로는 `assets` 또는 공개 파일 폴더 내부나 상위 경로일 수 없습니다. 충돌이 있으면 서버가 시작되지 않습니다.

## 2. 3단계 보안 흐름

모든 업로드와 접근은 세 가지 검사를 거칩니다.

### 1) onAuthorize

브라우저가 업로드 요청을 보내는 즉시, 파일 본문을 읽기 전에 실행됩니다. 여기서 세션, 쿠키 또는 헤더 검사를 수행할 수 있습니다. `false`를 반환하면 요청은 `403`으로 즉시 거부됩니다.

```dart
onAuthorize: (request) {
  final token = request.headers['authorization'];
  return token != null && token.isNotEmpty;
},
```

### 2) onApprove

파일이 임시 공간에 저장된 후 실행됩니다. `UploadCandidate` 객체가 전달됩니다.

| 멤버 | 타입 | 설명 |
|---|---|---|
| `name` | `String` | 파일 이름. |
| `size` | `int` | 바이트 단위의 파일 크기. |
| `mimeType` | `String` | 파일 내용에서 감지된 타입. |
| `extension` | `String` | 소문자 확장자. |
| `read()` | `Stream<List<int>>` | 파일 내용을 스트림으로 읽습니다. |

승인하려면 `UploadApproval`을, 거부하려면 `null`을 반환하세요.

```dart
onApprove: (request, file) {
  if (!file.mimeType.startsWith('image/')) {
    return null;
  }
  return UploadApproval(
    access: .conditional,
    data: {'originalName': file.name},
  );
},
```

`UploadApproval` 내부의 `data` 맵은 파일과 함께 메타데이터로 저장됩니다.

### 3) onAccess

파일이 다운로드되거나 조회될 때 접근 제어를 수행합니다.

`UploadApproval`은 두 가지 접근 모드를 제공합니다:

| 접근 모드 | 동작 |
|---|---|
| `FileAccess.public` | 파일 주소를 아는 누구나 파일에 접근할 수 있습니다. |
| `FileAccess.conditional` | 기본 모드입니다. 다운로드 시 `onAccess`가 호출됩니다. |

> `UploadApproval`은 기본적으로 `FileAccess.conditional`을 사용합니다. 파일을 바로 공개하려면 `access: .public`을 지정하고, 그렇지 않으면 반드시 `onAccess`를 정의하세요. `onAccess`가 정의되지 않으면 조건부 파일에 대한 접근이 거부됩니다.

```dart
onAccess: (request, file) {
  return file.data['owner'] == 'ali';
},
```

## 3. 파일 규칙 (FileRules)

`FileRules`는 파일 이름과 확장자에 대한 내장 보호 기능을 제공합니다.

- `FileRules.defaultBlocked` 목록은 실행 파일 및 패키지 파일(`exe`, `apk`, `msi`, `bat`, `sh`, `ps1`, `jar`, `dll` 등)을 기본적으로 차단합니다.
- 파일 이름은 비어 있을 수 없고, 200자를 초과할 수 없으며, 마침표로 끝날 수 없고, `/` 또는 `\`를 포함할 수 없습니다.
- Tutisella!는 파일 내용의 첫 바이트를 검사하여 위장된 실행 파일도 거부합니다.
- 이미지(`png`, `jpeg`, `gif`, `webp`)의 경우 파일 바이트에서 실제 콘텐츠 타입을 직접 판별합니다.

## 4. 클라이언트에서 pickFile() 사용하기

사용자가 브라우저에서 파일을 선택하여 서버로 보내려면 `pickFile()`을 호출합니다.

```dart
String? uploadedUrl;

Page(
  path: '/',
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .button(
          text: 'Görsel Yükle',
          onClick: (details) async {
            final url = await pickFile(
              allowedExtensions: ['png', 'jpg', 'webp'],
              maxFileSize: 5 * 1024 * 1024,
            );
            if (url == null) {
              showErrorToast('Dosya yüklenemedi.');
              return;
            }
            uploadedUrl = url;
            setState();
          },
        ),
        if (uploadedUrl != null)
          .image(uploadedUrl!, width: 240),
      ],
    ),
  ],
)
```

업로드에 성공하면 `pickFile()`은 `/_tutisella/files/<32-karakter-kimlik>` 형식의 주소를 반환합니다. 사용자가 선택을 취소하거나, 규칙에 맞지 않거나, 서버가 거부하면 `null`을 반환합니다.

### pickFile 매개변수

| 매개변수 | 기본값 | 설명 |
|---|---|---|
| `allowedExtensions` | `[]` | 파일 선택기에서 허용되는 확장자. |
| `blockedExtensions` | `FileRules.defaultBlocked` | 선택할 수 없는 확장자. |
| `maxFileSize` | `null` | 클라이언트 측 최대 바이트 제한. |
| `timeout` | 150초 | 업로드 요청 제한 시간. |

클라이언트 측의 `allowedExtensions`와 `maxFileSize` 검사는 사용자에게 빠른 피드백을 제공합니다. 실제 보안 경계는 항상 서버의 `FileUpload` 설정입니다.

## 5. 서버에 업로드된 파일 관리하기

`FileUpload` 객체를 통해 서버에 저장된 파일을 읽거나, 생성하거나, 삭제할 수 있습니다.

```dart
final file = uploads.get(url);
if (file != null) {
  print('${file.name} - ${file.size} bayt');
}
```

### UploadedFile 속성

| 멤버 | 타입 | 설명 |
|---|---|---|
| `id` | `String` | 32자 고유 식별자. |
| `url` | `String` | `/_tutisella/files/<id>` 접근 주소. |
| `name` | `String` | 원본 파일 이름. |
| `extension` | `String` | 소문자 확장자. |
| `size` | `int` | 바이트 단위의 크기. |
| `mimeType` | `String` | 검증된 콘텐츠 타입. |
| `createdAt` | `DateTime` | 업로드 시간. |
| `access` | `FileAccess` | 접근 유형 (`public` 또는 `conditional`). |
| `data` | `Map<String, dynamic>` | `onApprove`에서 저장된 메타데이터. |

### 관리 메서드

대부분의 메서드는 단독 `id`와 전체 `url` (`/_tutisella/files/<id>`)을 모두 허용합니다.

| 메서드 | 설명 |
|---|---|
| `get(idOrUrl)` | 저장된 `UploadedFile` 정보를 반환합니다. |
| `getAll()` | 모든 파일의 목록을 반환합니다. |
| `exists(idOrUrl)` | 파일이 존재하는지 확인합니다. |
| `getSize(idOrUrl)` | 단일 파일의 바이트 크기를 반환합니다. |
| `getTotalSize()` | 사용된 전체 공간을 바이트 단위로 반환합니다. |
| `getCount()` | 저장된 파일 수를 반환합니다. |
| `openRead(idOrUrl)` | 파일 내용을 `Stream<List<int>>`로 엽니다. |
| `create(name:, bytes:, approval:)` | 서버 내부에서 직접 새 파일을 저장합니다. |
| `remove(idOrUrl)` | 디스크와 기록에서 파일을 삭제합니다. |
| `removeWhere(condition)` | 조건에 맞는 파일을 삭제하고 삭제된 수를 반환합니다. |
| `removeAll()` | 업로드된 모든 파일을 삭제합니다. |

예를 들어 30일이 지난 파일을 정리하려면 다음과 같이 작성합니다:

```dart
final sinir = DateTime.now().subtract(Duration(days: 30));
await uploads.removeWhere((file) => file.createdAt.isBefore(sinir));
```

## 6. 자주 발생하는 실수

**파일이 업로드되었지만 이미지나 주소로 이동하면 `403` 오류가 발생합니다.**
`UploadApproval()`은 기본적으로 `access: .conditional`을 사용합니다. 파일을 공개하려면 `access: .public`을 지정하고, 제한하려면 `FileUpload` 내부에 `onAccess`를 정의하세요.

**`pickFile()`로 파일을 선택했는데 `null`이 반환되었습니다.**
다음 중 하나의 이유일 수 있습니다:
- 사용자가 파일 창을 취소했습니다.
- 확장자가 `allowedExtensions`에 없거나 `blockedExtensions`에 포함되어 있습니다.
- 크기가 `maxFileSize` 제한을 초과했습니다.
- 서버에 `fileUpload`가 정의되지 않았거나 `onAuthorize` / `onApprove`가 거부했습니다.

**`allowedExtensions`와 `blockedExtensions`를 동시에 지정했는데 선택기가 열리지 않습니다.**
허용한 모든 확장자가 차단 목록에도 포함되어 있으면 선택할 수 있는 유형이 남아 있지 않아 `pickFile()`이 즉시 `null`을 반환합니다.

**`.uploads` 폴더를 `assets/` 안에 두었더니 서버가 시작되지 않습니다.**
보안상 업로드 디렉터리는 공개 `assets` 폴더와 겹칠 수 없습니다. `.uploads`와 같은 별도의 폴더 이름을 사용하세요.

## 요약

| 요구 사항 | 사용 방법 |
|---|---|
| 서버에서 업로드 시스템 활성화 | `Tutisella().init(pages, fileUpload: FileUpload(...))` |
| 업로드 가능 사용자 결정 | `onAuthorize` |
| 파일을 검사하고 접근 유형 선택 | `onApprove` 및 `UploadApproval` |
| 조건부 다운로드 권한 부여 | `onAccess` |
| 브라우저에서 파일 선택 및 업로드 | `pickFile()` |
| 브라우저에서만 파일 읽기 | `showFilePicker()`, `showImagePicker()` |
| 저장된 파일 읽기 또는 삭제 | `get`, `openRead`, `remove`, `removeWhere` |

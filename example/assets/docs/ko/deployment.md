# 배포

개발 중에는 페이지를 빠르게 테스트하고 싶지만, 배포할 때는 속도, 보안, 압축, 트래픽 보호, 이식성이 중요해집니다.

Tutisella!는 `Tutisella().init()` 매개변수를 통해 개발 모드와 프로덕션 모드를 구분하며, 빌드, 정적 내보내기, 압축, 요청 큐, Docker 파일을 직접 준비합니다.

## 1. 개발 모드와 프로덕션 모드 (isDebugMode)

`isDebugMode`의 기본값은 `false`입니다. 두 모드의 주요 차이점은 다음과 같습니다.

| 기능 | `isDebugMode: true` | `isDebugMode: false` |
|---|---|---|
| 수신 주소 | `127.0.0.1:8884` | `0.0.0.0:8884` |
| 클라이언트 빌드 | 변경 사항 감시, 실시간 새로고침 | 완전 최적화된 JS(`build/main.js`) 생성 |
| `robots.txt` | 모든 크롤링 차단 (`Disallow: /`) | `Seo` 규칙에 따라 생성 |
| `/sitemap.xml` | `404` 반환 | `siteUrl`이 있으면 제공 |
| `Session` 쿠키 | HTTP에서 동작 | `Secure` 및 `__Host-`로 보호 |
| Docker 생성 | 생성 안 함 | `generateDocker: true`이면 생성 |
| 정적 내보내기 | 생성 안 함 | `exportStatic: true`인 페이지 생성 |

> 환경 변수로 `TUTISELLA_CONTAINER=1`이 설정되어 있으면 코드에 `isDebugMode: true`가 작성되어 있어도 Tutisella!가 자동으로 프로덕션 모드로 전환합니다.

## 2. 프로덕션 초기화 예제

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: false,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Uygulamam',
      language: 'tr',
    ),
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: Duration(seconds: 5),
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,
    generateDocker: true,
  );
}
```

서버는 두 모드 모두에서 `8884` 포트로 서비스하며 큐와 독립적인 상태 확인 주소를 제공합니다: `GET /_tutisella/health` (응답: `200 OK`).

## 3. 빌드와 sharedFiles

프로덕션 모드에서 `Tutisella().init()`가 시작되면 `app.dart`의 코드가 JavaScript로 컴파일되어 `build/main.js` 파일에 기록됩니다.

빌드 전에 Tutisella!는 종속성 검사를 수행합니다. 서버 전용 패키지(`dart:io`, `shelf`, 데이터베이스 드라이버 등)를 클라이언트 측 페이지에 연결하면 보안상의 이유로 빌드가 중단됩니다.

서버와 클라이언트가 함께 사용해야 하는 도우미 파일이 있다면 `sharedFiles`로 지정해야 합니다.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

경로는 진입 파일이 위치한 디렉터리를 기준으로 해석됩니다. 진입 파일이 `bin/my_app.dart`라면 `bin/app/shared/models.dart` 파일에 대해 `app/shared/models.dart`로 작성합니다.

## 4. 정적 내보내기 (build/static)

서버리스 호스팅 환경(CDN 또는 정적 파일 서버)을 위해 페이지를 미리 HTML로 생성할 수 있습니다. 이를 위해 해당 페이지에 `exportStatic: true`만 설정하면 됩니다.

```dart
Page(
  path: '/about',
  exportStatic: true,
  seo: const Seo(
    title: 'Hakkımızda',
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Hakkımızda'),
  ],
)
```

프로덕션 모드(`isDebugMode: false`)에서 서버가 시작될 때 `build/static/` 폴더가 자동으로 생성되며 내부에 다음 항목이 배치됩니다.

- 선택한 각 페이지의 `index.html` (예: `/about/index.html`)
- `main.js`, `manifest.json`, `robots.txt`, `sitemap.xml`
- `assets/` 및 `/_tutisella/assets/` 폴더

### 제한 사항

- `/docs/:id` 같은 동적 라우트는 정적으로 내보낼 수 없습니다.
- `/assets` 또는 `/_tutisella`로 시작하는 페이지 주소는 정적으로 내보낼 수 없습니다.
- 정적 페이지에서는 서버 기반의 `handle`, `Session`, `Client.send()`, `FileUpload`가 동작하지 않습니다. 다만 브라우저 내 상호작용(`setState`, `State`, 애니메이션, `Navigator`)은 계속 동작합니다.

생성된 `build/static` 폴더를 그대로 모든 정적 호스팅 서비스에 업로드할 수 있습니다.

## 5. Docker로 배포하기

`isDebugMode: false`이고 `generateDocker: true`(기본값)일 때 Tutisella!는 프로젝트 루트에 다음 세 파일을 자동으로 생성합니다.

- `.dockerignore`
- `Dockerfile`
- `docker-compose.yml`

> 이 파일들이 이미 존재하면 Tutisella!는 덮어쓰지 않으므로 직접 수정한 내용이 유지됩니다.

자동 생성되는 `Dockerfile`:
- 기본적으로 시스템의 Dart SDK 버전에 맞는 `dart:<sdk>-sdk` 이미지를 사용합니다(원하면 `dockerImage`로 변경할 수 있습니다).
- `TUTISELLA_CONTAINER=1` 환경 변수를 설정합니다.
- 루트가 아닌 `tutisella` 사용자로 애플리케이션을 실행하고 `8884` 포트를 엽니다.

자동 생성되는 `docker-compose.yml`:
- `8884` 포트를 외부에 노출할 준비가 된 형태(`expose`)로 정의합니다.
- `FileUpload`를 사용했다면 업로드 폴더를 영구 `uploads` 볼륨(`volume`)에 연결합니다.
- `/_tutisella/health` 주소를 통해 자동 상태 확인을 수행합니다.

```bash
docker compose up -d --build
```

자체 리버스 프록시 서버(Nginx, Caddy 등)가 있다면 `8884` 포트로 전달하거나 `docker-compose.yml`에 `ports: ["8884:8884"]` 줄을 추가하여 직접 열 수 있습니다.

### 사용자 지정 이미지 및 업로드 디렉터리 규칙

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

자동 Docker 생성을 위해서는 시작 파일이 프로젝트 폴더 안에 있어야 합니다. 또한 `FileUpload.directory` 경로는 `bin`, `lib`, `assets`, `build` 같은 시스템 폴더 안에 있으면 안 됩니다.

## 6. 압축 (Gzip)

Tutisella!는 네트워크 트래픽을 줄이고 페이지가 더 빠르게 열리도록 응답을 자동으로 압축합니다.

| 매개변수 | 기본값 | 설명 |
|---|---|---|
| `gzipEnabled` | `true` | 압축을 켜거나 끕니다. |
| `gzipLevel` | `6` | 압축 수준입니다. |
| `gzipMinSize` | `1024` | 이 바이트 크기보다 작은 응답은 압축하지 않습니다. |

보안 및 호환성을 위해 `cookie`, `set-cookie`, `authorization` 또는 `range` 헤더가 포함된 응답과 `HEAD` 요청은 압축하지 않습니다.

## 7. 요청 큐

갑작스러운 트래픽 증가 시 서버가 중단되는 것을 방지하기 위해 들어오는 요청은 큐 계층을 거칩니다.

| 매개변수 | 기본값 | 설명 |
|---|---|---|
| `maxConcurrentRequests` | `100` | 동시에 처리하는 최대 요청 수입니다. |
| `maxQueuedRequests` | `1000` | 대기열에서 기다릴 수 있는 최대 요청 수입니다. |
| `requestQueueTimeout` | `5초` | 요청이 큐에서 대기하는 최대 시간입니다. |

큐가 가득 차거나 대기 시간이 초과되면 클라이언트에 `503` 상태 코드와 `Retry-After: 1` 헤더가 전송됩니다. 이 세 값 중 하나라도 잘못 지정되면(`maxConcurrentRequests < 1` 등) 서버가 시작되지 않습니다.

## 8. 배포 전 체크리스트

- `isDebugMode` 값을 `false`로 설정합니다(또는 `TUTISELLA_CONTAINER=1` 사용).
- 전역 `Seo`에 유효한 `siteUrl`을 정의합니다.
- `FileUpload`를 사용한다면 `origin`과 접근 제어(`onAuthorize`, `onApprove`, `onAccess`)를 검토합니다.
- 애플리케이션을 HTTPS를 제공하는 리버스 프록시 뒤에 배치합니다(특히 `Session` 및 `__Host-` 쿠키를 위해 중요합니다).

## 9. 자주 하는 실수

**서버를 시작했는데 외부에서 접속할 수 없습니다.**
`isDebugMode: true`가 켜져 있을 수 있습니다. 개발 모드에서 서버는 `127.0.0.1`에서만 수신합니다. 프로덕션용으로 `isDebugMode: false`로 설정하세요.

**Docker 파일을 수정했는데 재시작하면 초기화되나요?**
아니요. `DeploymentFiles`는 파일이 존재하지 않을 때만 생성합니다. 기존의 `.dockerignore`, `Dockerfile`, `docker-compose.yml` 파일은 건드리지 않습니다.

**`build/static` 폴더가 생성되지 않았습니다.**
`isDebugMode: false`인지, 그리고 최소 한 개 이상의 페이지에 `exportStatic: true`를 설정했는지 확인하세요.

**`app.dart`를 빌드할 때 종속성 오류가 발생합니다.**
클라이언트 측으로 서버 전용 파일이나 패키지가 유입되었습니다. 서버 전용 코드는 별도 파일에 두고, 공용 데이터 모델은 `sharedFiles` 목록에 추가하세요.

## 요약

| 필요한 작업 | 사용 방법 |
|---|---|
| 프로덕션 모드로 전환 | `isDebugMode: false` |
| 공용 파일을 빌드에 포함 | `sharedFiles: [...]` |
| 정적 HTML 출력 생성 | 페이지에 `exportStatic: true` |
| Docker 파일 생성 | `generateDocker: true`, `dockerImage` |
| 응답 압축 | `gzipEnabled`, `gzipLevel`, `gzipMinSize` |
| 트래픽 및 부하 보호 | `maxConcurrentRequests`, `maxQueuedRequests`, `requestQueueTimeout` |
# 예제 프로젝트

이 섹션에서는 처음부터 작지만 실제 동작하는 **메모장** 웹 애플리케이션을 만들고, 개발 모드에서 실행한 뒤, 배포까지 진행해 보겠습니다.

우리 애플리케이션은 다음과 같은 기능을 갖추게 됩니다:

- 메인 페이지에서 메모 목록 조회, 새 메모 추가 및 메모 삭제
- `/note/:id` 경로로 각 메모의 개별 상세 페이지 제공 및 클립보드 복사
- `/about` 경로에서 정적 내보내기가 가능한 정보 페이지
- 공통 테마, 상단 바, 알림(`Toast`) 및 Docker를 이용한 배포

## 1. 프로젝트 생성

터미널을 열고 새 Dart 프로젝트를 생성한 뒤 `tutisella` 패키지를 추가하세요.

```bash
dart create -t console my_notes
cd my_notes
dart pub add tutisella
```

목표로 하는 파일 구조는 다음과 같습니다:

```text
my_notes/
├── bin/
│   ├── my_notes.dart
│   ├── app.dart
│   └── app/
│       ├── components/
│       │   └── header.dart
│       └── pages/
│           ├── home_page.dart
│           ├── note_detail_page.dart
│           └── about_page.dart
└── pubspec.yaml
```

## 2. 공통 상단 바 만들기

먼저 모든 페이지에서 사용할 상단 내비게이션 바를 작성해 보겠습니다. `bin/app/components/header.dart` 파일을 생성하세요.

```dart
import 'package:tutisella/tutisella.dart';

Block appHeader() {
  return .nav(
    label: '기본 내비게이션',
    decoration: Decoration(
      width: .percent(100),
      padding: .px(16),
      backgroundColor: Color(0x171717),
      borderRadius: .px(12),
    ),
    contents: [
      .row(
        mainAlignment: .spaceBetween,
        crossAlignment: .center,
        contents: [
          .link(
            '/',
            contents: [
              .row(
                gap: .px(8),
                crossAlignment: .center,
                contents: [
                  .icon(Icons.note, size: 22, color: Colors.turquoise),
                  .strong('내 메모장'),
                ],
              ),
            ],
          ),
          .row(
            gap: .px(16),
            contents: [
              .link('/', text: '메모'),
              .link('/about', text: '정보'),
            ],
          ),
        ],
      ),
    ],
  );
}
```

## 3. 메인 페이지 작성하기

메인 페이지에서는 서버에서 전달된 메모 목록을 표시합니다. 사용자는 폼을 통해 새 메모를 추가하거나 기존 메모를 삭제할 수 있습니다. `bin/app/pages/home_page.dart` 파일을 생성하세요.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

List<Map<String, dynamic>>? localNotes;

Page homePage() {
  return Page(
    path: '/',
    seo: const Seo(
      title: '내 메모장',
      description: 'Tutisella로 만든 간단한 메모장입니다.',
      includeInSitemap: true,
    ),
    builder: (data) {
      final serverNotes = (data['notes'] as List?)
              ?.map((e) => Map<String, dynamic>.from(e as Map))
              .toList() ??
          <Map<String, dynamic>>[];
      final notes = localNotes ?? serverNotes;
      return [
        .center(
          content: .column(
            gap: .px(20),
            decoration: Decoration(
              width: .percent(100),
              maxWidth: .px(640),
              padding: .px(24),
            ),
            contents: [
              appHeader(),
              .h1('내 메모'),
              .form(
                onSubmit: (details) async {
                  details.preventDefault();
                  final title = State('note-title').getValue()?.trim() ?? '';
                  final body = State('note-body').getValue()?.trim() ?? '';
                  if (title.isEmpty) {
                    showWarningToast('메모 제목은 비워 둘 수 없습니다.');
                    State('note-title').focus();
                    return;
                  }
                  final response = await Client.send('/api/notes/add', {
                    'title': title,
                    'body': body,
                  });
                  if (response == null || response['ok'] != true) {
                    showErrorToast('메모를 추가하지 못했습니다.');
                    return;
                  }
                  localNotes = (response['notes'] as List)
                      .map((e) => Map<String, dynamic>.from(e as Map))
                      .toList();
                  State('note-title').setValue('');
                  State('note-body').setValue('');
                  setState();
                  showSuccessToast('메모가 추가되었습니다.');
                },
                contents: [
                  .column(
                    gap: .px(10),
                    decoration: Decoration(
                      padding: .px(16),
                      backgroundColor: Color(0x171717),
                      borderRadius: .px(12),
                    ),
                    contents: [
                      .formLabel('제목', forId: 'note-title'),
                      .inputText(
                        id: 'note-title',
                        placeholder: '예: 장보기 목록',
                        isRequired: true,
                      ),
                      .formLabel('내용', forId: 'note-body'),
                      .textarea(
                        id: 'note-body',
                        placeholder: '여기에 세부 내용을 입력하세요...',
                        rows: 3,
                      ),
                      .submit('메모 추가'),
                    ],
                  ),
                ],
              ),
              if (notes.isEmpty)
                .p('아직 추가된 메모가 없습니다.')
              else
                .column(
                  gap: .px(10),
                  contents: [
                    for (final note in notes)
                      .row(
                        id: 'note-${note['id']}',
                        mainAlignment: .spaceBetween,
                        crossAlignment: .center,
                        decoration: Decoration(
                          padding: .px(14),
                          backgroundColor: Color(0x171717),
                          borderRadius: .px(10),
                        ),
                        contents: [
                          .link(
                            '/note/${note['id']}',
                            text: note['title'].toString(),
                          ),
                          .button(
                            decoration: Decoration(
                              backgroundColor: Color(0x262626),
                            ),
                            contents: [
                              .icon(Icons.trash, size: 16),
                            ],
                            onClick: (details) async {
                              final response = await Client.send(
                                '/api/notes/delete',
                                {'id': note['id']},
                              );
                              if (response != null && response['ok'] == true) {
                                localNotes = (response['notes'] as List)
                                    .map((e) => Map<String, dynamic>.from(e as Map))
                                    .toList();
                                setState();
                                showInfoToast('메모가 삭제되었습니다.');
                              }
                            },
                          ),
                        ],
                      ),
                  ],
                ),
            ],
          ),
        ),
      ];
    },
  );
}
```

## 4. 상세 및 정보 페이지 작성하기

메모를 클릭했을 때 열리는 `/note/:id` 페이지를 작성해 보겠습니다. `bin/app/pages/note_detail_page.dart` 파일을 생성하세요.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page noteDetailPage() {
  return Page(
    path: '/note/:id',
    seo: const Seo(
      title: '메모 상세',
    ),
    builder: (data) {
      final note = data['note'] as Map<String, dynamic>?;
      if (note == null) {
        return [
          .center(
            content: .column(
              gap: .px(16),
              decoration: Decoration(padding: .px(24)),
              contents: [
                .h2('메모를 찾을 수 없습니다.'),
                .link('/', text: '홈으로 돌아가기'),
              ],
            ),
          ),
        ];
      }
      final title = note['title'].toString();
      final body = note['body'].toString();
      return [
        .center(
          content: .column(
            gap: .px(16),
            decoration: Decoration(
              width: .percent(100),
              maxWidth: .px(640),
              padding: .px(24),
            ),
            contents: [
              appHeader(),
              .h1(title),
              .p(body.isEmpty ? '이 메모에는 설명이 입력되지 않았습니다.' : body),
              .row(
                gap: .px(10),
                contents: [
                  .button(
                    contents: [
                      .icon(Icons.copy, size: 16),
                      .span('텍스트 복사'),
                    ],
                    onClick: (details) async {
                      final ok = await Clipboard.copy('$title\n\n$body');
                      if (ok) {
                        showSuccessToast('클립보드에 복사되었습니다.');
                      }
                    },
                  ),
                  .button(
                    decoration: Decoration(
                      backgroundColor: Color(0x262626),
                    ),
                    contents: [
                      .icon(Icons.arrowLeft, size: 16),
                      .span('뒤로'),
                    ],
                    onClick: (details) => Navigator.goPage('/'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ];
    },
  );
}
```

이제 정적 내보내기를 보여 주기 위해 간단한 정보 페이지를 작성해 보겠습니다. `bin/app/pages/about_page.dart` 파일을 생성하세요.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page aboutPage() {
  return Page(
    path: '/about',
    exportStatic: true,
    seo: const Seo(
      title: '정보',
      description: '내 메모장 앱에 대한 정보입니다.',
      includeInSitemap: true,
    ),
    builder: (data) => [
      .center(
        content: .column(
          gap: .px(16),
          decoration: Decoration(
            width: .percent(100),
            maxWidth: .px(640),
            padding: .px(24),
          ),
          contents: [
            appHeader(),
            .h1('정보'),
            .p('이 앱은 오직 Dart와 Tutisella!만 사용하여 제작되었습니다.'),
          ],
        ),
      ),
    ],
  );
}
```

## 5. 테마 및 페이지 등록 (app.dart)

페이지들과 공통 테마를 `bin/app.dart` 안에 모아 보겠습니다.

```dart
import 'package:tutisella/tutisella.dart';
import 'app/pages/about_page.dart';
import 'app/pages/home_page.dart';
import 'app/pages/note_detail_page.dart';

TutisellaTheme get appTheme => const TutisellaTheme(
      colorScheme: .dark,
    );

List<Page> pages() => [
      homePage(),
      noteDetailPage(),
      aboutPage(),
    ];
```

> 모든 페이지에 테마를 적용하려면 해당 페이지 파일(`home_page.dart`, `note_detail_page.dart`, `about_page.dart`)에 `import '../../app.dart';` 줄을 추가하고 `Page(...)` 안에 `theme: appTheme` 매개변수를 전달하세요.

## 6. 서버 및 라우팅 작성 (my_notes.dart)

`bin/my_notes.dart` 파일을 열어 내용을 아래와 같이 수정하세요.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

final List<Map<String, dynamic>> notes = [
  {'id': '1', 'title': '환영합니다', 'body': '첫 번째 예제 메모입니다.'},
];
int nextId = 2;

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: '내 메모장',
      language: 'tr',
    ),
    handle: (request) async {
      final path = '/${request.url.path}';
      if (path == '/') {
        return Server.getPage('/', data: {'notes': notes});
      }
      if (path == '/api/notes/add') {
        final body = await Server.read(request);
        if (body == null) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        final title = body['title']?.toString().trim() ?? '';
        if (title.isEmpty) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        notes.insert(0, {
          'id': '${nextId++}',
          'title': title,
          'body': body['body']?.toString().trim() ?? '',
        });
        return Server.reply({'ok': true, 'notes': notes});
      }
      if (path == '/api/notes/delete') {
        final body = await Server.read(request);
        if (body == null) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        final id = body['id']?.toString();
        notes.removeWhere((item) => item['id'] == id);
        return Server.reply({'ok': true, 'notes': notes});
      }
      final parts = request.url.pathSegments;
      if (parts.length == 2 && parts.first == 'note') {
        final id = parts[1];
        final note = notes.where((item) => item['id'] == id).firstOrNull;
        if (note == null) {
          return Server.getPage('/404');
        }
        return Server.getPage('/note/$id', data: {'note': note});
      }
      return null;
    },
  );
}
```

## 7. 개발 모드에서 실행하기

이제 애플리케이션을 실행해 보겠습니다:

```bash
dart run bin/my_notes.dart
```

터미널에 `http://localhost:8884` 주소가 표시되면 브라우저에서 여세요.

1. 새 메모를 추가해 페이지가 새로고침되지 않고 목록에 추가되는지 확인하세요.
2. 메모 제목을 클릭해 `/note/1` 상세 페이지로 이동한 뒤 `텍스트 복사` 버튼을 사용해 보세요.
3. 상단 메뉴에서 `/about` 페이지로 이동하세요.

개발 모드에서는 `.dart` 파일을 수정할 때마다 자동으로 컴파일되고 브라우저가 새로고침됩니다.

## 8. 배포하기

테스트가 끝나면 `bin/my_notes.dart`에서 `isDebugMode` 값을 `false`로 변경하세요(또는 컨테이너 환경으로 시작하세요):

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
  systemLanguage: .trTR,
  seo: const Seo(
    siteUrl: 'https://seninalanadin.com',
    siteName: '내 메모장',
    language: 'tr',
  ),
  handle: ...,
);
```

그다음 애플리케이션을 한 번 실행하거나 Docker로 띄우면:

```bash
docker compose up -d --build
```

Tutisella!가 다음 파일들을 자동으로 준비해 줍니다:
- `build/main.js`, `build/manifest.json`, `build/robots.txt`, `build/sitemap.xml`
- 정적 내보내기로 표시된 `/about` 페이지를 위한 `build/static/about/index.html`
- 프로젝트 루트의 `.dockerignore`, `Dockerfile` 및 `docker-compose.yml`

## 요약

이 예제에서는 Tutisella!의 핵심 구성 요소들을 하나의 애플리케이션으로 결합해 보았습니다:

- **서버와 클라이언트 분리:** `my_notes.dart`가 데이터를 관리하고, `app.dart`와 각 페이지가 UI를 그렸습니다.
- **통신:** 폼은 `Client.send`로 서버에 데이터를 전송했고, `Server.read`와 `Server.reply`가 응답을 처리했습니다.
- **동적 페이지:** `handle`에서 `/note/:id` 요청을 받아 `Server.getPage`로 데이터를 채워 반환했습니다.
- **내장 도구:** `Icons`, `Clipboard`, `Navigator.goPage`, `Toast` 알림을 한 줄 코드로 활용했습니다.

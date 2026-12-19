# Toast, Modal 및 Dialog

사용자에게 작업 결과를 보여주거나, 아래에서 옵션 메뉴를 열거나, 페이지 중앙에 확인 창을 띄우기 위해 페이지 레이아웃을 깨뜨릴 필요가 없습니다. Tutisella!는 이를 페이지 위에 떠 있는 레이어로 제공합니다.

| 도구 | 언제 사용하나요? |
|---|---|
| `showToast` | 짧은 안내, 성공 또는 오류 알림을 표시할 때. |
| `showModal` | 화면 아래에서 열리는 버튼 또는 작업 목록을 표시할 때. |
| `showDialog` | 화면 중앙에 사용자 정의 콘텐츠가 담긴 확인 또는 안내 창을 열 때. |

이 세 가지 구조는 `setState()`가 호출되어도 사라지지 않고 현재 페이지에서 위치를 유지합니다. 내부 블록에 `id`를 부여하여 `State`로 업데이트할 수도 있습니다.

## 1. Toast 알림

빠른 메시지를 위해 기본 제공 도우미 함수를 사용할 수 있습니다.

```dart
.button(
  text: 'Kaydet',
  onClick: (details) {
    showSuccessToast('Değişiklikler kaydedildi.');
  },
)
```

기본 제공되는 네 가지 알림 유형이 있습니다. 각 유형은 왼쪽 가장자리에 색상 띠와 함께 표시됩니다.

| 함수 | 색상 | 용도 |
|---|---|---|
| `showSuccessToast` | 초록색 | 성공한 작업 |
| `showErrorToast` | 빨간색 | 오류 상태 |
| `showWarningToast` | 주황색 | 경고 |
| `showInfoToast` | 파란색 | 일반 정보 |

이 함수들은 모두 `position` 및 `duration` 매개변수를 받습니다.

```dart
showErrorToast(
  'Bağlantı kurulamadı.',
  position: .topRight,
  duration: Duration(seconds: 3),
);
```

### 사용자 정의 콘텐츠 Toast

텍스트 대신 임의의 `Block`을 표시하거나 모든 설정을 관리하려면 `showToast`를 사용하세요.

```dart
showToast(
  content: .row(
    gap: .px(8),
    contents: [
      .p('Dosya yüklendi.'),
      .button(
        text: 'Geri Al',
        onClick: (details) {
          print('Geri alındı.');
        },
      ),
    ],
  ),
  position: .bottomRight,
  duration: Duration(seconds: 6),
);
```

| 매개변수 | 기본값 | 설명 |
|---|---|---|
| `content` | 필수 | 알림 내부에 표시될 블록. |
| `position` | `bottomCenter` | 화면상 위치. |
| `duration` | 5초 | 자동 닫힘 시간. |
| `animationDuration` | 400 ms | 열림 및 닫힘 시간. |
| `autoDismiss` | `true` | 시간이 지나면 자동으로 닫힐지 여부. |
| `swipeToDismiss` | `true` | 옆으로 밀어서 닫을 수 있는지 여부. |
| `pauseOnHover` | `true` | 마우스를 올리면 시간이 멈출지 여부. |
| `showCloseButton` | `true` | 오른쪽에 닫기 버튼을 표시할지 여부. |
| `decoration` | `null` | 알림 상자의 추가 CSS 속성. |
| `onTap` | `null` | 알림을 클릭했을 때 실행됩니다. |
| `onClose` | `null` | 알림이 완전히 닫혔을 때 실행됩니다. |

### 알림 위치 (ToastPosition)

| 값 | 위치 |
|---|---|
| `ToastPosition.topLeft` | 왼쪽 상단 |
| `ToastPosition.topCenter` | 상단 중앙 |
| `ToastPosition.topRight` | 오른쪽 상단 |
| `ToastPosition.bottomLeft` | 왼쪽 하단 |
| `ToastPosition.bottomCenter` | 하단 중앙 |
| `ToastPosition.bottomRight` | 오른쪽 하단 |

### 코드로 알림 닫기

`showToast`와 기본 도우미들은 알림의 ID(`String?`)를 반환합니다. 이 ID를 사용하여 언제든지 알림을 닫을 수 있습니다.

```dart
final toastId = showInfoToast(
  'Yükleniyor...',
  duration: Duration(seconds: 30),
);

removeToast(toastId);
```

페이지의 모든 알림을 한 번에 닫으려면 `removeAllToasts()`를 사용합니다.

## 2. Modal (하단 메뉴)

`showModal`은 화면 아래에서 위로 슬라이드하며 열리는 옵션 메뉴입니다. 특히 작업 목록에 적합합니다.

```dart
.button(
  text: 'İşlemler',
  onClick: (details) async {
    final secim = await showModal(
      title: 'Dosya İşlemleri',
      buttons: [
        modalButton(
          'Düzenle',
          result: 'edit',
        ),
        modalButton(
          'Sil',
          result: 'delete',
          decoration: Decoration(color: Color(0xEF4444)),
        ),
      ],
    );
    if (secim == 'delete') {
      showWarningToast('Silme seçildi.');
    }
  },
)
```

`showModal`은 `Future`를 반환합니다. 눌린 버튼의 `result` 값이 반환됩니다. 사용자가 바깥쪽을 클릭하거나 `Esc` 키로 닫으면 `null`이 반환됩니다.

### modalButton

`modalButton`은 모달 내부에 어울리는 기본 버튼을 생성합니다. 클릭하면 모달을 `result` 값으로 닫고, `onTap` 함수가 있는 경우 이를 실행합니다.

| 매개변수 | 타입 | 설명 |
|---|---|---|
| `text` | `String` | 버튼 텍스트. 필수입니다. |
| `icon` | `Block?` | 텍스트 왼쪽에 표시될 아이콘 또는 블록. |
| `decoration` | `Decoration?` | 추가 모양 설정. |
| `onTap` | `Function?` | 클릭 시 실행될 추가 작업. |
| `result` | `dynamic` | `showModal` 반환 값. |

### showModal 매개변수

| 매개변수 | 기본값 | 설명 |
|---|---|---|
| `title` | 필수 | 메뉴 상단의 제목. |
| `buttons` | 필수 | 메뉴 안에 나열될 블록 목록. |
| `decoration` | `null` | 메뉴 본문의 추가 CSS 속성. |
| `titleDecoration` | `null` | 제목 텍스트의 추가 CSS 속성. |
| `maxHeight` | `70` | 메뉴의 최대 높이 (화면 백분율, 10에서 100 사이). |
| `dismissible` | `true` | 배경을 클릭하면 닫힐지 여부. |
| `closeOnEscape` | `true` | `Esc` 키로 닫힐지 여부. |
| `animationDuration` | 300 ms | 열림 및 닫힘 시간. |

사용자 정의 버튼을 사용하는 경우 모달을 닫기 위해 `closeModal(deger)`를 호출할 수 있습니다.

```dart
closeModal('tamam');
```

## 3. Dialog (중앙 창)

`showDialog`는 페이지 중앙에 열리는 자유 콘텐츠 창입니다. 확인을 요청하거나 경고를 표시하거나 내부에 폼을 포함할 때 사용됩니다.

```dart
.button(
  text: 'Hesabı Sil',
  onClick: (details) async {
    final onay = await showDialog(
      label: 'Silme Onayı',
      content: .column(
        gap: .px(16),
        decoration: Decoration(
          width: .px(320),
        ),
        contents: [
          .h3('Emin misin?'),
          .p('Bu işlem geri alınamaz.'),
          .row(
            gap: .px(8),
            contents: [
              .button(
                text: 'Vazgeç',
                onClick: (details) => closeDialog(false),
              ),
              .button(
                text: 'Evet, Sil',
                decoration: Decoration(backgroundColor: Color(0xEF4444)),
                onClick: (details) => closeDialog(true),
              ),
            ],
          ),
        ],
      ),
    );
    if (onay == true) {
      showSuccessToast('Hesap silindi.');
    }
  },
)
```

`showDialog` 역시 `Future`를 반환합니다. `closeDialog(deger)`로 전달한 값이 `await showDialog(...)`의 결과로 반환됩니다. 사용자가 창을 직접 닫으면 `null`이 반환됩니다.

### showDialog 매개변수

| 매개변수 | 기본값 | 설명 |
|---|---|---|
| `content` | 필수 | 창 내부에 표시될 블록. |
| `dismissible` | `true` | 배경을 클릭하면 닫힐지 여부. |
| `closeOnEscape` | `true` | `Esc` 키로 닫힐지 여부. |
| `animationDuration` | 200 ms | 열림 및 닫힘 시간. |
| `label` | `'Dialog'` | 스크린 리더를 위한 접근성 레이블. |

> Modal 또는 Dialog가 열려 있는 동안 배경 페이지의 스크롤은 자동으로 잠깁니다. 창이 닫히면 잠금이 해제됩니다.

## 4. 테마로 공통 스타일 지정하기

`TutisellaTheme`을 통해 모든 알림, 모달 및 다이얼로그의 기본 스타일을 한 곳에서 지정할 수 있습니다.

```dart
final theme = TutisellaTheme(
  toast: Decoration(
    borderRadius: .px(14),
  ),
  modal: Decoration(
    backgroundColor: Color(0x141414),
  ),
  dialog: Decoration(
    borderRadius: .px(16),
    padding: .px(24),
  ),
);
```

## 5. 동작 줄이기 및 페이지 전환

- 사용자의 운영 체제에서 동작 줄이기 설정이 켜져 있으면 Modal 및 Dialog 열림 애니메이션이 지연 시간 없이 즉시 실행됩니다.
- `Navigator`를 통해 다른 페이지로 이동하면 열려 있는 모든 Toast, Modal 및 Dialog 창이 자동으로 닫힙니다.

## 6. 서버 및 클라이언트

이러한 창과 알림은 브라우저에서만 작동합니다.

- 서버 측에서 `showToast`, `showModal` 및 `showDialog`가 호출되면 경고 로그가 기록되고 `null`을 반환합니다.
- `removeToast`, `removeAllToasts`, `closeModal` 및 `closeDialog`는 서버에서 아무 작업도 수행하지 않습니다.

따라서 이러한 함수들은 클릭, 폼 제출 또는 `pageStarted`와 같은 브라우저 측 이벤트에서만 사용하세요.

## 7. 자주 하는 실수

**`showDialog` 또는 `showModal`을 호출했는데 창이 닫히기 전에 다음 줄이 실행되었습니다.**
결과를 기다리려면 호출 앞에 `await`를, 이벤트 함수 앞에는 `async`를 추가해야 합니다.

**`showToast` 내부의 닫기 버튼 대신 전체 알림 클릭 이벤트도 함께 트리거되었습니다.**
내장 닫기 버튼은 이벤트 전파를 자체적으로 중단합니다. `content` 안에 직접 버튼을 넣었고 `onTap`이 정의되어 있다면, 버튼 내부에서 `details.stopPropagation()`을 호출하세요.

**사용자가 창 바깥을 클릭했을 때 닫히지 않기를 원합니다.**
필수 확인 창에서는 `dismissible: false` 및 `closeOnEscape: false`를 지정하세요. 닫기는 직접 만든 버튼을 통해 `closeDialog(...)` 또는 `closeModal(...)`로만 제어하세요.

**`builder` 내부에서 호출했는데 아무것도 표시되지 않았습니다.**
`builder`는 서버에서 그리고 렌더링 중에 실행됩니다. 알림이나 창을 표시하려면 이벤트 함수나 `pageStarted` 생명주기를 사용하세요.

## 요약

| 필요 사항 | 사용할 API |
|---|---|
| 빠른 상태 알림 | `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| 사용자 정의 가능한 알림 | `showToast`, `removeToast`, `removeAllToasts` |
| 아래에서 열리는 옵션 메뉴 | `showModal`, `modalButton`, `closeModal` |
| 중앙에 열리는 사용자 정의 창 | `showDialog`, `closeDialog` |
| 테마로 전역 스타일 지정 | `TutisellaTheme(toast: ..., modal: ..., dialog: ...)` |
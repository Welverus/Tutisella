# 폼, 테이블 및 리스트

웹 애플리케이션의 대부분은 사용자로부터 데이터를 입력받고, 그 데이터를 정돈된 형태로 보여주며, 항목별로 나열하는 것을 기반으로 합니다. Tutisella!는 이를 위해 HTML 구조에 직접 대응하는 `Form`, `Table` 및 `ListView` 블록을 제공합니다.

| 클래스 | 단축 메서드 | 용도 |
|---|---|---|
| `Form` | `.form`, `.fieldset`, `.legend`, `.formLabel`, `.output` | 사용자 데이터 수집, 그룹화 및 유효성 검사. |
| `Table` | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` | 행과 열로 구성된 데이터 테이블. |
| `ListView` | `.unordered`, `.ordered`, `.item`, `.description` | 순서 없는 목록, 순서 있는 목록 및 설명 목록. |

## 1. 폼

폼을 생성하려면 `Block.form(...)` 또는 `.form(...)`을 사용합니다. 내부에 입력 필드, 레이블 및 제출 버튼을 배치합니다.

### 폼 구성 요소

| 블록 | 설명 |
|---|---|
| `.form(...)` | 폼 컨테이너 (`method` 기본값 `'post'`). |
| `.fieldset(...)` | 관련 필드를 그룹화하며, `disabled`로 일괄 비활성화할 수 있습니다. |
| `.legend(...)` | `fieldset` 그룹에 제목을 부여합니다. |
| `.formLabel(...)` | `forId`를 사용하여 입력 필드에 레이블을 연결합니다. |
| `.output(...)` | 계산 또는 작업 결과를 표시합니다. |
| `.submit(...)` | 폼을 제출하는 버튼 (`type="submit"`). |
| `.reset(...)` | 폼을 초기화하는 버튼 (`type="reset"`). |

### 실전 예제: 회원가입 폼

브라우저에서 페이지가 새로고침되는 것을 방지하려면 `onSubmit` 내부에서 `details.preventDefault()`를 호출합니다. 값은 `State('id').getValue()`로 읽거나 `Client.send()`로 서버에 전송합니다.

```dart
.form(
  onSubmit: (details) async {
    details.preventDefault();
    final name = State('full-name').getValue() ?? '';
    final email = State('user-email').getValue() ?? '';
    final role = State('user-role').getValue() ?? 'member';
    final accepted = State('terms').getChecked() ?? false;
    if (name.trim().isEmpty) {
      showWarningToast('Ad soyad boş bırakılamaz.');
      State('full-name').focus();
      return;
    }
    if (!accepted) {
      showWarningToast('Koşulları onaylamalısın.');
      return;
    }
    final result = await Client.send('/api/register', {
      'name': name.trim(),
      'email': email.trim(),
      'role': role,
    });
    if (result != null && result['ok'] == true) {
      showSuccessToast('Kayıt tamamlandı.');
    } else {
      showErrorToast('Kayıt sırasında hata oluştu.');
    }
  },
  contents: [
    .fieldset(
      contents: [
        .legend('Hesap Bilgileri'),
        .column(
          gap: .px(12),
          contents: [
            .formLabel('Ad Soyad', forId: 'full-name'),
            .inputText(
              id: 'full-name',
              name: 'name',
              placeholder: 'Adın ve soyadın',
              isRequired: true,
            ),
            .formLabel('E-posta', forId: 'user-email'),
            .email(
              id: 'user-email',
              name: 'email',
              placeholder: 'ornek@site.com',
              isRequired: true,
            ),
            .formLabel('Rol', forId: 'user-role'),
            .select(
              id: 'user-role',
              name: 'role',
              contents: [
                .option('Üye', value: 'member', selected: true),
                .option('Yazar', value: 'author'),
                .option('Yönetici', value: 'admin'),
              ],
            ),
            .row(
              gap: .px(8),
              crossAlignment: .center,
              contents: [
                .checkbox(id: 'terms', name: 'terms', isRequired: true),
                .formLabel('Kullanım koşullarını kabul ediyorum', forId: 'terms'),
              ],
            ),
            .row(
              gap: .px(8),
              contents: [
                .submit('Kayıt Ol'),
                .reset('Temizle'),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
)
```

### 선택 목록 그룹화 (.optionGroup)

긴 `.select(...)` 목록을 주제별로 나누려면 `.optionGroup`을 사용할 수 있습니다.

```dart
.select(
  id: 'city',
  contents: [
    .optionGroup(
      label: 'Marmara',
      contents: [
        .option('İstanbul', value: '34'),
        .option('Bursa', value: '16'),
      ],
    ),
    .optionGroup(
      label: 'İç Anadolu',
      contents: [
        .option('Ankara', value: '06'),
        .option('Konya', value: '42'),
      ],
    ),
  ],
)
```

### 실시간 계산 및 .output()

```dart
.row(
  gap: .px(8),
  crossAlignment: .center,
  contents: [
    .number(
      id: 'price',
      value: 100,
      min: 0,
      onInput: (details) {
        final raw = num.tryParse(details.value) ?? 0;
        State('total-out').setText('KDV Dahil: ${(raw * 1.2).toStringAsFixed(2)} TL');
      },
    ),
    .output(
      id: 'total-out',
      forId: 'price',
      value: 'KDV Dahil: 120.00 TL',
    ),
  ],
)
```

## 2. 테이블

테이블은 `Table.create`(`.table`)를 통해 구성합니다. `headers`, `rows`, `footer` 및 `caption` 매개변수를 한 곳에서 전달할 수 있습니다.

### 테이블 구성 요소

| 블록 | HTML 대응 요소 | 설명 |
|---|---|---|
| `.table(...)` | `table` | `rows`는 필수입니다. `headers`, `footer`, `caption`은 선택 사항입니다. |
| `.tableRow(...)` | `tr` | 테이블 행입니다. `onClick`을 지원합니다. |
| `.tableHeader(...)` | `th` | 헤더 셀 (`scope`, `colSpan`, `rowSpan`). |
| `.tableCell(...)` | `td` | 데이터 셀 (`colSpan`, `rowSpan`, `onClick`). |
| `.tableHead(...)` | `thead` | 수동으로 `thead`를 감싸고 싶을 때 사용합니다. |
| `.tableBody(...)` | `tbody` | 수동으로 `tbody`를 감싸고 싶을 때 사용합니다. |
| `.tableFoot(...)` | `tfoot` | 수동으로 `tfoot`을 감싸고 싶을 때 사용합니다. |

### 실전 예제: 상품 테이블

```dart
.table(
  caption: 'Aylık Satış Özeti',
  headers: [
    .tableRow(
      contents: [
        .tableHeader('Ürün', scope: 'col'),
        .tableHeader('Adet', scope: 'col'),
        .tableHeader('Tutar', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      onClick: (details) => showInfoToast('Defter satırı seçildi.'),
      contents: [
        .tableCell(text: 'Defter'),
        .tableCell(text: '12'),
        .tableCell(text: '600 TL'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'Kalem'),
        .tableCell(text: '30'),
        .tableCell(text: '450 TL'),
      ],
    ),
  ],
  footer: [
    .tableRow(
      contents: [
        .tableHeader('Toplam', scope: 'row', colSpan: 2),
        .tableCell(text: '1050 TL'),
      ],
    ),
  ],
)
```

`.tableCell` 내부에는 `text`뿐만 아니라 `contents` 매개변수를 통해 버튼, 아이콘 또는 다른 블록도 넣을 수 있습니다.

```dart
.tableCell(
  contents: [
    .button(
      text: 'Düzenle',
      onClick: (details) {
        details.stopPropagation();
        print('Düzenle tıklandı.');
      },
    ),
  ],
)
```

행 자체에도 `onClick`이 있는 경우, 셀 내부의 버튼이 행 클릭을 트리거하지 않도록 `details.stopPropagation()`을 호출하세요.

## 3. 리스트 (ListView)

Tutisella!는 순서 없는 목록(`ul`), 순서 있는 목록(`ol`) 및 정의 목록(`dl`)의 세 가지 유형을 제공합니다.

### 순서 없는 목록 (.unordered)

```dart
.unordered(
  contents: [
    .item(text: 'Dart SDK'),
    .item(text: 'Tutisella paketi'),
    .item(
      contents: [
        .link('/docs/quick-started', text: 'Hızlı Başlangıç'),
      ],
    ),
  ],
)
```

### 순서 있는 목록 (.ordered)

`start`는 시작 번호를, `type`은 번호 매기기 형식(`'1'`, `'a'`, `'A'`, `'i'`, `'I'`)을, `reversed`는 역순 정렬을 지정합니다.

```dart
.ordered(
  start: 1,
  type: '1',
  contents: [
    .item(text: 'Projeyi oluştur'),
    .item(text: 'Sayfaları app.dart içine ekle'),
    .item(text: 'Sunucuyu başlat'),
  ],
)
```

### 클릭 가능한 목록 항목

각 `.item(...)`은 자체 `onClick` 이벤트를 가질 수 있습니다.

```dart
String selectedItem = 'Henüz seçilmedi';

.column(
  gap: .px(8),
  contents: [
    .p('Seçim: $selectedItem'),
    .unordered(
      contents: [
        for (final name in ['Elma', 'Armut', 'Muz'])
          .item(
            id: 'fruit-$name',
            text: name,
            decoration: Decoration(cursor: .pointer),
            onClick: (details) {
              selectedItem = name;
              setState();
            },
          ),
      ],
    ),
  ],
)
```

### 설명 목록 (.description)

용어와 설명 쌍을 표시하려면 `.description`, `.term` 및 `.definition`을 사용합니다.

```dart
.description(
  contents: [
    .term('Page'),
    .definition('Uygulamadaki tek bir adresi ve içeriğini temsil eder.'),
    .term('Block'),
    .definition('Sayfada görünen her arayüz parçasının temel yapı taşıdır.'),
  ],
)
```

## 4. 서버 및 클라이언트

폼, 테이블 및 리스트 블록은 모두 서버에서 유효한 HTML 태그로 생성됩니다. 반면 `onSubmit`, `onInput`, `onChange` 및 `onClick`과 같은 이벤트는 브라우저에서 실행됩니다.

## 5. 자주 하는 실수

**제출 버튼을 누르면 페이지가 완전히 새로고침됩니다.**
`.form` 내부에서 `onSubmit`을 정의할 때 첫 줄에 `details.preventDefault()` 호출을 빠뜨렸습니다. 브라우저는 기본적으로 새 페이지 요청으로 폼을 전송합니다.

**`.formLabel` 텍스트를 클릭해도 입력 필드에 포커스가 가지 않습니다.**
`.formLabel`의 `forId` 값이 해당 입력 필드의 `id`와 정확히 일치하는지 확인하세요.

**테이블 셀의 버튼을 클릭하면 행의 `onClick` 이벤트도 함께 실행됩니다.**
셀 내부 버튼의 `onClick` 핸들러에서 `details.stopPropagation()`을 호출하세요.

**테이블 헤더가 열과 정렬되지 않습니다.**
`headers`에 있는 행의 셀 개수와 `rows`에 있는 셀 개수(또는 `colSpan` 합계)가 같은지 확인하세요.

## 요약

| 필요 사항 | 사용할 API |
|---|---|
| 폼 생성 및 제출 관리 | `.form`, `onSubmit` + `details.preventDefault()` |
| 필드 레이블 지정 및 그룹화 | `.formLabel`, `.fieldset`, `.legend`, `.output` |
| 선택 상자 및 그룹 생성 | `.select`, `.option`, `.optionGroup` |
| 테이블 생성 | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` |
| 순서 있는/없는 목록 구성 | `.ordered`, `.unordered`, `.item` |
| 용어와 설명 나열 | `.description`, `.term`, `.definition` |
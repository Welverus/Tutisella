# Toast、Modal、Dialog

ユーザーに処理結果を表示したり、下から選択肢メニューを開いたり、ページ中央に確認ウィンドウを出したりするために、ページレイアウトを崩す必要はありません。Tutisella! はこれらをページの上に浮かぶレイヤーとして提供します。

| ツール | いつ使用するか？ |
|---|---|
| `showToast` | 短い案内、成功通知、またはエラー通知を表示するとき。 |
| `showModal` | 画面の下から開くボタンや操作リストを表示するとき。 |
| `showDialog` | 画面の中央にカスタムコンテンツを含む確認ウィンドウや情報ウィンドウを開くとき。 |

これら3つの構造は `setState()` が呼び出されても消えず、現在のページ上の位置を保ちます。内部のブロックに `id` を付けて `State` で更新することもできます。

## 1. Toast 通知

簡単なメッセージには、あらかじめ用意されたヘルパー関数を使用できます。

```dart
.button(
  text: 'Kaydet',
  onClick: (details) {
    showSuccessToast('Değişiklikler kaydedildi.');
  },
)
```

用意されている通知タイプは4種類あります。それぞれ左端に色付きの帯が表示されます。

| 関数 | 色 | 用途 |
|---|---|---|
| `showSuccessToast` | 緑 | 成功した処理 |
| `showErrorToast` | 赤 | エラー状態 |
| `showWarningToast` | オレンジ | 警告 |
| `showInfoToast` | 青 | 一般的な情報 |

これらはすべて `position` パラメータと `duration` パラメータを受け取ります。

```dart
showErrorToast(
  'Bağlantı kurulamadı.',
  position: .topRight,
  duration: Duration(seconds: 3),
);
```

### カスタムコンテンツ付きの Toast

テキストの代わりに任意の `Block` を表示したり、すべての設定を管理したりするには `showToast` を使用します。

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

| パラメータ | デフォルト | 説明 |
|---|---|---|
| `content` | 必須 | 通知内に表示されるブロック。 |
| `position` | `bottomCenter` | 画面上の位置。 |
| `duration` | 5秒 | 自動で閉じるまでの時間。 |
| `animationDuration` | 400 ms | 開閉にかかる時間。 |
| `autoDismiss` | `true` | 時間経過後に自動で閉じるかどうか。 |
| `swipeToDismiss` | `true` | 横にスワイプして閉じられるかどうか。 |
| `pauseOnHover` | `true` | マウスホバー時にタイマーを一時停止するかどうか。 |
| `showCloseButton` | `true` | 右側に閉じるボタンを表示するかどうか。 |
| `decoration` | `null` | 通知ボックスの追加 CSS プロパティ。 |
| `onTap` | `null` | 通知がクリックされたときに実行されます。 |
| `onClose` | `null` | 通知が完全に閉じたときに実行されます。 |

### 通知の位置 (ToastPosition)

| 値 | 位置 |
|---|---|
| `ToastPosition.topLeft` | 左上 |
| `ToastPosition.topCenter` | 上中央 |
| `ToastPosition.topRight` | 右上 |
| `ToastPosition.bottomLeft` | 左下 |
| `ToastPosition.bottomCenter` | 下中央 |
| `ToastPosition.bottomRight` | 右下 |

### コードから通知を閉じる

`showToast` と用意されたヘルパー関数は通知の ID (`String?`) を返します。この ID を使っていつでも通知を閉じることができます。

```dart
final toastId = showInfoToast(
  'Yükleniyor...',
  duration: Duration(seconds: 30),
);

removeToast(toastId);
```

ページ上のすべての通知を一度に閉じるには `removeAllToasts()` を使用します。

## 2. Modal（下部メニュー）

`showModal` は、画面の下から上へスライドして開く選択肢メニューです。特に操作リストに適しています。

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

`showModal` は `Future` を返します。どのボタンが押されたかに応じて、そのボタンの `result` 値が返されます。ユーザーが外側をクリックするか `Esc` キーで閉じた場合は `null` が返ります。

### modalButton

`modalButton` は、Modal 内に調和する既製のボタンを作成します。クリックされると `result` 値で Modal を閉じ、設定されていれば `onTap` 関数を実行します。

| パラメータ | 型 | 説明 |
|---|---|---|
| `text` | `String` | ボタンのテキスト。必須です。 |
| `icon` | `Block?` | テキストの左側に表示されるアイコンまたはブロック。 |
| `decoration` | `Decoration?` | 追加の外観設定。 |
| `onTap` | `Function?` | クリック時に実行される追加処理。 |
| `result` | `dynamic` | `showModal` の戻り値。 |

### showModal のパラメータ

| パラメータ | デフォルト | 説明 |
|---|---|---|
| `title` | 必須 | メニュー上部のタイトル。 |
| `buttons` | 必須 | メニュー内に並べられるブロックのリスト。 |
| `decoration` | `null` | メニュー本体の追加 CSS プロパティ。 |
| `titleDecoration` | `null` | タイトルテキストの追加 CSS プロパティ。 |
| `maxHeight` | `70` | メニューの最大高さ（画面に対する割合、10 から 100 の間）。 |
| `dismissible` | `true` | 背景をクリックしたときに閉じるかどうか。 |
| `closeOnEscape` | `true` | `Esc` キーで閉じるかどうか。 |
| `animationDuration` | 300 ms | 開閉にかかる時間。 |

独自のカスタムボタンを使用している場合は、`closeModal(deger)` を呼び出して Modal を閉じることができます。

```dart
closeModal('tamam');
```

## 3. Dialog（中央ウィンドウ）

`showDialog` は、ページの中央に開く自由なコンテンツを持つウィンドウです。確認を求めたり、警告を表示したり、内部にフォームを配置したりするために使用します。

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

`showDialog` も `Future` を返します。`closeDialog(deger)` で渡した値が `await showDialog(...)` の結果になります。ユーザーが自分でウィンドウを閉じた場合は `null` が返ります。

### showDialog のパラメータ

| パラメータ | デフォルト | 説明 |
|---|---|---|
| `content` | 必須 | ウィンドウ内に表示されるブロック。 |
| `dismissible` | `true` | 背景をクリックしたときに閉じるかどうか。 |
| `closeOnEscape` | `true` | `Esc` キーで閉じるかどうか。 |
| `animationDuration` | 200 ms | 開閉にかかる時間。 |
| `label` | `'Dialog'` | スクリーンリーダー用のアクセシビリティラベル。 |

> Modal または Dialog が開いている間、背景ページのスクロールは自動的にロックされます。ウィンドウが閉じるとロックは解除されます。

## 4. テーマによる共通のスタイル設定

`TutisellaTheme` を通じて、すべての通知、Modal、Dialog のデフォルトスタイルを1か所で指定できます。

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

## 5. 視差効果の軽減とページ遷移

- ユーザーの OS で「視差効果を減らす」設定が有効になっている場合、Modal と Dialog の開閉アニメーションは所要時間ゼロで行われます。
- `Navigator` で別のページへ遷移すると、開いているすべての Toast、Modal、Dialog ウィンドウは自動的に閉じられます。

## 6. サーバーとクライアント

これらのウィンドウと通知はブラウザーでのみ動作します。

- サーバー側で `showToast`、`showModal`、`showDialog` が呼び出されると、警告ログが出力され `null` が返ります。
- `removeToast`、`removeAllToasts`、`closeModal`、`closeDialog` はサーバー上では何も行いません。

そのため、これらの関数はクリック、フォーム送信、`pageStarted` などのブラウザー側イベントでのみ使用してください。

## 7. よくある間違い

**`showDialog` や `showModal` を呼び出したのに、ウィンドウが閉じる前に次の行が実行されてしまいました。**
結果を待つために、呼び出しの前に `await` を、イベント関数の前に `async` を付ける必要があります。

**`showToast` 内の閉じるボタンではなく、通知全体へのクリックイベントも発火してしまいました。**
組み込みの閉じるボタンはイベントの伝播を自動で停止します。`content` 内に独自のボタンを配置し、`onTap` が定義されている場合は、ボタン内で `details.stopPropagation()` を呼び出してください。

**ユーザーがウィンドウの外側をクリックしたときに閉じないようにしたいです。**
必須の確認ウィンドウでは `dismissible: false` と `closeOnEscape: false` を指定します。閉じる処理は独自のボタンから `closeDialog(...)` または `closeModal(...)` のみで行うように管理してください。

**`builder` 内で呼び出しましたが何も表示されません。**
`builder` はサーバー上および描画時に実行されます。通知やウィンドウを表示するには、イベント関数または `pageStarted` ライフサイクルを使用してください。

## まとめ

| 用途 | 使用するもの |
|---|---|
| 簡単なステータス通知 | `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| カスタマイズ可能な通知 | `showToast`, `removeToast`, `removeAllToasts` |
| 下から開く選択肢メニュー | `showModal`, `modalButton`, `closeModal` |
| 中央に開くカスタムウィンドウ | `showDialog`, `closeDialog` |
| テーマで全体のスタイルを指定する | `TutisellaTheme(toast: ..., modal: ..., dialog: ...)` |

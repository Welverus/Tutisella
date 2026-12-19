# Toast、Modal 与 Dialog

无需破坏页面布局，即可向用户展示操作结果、从底部打开选项菜单，或在页面中央弹出确认窗口。Tutisella! 会以悬浮在页面上方的浮层形式呈现这些组件。

| 工具 | 何时使用？ |
|---|---|
| `showToast` | 用于显示简短提示、成功或错误通知。 |
| `showModal` | 用于显示从屏幕底部弹出的按钮或操作列表。 |
| `showDialog` | 用于在屏幕中央打开包含自定义内容的确认或信息窗口。 |

这三种组件在调用 `setState()` 时不会消失，并会保留在当前页面中。你还可以为其中的块指定 `id`，并通过 `State` 进行更新。

## 1. Toast 通知

对于快捷消息，可以使用内置的辅助函数。

```dart
.button(
  text: '保存',
  onClick: (details) {
    showSuccessToast('更改已保存。');
  },
)
```

内置了四种通知类型。每种类型左侧边缘都会显示一条彩色竖条。

| 函数 | 颜色 | 用途 |
|---|---|---|
| `showSuccessToast` | 绿色 | 操作成功 |
| `showErrorToast` | 红色 | 错误状态 |
| `showWarningToast` | 橙色 | 警告 |
| `showInfoToast` | 蓝色 | 一般信息 |

这些函数均接收 `position` 和 `duration` 参数。

```dart
showErrorToast(
  '无法建立连接。',
  position: .topRight,
  duration: Duration(seconds: 3),
);
```

### 自定义内容的 Toast

如需显示任意 `Block` 而非纯文本，或需要管理全部配置项，请使用 `showToast`。

```dart
showToast(
  content: .row(
    gap: .px(8),
    contents: [
      .p('文件已上传。'),
      .button(
        text: '撤销',
        onClick: (details) {
          print('已撤销。');
        },
      ),
    ],
  ),
  position: .bottomRight,
  duration: Duration(seconds: 6),
);
```

| 参数 | 默认值 | 说明 |
|---|---|---|
| `content` | 必填 | 通知内部显示的块。 |
| `position` | `bottomCenter` | 在屏幕上的位置。 |
| `duration` | 5 秒 | 自动关闭的持续时间。 |
| `animationDuration` | 400 毫秒 | 打开和关闭的动画时长。 |
| `autoDismiss` | `true` | 到时后是否自动关闭？ |
| `swipeToDismiss` | `true` | 是否允许横向滑动关闭？ |
| `pauseOnHover` | `true` | 鼠标悬停时是否暂停计时？ |
| `showCloseButton` | `true` | 右侧是否显示关闭按钮？ |
| `decoration` | `null` | 通知框的额外 CSS 属性。 |
| `onTap` | `null` | 点击通知时触发。 |
| `onClose` | `null` | 通知完全关闭时触发。 |

### 通知位置（ToastPosition）

| 值 | 位置 |
|---|---|
| `ToastPosition.topLeft` | 左上角 |
| `ToastPosition.topCenter` | 顶部居中 |
| `ToastPosition.topRight` | 右上角 |
| `ToastPosition.bottomLeft` | 左下角 |
| `ToastPosition.bottomCenter` | 底部居中 |
| `ToastPosition.bottomRight` | 右下角 |

### 通过代码关闭通知

`showToast` 及其内置辅助函数会返回通知的 ID（`String?`）。你可以使用该 ID 随时关闭对应通知。

```dart
final toastId = showInfoToast(
  '正在加载...',
  duration: Duration(seconds: 30),
);

removeToast(toastId);
```

如需一次性关闭页面上的所有通知，请使用 `removeAllToasts()`。

## 2. Modal（底部菜单）

`showModal` 是一个从屏幕底部向上滑出的选项菜单，尤其适合用于操作列表。

```dart
.button(
  text: '操作',
  onClick: (details) async {
    final secim = await showModal(
      title: '文件操作',
      buttons: [
        modalButton(
          '编辑',
          result: 'edit',
        ),
        modalButton(
          '删除',
          result: 'delete',
          decoration: Decoration(color: Color(0xEF4444)),
        ),
      ],
    );
    if (secim == 'delete') {
      showWarningToast('已选择删除。');
    }
  },
)
```

`showModal` 会返回一个 `Future`。点击哪个按钮，就会返回该按钮的 `result` 值。如果用户点击外部区域或按 `Esc` 键关闭，则返回 `null`。

### modalButton

`modalButton` 会创建一个与 Modal 风格一致的内置按钮。点击时会以 `result` 值关闭 Modal，并在传入 `onTap` 时执行该函数。

| 参数 | 类型 | 说明 |
|---|---|---|
| `text` | `String` | 按钮文本。必填。 |
| `icon` | `Block?` | 显示在文本左侧的图标或块。 |
| `decoration` | `Decoration?` | 额外的外观设置。 |
| `onTap` | `Function?` | 点击时执行的额外操作。 |
| `result` | `dynamic` | `showModal` 的返回值。 |

### showModal 参数

| 参数 | 默认值 | 说明 |
|---|---|---|
| `title` | 必填 | 菜单顶部的标题。 |
| `buttons` | 必填 | 菜单内排列的块列表。 |
| `decoration` | `null` | 菜单主体的额外 CSS 属性。 |
| `titleDecoration` | `null` | 标题文本的额外 CSS 属性。 |
| `maxHeight` | `70` | 菜单的最大高度（屏幕百分比，范围为 10 到 100）。 |
| `dismissible` | `true` | 点击背景时是否关闭？ |
| `closeOnEscape` | `true` | 按 `Esc` 键时是否关闭？ |
| `animationDuration` | 300 毫秒 | 打开和关闭的动画时长。 |

如果使用自定义按钮，可以调用 `closeModal(deger)` 来关闭 Modal。

```dart
closeModal('确定');
```

## 3. Dialog（居中弹窗）

`showDialog` 是在页面中央弹出的自由内容窗口，适用于请求确认、显示警告或在其中放置表单。

```dart
.button(
  text: '删除账户',
  onClick: (details) async {
    final onay = await showDialog(
      label: '删除确认',
      content: .column(
        gap: .px(16),
        decoration: Decoration(
          width: .px(320),
        ),
        contents: [
          .h3('确定要继续吗？'),
          .p('此操作无法撤销。'),
          .row(
            gap: .px(8),
            contents: [
              .button(
                text: '取消',
                onClick: (details) => closeDialog(false),
              ),
              .button(
                text: '确认删除',
                decoration: Decoration(backgroundColor: Color(0xEF4444)),
                onClick: (details) => closeDialog(true),
              ),
            ],
          ),
        ],
      ),
    );
    if (onay == true) {
      showSuccessToast('账户已删除。');
    }
  },
)
```

`showDialog` 同样返回 `Future`。通过 `closeDialog(deger)` 传入的值，会作为 `await showDialog(...)` 的结果返回。如果用户自行关闭窗口，则返回 `null`。

### showDialog 参数

| 参数 | 默认值 | 说明 |
|---|---|---|
| `content` | 必填 | 窗口内部显示的块。 |
| `dismissible` | `true` | 点击背景时是否关闭？ |
| `closeOnEscape` | `true` | 按 `Esc` 键时是否关闭？ |
| `animationDuration` | 200 毫秒 | 打开和关闭的动画时长。 |
| `label` | `'Dialog'` | 供屏幕阅读器使用的无障碍标签。 |

> 当 Modal 或 Dialog 打开时，底层页面的滚动会自动锁定；窗口关闭后锁定解除。

## 4. 通过主题统一样式

你可以通过 `TutisellaTheme` 在一处统一配置所有通知、Modal 和 Dialog 的默认样式。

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

## 5. 减少动态效果与页面切换

- 如果用户操作系统中开启了“减少动态效果”设置，Modal 和 Dialog 的打开动画将在零时长内完成。
- 使用 `Navigator` 跳转到其他页面时，所有已打开的 Toast、Modal 和 Dialog 窗口都会自动关闭。

## 6. 服务端与客户端

这些窗口和通知仅在浏览器中运行。

- 如果在服务端调用 `showToast`、`showModal` 和 `showDialog`，会输出一条警告日志并返回 `null`。
- `removeToast`、`removeAllToasts`、`closeModal` 和 `closeDialog` 在服务端不执行任何操作。

因此，请仅在点击、表单提交或 `pageStarted` 等浏览器端事件中使用这些函数。

## 7. 常见错误

**我调用了 `showDialog` 或 `showModal`，但窗口还没关闭，下一行代码就执行了。**
若要等待返回结果，必须在调用前加上 `await`，并在事件函数前加上 `async`。

**点击 `showToast` 中的关闭按钮时，整条通知的点击事件也被触发了。**
内置关闭按钮会自动阻止事件冒泡。如果你在 `content` 中放入了自己的按钮且同时定义了 `onTap`，请在按钮回调中调用 `details.stopPropagation()`。

**我不希望用户在点击窗口外部时关闭窗口。**
对于强制确认窗口，请设置 `dismissible: false` 和 `closeOnEscape: false`，并仅通过自己的按钮调用 `closeDialog(...)` 或 `closeModal(...)` 来控制关闭。

**我在 `builder` 中调用了它们，但什么都没有显示。**
`builder` 会在服务端和渲染阶段执行。要显示通知或窗口，请使用事件函数或 `pageStarted` 生命周期。

## 总结

| 需求 | 使用 |
|---|---|
| 快捷状态通知 | `showSuccessToast`、`showErrorToast`、`showWarningToast`、`showInfoToast` |
| 可自定义通知 | `showToast`、`removeToast`、`removeAllToasts` |
| 从底部弹出的选项菜单 | `showModal`、`modalButton`、`closeModal` |
| 在中央弹出的自定义窗口 | `showDialog`、`closeDialog` |
| 通过主题设置全局样式 | `TutisellaTheme(toast: ..., modal: ..., dialog: ...)` |
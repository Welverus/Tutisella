# 状态管理

应用程序是一个与用户对话的结构。用户点击按钮、输入内容、做出选择，并期待屏幕随之发生变化。屏幕上显示的数据随时间变化的过程称为**状态**。

在 Tutisella! 中，有两种用于管理状态的工具。

| 工具 | 作用是什么？ |
|---|---|
| `setState()` | 重新评估整个页面，并仅更新发生变化的部分。 |
| `State('id')` | 通过标识直接修改单个区块。 |

在本节中，你将学习这两者如何工作、何时应选择哪一个，以及常见错误。

## 1. 状态保存在哪里？

在 Tutisella! 中，状态不保存在特殊的类中，而是保存在普通的 Dart 变量中。

```dart
int counter = 0;
```

该变量定义在 `builder` 函数外部。这样一来，当页面重新绘制时，它就能保留自己的值。

> 状态变量存在于浏览器的内存中。当页面完全刷新时，它们会恢复为初始值。服务器看不到这些值。有关持久化数据，请参阅[会话与存储](/docs/storage)部分。

### 在 builder 内部定义变量

这是最常见的错误。

```dart
Page(
  path: '/',
  builder: (data) {
    int counter = 0;
    return [
      .p('值: $counter'),
      .button(
        text: '增加',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

在这段代码中，计数器永远不会增加。因为每次调用 `setState()` 时，`builder` 都会重新运行，`counter` 每次都会从零重新定义。请将变量移到 `builder` 外部。

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .p('值: $counter'),
      .button(
        text: '增加',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

## 2. setState() 如何工作？

调用 `setState()` 时，会按顺序发生以下过程。

1. 重新运行页面的 `builder` 函数。
2. 将生成的新界面与浏览器中的当前界面进行比较。
3. 仅更新发生变化的元素、属性和文本。
4. 使用新值重新注册事件函数。

页面不会重新加载，也不会向服务器发送请求。一切都在浏览器中完成。

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .column(
        gap: .px(12),
        contents: [
          .h1('计数器'),
          .p('当前值: $counter'),
          .button(
            text: '增加',
            onClick: (details) {
              counter++;
              setState();
            },
          ),
        ],
      ),
    ];
  },
)
```

在这里，只有 `当前值` 这段文本会被更新。标题和按钮保持原样。

### 事件函数始终保持最新

每次调用 `setState()` 时，事件函数也会随之刷新。因此，事件函数看到的始终是变量的最新值。

## 3. 哪个元素对应哪个？

浏览器在将新界面与旧界面进行匹配时，必须知道每个元素的身份。Tutisella! 通过两种方式实现这一点。

- 如果你为区块指定了 `id`，则通过该标识进行匹配。
- 如果没有指定 `id`，则使用区块在结构中的顺序和样式。

大多数情况下，第二种方式就足够了。但在列表等可以添加或删除元素的结构中，为每个元素指定一个固定的 `id` 会更安全。

```dart
List<String> tasks = ['买牛奶', '写代码'];

.column(
  contents: [
    for (final task in tasks)
      .p(task, id: 'task-$task'),
  ],
)
```

`id` 的值在页面中必须是唯一的。

### 输入框

当用户在输入框中输入内容时，`setState()` 不会清除这段文字。只有当 `builder` 中的 `value` 值发生变化时，输入框才会更新。

```dart
String name = '';

.inputText(
  id: 'name',
  placeholder: '你的名字',
  onInput: (details) {
    name = details.value;
  },
),
.p('你好 $name'),
```

即使在用户输入时不调用 `setState()`，你也能让变量保持最新。如有需要，可以在点击按钮时再调用。

## 4. State 类

有时你只想修改某一个地方。为此重新评估整个页面是没有必要的。`State` 可以通过标识直接修改一个区块。

```dart
.inputText(
  id: 'comment',
  placeholder: '写评论',
  onInput: (details) {
    State('counter').setText('${details.value.length} / 200');
  },
),
.p('0 / 200', id: 'counter'),
```

每当用户输入一个字符时，只有 `counter` 文本会发生变化。`builder` 不会重新运行。

> `State` 仅对指定了 `id` 的区块有效。对找不到标识的区块进行调用不会报错，也不会执行任何操作。

### 修改操作

| 方法 | 说明 |
|---|---|
| `setText(metin)` | 修改文本并清除子区块。 |
| `setDecoration(decoration)` | 将新样式添加到现有样式中。 |
| `setAttributes(attributes)` | 更新属性。`id` 无法修改。 |
| `setContents(liste)` | 替换全部子区块。 |
| `setBlock(blok)` | 将整个区块替换为新区块。 |
| `setValue(deger)` | 修改输入框的值。 |
| `setChecked(secili)` | 勾选或取消勾选复选框。 |
| `setEnabled(acik)` | 启用或禁用区块。 |
| `setVisible(gorunur)` | 显示或隐藏区块。 |
| `setEvents(olaylar)` | 替换事件函数。 |
| `addContent(blok)` | 在末尾添加一个新的子区块。 |
| `removeContent(id)` | 移除指定标识的子区块。 |
| `clearContents()` | 移除所有子区块。 |
| `remove()` | 从页面中移除区块。 |
| `reset()` | 撤销通过 `State` 所做的所有修改。 |

不能使用 `setValue` 为文件选择（`file`）类型的输入框设置非空值。这是浏览器安全机制的要求。

### 读取操作

| 方法 | 返回值 |
|---|---|
| `getText()` | 区块的文本。 |
| `getValue()` | 输入框的值。 |
| `getChecked()` | 复选框的状态。 |
| `getDecoration()` | 区块的内联 CSS 值。 |
| `getAttributes()` | 区块的属性。 |
| `getWidth()` | 宽度，以像素为单位。 |
| `getHeight()` | 高度，以像素为单位。 |
| `exists()` | 区块是否存在于页面上？ |

如果找不到区块，读取方法会返回 `null`。

### 焦点与滚动

| 方法 | 说明 |
|---|---|
| `focus()` | 聚焦到区块。 |
| `blur()` | 取消聚焦。 |
| `scrollTo()` | 将区块滚动到可见区域。 |

```dart
.button(
  text: '跳转到出错字段',
  onClick: (details) {
    State('email').scrollTo();
    State('email').focus();
  },
)
```

### State 的修改是持久的

这是使用 `State` 时最需要了解的行为。

通过 `State` 所做的修改，在后续调用 `setState()` 时也会被保留。无论 `builder` 生成什么，`State` 的修改都会覆盖应用在其之上。

```dart
String title = '你好';

Page(
  path: '/',
  builder: (data) => [
    .h1(title, id: 'title'),
    .button(
      text: '修改',
      onClick: (details) {
        State('title').setText('已修改！');
      },
    ),
    .button(
      text: '重新绘制',
      onClick: (details) {
        title = '新标题';
        setState();
      },
    ),
  ],
)
```

当你先点击“修改”，再点击“重新绘制”按钮时，标题仍然会保持为 `已修改！`。`State` 的修改会优先于 `title` 变量。

要撤销修改，请使用 `reset()`。

```dart
State('title').reset();
```

`reset()` 会清除该区块上所有通过 `State` 所做的修改，并通过 `setState()` 刷新页面。当区块从 `builder` 的输出中移除时，为它保存的修改也会自动清除。

## 5. 我应该选择哪一个？

| 情况 | 建议 |
|---|---|
| 多个位置依赖于同一份数据。 | `setState()` |
| 列表、条件区块或页面结构发生变化。 | `setState()` |
| 仅修改单个文本或样式。 | `State` |
| 每次按键都触发的操作。 | `State` |
| 读取输入框的值。 | `State(...).getValue()` |
| 聚焦或滚动到某个区块。 | `State` |

一条简单的规则：如果你把数据保存在变量中，就用 `setState()`；如果你只想即时修改屏幕上的某一处，就用 `State`。

你可以在同一个页面中混合使用这两者。但是，如果你同时用 `State` 和 `builder` 变量来管理同一个区块，`State` 的修改会占主导地位。请尽量只用一种方式来管理一个区块。

## 6. 实战示例：任务列表

```dart
import 'package:tutisella/tutisella.dart';

List<String> tasks = [];

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          gap: .px(12),
          decoration: Decoration(
            maxWidth: .px(420),
          ),
          contents: [
            .h1('任务'),
            .inputText(
              id: 'task-input',
              placeholder: '新任务',
            ),
            .button(
              text: '添加',
              onClick: (details) {
                final text = State('task-input').getValue();
                if (text == null || text.trim().isEmpty) {
                  return;
                }
                tasks.add(text.trim());
                State('task-input').setValue('');
                setState();
              },
            ),
            .p('共有 ${tasks.length} 项任务', id: 'summary'),
            for (int i = 0; i < tasks.length; i++)
              .row(
                id: 'task-$i',
                gap: .px(8),
                contents: [
                  .p(tasks[i]),
                  .button(
                    text: '删除',
                    onClick: (details) {
                      tasks.removeAt(i);
                      setState();
                    },
                  ),
                ],
              ),
          ],
        ),
      ];
    },
  ),
];
```

请注意在这个示例中两种工具是如何配合使用的。

- 因为任务列表保存在一个变量中，所以使用了 `setState()`。
- 输入框的值是通过 `State` 读取并清空的。因为这不是数据状态，而是一次即时的界面操作。

## 7. 浮层结构

通过 `showToast`、`showModal` 和 `showDialog` 打开的通知和窗口，在调用 `setState()` 时不会消失。页面重新绘制时，这些结构会被保留。

有关详细信息，请参阅 [Toast、Modal 与 Dialog](/docs/toast-modal-dialog) 部分。

## 8. 页面切换时

`setState()` 仅对当前打开的页面有效。如果用户已经切换到了另一个页面，来自旧页面的延迟 `setState()` 调用会被静默忽略。这样可以防止定时器或待处理的操作破坏错误的页面。

同样的规则也适用于 `State`。

## 9. 服务器端行为

`setState()` 和 `State` 仅在浏览器中有意义。

- 在服务器端，`setState()` 不会执行任何操作。
- 在服务器端，`State` 方法不会执行任何操作，读取方法会返回 `null`。

因此，请将这些调用放在事件函数或 `pageStarted` 中执行。有关服务器与客户端的区分，请参阅[服务器与客户端通信](/docs/server-and-client)部分。

## 10. 常见错误

**计数器没有增加。**
你可能把变量定义在了 `builder` 内部。每次重新绘制时它都会被重置。请将变量移到 `builder` 外部。

**变量改变了，但屏幕没有变化。**
你可能忘记调用 `setState()` 了。仅修改变量本身并不会更新界面。

**`State` 调用没有任何反应。**
你可能没有给区块设置 `id`，`id` 拼写有误，或者该区块当前不在页面上。你可以使用 `State('id').exists()` 进行检查。

**`builder` 变化后，屏幕没有变化。**
你之前可能对该区块使用 `State` 做过修改。该修改是持久的。请使用 `reset()` 将其清除。

**列表项顺序错乱。**
请为列表项设置固定且唯一的 `id`。

**页面卡死。**
你可能在 `builder` 内部调用了 `setState()`。每次绘制都会再次触发一次绘制。`setState()` 应该只在事件函数或延迟操作中调用。

**频繁调用 `setState()` 导致页面变慢。**
每次调用都会运行一次 `builder` 函数。如果你修改了多个变量，请先更新完所有变量，再调用一次 `setState()`。对于频繁重复的小范围更新，请使用 `State`。

## 总结

| 信息 | 说明 |
|---|---|
| 状态在哪里？ | 在 `builder` 外部的 Dart 变量中。 |
| `setState()` | 重新运行 `builder`，仅更新差异部分。 |
| `State('id')` | 直接修改或读取单个区块。 |
| `State` 是持久的 | 会覆盖应用在 `builder` 输出之上，可通过 `reset()` 清除。 |
| `id` 很重要 | 用于元素匹配以及 `State` 操作。 |
| 仅限浏览器端 | 在服务器端这些调用不会生效。 |

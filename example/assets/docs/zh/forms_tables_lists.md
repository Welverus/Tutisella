# 表单、表格与列表

大多数 Web 应用的核心都是从用户收集数据、以规整的方式展示这些数据以及按条目列出内容。为此，Tutisella! 提供了与 HTML 结构直接对应的 `Form`、`Table` 和 `ListView` 块。

| 类 | 快捷方式 | 用途 |
|---|---|---|
| `Form` | `.form`, `.fieldset`, `.legend`, `.formLabel`, `.output` | 收集、分组并验证用户数据。 |
| `Table` | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` | 由行和列组成的数据表格。 |
| `ListView` | `.unordered`, `.ordered`, `.item`, `.description` | 无序、有序及描述列表。 |

## 1. 表单

创建表单可以使用 `Block.form(...)` 或 `.form(...)`。你可以在其中放入输入字段、标签和提交按钮。

### 表单组件

| 块 | 说明 |
|---|---|
| `.form(...)` | 表单容器（`method` 默认为 `'post'`）。 |
| `.fieldset(...)` | 将相关字段分组，可通过 `disabled` 一并禁用。 |
| `.legend(...)` | 为 `fieldset` 分组提供标题。 |
| `.formLabel(...)` | 通过 `forId` 将标签绑定到输入字段。 |
| `.output(...)` | 显示计算或操作结果。 |
| `.submit(...)` | 提交表单的按钮（`type="submit"`）。 |
| `.reset(...)` | 重置表单的按钮（`type="reset"`）。 |

### 实战示例：注册表单

为了防止浏览器刷新页面，需在 `onSubmit` 中调用 `details.preventDefault()`。可以通过 `State('id').getValue()` 读取值，或通过 `Client.send()` 将其发送到服务器。

```dart
.form(
  onSubmit: (details) async {
    details.preventDefault();
    final name = State('full-name').getValue() ?? '';
    final email = State('user-email').getValue() ?? '';
    final role = State('user-role').getValue() ?? 'member';
    final accepted = State('terms').getChecked() ?? false;
    if (name.trim().isEmpty) {
      showWarningToast('姓名不能为空。');
      State('full-name').focus();
      return;
    }
    if (!accepted) {
      showWarningToast('你必须同意使用条款。');
      return;
    }
    final result = await Client.send('/api/register', {
      'name': name.trim(),
      'email': email.trim(),
      'role': role,
    });
    if (result != null && result['ok'] == true) {
      showSuccessToast('注册已完成。');
    } else {
      showErrorToast('注册过程中发生错误。');
    }
  },
  contents: [
    .fieldset(
      contents: [
        .legend('账户信息'),
        .column(
          gap: .px(12),
          contents: [
            .formLabel('姓名', forId: 'full-name'),
            .inputText(
              id: 'full-name',
              name: 'name',
              placeholder: '你的姓名',
              isRequired: true,
            ),
            .formLabel('电子邮箱', forId: 'user-email'),
            .email(
              id: 'user-email',
              name: 'email',
              placeholder: 'example@site.com',
              isRequired: true,
            ),
            .formLabel('角色', forId: 'user-role'),
            .select(
              id: 'user-role',
              name: 'role',
              contents: [
                .option('成员', value: 'member', selected: true),
                .option('作者', value: 'author'),
                .option('管理员', value: 'admin'),
              ],
            ),
            .row(
              gap: .px(8),
              crossAlignment: .center,
              contents: [
                .checkbox(id: 'terms', name: 'terms', isRequired: true),
                .formLabel('我同意使用条款', forId: 'terms'),
              ],
            ),
            .row(
              gap: .px(8),
              contents: [
                .submit('注册'),
                .reset('清空'),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
)
```

### 分组选择列表 (.optionGroup)

你可以使用 `.optionGroup` 按主题对较长的 `.select(...)` 列表进行分组。

```dart
.select(
  id: 'city',
  contents: [
    .optionGroup(
      label: '马尔马拉',
      contents: [
        .option('伊斯坦布尔', value: '34'),
        .option('布尔萨', value: '16'),
      ],
    ),
    .optionGroup(
      label: '中安纳托利亚',
      contents: [
        .option('安卡拉', value: '06'),
        .option('科尼亚', value: '42'),
      ],
    ),
  ],
)
```

### 实时计算与 .output()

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
        State('total-out').setText('含税总价：${(raw * 1.2).toStringAsFixed(2)} 元');
      },
    ),
    .output(
      id: 'total-out',
      forId: 'price',
      value: '含税总价：120.00 元',
    ),
  ],
)
```

## 2. 表格

表格通过 `Table.create`（`.table`）构建。你可以在同一处传入 `headers`、`rows`、`footer` 和 `caption` 参数。

### 表格组件

| 块 | 对应的 HTML | 说明 |
|---|---|---|
| `.table(...)` | `table` | `rows` 为必填项。`headers`、`footer`、`caption` 为可选项。 |
| `.tableRow(...)` | `tr` | 表格行，支持 `onClick`。 |
| `.tableHeader(...)` | `th` | 表头单元格（`scope`、`colSpan`、`rowSpan`）。 |
| `.tableCell(...)` | `td` | 数据单元格（`colSpan`、`rowSpan`、`onClick`）。 |
| `.tableHead(...)` | `thead` | 需要手动包裹 `thead` 时使用。 |
| `.tableBody(...)` | `tbody` | 需要手动包裹 `tbody` 时使用。 |
| `.tableFoot(...)` | `tfoot` | 需要手动包裹 `tfoot` 时使用。 |

### 实战示例：商品表格

```dart
.table(
  caption: '月度销售汇总',
  headers: [
    .tableRow(
      contents: [
        .tableHeader('商品', scope: 'col'),
        .tableHeader('数量', scope: 'col'),
        .tableHeader('金额', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      onClick: (details) => showInfoToast('已选中笔记本行。'),
      contents: [
        .tableCell(text: '笔记本'),
        .tableCell(text: '12'),
        .tableCell(text: '600 元'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: '铅笔'),
        .tableCell(text: '30'),
        .tableCell(text: '450 元'),
      ],
    ),
  ],
  footer: [
    .tableRow(
      contents: [
        .tableHeader('总计', scope: 'row', colSpan: 2),
        .tableCell(text: '1050 元'),
      ],
    ),
  ],
)
```

在 `.tableCell` 中不仅可以传入 `text`，还可以通过 `contents` 参数放入按钮、图标或其他块。

```dart
.tableCell(
  contents: [
    .button(
      text: '编辑',
      onClick: (details) {
        details.stopPropagation();
        print('点击了编辑。');
      },
    ),
  ],
)
```

如果行本身也绑定了 `onClick`，请在单元格内按钮的点击事件中调用 `details.stopPropagation()`，避免触发整行的点击事件。

## 3. 列表 (ListView)

Tutisella! 提供三种列表：无序列表（`ul`）、有序列表（`ol`）和描述列表（`dl`）。

### 无序列表 (.unordered)

```dart
.unordered(
  contents: [
    .item(text: 'Dart SDK'),
    .item(text: 'Tutisella 包'),
    .item(
      contents: [
        .link('/docs/quick-started', text: '快速开始'),
      ],
    ),
  ],
)
```

### 有序列表 (.ordered)

`start` 指定起始编号，`type` 指定编号样式（`'1'`、`'a'`、`'A'`、`'i'`、`'I'`），`reversed` 指定倒序排列。

```dart
.ordered(
  start: 1,
  type: '1',
  contents: [
    .item(text: '创建项目'),
    .item(text: '将页面添加到 app.dart 中'),
    .item(text: '启动服务器'),
  ],
)
```

### 可点击的列表项

每个 `.item(...)` 都可以拥有自己的 `onClick` 事件。

```dart
String selectedItem = '尚未选择';

.column(
  gap: .px(8),
  contents: [
    .p('当前选择：$selectedItem'),
    .unordered(
      contents: [
        for (final name in ['苹果', '梨', '香蕉'])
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

### 描述列表 (.description)

使用 `.description`、`.term` 和 `.definition` 来展示术语与解释的配对。

```dart
.description(
  contents: [
    .term('Page'),
    .definition('表示应用中的单个地址及其内容。'),
    .term('Block'),
    .definition('页面上显示的每个界面元素的基础构建块。'),
  ],
)
```

## 4. 服务器与客户端

所有表单、表格和列表块都会在服务器端生成有效的 HTML 标签，而 `onSubmit`、`onInput`、`onChange` 和 `onClick` 等事件则在浏览器端运行。

## 5. 常见错误

**按下提交按钮后整个页面被刷新了。**
在 `.form` 中定义 `onSubmit` 时，你可能忘记在第一行调用 `details.preventDefault()`。浏览器默认会以新页面请求的方式提交表单。

**点击 `.formLabel` 文本时输入字段没有获得焦点。**
请确保 `.formLabel` 中的 `forId` 值与对应输入字段的 `id` 完全一致。

**点击表格单元格中的按钮时，整行的 `onClick` 事件也触发了。**
请在单元格内按钮的 `onClick` 处理函数中调用 `details.stopPropagation()`。

**表头与列没有对齐。**
请确保 `headers` 中各行的单元格数量与 `rows` 中的单元格数量（或 `colSpan` 总和）相等。

## 总结

| 需求 | 使用方法 |
|---|---|
| 创建表单并处理提交 | `.form`, `onSubmit` + `details.preventDefault()` |
| 为字段添加标签并分组 | `.formLabel`, `.fieldset`, `.legend`, `.output` |
| 创建下拉选择框与分组 | `.select`, `.option`, `.optionGroup` |
| 创建表格 | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` |
| 构建有序或无序列表 | `.ordered`, `.unordered`, `.item` |
| 列出术语与描述 | `.description`, `.term`, `.definition` |
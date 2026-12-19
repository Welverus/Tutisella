# Attributes 与事件

我们可以通过 `Decoration` 类来管理网页中组件的外观。不过，我们还需要定义组件如何与用户交互、它具有哪些 HTML 属性，以及在特定情况下应执行哪些操作。

例如，我们可能希望在点击按钮时执行操作、读取文本输入框中输入的值，或者检测鼠标指针何时悬停在某个组件上。

在 Tutisella! 中，我们可以通过 `Attributes` 类和事件函数来实现这些操作。

## 1. 什么是 Attributes？

在 HTML 中，为元素赋予额外信息和行为的特性称为 **attribute**，中文称为**属性**。

让我们来看下面的 HTML 代码。

```html
<input
  type="text"
  placeholder="书名"
  required
  maxlength="100"
>
```

在这个示例中，为 `input` 元素定义了四个不同的属性。

| 属性 | 作用 |
|---|---|
| `type` | 指定输入字段的类型。 |
| `placeholder` | 指定字段为空时显示的提示说明。 |
| `required` | 使该字段成为必填项。 |
| `maxlength` | 限制可输入的最大字符数。 |

在 Tutisella! 中，我们可以通过以下方式构建相同的结构。

```dart
Block.inputText(
  attributes: Attributes(
    placeholder: HtmlPlaceholder('书名'),
    required: HtmlRequired.yes,
    maxLength: HtmlMaxLength(100),
  ),
)
```

Tutisella! 通过 Dart 类来表示 HTML 属性。这样你就可以充分利用开发环境的自动补全和类型检查功能。

> 在 Tutisella! 源代码中，还为 `Attributes` 类定义了一个名为 `Attributes` 的类型别名。你可以使用这两个类名中的任意一个。不过，Block 上的参数名称为 `attributes`。

```dart
typedef Attributes = Attributes;
```

[查看源代码 | Attributes 类](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/attributes.dart)

## 2. 定义属性

在 Tutisella! 中，许多 HTML 属性都有各自对应的 Dart 类。

| HTML 属性 | Tutisella! 对应类 |
|---|---|
| `title` | `HtmlTitle` |
| `placeholder` | `HtmlPlaceholder` |
| `disabled` | `HtmlDisabled` |
| `required` | `HtmlRequired` |
| `maxlength` | `HtmlMaxLength` |
| `readonly` | `HtmlReadOnly` |
| `checked` | `HtmlChecked` |
| `alt` | `HtmlAlt` |
| `aria-label` | `HtmlAriaLabel` |
| `aria-pressed` | `HtmlAriaPressed` |

例如，让我们为一个按钮添加提示说明，并将按钮设为禁用状态。

```dart
Block.button(
  text: '保存',
  attributes: Attributes(
    title: HtmlTitle('保存更改'),
    disabled: HtmlDisabled.yes,
    ariaLabel: HtmlAriaLabel('保存'),
  ),
)
```

某些属性提供了预定义的值。

```dart
HtmlDisabled.yes
HtmlDisabled.no

HtmlRequired.yes
HtmlRequired.no
```

你可以利用 Dart 基于上下文的简写语法来简化这些表达式。

```dart
Block.button(
  text: '保存',
  attributes: Attributes(
    disabled: .yes,
    required: .no,
  ),
)
```

你需要注意某个属性是否受对应 HTML 元素的支持。例如，`required` 属性在文本输入字段中有意义，但在普通按钮上并不起作用。

### 预设的 Block 参数

一些预设的 Block 方法会将常用的 HTML 属性直接作为参数提供。

```dart
Block.inputText(
  id: 'username',
  placeholder: '用户名',
  maxLength: 30,
  isRequired: true,
)
```

这种用法在底层同样会创建对应的属性并传递给 Block 对象。

[查看源代码 | Block 构建机制](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

[查看所有 HTML 属性](https://github.com/Welverus/Tutisella/tree/main/lib/src/attributes)

## 3. 使用 Raw 定义自定义属性

对于没有现成类的 HTML 属性，或者你想直接定义的 HTML 属性，可以使用 `raw` 参数。

```dart
Block(
  tag: 'article',
  text: '《鹪鹩》',
  attributes: Attributes(
    raw: {
      'data-book-id': '42',
      'data-category': '小说',
      'data-price': 150,
    },
  ),
)
```

在生成的 HTML 文档中，对应元素基本上会包含以下属性。

```html
<article
  data-book-id="42"
  data-category="小说"
  data-price="150"
>
  《鹪鹩》
</article>
```

`raw` 参数接收 `Map<String, Object?>` 类型的值。

支持的基本值类型如下。

- `String`
- `num`
- `bool`
- `null`

如果同一个属性既通过强类型参数定义，又在 `raw` 中定义，那么在构建 `Attributes.toMap()` 时，`raw` 中的值将优先生效。

### DataAttributes

HTML 的 `data-*` 属性允许我们为元素附加特定于应用的额外信息。

Tutisella! 为此提供了专门的 `dataAttributes` 参数。

```dart
Block(
  tag: 'article',
  text: '《鹪鹩》',
  attributes: Attributes(
    dataAttributes: {
      'book-id': HtmlDataValue.text('42'),
      'price': HtmlDataValue.number(150),
      'available': HtmlDataValue.boolean(true),
    },
  ),
)
```

该定义会生成以下 HTML 属性。

```html
data-book-id="42"
data-price="150"
data-available="true"
```

请记住，`data-*` 属性是可以被用户查看的。你不应在这些字段中存储密码、API 密钥或其他敏感信息。

[MDN | HTML dataset 属性](https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/dataset)

## 4. 检查与测试属性

`Attributes` 类提供了多种方法，使你能够以不同的数据格式检查你创建的属性。

```dart
final attributes = Attributes(
  placeholder: HtmlPlaceholder('书名'),
  required: HtmlRequired.yes,
  raw: {
    'data-source': 'catalog',
  },
);
```

### toMap()

将属性转换为 Dart 集合。

```dart
final values = attributes.toMap();

print(values['placeholder']);
print(values['required']);
print(values.containsKey('data-source'));
```

输出：

```text
书名
true
true
```

通过这种方法，你可以检查某个属性是否已定义以及它包含什么值。

### toHTML()

将属性转换为可在 HTML 中使用的文本。

```dart
print(attributes.toHTML());
```

输出：

```html
placeholder="书名" required data-source="catalog"
```

### toJson()

将属性转换为 JSON 格式的 `String` 值。

```dart
print(attributes.toJson());
```

```json
{
  "placeholder": "书名",
  "required": true,
  "data-source": "catalog"
}
```

事件函数不会包含在这些转换结果中。Tutisella! 将事件和 HTML 属性放在不同的结构中进行管理。

### copyWith()

你可以通过修改现有 `Attributes` 对象的特定特性来创建一个新对象。

```dart
final updatedAttributes = attributes.copyWith(
  placeholder: HtmlPlaceholder('作者姓名'),
  required: HtmlRequired.no,
);
```

此操作不会修改原始的 `attributes` 对象。

## 5. 什么是事件？

在 Web 应用中，由用户或浏览器执行的特定操作称为 **event**，中文称为**事件**。

点击按钮、按下键盘上的某个按键、滚动页面或提交表单都可以作为这种操作的示例。

在 Tutisella! 中，我们可以使用 Dart 函数来监听事件。

让我们通过一个按钮来查看最简单的示例。

```dart
Block.button(
  text: '点击我',
  onClick: (details) {
    print('按钮已被点击。');
  },
)
```

每当用户点击按钮时，传递给 `onClick` 参数的函数就会执行。

我们也可以通过 `Attributes` 来定义相同的行为。

```dart
Block.button(
  text: '点击我',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('按钮已被点击。');
    }),
  ),
)
```

通过 `Attributes` 定义事件，使我们也能够在未直接提供对应事件参数的 Block 方法中创建交互。

例如，我们可以检测段落何时被点击。

```dart
Block.p(
  '点击此文本。',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('段落已被点击。');
    }),
  ),
)
```

如果你正在设计一个用于执行用户操作的组件，为了键盘无障碍访问性，应优先使用 `Block.button` 等符合其语义用途的 HTML 元素。

## 6. EventDetails 类

在 Tutisella! 中，事件函数的基础类型定义如下。

```dart
typedef EventCallback = void Function(EventDetails details);
```

当事件发生时，Tutisella! 会向对应的函数传入一个 `EventDetails` 对象。

该对象使我们能够访问事件类型、触发事件的元素、鼠标坐标以及键盘信息等各种数据。

```dart
Block.button(
  id: 'save-button',
  text: '保存',
  onClick: (details) {
    print(details.type);
    print(details.id);
    print(details.clientX);
    print(details.clientY);
  },
)
```

一种可能的输出如下所示。

```text
click
save-button
425
280
```

### 常用的 EventDetails 属性

| 属性 | 说明 |
|---|---|
| `type` | 所发生事件的类型。 |
| `id` | 绑定事件监听器的元素的 ID。 |
| `target` | 事件最初触发的目标。 |
| `currentTarget` | 绑定事件监听器的目标。 |
| `value` | 目标输入字段的当前值。 |
| `checked` | 目标元素的选中状态。 |
| `key` | 键盘上按下的按键值。 |
| `code` | 键盘上物理按键的代码。 |
| `clientX` | 相对于视口的水平坐标。 |
| `clientY` | 相对于视口的垂直坐标。 |
| `pageX` | 相对于文档的水平坐标。 |
| `pageY` | 相对于文档的垂直坐标。 |
| `button` | 相关的鼠标按键。 |
| `ctrlKey` | Ctrl 键是否处于按下状态。 |
| `shiftKey` | Shift 键是否处于按下状态。 |
| `altKey` | Alt 键是否处于按下状态。 |
| `timeStamp` | 事件发生的时间信息。 |

并非所有事件都会提供全部属性。例如，键盘事件中可能不包含鼠标坐标。因此，许多属性都被定义为可空（nullable）类型。

[查看源代码 | EventDetails 与 EventCallback](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/event_details.dart)

## 7. Target 与 CurrentTarget 的区别

在嵌套的 Block 结构中，正确理解 `target` 和 `currentTarget` 的概念非常重要。

让我们来看下面的示例。

```dart
Block.button(
  id: 'save-button',
  contents: [
    Block.span(
      '保存',
      id: 'save-text',
    ),
  ],
  onClick: (details) {
    print(details.target.id);
    print(details.currentTarget.id);
  },
)
```

在这个示例中，一个按钮内部包含了一个 `span` 元素。

```text
button (save-button)
└── span (save-text)
```

当用户直接点击文字时，会得到以下输出。

```text
save-text
save-button
```

因为事件是从 `span` 元素开始触发的，随后传递到了位于其父元素 `button` 上的事件监听器。

| 属性 | 值 |
|---|---|
| `details.target.id` | `save-text` |
| `details.currentTarget.id` | `save-button` |
| `details.id` | `save-button` |

事件从起始元素向上级元素传播的过程称为 **Event Bubbling（事件冒泡）**。

### 读取目标元素的属性

`target` 和 `currentTarget` 是 `EventTargetDetails` 类型的对象。

```dart
onClick: (details) {
  print(details.currentTarget.tag);
  print(details.currentTarget.text);
  print(details.currentTarget.className);
  print(details.currentTarget.disabled);
  print(details.currentTarget.clientWidth);
  print(details.currentTarget.clientHeight);
},
```

对于没有现成对应属性的浏览器特性，你也可以通过 `get<T>()` 方法读取。

```dart
final title = details.currentTarget.get<String>('title');
```

同样也可以访问自定义数据属性。

```dart
final bookId = details.currentTarget.get<String>(
  'dataset.bookId',
);
```

该表达式会读取 HTML 中 `data-book-id` 属性的值。

[MDN | Event.currentTarget](https://developer.mozilla.org/en-US/docs/Web/API/Event/currentTarget)

## 8. 鼠标事件

鼠标事件使我们能够跟踪用户的指针移动以及使用鼠标按键执行的操作。

| 事件 | 触发时机 |
|---|---|
| `onClick` | 当点击元素时 |
| `onMouseEnter` | 当鼠标进入元素区域时 |
| `onMouseLeave` | 当鼠标离开元素区域时 |
| `onMouseMove` | 当鼠标在元素上方移动时 |
| `onMouseDown` | 当按下鼠标按键时 |
| `onMouseUp` | 当释放鼠标按键时 |
| `onMouseOver` | 当鼠标移入元素或其子元素上方时 |
| `onMouseOut` | 当鼠标离开对应目标的区域时 |
| `onWheel` | 当滚动鼠标滚轮时 |

现在让我们创建一个用于检测鼠标指针何时悬停在按钮上的示例。

```dart
Page(
  path: '/',
  builder: (data) => [
    Block.button(
      text: '图书详情',
      attributes: Attributes(
        onMouseEnter: HtmlOnMouseEnter((details) {
          State('info').setText('查看图书详情。');
        }),
        onMouseLeave: HtmlOnMouseLeave((details) {
          State('info').setText('');
        }),
      ),
    ),
    Block.p(
      '',
      id: 'info',
    ),
  ],
)
```

当鼠标悬停在按钮上时，会显示说明文字；当离开按钮时，说明文字会被清除。

在这里，我们使用 `State` 类仅修改了 ID 为 `info` 的组件的文本。

### MouseEnter 与 MouseOver 的区别

`mouseenter` 事件在进入元素边界时触发，并且不会向上级元素冒泡。

而 `mouseover` 事件可以冒泡。在子元素之间移动时，可能会导致父元素上的监听器再次触发。

如果你希望检测鼠标何时悬停在由嵌套组件构成的卡片上，通常更适合使用 `onMouseEnter` 和 `onMouseLeave`。

[MDN | MouseEnter 与 MouseOver 对比](https://developer.mozilla.org/en-US/docs/Web/API/Element/mouseenter_event)

## 9. 键盘事件

使用键盘事件，你可以检查用户按下了哪个键，以及辅助键是否处于按下状态。

```dart
Block.inputText(
  id: 'search',
  placeholder: '搜索图书',
  attributes: Attributes(
    onKeyDown: HtmlOnKeyDown((details) {
      if (details.key == 'Enter') {
        final query = details.value;

        print('要搜索的图书: $query');
      }
    }),
  ),
)
```

当用户在文本输入框中按下 Enter 键时，我们就可以启动搜索操作。

我们还可以检测多个按键的组合使用。

```dart
onKeyDown: HtmlOnKeyDown((details) {
  if (details.ctrlKey == true &&
      details.key?.toLowerCase() == 's') {
    details.preventDefault();

    print('已开始保存操作。');
  }
}),
```

在这个示例中，当用户按下 Ctrl + S 组合键时，会阻止到达监听器的事件的默认行为，并执行我们自己的操作。

| 属性 | 作用 |
|---|---|
| `onKeyDown` | 在按下按键时运行。 |
| `onKeyUp` | 在释放按键时运行。 |
| `details.key` | 返回按键产生的值。 |
| `details.code` | 返回物理按键的代码。 |
| `details.repeat` | 表示由于长按按键而重复触发事件。 |

## 10. 表单与输入事件

在从用户获取数据的应用中，最常遇到的事件包括 `onInput`、`onChange` 和 `onSubmit`。

### OnInput

当用户更改输入字段的值时运行。

```dart
Block.inputText(
  id: 'username',
  placeholder: '用户名',
  onInput: (details) {
    print(details.value);
  },
)
```

如果用户依次输入 `D`、`a`、`r` 和 `t` 字符，将得到以下输出。

```text
D
Da
Dar
Dart
```

该事件可用于实时搜索、字符计数以及即时验证等操作。

### OnChange

当输入字段中的更改被浏览器确认提交时运行。事件的触发时机取决于所使用的 HTML 元素。

```dart
Block.inputText(
  placeholder: '电子邮箱地址',
  onChange: (details) {
    print('新值: ${details.value}');
  },
)
```

在文本输入字段中，通常在用户修改值并使字段失去焦点后触发。

### OnSubmit

当提交表单时运行。

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final username = State('username').getValue();

    print('用户名: $username');
  },
  contents: [
    Block.formLabel(
      '用户名',
      forId: 'username',
    ),
    Block.inputText(
      id: 'username',
      isRequired: true,
    ),
    Block.submit('提交'),
  ],
)
```

我们使用 `preventDefault()` 阻止了浏览器的默认表单提交行为。这样我们就可以在 Dart 代码中处理表单数据。

## 11. 控制事件行为

`EventDetails` 类提供了三个重要的方法，用于控制事件的默认行为及其传播方式。

### preventDefault()

阻止浏览器针对可取消事件执行的默认行为。

```dart
details.preventDefault();
```

例如，可用于阻止表单的标准 HTTP 提交。

### stopPropagation()

停止事件向其他元素传播。

```dart
Block(
  tag: 'div',
  onClick: (details) {
    print('外部区域已被点击。');
  },
  contents: [
    Block.button(
      text: '删除',
      onClick: (details) {
        details.stopPropagation();

        print('删除按钮已被点击。');
      },
    ),
  ],
)
```

当用户点击删除按钮时，只会显示以下消息。

```text
删除按钮已被点击。
```

如果不使用 `stopPropagation()`，点击事件也会传递到父元素上的监听器。

### stopImmediatePropagation()

停止事件的传播，并阻止同一目标上尚未执行的其他事件监听器运行。

```dart
details.stopImmediatePropagation();
```

| 方法 | 阻止默认行为 | 停止传播 |
|---|---|---|
| `preventDefault()` | 是，如果事件可取消 | 否 |
| `stopPropagation()` | 否 | 是 |
| `stopImmediatePropagation()` | 否 | 是 |

如需了解更多详细信息，你可以查阅相关的浏览器文档。

- [MDN | preventDefault](https://developer.mozilla.org/en-US/docs/Web/API/Event/preventDefault)
- [MDN | stopPropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopPropagation)
- [MDN | stopImmediatePropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopImmediatePropagation)

## 12. 在运行时修改属性

在创建 Block 之后，你可以借助 `State` 类来读取或修改它的属性。

首先，让我们定义一个按钮。

```dart
Block.button(
  id: 'save-button',
  text: '保存',
  disabled: true,
)
```

### 读取现有属性

```dart
final attributes = State('save-button').getAttributes();

print(attributes);
```

我们可以检查某个特定属性是否存在。

```dart
final isDisabled = State('save-button')
    .getAttributes()
    .containsKey('disabled');

print(isDisabled);
```

在 HTML 中，诸如 `disabled` 这类布尔属性的存在本身就表示对应功能处于启用状态。

因此，在检查 `disabled` 属性时，检查该属性是否存在是合理的做法。

### 更新属性

```dart
State('save-button').setAttributes(
  Attributes(
    disabled: .no,
    title: HtmlTitle('现在可以保存了。'),
  ),
);
```

还有一种更简短的方法可以切换按钮的启用状态。

```dart
State('save-button').setEnabled(true);
```

### 更新事件

你可以在运行时更改 Block 上的事件监听器。

```dart
State('save-button').setEvents({
  'click': (details) {
    print('已执行新的点击操作。');
  },
  'mouseenter': (details) {
    print('鼠标位于按钮上方。');
  },
});
```

`setEvents()` 会使用传入的新事件集合替换当前的事件集合。

要移除所有事件监听器，可以传入一个空集合。

```dart
State('save-button').setEvents({});
```

这些操作中使用的 `State` 方法会作用于浏览器中的元素。因此，对应的 Block 必须已经创建并处于可访问状态。

[查看源代码 | State 操作](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)

## 13. 实战示例：收藏按钮

现在，让我们把学到的特性组合起来，创建一个可以切换图书收藏状态的界面。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('《鹪鹩》'),

      Block.button(
        id: 'favorite',
        text: '收藏',
        attributes: Attributes(
          ariaPressed: .falseValue,

          dataAttributes: {
            'book-id': HtmlDataValue.text('42'),
          },

          onMouseEnter: HtmlOnMouseEnter((details) {
            State('hint').setText(
              '点击以切换收藏状态。',
            );
          }),

          onMouseLeave: HtmlOnMouseLeave((details) {
            State('hint').setText('');
          }),

          onClick: HtmlOnClick((details) {
            final button = State('favorite');
            final attributes = button.getAttributes();

            final selected =
                attributes['aria-pressed'] == 'true';

            button.setAttributes(
              Attributes(
                ariaPressed: HtmlAriaPressed.fromBool(
                  !selected,
                ),
              ),
            );

            State('result').setText(
              selected
                  ? '已取消收藏。'
                  : '已添加到收藏。',
            );
          }),
        ),
      ),

      Block.p('', id: 'hint'),

      Block.p(
        '尚未选择。',
        id: 'result',
      ),
    ],
  ),
];
```

让我们来分析一下在这个应用中执行的操作。

1. 通过 `dataAttributes` 为按钮附加了图书编号。
2. 通过 `ariaPressed` 设置了按钮的初始状态。
3. 通过 `onMouseEnter` 检测了鼠标指针何时悬停在按钮上方。
4. 通过 `onMouseLeave` 清除了提示文本。
5. 通过 `onClick` 捕获了用户的点击操作。
6. 通过 `getAttributes()` 读取了当前的收藏状态。
7. 通过 `setAttributes()` 更改了按钮的状态。
8. 通过 `setText()` 向用户反馈了操作结果。

`aria-pressed` 属性用于向辅助技术通知可切换按钮的当前状态。

在这个示例中，收藏状态仅保存在当前界面中。如果你希望信息持久化保存，应当使用存储系统或服务端接口。

[MDN | aria-pressed 属性](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-pressed)

## 14. 事件在底层是如何工作的？

你可能会好奇，我们在 Tutisella! 中定义的 Dart 函数是如何传递到 HTML 文档中的。

让我们来看下面的 Block。

```dart
Block.button(
  id: 'example',
  text: '点击',
  onClick: (details) {
    print('已点击。');
  },
)
```

当服务器将该组件转换为 HTML 格式时，会生成类似下面的输出。

```html
<button
  id="example"
  type="button"
  data-tutisella-id="0"
>
  点击
</button>
```

你可以注意到，HTML 中并没有 `onclick` 属性。

Tutisella! 会将事件函数保存在一个与 HTML 属性分开的集合中。

`Attributes` 类中的 `events` 属性基本上按照以下逻辑工作。

```dart
Map<String, EventCallback> get events => {
  if (onClick != null)
    'click': onClick!.callback,

  if (onMouseEnter != null)
    'mouseenter': onMouseEnter!.callback,

  if (onMouseLeave != null)
    'mouseleave': onMouseLeave!.callback,
};
```

当客户端的 JavaScript 运行时，Tutisella! 会遍历评估 Block 树以找到对应的 HTML 元素，并通过浏览器的 `addEventListener()` 机制绑定事件监听器。

我们可以将这个过程简化并用下图表示。

```text
Attributes
    │
    ├── toMap()
    │     └── HTML 属性
    │
    └── events
          └── Dart 事件函数
                    │
                    ▼
                启动客户端
                    │
                    ▼
        通过 data-tutisella-id
             查找 HTML 元素
                    │
                    ▼
            addEventListener()
                    │
                    ▼
                 用户操作
                    │
                    ▼
            创建 EventDetails
                    │
                    ▼
             运行 Dart 函数
```

当界面重新评估时，Tutisella! 还会检查现有的事件绑定。它会更新仍在使用的监听器的函数，并移除不再使用的绑定。

这种机制可以防止在界面更新过程中同一个事件被不必要地重复绑定多次。

- [查看源代码 | HTML 属性的生成](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/html_attribute_value.dart)
- [查看源代码 | 事件集合的构建](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/attributes/attributes.dart#L1016-L1131)
- [查看源代码 | 将事件绑定到 HTML 元素](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/state/reactive_web.dart#L168-L297)

## 总结

在 Tutisella! 中，组件的结构、外观、属性和用户交互分别通过相互关联的不同类来管理。

| 类 | 职责 |
|---|---|
| `Block` | 组件的结构与内容 |
| `Decoration` | 组件的 CSS 属性 |
| `Attributes` | HTML 属性与事件定义 |
| `EventDetails` | 所发生事件的相关信息 |
| `EventTargetDetails` | 与事件关联的目标的属性 |
| `State` | 在运行时读取和更新组件 |

通过结合使用这些结构，你可以开发出能够响应用户交互、更新自身状态并充分利用浏览器特性的组件。
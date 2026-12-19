# State Management

An application is a structure that communicates with the user. The user clicks a button, types something, makes a selection, and expects the screen to update accordingly. Data shown on the screen that changes over time is called **state**.

Tutisella! provides two tools to manage state.

| Tool | What does it do? |
|---|---|
| `setState()` | Re-evaluates the entire page and updates only the parts that changed. |
| `State('id')` | Directly modifies a single block by its ID. |

In this section, you will learn how both work, when to choose each one, and common mistakes to avoid.

## 1. Where is state stored?

In Tutisella!, state is stored in plain Dart variables, not inside a special class.

```dart
int counter = 0;
```

This variable is defined outside the `builder` function. That way, it keeps its value when the page is redrawn.

> State variables live in the browser's memory. When the page is fully refreshed, they reset to their initial values. The server does not see these values. For persistent data, see the [Session and Storage](/docs/storage) section.

### Defining the variable inside builder

This is the most common mistake.

```dart
Page(
  path: '/',
  builder: (data) {
    int counter = 0;
    return [
      .p('Value: $counter'),
      .button(
        text: 'Increment',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

In this code, the counter never increases. Because when `setState()` is called, `builder` runs again and `counter` is redeclared from zero every time. Move the variable outside `builder`.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .p('Value: $counter'),
      .button(
        text: 'Increment',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

## 2. How does setState() work?

When `setState()` is called, the following happens in order.

1. The page's `builder` function is executed again.
2. The resulting new UI is compared with the existing UI in the browser.
3. Only the changed elements, attributes, and texts are updated.
4. Event functions are re-registered with the new values.

The page does not reload and no request is sent to the server. Everything happens in the browser.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .column(
        gap: .px(12),
        contents: [
          .h1('Counter'),
          .p('Current value: $counter'),
          .button(
            text: 'Increment',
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

Here, only the `Current value` text is updated. The heading and the button remain as they are.

### Event functions always stay up to date

Every time `setState()` is called, event functions are refreshed as well. Therefore, an event function always sees the latest values of variables.

## 3. Which element is which?

When matching the new UI with the old one, the browser needs to know the identity of each element. Tutisella! does this in two ways.

- If you gave a block an `id`, matching is done using that ID.
- If you did not give an `id`, the block's position and style in the structure are used.

Most of the time, the second approach is enough. However, in structures where items can be added or removed, such as lists, it is safer to give each item a stable `id`.

```dart
List<String> tasks = ['Buy milk', 'Write code'];

.column(
  contents: [
    for (final task in tasks)
      .p(task, id: 'task-$task'),
  ],
)
```

`id` values must be unique on the page.

### Input fields

When the user types into an input field, `setState()` does not erase that text. The field is only updated when the `value` inside `builder` changes.

```dart
String name = '';

.inputText(
  id: 'name',
  placeholder: 'Your name',
  onInput: (details) {
    name = details.value;
  },
),
.p('Hello $name'),
```

Even if you do not call `setState()` while the user is typing, you keep the variable up to date. You can call it when a button is clicked if needed.

## 4. The State class

Sometimes you only want to change a single place. Re-evaluating the entire page for that is unnecessary. `State` modifies a block directly by its ID.

```dart
.inputText(
  id: 'comment',
  placeholder: 'Write a comment',
  onInput: (details) {
    State('counter').setText('${details.value.length} / 200');
  },
),
.p('0 / 200', id: 'counter'),
```

Each time the user types a character, only the `counter` text changes. `builder` does not run again.

> `State` only works on blocks that have an `id`. Calling it on a block whose ID cannot be found does not throw an error; it simply does nothing.

### Modification operations

| Method | Description |
|---|---|
| `setText(text)` | Changes the text and clears child blocks. |
| `setDecoration(decoration)` | Adds the new style on top of the existing style. |
| `setAttributes(attributes)` | Updates attributes. `id` cannot be changed. |
| `setContents(list)` | Replaces all child blocks. |
| `setBlock(block)` | Replaces the entire block with a new one. |
| `setValue(value)` | Changes the value of an input field. |
| `setChecked(checked)` | Checks or unchecks a checkbox. |
| `setEnabled(enabled)` | Enables or disables the block. |
| `setVisible(visible)` | Shows or hides the block. |
| `setEvents(events)` | Replaces event functions. |
| `addContent(block)` | Appends a new child block at the end. |
| `removeContent(id)` | Removes the child block with the given ID. |
| `clearContents()` | Removes all child blocks. |
| `remove()` | Removes the block from the page. |
| `reset()` | Reverts all changes made with `State`. |

A non-empty value cannot be passed to `setValue` on a file input (`file`). This is enforced by browser security.

### Read operations

| Method | Return value |
|---|---|
| `getText()` | The text of the block. |
| `getValue()` | The value of the input field. |
| `getChecked()` | The state of the checkbox. |
| `getDecoration()` | The inline CSS values of the block. |
| `getAttributes()` | The attributes of the block. |
| `getWidth()` | Width, in pixels. |
| `getHeight()` | Height, in pixels. |
| `exists()` | Whether the block exists on the page. |

If the block is not found, read methods return `null`.

### Focus and scrolling

| Method | Description |
|---|---|
| `focus()` | Focuses the block. |
| `blur()` | Removes focus. |
| `scrollTo()` | Scrolls the block into view. |

```dart
.button(
  text: 'Go to invalid field',
  onClick: (details) {
    State('email').scrollTo();
    State('email').focus();
  },
)
```

### State changes are persistent

This is the most important behavior to know when using `State`.

Changes you make with `State` are preserved across subsequent `setState()` calls. Regardless of what `builder` produces, the `State` change is applied on top of it.

```dart
String title = 'Hello';

Page(
  path: '/',
  builder: (data) => [
    .h1(title, id: 'title'),
    .button(
      text: 'Change',
      onClick: (details) {
        State('title').setText('Changed!');
      },
    ),
    .button(
      text: 'Redraw',
      onClick: (details) {
        title = 'New title';
        setState();
      },
    ),
  ],
)
```

When you click "Change" first and then "Redraw", the heading still remains `Changed!`. The `State` change overrides the `title` variable.

To revert the changes, use `reset()`.

```dart
State('title').reset();
```

`reset()` clears all `State` changes on that block and refreshes the page with `setState()`. When a block is removed from the `builder` output, the changes stored for it are automatically cleared as well.

## 5. Which one should I choose?

| Situation | Recommendation |
|---|---|
| Multiple places depend on the same data. | `setState()` |
| A list, conditional block, or page structure is changing. | `setState()` |
| Only a single text or style is changing. | `State` |
| An action running on every keystroke. | `State` |
| Reading the value of an input field. | `State(...).getValue()` |
| Focusing or scrolling to a block. | `State` |

A simple rule: if you store data in a variable, use `setState()`; if you are making an immediate change to a single spot on the screen, use `State`.

You can mix both on the same page. However, if you manage the same block with both `State` and a `builder` variable, the `State` change takes precedence. Try to manage each block in one way.

## 6. Hands-on example: Task list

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
            .h1('Tasks'),
            .inputText(
              id: 'task-input',
              placeholder: 'New task',
            ),
            .button(
              text: 'Add',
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
            .p('${tasks.length} tasks', id: 'summary'),
            for (int i = 0; i < tasks.length; i++)
              .row(
                id: 'task-$i',
                gap: .px(8),
                contents: [
                  .p(tasks[i]),
                  .button(
                    text: 'Delete',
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

Notice how both tools are used together in this example.

- `setState()` was used because the task list is stored in a variable.
- The input field's value was read and cleared using `State`, because this is an immediate UI operation rather than stored data.

## 7. Overlay structures

Notifications and dialogs opened with `showToast`, `showModal`, and `showDialog` do not disappear when `setState()` is called. These structures are preserved while the page is redrawn.

For details, see the [Toast, Modal, and Dialog](/docs/toast-modal-dialog) section.

## 8. When the page changes

`setState()` only works for the currently open page. If the user navigates to another page, a delayed `setState()` call coming from the previous page is silently ignored. This ensures timers or pending operations do not break the wrong page.

The same rule applies to `State`.

## 9. Behavior on the server

`setState()` and `State` only have meaning in the browser.

- On the server, `setState()` does nothing.
- On the server, `State` methods do nothing, and read methods return `null`.

For this reason, make these calls inside event functions or `pageStarted`. For the distinction between server and client, see the [Server and Client Communication](/docs/server-and-client) section.

## 10. Common mistakes

**The counter does not increment.**
You defined the variable inside `builder`. It resets on every redraw. Move the variable outside `builder`.

**The variable changed, but the screen did not update.**
You forgot to call `setState()`. Changing a variable alone does not update the UI.

**A `State` call does nothing.**
You did not give the block an `id`, the `id` is misspelled, or the block is not currently on the page. You can check with `State('id').exists()`.

**Changing `builder` does not change the screen.**
You previously modified that block with `State`. That change is persistent. Clear it with `reset()`.

**List items get mixed up.**
Give items a stable and unique `id`.

**The page freezes.**
You called `setState()` inside `builder`. Each draw triggers another draw. `setState()` should only be called in event functions or delayed operations.

**I am calling `setState()` too often and the page slowed down.**
Each call runs the `builder` function. If you changed multiple variables, update all of them first, then call `setState()` once. Use `State` for frequent small updates.

## Summary

| Topic | Description |
|---|---|
| Where is state? | In Dart variables outside `builder`. |
| `setState()` | Re-runs `builder` and updates only the differences. |
| `State('id')` | Directly modifies or reads a single block. |
| `State` is persistent | Applied on top of `builder` output; cleared with `reset()`. |
| `id` matters | Required for matching and `State`. |
| Browser only | On the server, these calls have no effect. |
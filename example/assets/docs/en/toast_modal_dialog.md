# Toast, Modal, and Dialog

You do not need to disrupt the page layout to show an action result to the user, open an options menu from the bottom, or display a confirmation window in the center of the page. Tutisella! provides these as floating layers above the page.

| Tool | When to use? |
|---|---|
| `showToast` | To display short informational, success, or error notifications. |
| `showModal` | To display a list of buttons or actions sliding up from the bottom of the screen. |
| `showDialog` | To open a confirmation or information window with custom content in the center of the screen. |

These three structures do not disappear when `setState()` is called and keep their place on the current page. You can also assign an `id` to the blocks inside and update them with `State`.

## 1. Toast notifications

You can use built-in helper functions for quick messages.

```dart
.button(
  text: 'Save',
  onClick: (details) {
    showSuccessToast('Changes saved.');
  },
)
```

There are four built-in notification types. Each appears with a colored stripe on its left edge.

| Function | Color | Usage |
|---|---|---|
| `showSuccessToast` | Green | Successful operation |
| `showErrorToast` | Red | Error state |
| `showWarningToast` | Orange | Warning |
| `showInfoToast` | Blue | General information |

All of these accept `position` and `duration` parameters.

```dart
showErrorToast(
  'Could not establish connection.',
  position: .topRight,
  duration: Duration(seconds: 3),
);
```

### Toast with custom content

Use `showToast` to display any `Block` instead of plain text or to manage all settings.

```dart
showToast(
  content: .row(
    gap: .px(8),
    contents: [
      .p('File uploaded.'),
      .button(
        text: 'Undo',
        onClick: (details) {
          print('Undone.');
        },
      ),
    ],
  ),
  position: .bottomRight,
  duration: Duration(seconds: 6),
);
```

| Parameter | Default | Description |
|---|---|---|
| `content` | required | Block to appear inside the notification. |
| `position` | `bottomCenter` | Position on the screen. |
| `duration` | 5 seconds | Auto-dismiss duration. |
| `animationDuration` | 400 ms | Open and close animation duration. |
| `autoDismiss` | `true` | Whether it closes automatically when the duration expires. |
| `swipeToDismiss` | `true` | Whether it can be dismissed by swiping sideways. |
| `pauseOnHover` | `true` | Whether the timer pauses when hovered over. |
| `showCloseButton` | `true` | Whether a close button is shown on the right. |
| `decoration` | `null` | Additional CSS properties for the notification box. |
| `onTap` | `null` | Runs when the notification is clicked. |
| `onClose` | `null` | Runs when the notification finishes closing. |

### Notification positions (ToastPosition)

| Value | Position |
|---|---|
| `ToastPosition.topLeft` | Top left |
| `ToastPosition.topCenter` | Top center |
| `ToastPosition.topRight` | Top right |
| `ToastPosition.bottomLeft` | Bottom left |
| `ToastPosition.bottomCenter` | Bottom center |
| `ToastPosition.bottomRight` | Bottom right |

### Closing a notification programmatically

`showToast` and the built-in helpers return the notification's ID (`String?`). With this ID, you can close the notification at any time.

```dart
final toastId = showInfoToast(
  'Loading...',
  duration: Duration(seconds: 30),
);

removeToast(toastId);
```

To close all notifications on the page at once, use `removeAllToasts()`.

## 2. Modal (Bottom sheet)

`showModal` is an options menu that slides up from the bottom of the screen. It is especially suitable for action lists.

```dart
.button(
  text: 'Actions',
  onClick: (details) async {
    final secim = await showModal(
      title: 'File Actions',
      buttons: [
        modalButton(
          'Edit',
          result: 'edit',
        ),
        modalButton(
          'Delete',
          result: 'delete',
          decoration: Decoration(color: Color(0xEF4444)),
        ),
      ],
    );
    if (secim == 'delete') {
      showWarningToast('Delete selected.');
    }
  },
)
```

`showModal` returns a `Future`. Whichever button is pressed, that button's `result` value is returned. If the user closes it by clicking outside or pressing the `Esc` key, `null` is returned.

### modalButton

`modalButton` creates a ready-made button styled to fit inside a modal. When clicked, it closes the modal with the `result` value and runs `onTap` if provided.

| Parameter | Type | Description |
|---|---|---|
| `text` | `String` | Button label. Required. |
| `icon` | `Block?` | Icon or block to appear to the left of the text. |
| `decoration` | `Decoration?` | Additional appearance settings. |
| `onTap` | `Function?` | Additional action to run when clicked. |
| `result` | `dynamic` | Return value of `showModal`. |

### showModal parameters

| Parameter | Default | Description |
|---|---|---|
| `title` | required | Title at the top of the menu. |
| `buttons` | required | List of blocks to arrange inside the menu. |
| `decoration` | `null` | Additional CSS properties for the menu body. |
| `titleDecoration` | `null` | Additional CSS properties for the title text. |
| `maxHeight` | `70` | Maximum height of the menu (percentage of the screen, between 10 and 100). |
| `dismissible` | `true` | Whether clicking the backdrop closes it. |
| `closeOnEscape` | `true` | Whether pressing the `Esc` key closes it. |
| `animationDuration` | 300 ms | Open and close animation duration. |

If you are using your own custom button, you can call `closeModal(value)` to close the modal.

```dart
closeModal('ok');
```

## 3. Dialog (Center window)

`showDialog` is a free-form content window that opens in the center of the page. It is used to ask for confirmation, show a warning, or host a form inside.

```dart
.button(
  text: 'Delete Account',
  onClick: (details) async {
    final onay = await showDialog(
      label: 'Delete Confirmation',
      content: .column(
        gap: .px(16),
        decoration: Decoration(
          width: .px(320),
        ),
        contents: [
          .h3('Are you sure?'),
          .p('This action cannot be undone.'),
          .row(
            gap: .px(8),
            contents: [
              .button(
                text: 'Cancel',
                onClick: (details) => closeDialog(false),
              ),
              .button(
                text: 'Yes, Delete',
                decoration: Decoration(backgroundColor: Color(0xEF4444)),
                onClick: (details) => closeDialog(true),
              ),
            ],
          ),
        ],
      ),
    );
    if (onay == true) {
      showSuccessToast('Account deleted.');
    }
  },
)
```

`showDialog` also returns a `Future`. The value you pass with `closeDialog(value)` becomes the result of `await showDialog(...)`. If the user closes the window themselves, `null` is returned.

### showDialog parameters

| Parameter | Default | Description |
|---|---|---|
| `content` | required | Block to appear inside the window. |
| `dismissible` | `true` | Whether clicking the backdrop closes it. |
| `closeOnEscape` | `true` | Whether pressing the `Esc` key closes it. |
| `animationDuration` | 200 ms | Open and close animation duration. |
| `label` | `'Dialog'` | Accessibility label for screen readers. |

> While a Modal or Dialog is open, scrolling of the background page is automatically locked. The lock is released when the window closes.

## 4. Shared styling with a theme

You can set the default style for all notifications, modals, and dialogs in one place through `TutisellaTheme`.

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

## 5. Reduced motion and page transitions

- If the user has reduced motion enabled in their operating system, Modal and Dialog opening animations occur in zero time.
- When navigating to another page with `Navigator`, all open Toast, Modal, and Dialog windows are automatically closed.

## 6. Server and client

These windows and notifications only work in the browser.

- If `showToast`, `showModal`, or `showDialog` is called on the server side, a warning is logged and `null` is returned.
- `removeToast`, `removeAllToasts`, `closeModal`, and `closeDialog` do nothing on the server.

Therefore, only use these functions in browser-side events such as clicks, form submissions, or `pageStarted`.

## 7. Common mistakes

**I called `showDialog` or `showModal`, but the next line ran before the window closed.**
To wait for the result, you must add `await` before the call and `async` to the event handler function.

**The click event on the entire notification also fired instead of just the close button inside `showToast`.**
The built-in close button stops event propagation automatically. If you placed your own button inside `content` and `onTap` is defined, call `details.stopPropagation()` inside the button.

**I do not want it to close when the user clicks outside the window.**
For a mandatory confirmation window, pass `dismissible: false` and `closeOnEscape: false`. Handle closing only through your own buttons via `closeDialog(...)` or `closeModal(...)`.

**I called it inside `builder`, but nothing appeared.**
`builder` runs on the server and during rendering. Use event handlers or the `pageStarted` lifecycle to display notifications or windows.

## Summary

| Need | Use |
|---|---|
| Quick status notification | `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Customizable notification | `showToast`, `removeToast`, `removeAllToasts` |
| Bottom options menu | `showModal`, `modalButton`, `closeModal` |
| Custom centered window | `showDialog`, `closeDialog` |
| Global styling with a theme | `TutisellaTheme(toast: ..., modal: ..., dialog: ...)` |

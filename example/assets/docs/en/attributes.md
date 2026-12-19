# Attributes and Events

We can manage the appearance of components on a web page using the `Decoration` class. However, we also need to define how a component interacts with the user, which HTML attributes it has, and which actions it performs in specific situations.

For example, we may want to run an action when a button is clicked, read the value typed into a text field, or detect when the mouse cursor hovers over a component.

In Tutisella!, we can perform these operations through the `Attributes` class and event functions.

## 1. What is Attributes?

In HTML, properties that give an element extra information and behavior are called **attributes**.

Let's examine the following HTML code.

```html
<input
  type="text"
  placeholder="Book title"
  required
  maxlength="100"
>
```

In this example, four different attributes are defined on the `input` element.

| Attribute | Purpose |
|---|---|
| `type` | Specifies the type of the input field. |
| `placeholder` | Specifies the hint displayed when the field is empty. |
| `required` | Makes filling out the field mandatory. |
| `maxlength` | Limits the maximum number of characters that can be entered. |

In Tutisella!, we can create the same structure as follows.

```dart
Block.inputText(
  attributes: Attributes(
    placeholder: HtmlPlaceholder('Book title'),
    required: HtmlRequired.yes,
    maxLength: HtmlMaxLength(100),
  ),
)
```

Tutisella! represents HTML attributes through Dart classes. This allows you to take advantage of your development environment's autocomplete and type checking features.

> In the Tutisella! source code, a type alias named `Attributes` is also defined for the `Attributes` class. You can use either class name. However, the parameter on Block is named `attributes`.

```dart
typedef Attributes = Attributes;
```

[View source code | Attributes class](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/attributes.dart)

## 2. Defining attributes

In Tutisella!, many HTML attributes have their own dedicated Dart class.

| HTML attribute | Tutisella! equivalent |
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

For example, let's add a tooltip description to a button and disable the button.

```dart
Block.button(
  text: 'Save',
  attributes: Attributes(
    title: HtmlTitle('Save changes'),
    disabled: HtmlDisabled.yes,
    ariaLabel: HtmlAriaLabel('Save'),
  ),
)
```

Some attributes provide predefined values.

```dart
HtmlDisabled.yes
HtmlDisabled.no

HtmlRequired.yes
HtmlRequired.no
```

You can simplify these expressions using Dart's dot-shorthand syntax.

```dart
Block.button(
  text: 'Save',
  attributes: Attributes(
    disabled: .yes,
    required: .no,
  ),
)
```

You should pay attention to whether an attribute is supported by the corresponding HTML element. For example, while the `required` attribute makes sense on a text input field, it is not functional on a regular button.

### Built-in Block parameters

Some built-in Block methods expose commonly used HTML attributes directly as parameters.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Username',
  maxLength: 30,
  isRequired: true,
)
```

Behind the scenes of this usage, the corresponding attributes are also created and passed to the Block object.

[View source code | Block builder mechanism](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

[Explore all HTML attributes](https://github.com/Welverus/Tutisella/tree/main/lib/src/attributes)

## 3. Defining custom attributes with raw

You can use the `raw` parameter for HTML attributes that do not have a built-in class or that you want to define directly.

```dart
Block(
  tag: 'article',
  text: 'The Wren',
  attributes: Attributes(
    raw: {
      'data-book-id': '42',
      'data-category': 'novel',
      'data-price': 150,
    },
  ),
)
```

In the generated HTML document, the corresponding element will essentially have the following attributes.

```html
<article
  data-book-id="42"
  data-category="novel"
  data-price="150"
>
  The Wren
</article>
```

The `raw` parameter accepts a value of type `Map<String, Object?>`.

The supported primitive value types are as follows.

- `String`
- `num`
- `bool`
- `null`

If the same attribute is defined both with a typed parameter and inside `raw`, the value inside `raw` takes precedence when `Attributes.toMap()` is built.

### DataAttributes

HTML `data-*` attributes allow us to attach extra application-specific information to an element.

Tutisella! provides a dedicated `dataAttributes` parameter for this purpose.

```dart
Block(
  tag: 'article',
  text: 'The Wren',
  attributes: Attributes(
    dataAttributes: {
      'book-id': HtmlDataValue.text('42'),
      'price': HtmlDataValue.number(150),
      'available': HtmlDataValue.boolean(true),
    },
  ),
)
```

As a result of this definition, the following HTML attributes are generated.

```html
data-book-id="42"
data-price="150"
data-available="true"
```

Keep in mind that `data-*` attributes can be viewed by the user. You should not store passwords, API keys, or other sensitive information in these fields.

[MDN | HTML dataset property](https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/dataset)

## 4. Inspecting and testing attributes

The `Attributes` class provides methods that allow you to inspect the attributes you created in different data formats.

```dart
final attributes = Attributes(
  placeholder: HtmlPlaceholder('Book title'),
  required: HtmlRequired.yes,
  raw: {
    'data-source': 'catalog',
  },
);
```

### toMap()

Converts the attributes into a Dart map.

```dart
final values = attributes.toMap();

print(values['placeholder']);
print(values['required']);
print(values.containsKey('data-source'));
```

Output:

```text
Book title
true
true
```

With this method, you can check whether an attribute is defined and what value it holds.

### toHTML()

Converts the attributes into a string that can be used inside HTML.

```dart
print(attributes.toHTML());
```

Output:

```html
placeholder="Book title" required data-source="catalog"
```

### toJson()

Converts the attributes into a JSON-formatted `String` value.

```dart
print(attributes.toJson());
```

```json
{
  "placeholder": "Book title",
  "required": true,
  "data-source": "catalog"
}
```

Event functions are not included in these conversions. Tutisella! manages events and HTML attributes in separate structures.

### copyWith()

You can create a new `Attributes` object by modifying specific properties of an existing one.

```dart
final updatedAttributes = attributes.copyWith(
  placeholder: HtmlPlaceholder('Author name'),
  required: HtmlRequired.no,
);
```

This operation does not mutate the original `attributes` object.

## 5. What are events?

In web applications, specific actions performed by the user or the browser are called **events**.

Clicking a button, pressing a key on the keyboard, scrolling the page, or submitting a form are examples of this.

In Tutisella!, we can listen to events using Dart functions.

Let's look at the simplest example using a button.

```dart
Block.button(
  text: 'Click me',
  onClick: (details) {
    print('Button clicked.');
  },
)
```

Every time the user clicks the button, the function passed to the `onClick` parameter is executed.

We can also define the same behavior through `Attributes`.

```dart
Block.button(
  text: 'Click me',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('Button clicked.');
    }),
  ),
)
```

Defining events through `Attributes` allows us to create interactions even on Block methods that do not directly expose the corresponding event parameter.

For example, we can detect when a paragraph is clicked.

```dart
Block.p(
  'Click this text.',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('Paragraph clicked.');
    }),
  ),
)
```

If you are designing a component that triggers a user action, you should prefer purpose-built HTML elements such as `Block.button` for keyboard accessibility.

## 6. The EventDetails class

In Tutisella!, the base type of event functions is defined as follows.

```dart
typedef EventCallback = void Function(EventDetails details);
```

When an event occurs, Tutisella! passes an `EventDetails` object to the corresponding function.

This object gives us access to various data such as the event type, the element where it occurred, mouse coordinates, and keyboard information.

```dart
Block.button(
  id: 'save-button',
  text: 'Save',
  onClick: (details) {
    print(details.type);
    print(details.id);
    print(details.clientX);
    print(details.clientY);
  },
)
```

A possible output is shown below.

```text
click
save-button
425
280
```

### Commonly used EventDetails properties

| Property | Description |
|---|---|
| `type` | The type of event that occurred. |
| `id` | The ID of the element to which the event listener is attached. |
| `target` | The target where the event originated. |
| `currentTarget` | The target to which the event listener is attached. |
| `value` | The current value of the target input field. |
| `checked` | The checked state of the target element. |
| `key` | The value of the key pressed on the keyboard. |
| `code` | The code of the physical key on the keyboard. |
| `clientX` | Horizontal coordinate relative to the viewport. |
| `clientY` | Vertical coordinate relative to the viewport. |
| `pageX` | Horizontal coordinate relative to the document. |
| `pageY` | Vertical coordinate relative to the document. |
| `button` | The mouse button involved. |
| `ctrlKey` | Whether the Ctrl key is pressed. |
| `shiftKey` | Whether the Shift key is pressed. |
| `altKey` | Whether the Alt key is pressed. |
| `timeStamp` | Timestamp information for when the event occurred. |

Not every event provides all properties. For example, a keyboard event may not contain mouse coordinates. Therefore, many properties are defined as nullable.

[View source code | EventDetails and EventCallback](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/event_details.dart)

## 7. Difference between Target and CurrentTarget

In nested Block structures, it is important to understand the concepts of `target` and `currentTarget` correctly.

Let's examine the following example.

```dart
Block.button(
  id: 'save-button',
  contents: [
    Block.span(
      'Save',
      id: 'save-text',
    ),
  ],
  onClick: (details) {
    print(details.target.id);
    print(details.currentTarget.id);
  },
)
```

In this example, there is a `span` element inside a button.

```text
button (save-button)
└── span (save-text)
```

When the user clicks directly on the text, the following output is produced.

```text
save-text
save-button
```

Because the event started on the `span` element and reached the event listener attached to the parent `button` element.

| Property | Value |
|---|---|
| `details.target.id` | `save-text` |
| `details.currentTarget.id` | `save-button` |
| `details.id` | `save-button` |

The propagation of an event from the element where it started upward to its parent elements is called **Event Bubbling**.

### Reading properties of the target element

`target` and `currentTarget` are objects of type `EventTargetDetails`.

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

You can also read browser properties that do not have a built-in equivalent using the `get<T>()` method.

```dart
final title = details.currentTarget.get<String>('title');
```

It is also possible to access custom data attributes.

```dart
final bookId = details.currentTarget.get<String>(
  'dataset.bookId',
);
```

This expression reads the value of the `data-book-id` attribute in HTML.

[MDN | Event.currentTarget](https://developer.mozilla.org/en-US/docs/Web/API/Event/currentTarget)

## 8. Mouse events

Mouse events allow us to track the user's cursor movements and actions performed with mouse buttons.

| Event | Trigger condition |
|---|---|
| `onClick` | When the element is clicked |
| `onMouseEnter` | When the mouse enters the element's area |
| `onMouseLeave` | When the mouse leaves the element's area |
| `onMouseMove` | When the mouse moves over the element |
| `onMouseDown` | When a mouse button is pressed |
| `onMouseUp` | When a mouse button is released |
| `onMouseOver` | When the mouse moves onto the element or its child elements |
| `onMouseOut` | When the mouse leaves the area of the relevant target |
| `onWheel` | When the mouse wheel is scrolled |

Now let's create an example that detects when the mouse cursor hovers over a button.

```dart
Page(
  path: '/',
  builder: (data) => [
    Block.button(
      text: 'Book details',
      attributes: Attributes(
        onMouseEnter: HtmlOnMouseEnter((details) {
          State('info').setText('View the details of the book.');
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

When the mouse hovers over the button, the description is displayed. When it leaves the button, the description is cleared.

Here, we used the `State` class to update only the text of the component with the `info` ID.

### Difference between MouseEnter and MouseOver

The `mouseenter` event fires when entering the boundaries of an element and does not bubble up to parent elements.

The `mouseover` event, on the other hand, can bubble. Moving between child elements can cause the listener on the parent element to trigger again.

If you want to detect hovering over a card composed of nested components, using `onMouseEnter` and `onMouseLeave` is usually more appropriate.

[MDN | Comparing MouseEnter and MouseOver](https://developer.mozilla.org/en-US/docs/Web/API/Element/mouseenter_event)

## 9. Keyboard events

Using keyboard events, you can check which key the user pressed and whether modifier keys are held down.

```dart
Block.inputText(
  id: 'search',
  placeholder: 'Search book',
  attributes: Attributes(
    onKeyDown: HtmlOnKeyDown((details) {
      if (details.key == 'Enter') {
        final query = details.value;

        print('Book to search: $query');
      }
    }),
  ),
)
```

When the user presses the Enter key in the text field, we can start the search operation.

We can also check for multiple keys pressed together.

```dart
onKeyDown: HtmlOnKeyDown((details) {
  if (details.ctrlKey == true &&
      details.key?.toLowerCase() == 's') {
    details.preventDefault();

    print('Save operation started.');
  }
}),
```

In this example, when the user presses Ctrl + S, the default behavior of the event reaching the listener is prevented and our own action is executed.

| Property | Purpose |
|---|---|
| `onKeyDown` | Runs when a key is pressed. |
| `onKeyUp` | Runs when a key is released. |
| `details.key` | Returns the value produced by the key. |
| `details.code` | Returns the code of the physical key. |
| `details.repeat` | Indicates that the event is repeating because the key is held down. |

## 10. Form and input events

In applications where we collect data from the user, some of the most common events we encounter are `onInput`, `onChange`, and `onSubmit`.

### OnInput

Runs when the value of an input field is changed by the user.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Username',
  onInput: (details) {
    print(details.value);
  },
)
```

If the user types `D`, `a`, `r`, and `t` in order, the following outputs are produced.

```text
D
Da
Dar
Dart
```

This event can be used for live search, character counters, and instant validation.

### OnChange

Runs when a change in an input field is committed by the browser. When the event fires depends on the HTML element being used.

```dart
Block.inputText(
  placeholder: 'Email address',
  onChange: (details) {
    print('New value: ${details.value}');
  },
)
```

On text fields, it usually fires after the user changes the value and the field loses focus.

### OnSubmit

Runs when a form is submitted.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final username = State('username').getValue();

    print('Username: $username');
  },
  contents: [
    Block.formLabel(
      'Username',
      forId: 'username',
    ),
    Block.inputText(
      id: 'username',
      isRequired: true,
    ),
    Block.submit('Submit'),
  ],
)
```

By using `preventDefault()`, we prevented the browser's default form submission behavior. This allows us to process the form data within our Dart code.

## 11. Controlling event behavior

The `EventDetails` class provides three important methods to control the default behavior and propagation of events.

### preventDefault()

Prevents the default action that the browser would perform for a cancelable event.

```dart
details.preventDefault();
```

For example, it can be used to prevent the standard HTTP submission of a form.

### stopPropagation()

Stops the event from propagating to other elements.

```dart
Block(
  tag: 'div',
  onClick: (details) {
    print('Outer area clicked.');
  },
  contents: [
    Block.button(
      text: 'Delete',
      onClick: (details) {
        details.stopPropagation();

        print('Delete button clicked.');
      },
    ),
  ],
)
```

When the user clicks the delete button, only the following message is displayed.

```text
Delete button clicked.
```

If `stopPropagation()` had not been used, the click event would also have reached the listener on the parent element.

### stopImmediatePropagation()

Stops the event from propagating and prevents any other event listeners on the same target that have not yet run from executing.

```dart
details.stopImmediatePropagation();
```

| Method | Prevents default behavior | Stops propagation |
|---|---|---|
| `preventDefault()` | Yes, if the event is cancelable | No |
| `stopPropagation()` | No | Yes |
| `stopImmediatePropagation()` | No | Yes |

For more detailed information, you can check the corresponding browser documentation.

- [MDN | preventDefault](https://developer.mozilla.org/en-US/docs/Web/API/Event/preventDefault)
- [MDN | stopPropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopPropagation)
- [MDN | stopImmediatePropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopImmediatePropagation)

## 12. Modifying attributes at runtime

After a Block is created, you can use the `State` class to read or modify its attributes.

First, let's define a button.

```dart
Block.button(
  id: 'save-button',
  text: 'Save',
  disabled: true,
)
```

### Reading current attributes

```dart
final attributes = State('save-button').getAttributes();

print(attributes);
```

We can check whether a specific attribute is present.

```dart
final isDisabled = State('save-button')
    .getAttributes()
    .containsKey('disabled');

print(isDisabled);
```

In HTML, the presence of boolean attributes such as `disabled` indicates that the corresponding feature is active.

Therefore, when checking the `disabled` attribute, it is appropriate to check whether the attribute exists.

### Updating attributes

```dart
State('save-button').setAttributes(
  Attributes(
    disabled: .no,
    title: HtmlTitle('You can save now.'),
  ),
);
```

There is also a shorter method to change the enabled state of the button.

```dart
State('save-button').setEnabled(true);
```

### Updating events

You can change the event listeners attached to a Block at runtime.

```dart
State('save-button').setEvents({
  'click': (details) {
    print('New click action executed.');
  },
  'mouseenter': (details) {
    print('Mouse is over the button.');
  },
});
```

`setEvents()` replaces the existing set of events with the given new set of events.

To remove all event listeners, you can pass an empty map.

```dart
State('save-button').setEvents({});
```

The `State` methods used in these operations work with elements in the browser. Therefore, the corresponding Block must already be created and accessible.

[View source code | State operations](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)

## 13. Practical example: Favorite button

Now let's bring together the features we learned to build an interface where we can toggle a book's favorite status.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('The Wren'),

      Block.button(
        id: 'favorite',
        text: 'Favorite',
        attributes: Attributes(
          ariaPressed: .falseValue,

          dataAttributes: {
            'book-id': HtmlDataValue.text('42'),
          },

          onMouseEnter: HtmlOnMouseEnter((details) {
            State('hint').setText(
              'Click to toggle favorite status.',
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
                  ? 'Removed from favorites.'
                  : 'Added to favorites.',
            );
          }),
        ),
      ),

      Block.p('', id: 'hint'),

      Block.p(
        'Not selected yet.',
        id: 'result',
      ),
    ],
  ),
];
```

Let's review the steps we performed in this application.

1. We attached a book ID to the button with `dataAttributes`.
2. We set the initial state of the button with `ariaPressed`.
3. We detected when the mouse cursor hovered over the button with `onMouseEnter`.
4. We cleared the hint text with `onMouseLeave`.
5. We captured the user's click action with `onClick`.
6. We read the current favorite state with `getAttributes()`.
7. We updated the button's state with `setAttributes()`.
8. We informed the user of the result with `setText()`.

The `aria-pressed` attribute is used to inform assistive technologies of the state of toggleable buttons.

In this example, the favorite information is only kept on the current interface. If you want the information to persist, you should use a storage system or a server service.

[MDN | aria-pressed attribute](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-pressed)

## 14. How do events work behind the scenes?

You may be wondering how the Dart functions we define in Tutisella! are transferred into the HTML document.

Let's examine the following Block.

```dart
Block.button(
  id: 'example',
  text: 'Click',
  onClick: (details) {
    print('Clicked.');
  },
)
```

When the server converts this component into HTML format, it generates an output similar to the following.

```html
<button
  id="example"
  type="button"
  data-tutisella-id="0"
>
  Click
</button>
```

You may notice that there is no `onclick` attribute inside the HTML.

Tutisella! stores event functions in a separate collection from HTML attributes.

The `events` property on the `Attributes` class essentially works with the following logic.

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

When the client-side JavaScript executes, Tutisella! evaluates the Block tree, locates the corresponding HTML elements, and binds the event listeners using the browser's `addEventListener()` mechanism.

We can simplify and illustrate this process as follows.

```text
Attributes
    │
    ├── toMap()
    │     └── HTML attributes
    │
    └── events
          └── Dart event functions
                    │
                    ▼
            Client initializes
                    │
                    ▼
          HTML element is found
          by data-tutisella-id
                    │
                    ▼
            addEventListener()
                    │
                    ▼
               User action
                    │
                    ▼
          EventDetails is created
                    │
                    ▼
          Dart function runs
```

When the interface is re-evaluated, Tutisella! also checks existing event bindings. It updates the functions of listeners that remain in use and removes bindings that are no longer needed.

This mechanism prevents the same event from being unnecessarily bound multiple times during interface updates.

- [View source code | Building HTML attributes](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/html_attribute_value.dart)
- [View source code | Building the event collection](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/attributes/attributes.dart#L1016-L1131)
- [View source code | Binding events to HTML elements](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/state/reactive_web.dart#L168-L297)

## Summary

In Tutisella!, a component's structure, appearance, attributes, and user interactions are managed through different interrelated classes.

| Class | Responsibility |
|---|---|
| `Block` | Structure and content of the component |
| `Decoration` | CSS properties of the component |
| `Attributes` | HTML attributes and event definitions |
| `EventDetails` | Information about the event that occurred |
| `EventTargetDetails` | Properties of the target associated with the event |
| `State` | Reading and updating the component at runtime |

By using these structures together, you can build components that respond to user interactions, update their own state, and leverage browser features.
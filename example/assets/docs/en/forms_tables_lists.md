# Forms, Tables, and Lists

Most web applications are built around collecting data from users, displaying that data in an organized format, and listing items. Tutisella! provides the `Form`, `Table`, and `ListView` blocks for this purpose, mapping directly to HTML structures.

| Class | Shortcuts | What is it used for? |
|---|---|---|
| `Form` | `.form`, `.fieldset`, `.legend`, `.formLabel`, `.output` | Collecting, grouping, and validating user input. |
| `Table` | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` | Data tables consisting of rows and columns. |
| `ListView` | `.unordered`, `.ordered`, `.item`, `.description` | Unordered, ordered, and description lists. |

## 1. Forms

Use `Block.form(...)` or `.form(...)` to create a form. Input fields, labels, and a submit button are placed inside it.

### Form components

| Block | Description |
|---|---|
| `.form(...)` | Form container (`method` defaults to `'post'`). |
| `.fieldset(...)` | Groups related fields; can be disabled together with `disabled`. |
| `.legend(...)` | Gives a title to a `fieldset` group. |
| `.formLabel(...)` | Binds a label to an input field using `forId`. |
| `.output(...)` | Displays the result of a calculation or operation. |
| `.submit(...)` | Button that submits the form (`type="submit"`). |
| `.reset(...)` | Button that resets the form (`type="reset"`). |

### Practical example: Registration form

To prevent the page from reloading in the browser, call `details.preventDefault()` inside `onSubmit`. Values are read using `State('id').getValue()` or sent to the server with `Client.send()`.

```dart
.form(
  onSubmit: (details) async {
    details.preventDefault();
    final name = State('full-name').getValue() ?? '';
    final email = State('user-email').getValue() ?? '';
    final role = State('user-role').getValue() ?? 'member';
    final accepted = State('terms').getChecked() ?? false;
    if (name.trim().isEmpty) {
      showWarningToast('Full name cannot be left blank.');
      State('full-name').focus();
      return;
    }
    if (!accepted) {
      showWarningToast('You must accept the terms.');
      return;
    }
    final result = await Client.send('/api/register', {
      'name': name.trim(),
      'email': email.trim(),
      'role': role,
    });
    if (result != null && result['ok'] == true) {
      showSuccessToast('Registration completed.');
    } else {
      showErrorToast('An error occurred during registration.');
    }
  },
  contents: [
    .fieldset(
      contents: [
        .legend('Account Information'),
        .column(
          gap: .px(12),
          contents: [
            .formLabel('Full Name', forId: 'full-name'),
            .inputText(
              id: 'full-name',
              name: 'name',
              placeholder: 'Your full name',
              isRequired: true,
            ),
            .formLabel('Email', forId: 'user-email'),
            .email(
              id: 'user-email',
              name: 'email',
              placeholder: 'example@site.com',
              isRequired: true,
            ),
            .formLabel('Role', forId: 'user-role'),
            .select(
              id: 'user-role',
              name: 'role',
              contents: [
                .option('Member', value: 'member', selected: true),
                .option('Author', value: 'author'),
                .option('Admin', value: 'admin'),
              ],
            ),
            .row(
              gap: .px(8),
              crossAlignment: .center,
              contents: [
                .checkbox(id: 'terms', name: 'terms', isRequired: true),
                .formLabel('I accept the terms of use', forId: 'terms'),
              ],
            ),
            .row(
              gap: .px(8),
              contents: [
                .submit('Sign Up'),
                .reset('Clear'),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
)
```

### Grouping select options (.optionGroup)

You can use `.optionGroup` to divide long `.select(...)` lists into topics.

```dart
.select(
  id: 'city',
  contents: [
    .optionGroup(
      label: 'Marmara',
      contents: [
        .option('Istanbul', value: '34'),
        .option('Bursa', value: '16'),
      ],
    ),
    .optionGroup(
      label: 'Central Anatolia',
      contents: [
        .option('Ankara', value: '06'),
        .option('Konya', value: '42'),
      ],
    ),
  ],
)
```

### Instant calculation and .output()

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
        State('total-out').setText('VAT Included: ${(raw * 1.2).toStringAsFixed(2)} USD');
      },
    ),
    .output(
      id: 'total-out',
      forId: 'price',
      value: 'VAT Included: 120.00 USD',
    ),
  ],
)
```

## 2. Tables

Tables are built using `Table.create` (`.table`). You can provide the `headers`, `rows`, `footer`, and `caption` parameters in one place.

### Table components

| Block | HTML equivalent | Description |
|---|---|---|
| `.table(...)` | `table` | `rows` is required. `headers`, `footer`, and `caption` are optional. |
| `.tableRow(...)` | `tr` | A table row. Supports `onClick`. |
| `.tableHeader(...)` | `th` | Header cell (`scope`, `colSpan`, `rowSpan`). |
| `.tableCell(...)` | `td` | Data cell (`colSpan`, `rowSpan`, `onClick`). |
| `.tableHead(...)` | `thead` | When you want to wrap `thead` manually. |
| `.tableBody(...)` | `tbody` | When you want to wrap `tbody` manually. |
| `.tableFoot(...)` | `tfoot` | When you want to wrap `tfoot` manually. |

### Practical example: Product table

```dart
.table(
  caption: 'Monthly Sales Summary',
  headers: [
    .tableRow(
      contents: [
        .tableHeader('Product', scope: 'col'),
        .tableHeader('Quantity', scope: 'col'),
        .tableHeader('Amount', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      onClick: (details) => showInfoToast('Notebook row selected.'),
      contents: [
        .tableCell(text: 'Notebook'),
        .tableCell(text: '12'),
        .tableCell(text: '600 USD'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'Pen'),
        .tableCell(text: '30'),
        .tableCell(text: '450 USD'),
      ],
    ),
  ],
  footer: [
    .tableRow(
      contents: [
        .tableHeader('Total', scope: 'row', colSpan: 2),
        .tableCell(text: '1050 USD'),
      ],
    ),
  ],
)
```

Inside `.tableCell`, you can place not only `text`, but also buttons, icons, or other blocks using the `contents` parameter.

```dart
.tableCell(
  contents: [
    .button(
      text: 'Edit',
      onClick: (details) {
        details.stopPropagation();
        print('Edit clicked.');
      },
    ),
  ],
)
```

If the row itself also has an `onClick`, call `details.stopPropagation()` so the button inside the cell does not trigger the row click.

## 3. Lists (ListView)

Tutisella! offers three types of lists: unordered (`ul`), ordered (`ol`), and description lists (`dl`).

### Unordered list (.unordered)

```dart
.unordered(
  contents: [
    .item(text: 'Dart SDK'),
    .item(text: 'Tutisella package'),
    .item(
      contents: [
        .link('/docs/quick-started', text: 'Quick Start'),
      ],
    ),
  ],
)
```

### Ordered list (.ordered)

`start` sets the starting number, `type` sets the numbering format (`'1'`, `'a'`, `'A'`, `'i'`, `'I'`), and `reversed` reverses the order.

```dart
.ordered(
  start: 1,
  type: '1',
  contents: [
    .item(text: 'Create the project'),
    .item(text: 'Add pages into app.dart'),
    .item(text: 'Start the server'),
  ],
)
```

### Clickable list item

Each `.item(...)` can receive its own `onClick` event.

```dart
String selectedItem = 'Not selected yet';

.column(
  gap: .px(8),
  contents: [
    .p('Selection: $selectedItem'),
    .unordered(
      contents: [
        for (final name in ['Apple', 'Pear', 'Banana'])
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

### Description list (.description)

Use `.description`, `.term`, and `.definition` to display term and description pairs.

```dart
.description(
  contents: [
    .term('Page'),
    .definition('Represents a single address and its contents in the application.'),
    .term('Block'),
    .definition('The fundamental building block of every interface piece visible on the page.'),
  ],
)
```

## 4. Server and client

All form, table, and list blocks are generated as valid HTML tags on the server. Events such as `onSubmit`, `onInput`, `onChange`, and `onClick` run in the browser.

## 5. Common mistakes

**Clicking the submit button reloads the entire page.**
You forgot to call `details.preventDefault()` on the first line when defining `onSubmit` inside `.form`. By default, the browser submits the form with a new page request.

**Clicking the `.formLabel` text does not focus the input field.**
Make sure the `forId` value in `.formLabel` matches the `id` of the corresponding input field exactly.

**Clicking the button in a table cell also triggers the row's `onClick` event.**
Call `details.stopPropagation()` inside the cell button's `onClick` handler.

**Table headers do not align with the columns.**
Make sure the number of cells in the `headers` rows matches the number of cells (or total `colSpan` values) in `rows`.

## Summary

| Need | Use |
|---|---|
| Creating a form and handling submission | `.form`, `onSubmit` + `details.preventDefault()` |
| Labeling and grouping fields | `.formLabel`, `.fieldset`, `.legend`, `.output` |
| Creating a select box and groups | `.select`, `.option`, `.optionGroup` |
| Creating a table | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` |
| Building an ordered or unordered list | `.ordered`, `.unordered`, `.item` |
| Listing terms and descriptions | `.description`, `.term`, `.definition` |

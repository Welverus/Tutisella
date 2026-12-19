# Block Structure and Blocks

When building a user interface in Tutisella!, the class you will use most often is the `Block` class. Every interface element, from a heading to a complex form structure, and from an image to an animated component, is represented through this class.

Tutisella! provides 110 (or more!) built-in component methods, along with Markdown support and a general Block structure for creating custom HTML elements.

In this section, we will examine the built-in components, how they are used, and what processes they go through behind the scenes.

## 1. Structure of the Block class

The most basic way to create a Block object is to use the constructor of the `Block` class directly.

```dart
Block(
  tag: 'div',
  id: 'welcome',
  className: 'welcome-container',
  decoration: Decoration(
    padding: .px(16),
    backgroundColor: Color(0x171717),
    borderRadius: .px(12),
  ),
  contents: [
    .h1('Hello World!'),
    .p('Welcome to my Tutisella application.'),
  ],
)
```

In this example, we created an HTML `div` element, defined its appearance, and placed two different components inside it.

### Block parameters

| Parameter | Type | Description |
|---|---|---|
| `tag` | `String` | Specifies the HTML tag to be created. |
| `id` | `String` | Specifies the identifier of the component. |
| `text` | `String?` | Specifies the text content of the component. |
| `contents` | `List<Block>?` | Contains child components. |
| `decoration` | `Decoration?` | Defines CSS properties. |
| `attributes` | `Attributes?` | Defines HTML attributes and events. |
| `className` | `String?` | Specifies CSS classes. |
| `title` | `String?` | Provides additional information about the component. |
| `role` | `String?` | Specifies the accessibility role of the component. |
| `tabindex` | `String?` | Configures keyboard focus behavior. |
| `lang` | `String?` | Specifies the language of the content. |
| `dir` | `String?` | Specifies the text direction. |
| `dataName` | `String?` | Adds a `data-name` attribute to the HTML element. |
| `onClick` | `EventCallback?` | Handles the click event. |

The only required parameter of the general Block constructor is `tag`. Built-in components, however, may have different required parameters depending on their intended use.

[View source code | Block class](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart)

## 2. How do built-in Blocks work?

Tutisella! provides various helper methods so you do not have to construct every HTML element manually.

For example, suppose we want to create a heading.

```dart
Block(
  tag: 'h1',
  text: 'Hello World!',
)
```

We can also create the same component with the following expression.

```dart
Block.h1('Hello World!')
```

When we inspect the source code of the `Block` class, we see definitions like these.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

Here, Dart's ability to treat functions as values is used. `Block.h1` directly references the `Text.h1` function.

Therefore, the following three usages are equivalent.

```dart
Block first = Block.h1('Hello!');
Block second = Text.h1('Hello!');
Block third = .h1('Hello!');
```

The third usage takes advantage of Dart's **dot shorthand** feature. Because the expected data type is known, there is no need to repeat the class name.

### The buildBlock function

Many built-in components, such as buttons, form elements, media components, and tables, use a shared helper function called `buildBlock()` behind the scenes.

For example:

```dart
Block.button(
  text: 'Save',
  disabled: false,
  onClick: (details) {
    print('Save button clicked.');
  },
)
```

This call goes through the following stages.

```text
Block.button()
      │
      ▼
Button.create()
      │
      ▼
buildBlock()
      │
      ├── Prepares HTML attributes
      ├── Maps event functions
      ├── Transfers visual properties
      └── Creates the Block object
```

Not every component has to use this helper function. For example, text and layout components have their own construction mechanisms.

`buildBlock()` is used in the internal mechanism of the framework. When developing applications, using the general `Block` class and the built-in methods is sufficient.

- [Definitions of Block methods](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L351-L460)
- [Source code of the buildBlock function](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

## 3. Text components

Text components are defined inside the `Text` class.

Tutisella! allows you to create text elements for different purposes while preserving HTML's semantic structure.

| Block | Purpose |
|---|---|
| `.h1()` – `.h6()` | Headings at different levels |
| `.p()` | Paragraph |
| `.span()` | Inline text group |
| `.b()` | Visually emphasized text |
| `.strong()` | Important content |
| `.i()` | Alternate voice or technical term |
| `.em()` | Semantic emphasis |
| `.u()` | Textual annotation |
| `.s()` | Outdated content |
| `.small()` | Side comments and fine print |
| `.mark()` | Highlighted text |
| `.del()` | Deleted content |
| `.ins()` | Newly inserted content |
| `.sub()` | Subscript |
| `.sup()` | Superscript |
| `.code()` | Source code |
| `.pre()` | Preformatted text |
| `.blockquote()` | Block-level quotation |
| `.q()` | Inline quotation |
| `.cite()` | Title of a work or source |
| `.abbr()` | Abbreviation |
| `.kbd()` | Keyboard input |
| `.samp()` | Sample program output |
| `.variable()` | Variable or mathematical expression |
| `.dfn()` | Defined term |
| `.time()` | Date or time |
| `.address()` | Contact information |
| `.label()` | Label |
| `.a()` | HTML link element |
| `.br()` | Line break |
| `.wbr()` | Line break opportunity |
| `.rich()` | Combining multiple text components |

For example:

```dart
Block.column(
  contents: [
    .h1('Tutisella!'),
    .h2('Installation'),
    .p('Run the following command in your terminal.'),
    .code('dart pub add tutisella'),
    .small('Dart SDK is required.'),
  ],
)
```

### Rich text

When you want to give only a specific part of a text a different appearance or meaning, you can use `.rich()`.

```dart
Block.rich(
  contents: [
    .span('This action '),
    .strong('cannot be undone'),
    .span('. Do you want to continue?'),
  ],
)
```

### Syntax highlighting

With the `highlightLanguage` property inside `Decoration`, you can enable syntax-based highlighting for source code.

```dart
Block.pre(
  '''
void main() {
  print("Hello World!");
}
''',
  decoration: Decoration(
    highlightLanguage: 'dart',
    backgroundColor: Color(0x171717),
    padding: .px(16),
    borderRadius: .px(8),
  ),
)
```

Formats such as Dart, Java, Kotlin, JavaScript, TypeScript, Python, HTML, CSS, SQL, JSON, YAML, Bash, PowerShell, C, C++, and CSV are supported.

- [Text source code](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Syntax highlighting mechanism](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/highlight_text.dart)

## 4. Layout components

Layout components determine how other Block objects are positioned on the page.

These components are defined inside the `Layout` class and primarily rely on CSS Flexbox and Grid features.

| Block | Description |
|---|---|
| `.row()` | Arranges components horizontally. |
| `.column()` | Arranges components vertically. |
| `.stack()` | Allows components to be layered on top of each other. |
| `.positioned()` | Sets the absolute position of a component. |
| `.wrap()` | Moves components that do not fit onto the next line. |
| `.grid()` | Creates a grid according to the specified number of columns. |
| `.center()` | Centers a component horizontally and vertically. |
| `.spacer()` | Creates flexible space. |
| `.sizedBox()` | Creates an area with specific dimensions. |

### Row and Column

```dart
Block.column(
  gap: .px(16),
  contents: [
    .h1('User profile'),
    .row(
      gap: .px(8),
      contents: [
        .image('/assets/profile.png', width: 48),
        .strong('JeaFriday'),
        .spacer(),
        .button(text: 'Edit'),
      ],
    ),
  ],
)
```

The parameters you will encounter most often in `Row` and `Column` are listed below.

| Parameter | Description |
|---|---|
| `mainAlignment` | Sets alignment along the main axis. |
| `crossAlignment` | Sets alignment along the cross axis. |
| `gap` | Sets the spacing between components. |
| `scrollable` | Enables scrolling along the main axis. |
| `isExpanded` | Allows the component to fill available space in a flexible layout. |

For `Row`, the main axis is horizontal, whereas for `Column` it is vertical. This directly affects the behavior of the alignment parameters.

### Grid

```dart
Block.grid(
  columns: 3,
  gap: .px(12),
  contents: [
    .p('First'),
    .p('Second'),
    .p('Third'),
    .p('Fourth'),
    .p('Fifth'),
    .p('Sixth'),
  ],
)
```

This example creates a three-column layout.

```text
┌───────────┬───────────┬───────────┐
│ First     │ Second    │ Third     │
├───────────┼───────────┼───────────┤
│ Fourth    │ Fifth     │ Sixth     │
└───────────┴───────────┴───────────┘
```

### Stack and Positioned

```dart
Block.stack(
  contents: [
    .image('/assets/product.png', width: 300),
    .positioned(
      top: 10,
      right: 10,
      content: .strong('New'),
    ),
  ],
)
```

`Stack` places child components into the same CSS Grid area. `Positioned` modifies the CSS positioning properties of the given component.

When used together, badges, buttons, or captions can be placed over images.

### Difference between content and contents

In Tutisella!, these two parameters represent different data types.

```dart
Block.center(
  content: .p('Single component'),
)
```

```dart
Block.column(
  contents: [
    .p('First component'),
    .p('Second component'),
  ],
)
```

`content` accepts a single Block, while `contents` accepts a `List<Block>`.

[View source code | Layout](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)

## 5. Buttons

Button components are defined in the `Button` class.

| Block | Description |
|---|---|
| `.button()` | Creates a general-purpose, customizable button. |
| `.normal()` | Creates a standard button. |
| `.submit()` | Triggers form submission. |
| `.reset()` | Resets form elements to their initial values. |

```dart
Block.button(
  text: 'Save',
  onClick: (details) {
    showSuccessToast('Saved.');
  },
)
```

You can also use other components inside a button.

```dart
Block.button(
  contents: [
    .row(
      gap: .px(8),
      contents: [
        .icon(Icons.user, size: 20),
        .span('My Profile'),
      ],
    ),
  ],
  onClick: (_) {
    Navigator.goPage('/profile');
  },
)
```

The default HTML type of the `.button()` method is set to `button`. Therefore, when placed inside a form, it does not submit the form automatically.

[View source code | Button](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)

## 6. Input components

Input components are used to collect different types of data from the user.

| Block | Purpose |
|---|---|
| `.input()` | Directly specifying the HTML input type |
| `.inputText()` | Single-line text |
| `.password()` | Password entry |
| `.email()` | Email address |
| `.number()` | Numeric value |
| `.checkbox()` | Checkable selection |
| `.radio()` | Single selection within a group |
| `.range()` | Numeric selection via slider |
| `.file()` | File selection |
| `.date()` | Date selection |
| `.color()` | Color selection |
| `.hidden()` | Hidden form field |
| `.textarea()` | Multi-line text |
| `.select()` | Selection list |
| `.option()` | Option in a selection list |
| `.optionGroup()` | Grouping options |

### Text input

```dart
Block.inputText(
  id: 'username',
  name: 'username',
  placeholder: 'Your username',
  maxLength: 32,
  isRequired: true,
  onInput: (details) {
    print(details.value);
  },
)
```

You can also read the value entered by the user later via its ID.

```dart
final username = State('username').getValue();
```

### Selection list

```dart
Block.select(
  id: 'language',
  contents: [
    .option('Türkçe', value: 'tr'),
    .option('English', value: 'en'),
    .option('Deutsch', value: 'de'),
  ],
  onChange: (details) {
    print(details.value);
  },
)
```

### Checkbox

```dart
Block.checkbox(
  id: 'agreement',
  checked: false,
  onChange: (details) {
    print(details.checked);
  },
)
```

Values of text fields can be read through `details.value`, while the states of checkable elements can be read through `details.checked`.

Browser-side validations performed by input components improve the user experience. Data sent to the server must also be validated on the server side.

[View source code | Input](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 7. Form components

Forms are used to group related user inputs into a logical unit.

| Block | HTML equivalent | Description |
|---|---|---|
| `.form()` | `form` | Creates a form. |
| `.fieldset()` | `fieldset` | Groups related fields. |
| `.legend()` | `legend` | Adds a title to a field group. |
| `.formLabel()` | `label` | Associates a descriptive label with an input element. |
| `.output()` | `output` | Displays the result of an operation. |

Let's create a simple book search form.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final name = State('book-name').getValue();

    if (name == null || name.trim().isEmpty) {
      showWarningToast('Please enter a book title.');
      return;
    }

    State('result').setText('Searched book: $name');
  },
  contents: [
    .column(
      gap: .px(12),
      contents: [
        .formLabel(
          'Book title',
          forId: 'book-name',
        ),
        .inputText(
          id: 'book-name',
          isRequired: true,
        ),
        .submit('Search'),
        .p('', id: 'result'),
      ],
    ),
  ],
)
```

`details.preventDefault()` prevents the browser's default form submission behavior. This allows us to process the form data in Dart.

The `forId` parameter inside `formLabel` establishes a semantic connection between the label and the corresponding input field. This connection is important for visitors using keyboards and screen readers.

[View source code | Form](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/form.dart)

## 8. Media components

Tutisella! manages images, audio, video, and vector drawings through the `Media` class.

| Block | Purpose |
|---|---|
| `.icon()` | Built-in vector icon |
| `.image()` | Image |
| `.video()` | Video player |
| `.audio()` | Audio player |
| `.source()` | Alternative media source |
| `.track()` | Subtitles and text track |
| `.picture()` | Image sources suited to different conditions |
| `.iframe()` | External HTML document |
| `.canvas()` | Programmatic drawing area |
| `.svg()` | Vector graphic |
| `.svgPath()` | SVG drawing path |

### Using images

```dart
Block.image(
  Assets.get('images/book.png'),
  alt: 'Front cover of the book',
  width: 240,
  lazy: true,
  decoration: Decoration(
    borderRadius: .px(12),
  ),
)
```

The `alt` parameter provides the textual alternative for the image. The `lazy` property allows the browser to defer loading the image.

### Using icons

```dart
Block.icon(
  Icons.user,
  size: 32,
  color: Colors.turquoise,
  label: 'User profile',
)
```

Tutisella!'s built-in icons are generated as SVG components. You can select different supported icon weights via `IconWeight`.

### Using video

```dart
Block.video(
  controls: true,
  contents: [
    .source(
      Assets.get('videos/example.mp4'),
      type: 'video/mp4',
    ),
    .track(
      Assets.get('videos/subtitles.vtt'),
      lang: 'tr',
      label: 'Turkish',
    ),
  ],
)
```

- [Media source code](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [Icon system](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icon.dart)
- [List of built-in icons](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icons.dart)

## 9. List components

HTML provides different elements for creating ordered, unordered, and description lists. Tutisella! exposes these elements through the `ListView` class.

| Block | HTML equivalent |
|---|---|
| `.ordered()` | `ol` |
| `.unordered()` | `ul` |
| `.item()` | `li` |
| `.description()` | `dl` |
| `.term()` | `dt` |
| `.definition()` | `dd` |

### Ordered list

```dart
Block.ordered(
  contents: [
    .item(text: 'Install the Dart SDK.'),
    .item(text: 'Create a new project.'),
    .item(text: 'Add the Tutisella package.'),
  ],
)
```

### Dynamic list

You can turn a list of data directly into a UI using Dart's collection features.

```dart
final languages = [
  'Dart',
  'Java',
  'Kotlin',
  'Python',
];

final list = Block.unordered(
  contents: [
    for (final language in languages)
      .item(text: language),
  ],
);
```

### Description list

```dart
Block.description(
  contents: [
    .term('Page'),
    .definition('Represents a web page.'),
    .term('Block'),
    .definition('Represents a UI component.'),
  ],
)
```

[View source code | ListView](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/list_view.dart)

## 10. Table components

Tables are used to display data that has row and column relationships.

| Block | HTML equivalent | Role |
|---|---|---|
| `.table()` | `table` | Creates a table. |
| `.tableHead()` | `thead` | Creates the header section. |
| `.tableBody()` | `tbody` | Creates the data section. |
| `.tableFoot()` | `tfoot` | Creates the footer section. |
| `.tableRow()` | `tr` | Creates a row. |
| `.tableCell()` | `td` | Creates a data cell. |
| `.tableHeader()` | `th` | Creates a header cell. |

```dart
Block.table(
  caption: 'Book list',
  headers: [
    .tableRow(
      contents: [
        .tableHeader(text: 'Book', scope: 'col'),
        .tableHeader(text: 'Author', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      contents: [
        .tableCell(text: 'Çalıkuşu'),
        .tableCell(text: 'Reşat Nuri Güntekin'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'İnce Memed'),
        .tableCell(text: 'Yaşar Kemal'),
      ],
    ),
  ],
)
```

The generated table displays the following data.

| Book | Author |
|---|---|
| Çalıkuşu | Reşat Nuri Güntekin |
| İnce Memed | Yaşar Kemal |

The `Block.table()` method automatically builds the corresponding HTML sections using the `headers`, `rows`, and `footer` parameters.

You can use the `colSpan` and `rowSpan` properties to merge cells.

[View source code | Table](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/table.dart)

## 11. Navigation components

Navigation components are used so users can reach different pages and download files.

| Block | Description |
|---|---|
| `.link()` | Creates a link. |
| `.nav()` | Groups navigation links. |
| `.download()` | Creates a file download link. |

```dart
Block.nav(
  label: 'Main menu',
  contents: [
    .row(
      gap: .px(16),
      contents: [
        .link('/', text: 'Home'),
        .link('/books', text: 'Books'),
        .link('/about', text: 'About'),
      ],
    ),
  ],
)
```

`Block.link()` creates a real HTML `a` element. Suitable links can be managed by Tutisella!'s client-side navigation system.

When you want to use the browser's standard navigation behavior, you can enable the `native` parameter.

```dart
Block.link(
  'https://dart.dev',
  text: 'Dart docs',
  target: '_blank',
  native: true,
)
```

To create a file download link:

```dart
Block.download(
  Assets.get('documents/guide.pdf'),
  text: 'Download guide',
  fileName: 'guide.pdf',
)
```

[View source code | Navigation](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 12. Markdown component

Tutisella! can convert Markdown-formatted text directly into a Block tree.

```dart
Block.markdown('''
# Tutisella!

This is a **Markdown** example.

- First item
- Second item
- Third item
''')
```

When processing Markdown content, the following steps are performed.

1. The text is read by the Markdown parser.
2. Headings, paragraphs, lists, and other content are parsed.
3. Supported elements are converted into Block objects.
4. Link and image URLs are checked.
5. Syntax highlighting is applied to code blocks with a specified language.

Markdown support makes use of GitHub Flavored Markdown extensions. Tutisella! restricts parsed elements to the tags it supports.

You can also read a Markdown file using `Assets.readFile()`.

```dart
final content = await Assets.readFile(
  'docs/introduction.md',
);
```

Then you can pass the resulting text to the UI.

```dart
Block.markdown(content)
```

Because reading a file is an asynchronous operation, you should not perform it directly inside `Page.builder`, which runs synchronously.

[View source code | Markdown mechanism](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L221-L327)

## 13. Animated components

Tutisella! provides animated Block methods to create transitions between the visual properties of components during state changes.

| Block | Controlled property |
|---|---|
| `.animatedOpacity()` | Opacity |
| `.animatedScale()` | Scale |
| `.animatedRotation()` | Rotation |
| `.animatedSlide()` | Horizontal and vertical movement |
| `.animatedPadding()` | Inner padding |
| `.animatedContainer()` | Multiple visual properties |
| `.animatedPositioned()` | Position and size |
| `.animatedAlign()` | Alignment |
| `.animatedSwitcher()` | Content transition |
| `.animatedSize()` | Content-based size change |
| `.animatedCrossFade()` | Opacity transition between two components |

Let's create a simple opacity animation.

```dart
bool visible = true;

Block animationExample() {
  return .column(
    gap: .px(12),
    contents: [
      .animatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        content: .h2('Hello World!'),
      ),
      .button(
        text: 'Toggle visibility',
        onClick: (_) {
          visible = !visible;
          setState();
        },
      ),
    ],
  );
}
```

When the `visible` variable is updated, `setState()` re-evaluates the UI. The component whose opacity value changed plays an animation according to the defined transition properties.

The duration and transition behavior of animations can be configured through the `Motion` class.

- [AnimatedBlocks source code](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animated_blocks.dart)
- [Motion source code](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/motion.dart)

## 14. Game surface

Tutisella! provides a dedicated game surface for creating two-dimensional games and real-time drawings.

```dart
Block.gameSurface(
  id: 'game',
  width: 800,
  height: 600,
)
```

This component creates an HTML Canvas element with special attributes that the game engine can recognize.

The game loop is started with the `startGame()` function.

```dart
startGame(
  'game',
  update: (game, delta) {
    // Update game state.
  },
  draw: (game) {
    game.canvas.clear('#171717');

    game.canvas.circle(
      400,
      300,
      40,
      color: '#40E0D0',
    );
  },
);
```

The `update` function handles game logic, and the `draw` function handles drawing operations. You can call this function after the game surface has been created, for example inside `pageStarted`.

[View source code | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

## 15. How does a Block turn into HTML?

At the center of Tutisella!'s UI generation mechanism is the `toHTML()` method.

```dart
final block = Block.p(
  'Dart & HTML',
  id: 'example',
);

print(block.toHTML());
```

The generated output is as follows.

```html
<p id="example" data-tutisella-id="0">Dart &amp; HTML</p>
```

There are several important processes to note here.

### ID generation

When an ID is not given to a component, Tutisella! automatically generates an identifier using the component's position in the tree.

```dart
Block.column(
  contents: [
    .h1('Heading'),
    .p('Description'),
    .button(text: 'Save'),
  ],
)
```

Assuming this structure is the first top-level component, the automatic IDs are generated as follows.

```text
tutisella-auto-0
├── tutisella-auto-0-0
├── tutisella-auto-0-1
└── tutisella-auto-0-2
```

The `data-tutisella-id` attribute indicates the component's position in the tree. The framework uses this information when matching event listeners to the corresponding HTML elements.

Automatic IDs can change when the order of components changes. You should manually assign a unique and stable ID to components you plan to manage with `State`.

### Text processing

Characters that carry special meaning in HTML are converted into their corresponding HTML character entities when used inside text content.

For example:

```dart
Block.p('<strong>Hello</strong>')
```

This usage displays the HTML tags to the user as plain text. To create bold text, you should use the corresponding component.

```dart
Block.strong('Hello')
```

Tutisella! also automatically adds the `white-space: pre-wrap` style when needed for text containing line breaks, tabs, or consecutive spaces.

### Rendering child components

If a Block contains other Block objects, the `toHTML()` method is called for each of them.

In the source code, this operation is performed as follows.

```dart
String content = "";

for (int i = 0; i < (contents?.length ?? 0); i++) {
  content += contents![i].toHTML(path: "$path-$i");
}
```

This process continues until all child components are rendered.

If text or child components are passed to HTML elements that do not accept content, such as `img`, `input`, `br`, and `source`, the framework produces a warning and skips that content.

[View source code | Block.toHTML()](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L66-L185)

## 16. Copying and converting Block objects

The Block class provides various methods to create new components from existing ones and to represent component data in different formats.

### copyWith()

Creates a new Block by modifying specific properties of an existing Block object.

```dart
final original = Block.p(
  'First text',
  decoration: Decoration(
    color: Colors.white,
    fontSize: .px(16),
  ),
);

final modified = original.copyWith(
  text: 'Second text',
);
```

The text of the `original` object remains unchanged. The `modified` object uses the new text while preserving the same appearance properties.

### toMap()

Converts the supported properties of a Block object into a `Map<String, dynamic>` structure.

```dart
final block = Block.h1(
  'Hello',
  id: 'title',
);

final map = block.toMap();
```

The resulting data:

```json
{
  "tag": "h1",
  "id": "title",
  "text": "Hello"
}
```

### toJson()

Converts the data produced by `toMap()` into a JSON-formatted String.

```dart
final json = block.toJson();
```

Executable Dart code such as event functions is not included in this conversion. Therefore, the JSON output does not preserve all runtime behaviors of a component.

## 17. The relationship between Blocks and state management

When you create a Block, you define how the user interface should look. The component displayed in the browser is the DOM element created as a result of that definition.

Tutisella! maintains the relationship between these two structures through reactive state management.

For example, let's create a reusable book card.

```dart
Block bookCard(
  String id,
  String title,
  String author,
) {
  return Block(
    tag: 'article',
    id: 'book-$id',
    decoration: Decoration(
      padding: .px(16),
    ),
    contents: [
      .h2(title),
      .p(
        'Author not shown yet.',
        id: 'author-$id',
      ),
      .button(
        text: 'Show author',
        onClick: (_) {
          State('author-$id').setText(author);
        },
      ),
    ],
  );
}
```

Let's use this component inside a page.

```dart
Page(
  path: '/',
  builder: (_) => [
    .h1('My Library'),

    bookCard(
      '42',
      'Çalıkuşu',
      'Reşat Nuri Güntekin',
    ),

    bookCard(
      '57',
      'İnce Memed',
      'Yaşar Kemal',
    ),
  ],
)
```

Although each book card is created by the same function, they have different identifiers. When the user clicks the button on the first card, only the text of the component with the ID `author-42` is updated.

The overall workflow is as follows.

```text
Block definitions
       │
       ▼
HTML generation
       │
       ▼
Browser DOM tree
       │
       ▼
Binding event listeners
       │
       ▼
User interaction
       │
       ├── setState()
       │     └── Re-evaluate the page tree
       │
       └── State(id)
             └── Update the target component
                      │
                      ▼
                DOM update
```

When `setState()` is called, the Block tree of the page is re-evaluated and compared against the current DOM. With changes made via `State(id)`, operations are performed on the target component and, when necessary, its child components.

This difference is especially important when deciding which state management approach to use on pages that contain a large number of components.

You can inspect the source code of the related mechanisms in the following files.

- [Reactive UI and DOM update system](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)
- [State operations performed on Block](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)
- [State management for input fields](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/input_state.dart)
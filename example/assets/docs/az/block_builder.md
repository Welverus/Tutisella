# Block Quruluşu və Blocklar

Tutisella! daxilində istifadəçi interfeysi yaradarkən ən çox istifadə edəcəyin sinif `Block` sinfidir. Bir başlıqdan mürəkkəb bir forma quruluşuna, bir şəkildən animasiyalı bir komponentə qədər bütün interfeys elementləri bu sinif vasitəsilə təmsil olunur.

Tutisella!, 110 (və ya daha çox!) hazır komponent metodu ilə yanaşı Markdown dəstəyi və xüsusi HTML elementləri yarada biləcəyin ümumi bir Block quruluşu təqdim edir.

Bu bölmədə hazır komponentləri, onların necə istifadə olunduğunu və arxa planda hansı proseslərdən keçdiyini araşdıracağıq.

## 1. Block sinfinin quruluşu

Bir Block obyekti yaratmağın ən əsas yolu birbaşa `Block` sinfinin konstruktor metodundan istifadə etməkdir.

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
    .h1('Salam Dünya!'),
    .p('Tutisella tətbiqimə xoş gəlmisiniz.'),
  ],
)
```

Bu nümunədə bir HTML `div` elementi yaratdıq, görünüşünü müəyyənləşdirdik və içərisinə iki fərqli komponent yerləşdirdik.

### Block parametrləri

| Parametr | Növ | İzah |
|---|---|---|
| `tag` | `String` | Yaradılacaq HTML teqini müəyyən edir. |
| `id` | `String` | Komponentin identifikatorunu müəyyən edir. |
| `text` | `String?` | Komponentin mətn məzmununu müəyyən edir. |
| `contents` | `List<Block>?` | Alt komponentləri ehtiva edir. |
| `decoration` | `Decoration?` | CSS xüsusiyyətlərini təyin edir. |
| `attributes` | `Attributes?` | HTML atributlarını və hadisələri təyin edir. |
| `className` | `String?` | CSS siniflərini müəyyən edir. |
| `title` | `String?` | Komponent haqqında əlavə məlumat verir. |
| `role` | `String?` | Komponentin əlçatanlıq rolunu müəyyən edir. |
| `tabindex` | `String?` | Klaviatura ilə fokuslanma davranışını tənzimləyir. |
| `lang` | `String?` | Məzmunun dilini göstərir. |
| `dir` | `String?` | Mətnin yazı istiqamətini müəyyən edir. |
| `dataName` | `String?` | HTML elementinə `data-name` atributu əlavə edir. |
| `onClick` | `EventCallback?` | Klik hadisəsini idarə edir. |

Ümumi Block konstruktorunun məcburi olan yeganə parametri `tag` dəyəridir. Hazır komponentlərin isə istifadə məqsədlərinə görə fərqli məcburi parametrləri ola bilər.

[Mənbə koduna bax | Block sinfi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart)

## 2. Hazır Blocklar necə işləyir?

Tutisella!, hər HTML elementini əl ilə yaratmaq məcburiyyətində qalmamağın üçün müxtəlif köməkçi metodlar təqdim edir.

Məsələn, bir başlıq yaratmaq istədiyimizi düşünək.

```dart
Block(
  tag: 'h1',
  text: 'Salam Dünya!',
)
```

Eyni komponenti aşağıdakı ifadə ilə də yarada bilərik.

```dart
Block.h1('Salam Dünya!')
```

`Block` sinfinin mənbə kodunu araşdırdıqda bu təyinlərlə qarşılaşırıq.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

Burada Dart-ın funksiyaları bir dəyər kimi istifadə edə bilmə xüsusiyyətindən istifadə olunur. `Block.h1` birbaşa `Text.h1` funksiyasına istinad edir.

Beləliklə, aşağıdakı üç istifadə bərabərdir.

```dart
Block first = Block.h1('Salam!');
Block second = Text.h1('Salam!');
Block third = .h1('Salam!');
```

Üçüncü istifadə Dart-ın **dot shorthand** xüsusiyyətindən yararlanır. Gözlənilən məlumat növü məlum olduğu üçün sinif adının təkrar yazılmasına ehtiyac qalmır.

### buildBlock funksiyası

Düymələr, forma elementləri, media komponentləri və cədvəllər kimi bir çox hazır komponent arxa planda `buildBlock()` adlı ortaq bir köməkçi funksiyadan istifadə edir.

Məsələn:

```dart
Block.button(
  text: 'Yadda saxla',
  disabled: false,
  onClick: (details) {
    print('Yadda saxla düyməsinə klikləndi.');
  },
)
```

Bu çağırış aşağıdakı mərhələlərdən keçir.

```text
Block.button()
      │
      ▼
Button.create()
      │
      ▼
buildBlock()
      │
      ├── HTML atributlarını hazırlayır
      ├── Hadisə funksiyalarını uyğunlaşdırır
      ├── Görünüş xüsusiyyətlərini ötürür
      └── Block obyektini yaradır
```

Hər komponent bu köməkçi funksiyadan istifadə etmək məcburiyyətində deyil. Məsələn, mətn və düzülüş komponentləri öz yaratma mexanizmlərinə malikdir.

`buildBlock()` freymvorkün daxili mexanizmində istifadə olunur. Tətbiq hazırlayarkən ümumi `Block` sinfini və hazır metodları istifadə etməyin kifayətdir.

- [Block metodlarının təyinləri](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L351-L460)
- [buildBlock funksiyasının mənbə kodu](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

## 3. Mətn komponentləri

Mətn komponentləri `Text` sinfi daxilində təyin olunur.

Tutisella!, HTML-in semantik quruluşunu qoruyaraq fərqli məqsədlər üçün mətn elementləri yaratmağına imkan verir.

| Block | İstifadə məqsədi |
|---|---|
| `.h1()` – `.h6()` | Fərqli səviyyələrdə başlıqlar |
| `.p()` | Paraqraf |
| `.span()` | Sətirdaxili mətn qrupu |
| `.b()` | Vizual olaraq diqqət çəkilən mətn |
| `.strong()` | Vacib məzmun |
| `.i()` | Fərqli ifadə və ya termin |
| `.em()` | Semantik vurğu |
| `.u()` | Mətn işarələnməsi |
| `.s()` | Aktuallığını itirmiş məzmun |
| `.small()` | Əlavə izahlar və kiçik mətnlər |
| `.mark()` | Vurğulanmış mətn |
| `.del()` | Silinmiş məzmun |
| `.ins()` | Sonradan əlavə edilmiş məzmun |
| `.sub()` | Alt indeks |
| `.sup()` | Üst indeks |
| `.code()` | Mənbə kodu |
| `.pre()` | Əvvəlcədən formatlanmış mətn |
| `.blockquote()` | Blok səviyyəsində sitat |
| `.q()` | Sətirdaxili sitat |
| `.cite()` | Əsər adı və ya mənbə başlığı |
| `.abbr()` | Qısaltma |
| `.kbd()` | Klaviatura daxiletməsi |
| `.samp()` | Proqram çıxışı nümunəsi |
| `.variable()` | Dəyişən və ya riyazi ifadə |
| `.dfn()` | Təyin olunan termin |
| `.time()` | Tarix və ya vaxt |
| `.address()` | Əlaqə məlumatları |
| `.label()` | Etiket |
| `.a()` | HTML keçid elementi |
| `.br()` | Sətir sonu |
| `.wbr()` | Mümkün sətir qırılma nöqtəsi |
| `.rich()` | Birdən çox mətn komponentini birləşdirmə |

Məsələn:

```dart
Block.column(
  contents: [
    .h1('Tutisella!'),
    .h2('Quraşdırma'),
    .p('Terminal vasitəsilə aşağıdakı əmri işə salın.'),
    .code('dart pub add tutisella'),
    .small('Dart SDK tələb olunur.'),
  ],
)
```

### Zəngin mətnlər

Bir mətnin yalnız müəyyən bir hissəsinə fərqli görünüş və ya məna vermək istədikdə `.rich()` istifadə edə bilərsən.

```dart
Block.rich(
  contents: [
    .span('Bu əməliyyat '),
    .strong('geri qaytarıla bilməz'),
    .span('. Davam etmək istəyirsiniz?'),
  ],
)
```

### Kod rəngləndirməsi

`Decoration` daxilindəki `highlightLanguage` xüsusiyyəti ilə mənbə kodlarının sintaksisinə uyğun rəngləndirilməsini təmin edə bilərsən.

```dart
Block.pre(
  '''
void main() {
  print("Salam Dünya!");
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

Dart, Java, Kotlin, JavaScript, TypeScript, Python, HTML, CSS, SQL, JSON, YAML, Bash, PowerShell, C, C++ və CSV kimi formatlar dəstəklənir.

- [Text mənbə kodu](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Kod rəngləndirmə mexanizmi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/highlight_text.dart)

## 4. Düzülüş komponentləri

Düzülüş komponentləri digər Block obyektlərinin səhifə daxilində necə yerləşdiriləcəyini müəyyən edir.

Bu komponentlər `Layout` sinfi daxilində təyin olunur və əsasən CSS Flexbox və Grid xüsusiyyətlərindən yararlanır.

| Block | İzah |
|---|---|
| `.row()` | Komponentləri üfüqi olaraq sıralayır. |
| `.column()` | Komponentləri şaquli olaraq sıralayır. |
| `.stack()` | Komponentlərin üst-üstə yerləşdirilməsini təmin edir. |
| `.positioned()` | Bir komponentin mütləq mövqeyini müəyyən edir. |
| `.wrap()` | Sahəyə sığmayan komponentləri alt sətirə keçirir. |
| `.grid()` | Müəyyən edilmiş sütun sayına görə tor yaradır. |
| `.center()` | Bir komponenti üfüqi və şaquli olaraq mərkəzləşdirir. |
| `.spacer()` | Çevik boşluq yaradır. |
| `.sizedBox()` | Müəyyən ölçülərə malik bir sahə yaradır. |

### Row və Column

```dart
Block.column(
  gap: .px(16),
  contents: [
    .h1('İstifadəçi profili'),
    .row(
      gap: .px(8),
      contents: [
        .image('/assets/profile.png', width: 48),
        .strong('JeaFriday'),
        .spacer(),
        .button(text: 'Redaktə et'),
      ],
    ),
  ],
)
```

`Row` və `Column` daxilində tez-tez qarşılaşacağın parametrlər bunlardır.

| Parametr | İzah |
|---|---|
| `mainAlignment` | Əsas oxdakı düzülüşü müəyyən edir. |
| `crossAlignment` | Çarpaz oxdakı düzülüşü müəyyən edir. |
| `gap` | Komponentlər arasındakı məsafəni müəyyən edir. |
| `scrollable` | Əsas oxda sürüşdürməni aktivləşdirir. |
| `isExpanded` | Komponentin çevik düzülüşdə mövcud sahəni doldurmasını təmin edir. |

`Row` üçün əsas ox üfüqi, `Column` üçün isə şaqulidir. Bu hal düzülüş parametrlərinin davranışına birbaşa təsir edir.

### Grid

```dart
Block.grid(
  columns: 3,
  gap: .px(12),
  contents: [
    .p('Birinci'),
    .p('İkinci'),
    .p('Üçüncü'),
    .p('Dördüncü'),
    .p('Beşinci'),
    .p('Altıncı'),
  ],
)
```

Bu nümunə üç sütunlu bir düzülüş yaradır.

```text
┌───────────┬───────────┬───────────┐
│ Birinci   │ İkinci    │ Üçüncü    │
├───────────┼───────────┼───────────┤
│ Dördüncü  │ Beşinci   │ Altıncı   │
└───────────┴───────────┴───────────┘
```

### Stack və Positioned

```dart
Block.stack(
  contents: [
    .image('/assets/product.png', width: 300),
    .positioned(
      top: 10,
      right: 10,
      content: .strong('Yeni'),
    ),
  ],
)
```

`Stack`, alt komponentləri eyni CSS Grid sahəsinə yerləşdirir. `Positioned` isə verilən komponentin CSS mövqeləndirmə xüsusiyyətlərini dəyişdirir.

Bu iki komponent birlikdə istifadə edildikdə şəkillərin üzərinə etiketlər, düymələr və ya izahlar yerləşdirilə bilər.

### content və contents arasındakı fərq

Tutisella! daxilində bu iki parametr fərqli məlumat növlərini ifadə edir.

```dart
Block.center(
  content: .p('Tək bir komponent'),
)
```

```dart
Block.column(
  contents: [
    .p('Birinci komponent'),
    .p('İkinci komponent'),
  ],
)
```

`content` tək bir Block, `contents` isə bir `List<Block>` qəbul edir.

[Mənbə koduna bax | Layout](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)

## 5. Düymələr

Düymə komponentləri `Button` sinfində təyin olunur.

| Block | İzah |
|---|---|
| `.button()` | Ümumi məqsədli, fərdiləşdirilə bilən düymə yaradır. |
| `.normal()` | Standart bir düymə yaradır. |
| `.submit()` | Forma göndərmə əməliyyatını başladır. |
| `.reset()` | Forma elementlərini başlanğıc dəyərlərinə qaytarır. |

```dart
Block.button(
  text: 'Yadda saxla',
  onClick: (details) {
    showSuccessToast('Yadda saxlanıldı.');
  },
)
```

Bir düymənin içərisində başqa komponentlər də istifadə edə bilərsən.

```dart
Block.button(
  contents: [
    .row(
      gap: .px(8),
      contents: [
        .icon(Icons.user, size: 20),
        .span('Profilim'),
      ],
    ),
  ],
  onClick: (_) {
    Navigator.goPage('/profile');
  },
)
```

`.button()` metodunun standart HTML növü `button` olaraq müəyyən edilmişdir. Buna görə də bir forma daxilinə yerləşdirildikdə öz-özünə forma göndərmə əməliyyatı yerinə yetirmir.

[Mənbə koduna bax | Button](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)

## 6. Daxiletmə komponentləri

Daxiletmə komponentləri istifadəçidən fərqli növlərdə məlumat almaq üçün istifadə olunur.

| Block | İstifadə məqsədi |
|---|---|
| `.input()` | HTML daxiletmə növünü birbaşa müəyyənləşdirmə |
| `.inputText()` | Tək sətirli mətn |
| `.password()` | Şifrə daxiletməsi |
| `.email()` | E-poçt ünvanı |
| `.number()` | Rəqəmsal dəyər |
| `.checkbox()` | İşarələnə bilən seçim |
| `.radio()` | Bir qrup daxilindən tək seçim |
| `.range()` | Sürüşdürücü vasitəsilə rəqəmsal seçim |
| `.file()` | Fayl seçimi |
| `.date()` | Tarix seçimi |
| `.color()` | Rəng seçimi |
| `.hidden()` | Görünməyən forma sahəsi |
| `.textarea()` | Çox sətirli mətn |
| `.select()` | Seçim siyahısı |
| `.option()` | Seçim siyahısındakı variant |
| `.optionGroup()` | Variantları qruplaşdırma |

### Mətn daxiletməsi

```dart
Block.inputText(
  id: 'username',
  name: 'username',
  placeholder: 'İstifadəçi adınız',
  maxLength: 32,
  isRequired: true,
  onInput: (details) {
    print(details.value);
  },
)
```

İstifadəçinin daxil etdiyi dəyəri daha sonra ID vasitəsilə də oxuya bilərsən.

```dart
final username = State('username').getValue();
```

### Seçim siyahısı

```dart
Block.select(
  id: 'language',
  contents: [
    .option('Azərbaycan dili', value: 'az'),
    .option('English', value: 'en'),
    .option('Deutsch', value: 'de'),
  ],
  onChange: (details) {
    print(details.value);
  },
)
```

### Təsdiq qutusu

```dart
Block.checkbox(
  id: 'agreement',
  checked: false,
  onChange: (details) {
    print(details.checked);
  },
)
```

Mətn sahələrinin dəyərləri `details.value` vasitəsilə, işarələnə bilən elementlərin vəziyyətləri isə `details.checked` vasitəsilə oxuna bilər.

Daxiletmə komponentlərinin brauzer tərəfində həyata keçirdiyi doğrulamalar istifadəçi təcrübəsini yaxşılaşdırır. Serverə göndərilən məlumatların əlavə olaraq server tərəfində də doğrulanması lazımdır.

[Mənbə koduna bax | Input](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 7. Forma komponentləri

Formalar, bir-biri ilə əlaqəli istifadəçi daxiletmələrini məntiqi bir bütöv halına gətirmək üçün istifadə olunur.

| Block | HTML qarşılığı | İzah |
|---|---|---|
| `.form()` | `form` | Forma yaradır. |
| `.fieldset()` | `fieldset` | Əlaqəli sahələri qruplaşdırır. |
| `.legend()` | `legend` | Sahə qrupuna başlıq əlavə edir. |
| `.formLabel()` | `label` | Daxiletmə elementinə izahlı etiket bağlayır. |
| `.output()` | `output` | Bir əməliyyatın nəticəsini göstərir. |

Sadə bir kitab axtarış forması yaradaq.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final name = State('book-name').getValue();

    if (name == null || name.trim().isEmpty) {
      showWarningToast('Bir kitab adı daxil edin.');
      return;
    }

    State('result').setText('Axtarılan kitab: $name');
  },
  contents: [
    .column(
      gap: .px(12),
      contents: [
        .formLabel(
          'Kitab adı',
          forId: 'book-name',
        ),
        .inputText(
          id: 'book-name',
          isRequired: true,
        ),
        .submit('Axtar'),
        .p('', id: 'result'),
      ],
    ),
  ],
)
```

`details.preventDefault()` brauzerin standart forma göndərmə davranışının qarşısını alır. Beləliklə, forma məlumatlarını Dart vasitəsilə emal edə bilərik.

`formLabel` daxilindəki `forId` parametri isə etiket ilə müvafiq daxiletmə sahəsi arasında semantik əlaqə qurur. Bu əlaqə klaviatura və ekran oxuyucusu istifadə edən ziyarətçilər üçün vacibdir.

[Mənbə koduna bax | Form](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/form.dart)

## 8. Media komponentləri

Tutisella! şəkilləri, səsləri, videoları və vektor rəsmlərini `Media` sinfi vasitəsilə idarə edir.

| Block | İstifadə məqsədi |
|---|---|
| `.icon()` | Hazır vektor ikonu |
| `.image()` | Şəkil |
| `.video()` | Video pleyer |
| `.audio()` | Səs pleyeri |
| `.source()` | Alternativ media mənbəyi |
| `.track()` | Altyazı və mətn parçası |
| `.picture()` | Fərqli şərtlərə uyğun şəkil mənbələri |
| `.iframe()` | Xarici HTML sənədi |
| `.canvas()` | Proqramatik rəsm sahəsi |
| `.svg()` | Vektor qrafika |
| `.svgPath()` | SVG rəsm yolu |

### Şəkil istifadəsi

```dart
Block.image(
  Assets.get('images/book.png'),
  alt: 'Kitabın ön qapağı',
  width: 240,
  lazy: true,
  decoration: Decoration(
    borderRadius: .px(12),
  ),
)
```

`alt` parametri şəklin mətn qarşılığını təmin edir. `lazy` xüsusiyyəti isə şəklin yüklənməsinin brauzer tərəfindən təxirə salınmasına imkan verir.

### İkon istifadəsi

```dart
Block.icon(
  Icons.user,
  size: 32,
  color: Colors.turquoise,
  label: 'İstifadəçi profili',
)
```

Tutisella!-nın hazır ikonları SVG komponentləri kimi yaradılır. `IconWeight` vasitəsilə dəstəklənən fərqli ikon qalınlıqlarını seçə bilərsən.

### Video istifadəsi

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
      lang: 'az',
      label: 'Azərbaycan dili',
    ),
  ],
)
```

- [Media mənbə kodu](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [İkon sistemi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icon.dart)
- [Hazır ikonların siyahısı](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icons.dart)

## 9. Siyahı komponentləri

HTML daxilində sıralı, sırasız və izahlı siyahılar yaratmaq üçün fərqli elementlər mövcuddur. Tutisella! bu elementləri `ListView` sinfi vasitəsilə təqdim edir.

| Block | HTML qarşılığı |
|---|---|
| `.ordered()` | `ol` |
| `.unordered()` | `ul` |
| `.item()` | `li` |
| `.description()` | `dl` |
| `.term()` | `dt` |
| `.definition()` | `dd` |

### Sıralı siyahı

```dart
Block.ordered(
  contents: [
    .item(text: 'Dart SDK quraşdırılmasını həyata keçir.'),
    .item(text: 'Yeni bir layihə yarat.'),
    .item(text: 'Tutisella paketini əlavə et.'),
  ],
)
```

### Dinamik siyahı

Dart-ın kolleksiya yaratma xüsusiyyətlərindən istifadə edərək bir məlumat siyahısını birbaşa interfeysə çevirə bilərsən.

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

### İzahlı siyahı

```dart
Block.description(
  contents: [
    .term('Page'),
    .definition('Bir veb səhifəni təmsil edir.'),
    .term('Block'),
    .definition('Bir interfeys komponentini təmsil edir.'),
  ],
)
```

[Mənbə koduna bax | ListView](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/list_view.dart)

## 10. Cədvəl komponentləri

Cədvəllər sətir və sütun əlaqəsinə malik məlumatların göstərilməsi üçün istifadə olunur.

| Block | HTML qarşılığı | Vəzifəsi |
|---|---|---|
| `.table()` | `table` | Cədvəl yaradır. |
| `.tableHead()` | `thead` | Başlıq bölməsini yaradır. |
| `.tableBody()` | `tbody` | Məlumat bölməsini yaradır. |
| `.tableFoot()` | `tfoot` | Alt bölməni yaradır. |
| `.tableRow()` | `tr` | Sətir yaradır. |
| `.tableCell()` | `td` | Məlumat xanası yaradır. |
| `.tableHeader()` | `th` | Başlıq xanası yaradır. |

```dart
Block.table(
  caption: 'Kitab siyahısı',
  headers: [
    .tableRow(
      contents: [
        .tableHeader(text: 'Kitab', scope: 'col'),
        .tableHeader(text: 'Müəllif', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      contents: [
        .tableCell(text: 'Çalıquşu'),
        .tableCell(text: 'Rəşad Nuri Güntəkin'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'İncə Məmməd'),
        .tableCell(text: 'Yaşar Kamal'),
      ],
    ),
  ],
)
```

Yaradılan cədvəl aşağıdakı məlumatları göstərir.

| Kitab | Müəllif |
|---|---|
| Çalıquşu | Rəşad Nuri Güntəkin |
| İncə Məmməd | Yaşar Kamal |

`Block.table()` metodu `headers`, `rows` və `footer` parametrlərindən istifadə edərək müvafiq HTML bölmələrini avtomatik olaraq yaradır.

Xanaları birləşdirmək üçün `colSpan` və `rowSpan` xüsusiyyətlərindən istifadə edə bilərsən.

[Mənbə koduna bax | Table](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/table.dart)

## 11. Naviqasiya komponentləri

Naviqasiya komponentləri istifadəçilərin fərqli səhifələrə keçə bilməsi və fayl endirə bilməsi üçün istifadə olunur.

| Block | İzah |
|---|---|
| `.link()` | Bir keçid yaradır. |
| `.nav()` | Naviqasiya keçidlərini qruplaşdırır. |
| `.download()` | Fayl endirmə keçidi yaradır. |

```dart
Block.nav(
  label: 'Əsas menyu',
  contents: [
    .row(
      gap: .px(16),
      contents: [
        .link('/', text: 'Ana Səhifə'),
        .link('/books', text: 'Kitablar'),
        .link('/about', text: 'Haqqımızda'),
      ],
    ),
  ],
)
```

`Block.link()` real bir HTML `a` elementi yaradır. Uyğun keçidlər Tutisella!-nın müştəri tərəfindəki naviqasiya sistemi tərəfindən idarə oluna bilər.

Brauzerin standart yönləndirmə davranışından istifadə etmək istədikdə `native` parametrini aktivləşdirə bilərsən.

```dart
Block.link(
  'https://dart.dev',
  text: 'Dart sənədləri',
  target: '_blank',
  native: true,
)
```

Fayl endirmə keçidi yaratmaq üçün:

```dart
Block.download(
  Assets.get('documents/guide.pdf'),
  text: 'Bələdçini endir',
  fileName: 'guide.pdf',
)
```

[Mənbə koduna bax | Navigation](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 12. Markdown komponenti

Tutisella!, Markdown formatındakı mətnləri birbaşa Block ağacına çevirə bilər.

```dart
Block.markdown('''
# Tutisella!

Bu bir **Markdown** nümunəsidir.

- Birinci bənd
- İkinci bənd
- Üçüncü bənd
''')
```

Markdown məzmunu emal edilərkən aşağıdakı mərhələlər yerinə yetirilir.

1. Mətn, Markdown təhlilçisi tərəfindən oxunur.
2. Başlıqlar, paraqraflar, siyahılar və digər məzmunlar ayrışdırılır.
3. Dəstəklənən elementlər Block obyektlərinə çevrilir.
4. Keçid və şəkil ünvanları yoxlanılır.
5. Dil məlumatı göstərilmiş kod bloklarına sintaksis rəngləndirməsi tətbiq olunur.

Markdown dəstəyi GitHub Flavored Markdown genişlənmələrindən istifadə edir. Tutisella!, ayrışdırılan elementləri öz dəstəklədiyi teqlərlə məhdudlaşdırır.

Bir Markdown faylını `Assets.readFile()` ilə də oxuya bilərsən.

```dart
final content = await Assets.readFile(
  'docs/introduction.md',
);
```

Daha sonra əldə edilən mətni interfeysə ötürə bilərsən.

```dart
Block.markdown(content)
```

Fayl oxuma əməliyyatı asinxron olduğu üçün bu əməliyyatı birbaşa sinxron işləyən `Page.builder` daxilində həyata keçirməməlisən.

[Mənbə koduna bax | Markdown mexanizmi](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L221-L327)

## 13. Animasiyalı komponentlər

Tutisella!, vəziyyət dəyişiklikləri zamanı komponentlərin vizual xüsusiyyətləri arasında keçid yaratmaq üçün animasiyalı Block metodları təqdim edir.

| Block | İdarə etdiyi xüsusiyyət |
|---|---|
| `.animatedOpacity()` | Şəffaflıq |
| `.animatedScale()` | Miqyas |
| `.animatedRotation()` | Fırlanma |
| `.animatedSlide()` | Üfüqi və şaquli hərəkət |
| `.animatedPadding()` | Daxili boşluq |
| `.animatedContainer()` | Birdən çox vizual xüsusiyyət |
| `.animatedPositioned()` | Mövqe və ölçü |
| `.animatedAlign()` | Düzülüş |
| `.animatedSwitcher()` | Məzmun dəyişimi |
| `.animatedSize()` | Məzmuna bağlı ölçü dəyişimi |
| `.animatedCrossFade()` | İki komponent arasında şəffaflıq keçidi |

Sadə bir şəffaflıq animasiyası yaradaq.

```dart
bool visible = true;

Block animationExample() {
  return .column(
    gap: .px(12),
    contents: [
      .animatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        content: .h2('Salam Dünya!'),
      ),
      .button(
        text: 'Görünürlüyü dəyiş',
        onClick: (_) {
          visible = !visible;
          setState();
        },
      ),
    ],
  );
}
```

`visible` dəyişəni yeniləndikdə `setState()` interfeysi yenidən qiymətləndirir. Şəffaflıq dəyəri dəyişən komponent təyin edilmiş keçid xüsusiyyətlərinə uyğun olaraq animasiya oynadır.

Animasiyaların müddəti və keçid davranışı `Motion` sinfi vasitəsilə konfiqurasiya edilə bilər.

- [AnimatedBlocks mənbə kodu](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animated_blocks.dart)
- [Motion mənbə kodu](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/motion.dart)

## 14. Oyun səthi

Tutisella!, iki ölçülü oyunların və real vaxtlı rəsmlərin yaradılması üçün xüsusi bir oyun səthi təqdim edir.

```dart
Block.gameSurface(
  id: 'game',
  width: 800,
  height: 600,
)
```

Bu komponent, oyun mühərrikinin tanıya biləcəyi xüsusi atributlara malik bir HTML Canvas elementi yaradır.

Oyun döngüsü `startGame()` funksiyası ilə başladılır.

```dart
startGame(
  'game',
  update: (game, delta) {
    // Oyun vəziyyətini yenilə.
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

`update` funksiyası oyun məntiqini, `draw` funksiyası isə rəsm əməliyyatlarını idarə edir. Bu funksiyanı oyun səthi yaradıldıqdan sonra, məsələn `pageStarted` daxilində çağıra bilərsən.

[Mənbə koduna bax | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

## 15. Bir Block necə HTML-ə çevrilir?

Tutisella!-nın interfeys yaratma mexanizminin mərkəzində `toHTML()` metodu yerləşir.

```dart
final block = Block.p(
  'Dart & HTML',
  id: 'example',
);

print(block.toHTML());
```

Yaradılan çıxış belədir.

```html
<p id="example" data-tutisella-id="0">Dart &amp; HTML</p>
```

Burada diqqət yetirilməsi lazım olan bir neçə vacib proses var.

### İdentifikator yaratma

Bir komponentə ID verilmədikdə Tutisella! komponentin ağac daxilindəki mövqeyindən istifadə edərək avtomatik bir identifikator yaradır.

```dart
Block.column(
  contents: [
    .h1('Başlıq'),
    .p('İzah'),
    .button(text: 'Yadda saxla'),
  ],
)
```

Bu quruluşun ilk üst səviyyəli komponent olduğunu fərz etsək, avtomatik identifikatorlar aşağıdakı kimi yaranır.

```text
tutisella-auto-0
├── tutisella-auto-0-0
├── tutisella-auto-0-1
└── tutisella-auto-0-2
```

`data-tutisella-id` atributu isə komponentin ağac daxilindəki mövqeyini göstərir. Freymvork hadisə dinləyicilərini müvafiq HTML elementləri ilə uyğunlaşdırarkən bu məlumatdan istifadə edir.

Avtomatik identifikatorlar komponentlərin sırası dəyişdikdə dəyişə bilər. `State` ilə idarə edəcəyin komponentlərə özün unikal və sabit bir ID verməlisən.

### Mətnlərin emalı

HTML daxilində xüsusi məna daşıyan simvollar mətn məzmununda istifadə edildikdə uyğun HTML simvol qarşılıqlarına çevrilir.

Məsələn:

```dart
Block.p('<strong>Salam</strong>')
```

Bu istifadə, istifadəçiyə HTML teqlərini mətn kimi göstərir. Qalın mətn yaratmaq üçün müvafiq komponentdən istifadə etməlisən.

```dart
Block.strong('Salam')
```

Tutisella! həmçinin sətir sonları, tablar və ya ardıcıl boşluqlar ehtiva edən mətnlər üçün lazım gəldikdə `white-space: pre-wrap` stilini avtomatik olaraq əlavə edir.

### Alt komponentlərin yaradılması

Bir Block daxilində başqa Block obyektləri varsa, hər birinin `toHTML()` metodu çağırılır.

Mənbə kodunda bu əməliyyat aşağıdakı kimi həyata keçirilir.

```dart
String content = "";

for (int i = 0; i < (contents?.length ?? 0); i++) {
  content += contents![i].toHTML(path: "$path-$i");
}
```

Bu əməliyyat bütün alt komponentlər yaradılana qədər davam edir.

`img`, `input`, `br` və `source` kimi məzmun qəbul etməyən HTML elementlərinə mətn və ya alt komponent verildiyi təqdirdə freymvork bir xəbərdarlıq yaradır və müvafiq məzmunu ötürür.

[Mənbə koduna bax | Block.toHTML()](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L66-L185)

## 16. Block obyektlərini kopyalamaq və çevirmək

Block sinfi mövcud komponentlərdən yeni komponentlər yaratmaq və komponentlərin məlumatlarını fərqli formatlarda təmsil etmək üçün müxtəlif metodlar təqdim edir.

### copyWith()

Mövcud bir Block obyektinin müəyyən xüsusiyyətlərini dəyişdirərək yeni bir Block yaradır.

```dart
final original = Block.p(
  'Birinci mətn',
  decoration: Decoration(
    color: Colors.white,
    fontSize: .px(16),
  ),
);

final modified = original.copyWith(
  text: 'İkinci mətn',
);
```

`original` obyektinin mətni dəyişmir. `modified` obyekti isə eyni görünüş xüsusiyyətlərini qoruyaraq yeni mətni istifadə edir.

### toMap()

Block obyektinin dəstəklənən xüsusiyyətlərini bir `Map<String, dynamic>` strukturuna çevirir.

```dart
final block = Block.h1(
  'Salam',
  id: 'title',
);

final map = block.toMap();
```

Əldə edilən məlumat:

```json
{
  "tag": "h1",
  "id": "title",
  "text": "Salam"
}
```

### toJson()

`toMap()` tərəfindən yaradılan məlumatı JSON formatında bir String-ə çevirir.

```dart
final json = block.toJson();
```

Hadisə funksiyaları kimi icra oluna bilən Dart kodları bu çevirməyə daxil edilmir. Beləliklə, JSON çıxışı bir komponentin bütün iş davranışlarını saxlamır.

## 17. Blocklar və vəziyyət idarəetməsi arasındakı əlaqə

Bir Block yaratdıqda interfeysin necə görünməli olduğunu təyin etmiş olursan. Brauzerdə göstərilən komponent isə bu təyin nəticəsində yaradılan DOM elementidir.

Tutisella!, bu iki struktur arasındakı əlaqəni reaktiv vəziyyət idarəetməsi ilə davam etdirir.

Məsələn, təkrar istifadə oluna bilən bir kitab kartı yaradaq.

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
        'Müəllif hələ göstərilməyib.',
        id: 'author-$id',
      ),
      .button(
        text: 'Müəllifi göstər',
        onClick: (_) {
          State('author-$id').setText(author);
        },
      ),
    ],
  );
}
```

Bu komponenti səhifə daxilində istifadə edək.

```dart
Page(
  path: '/',
  builder: (_) => [
    .h1('Kitabxanam'),

    bookCard(
      '42',
      'Çalıquşu',
      'Rəşad Nuri Güntəkin',
    ),

    bookCard(
      '57',
      'İncə Məmməd',
      'Yaşar Kamal',
    ),
  ],
)
```

Hər kitab kartı eyni funksiya tərəfindən yaradılmasına baxmayaraq fərqli identifikatorlara malikdir. İstifadəçi birinci kartın düyməsinə kliklədikdə yalnız `author-42` identifikatoruna malik komponentin mətni yenilənir.

Ümumi iş axını belədir.

```text
Block təyinləri
       │
       ▼
HTML yaratma
       │
       ▼
Brauzer DOM ağacı
       │
       ▼
Hadisə dinləyicilərinin bağlanması
       │
       ▼
İstifadəçi qarşılıqlı əlaqəsi
       │
       ├── setState()
       │     └── Səhifə ağacını yenidən qiymətləndir
       │
       └── State(id)
             └── Müvafiq komponenti yenilə
                      │
                      ▼
                DOM yenilənməsi
```

`setState()` çağırıldıqda səhifənin Block ağacı yenidən qiymətləndirilir və mövcud DOM ilə müqayisə edilir. `State(id)` vasitəsilə həyata keçirilən dəyişikliklərdə isə müvafiq komponent və lazım gəldikdə onun alt komponentləri üzərində əməliyyat aparılır.

Bu fərq, xüsusilə çox sayda komponent ehtiva edən səhifələrdə hansı vəziyyət idarəetməsi metodundan istifadə edəcəyinə qərar verərkən vacibdir.

Müvafiq mexanizmlərin mənbə kodlarını aşağıdakı fayllardan araşdıra bilərsən.

- [Reaktiv interfeys və DOM yeniləmə sistemi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)
- [Block üzərində həyata keçirilən vəziyyət əməliyyatları](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)
- [Daxiletmə sahələrinin vəziyyət idarəetməsi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/input_state.dart)

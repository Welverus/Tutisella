# Attributes və Hadisələr

Bir veb səhifəsində olan komponentlərin görünüşünü `Decoration` sinfi ilə idarə edə bilərik. Lakin bir komponentin istifadəçi ilə necə qarşılıqlı əlaqədə olacağını, hansı HTML atributlarına malik olacağını və müəyyən hallarda hansı əməliyyatları yerinə yetirəcəyini də müəyyən etməliyik.

Məsələn, bir düyməyə klikləndikdə əməliyyat yerinə yetirmək, mətn sahəsinə yazılan dəyəri oxumaq və ya siçan kursorunun bir komponentin üzərinə gəldiyini aşkarlamaq istəyə bilərik.

Tutisella! daxilində bu əməliyyatları `Attributes` sinfi və hadisə funksiyaları vasitəsilə yerinə yetirə bilərik.

## 1. Attributes nədir?

HTML daxilində bir elementə əlavə məlumatlar və davranışlar qazandıran xüsusiyyətlərə **attribute**, Azərbaycan dilində qarşılığı ilə **atribut** deyilir.

Aşağıdakı HTML kodunu nəzərdən keçirək.

```html
<input
  type="text"
  placeholder="Kitab adı"
  required
  maxlength="100"
>
```

Bu nümunədə `input` elementinə dörd fərqli atribut təyin edilmişdir.

| Atribut | Vəzifəsi |
|---|---|
| `type` | Daxiletmə sahəsinin növünü müəyyən edir. |
| `placeholder` | Sahə boş olduqda göstəriləcək izahı müəyyən edir. |
| `required` | Sahənin doldurulmasını məcburi edir. |
| `maxlength` | Daxil edilə biləcək maksimum simvol sayını məhdudlaşdırır. |

Tutisella! daxilində eyni strukturu aşağıdakı şəkildə yarada bilərik.

```dart
Block.inputText(
  attributes: Attributes(
    placeholder: HtmlPlaceholder('Kitab adı'),
    required: HtmlRequired.yes,
    maxLength: HtmlMaxLength(100),
  ),
)
```

Tutisella!, HTML atributlarını Dart sinifləri vasitəsilə təmsil edir. Beləliklə, inkişaf mühitinin avtomatik tamamlama və növ yoxlaması xüsusiyyətlərindən yararlana bilərsən.

> Tutisella! mənbə kodunda `Attributes` sinfi üçün `Attributes` adlı bir növ təxəllüsü də təyin edilmişdir. Hər iki sinif adını istifadə edə bilərsən. Lakin Block üzərində olan parametrin adı `attributes` şəklindədir.

```dart
typedef Attributes = Attributes;
```

[Mənbə kodunu nəzərdən keçir | Attributes sinfi](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/attributes.dart)

## 2. Atributların təyin edilməsi

Tutisella! daxilində bir çox HTML atributunun özünəməxsus Dart sinfi mövcuddur.

| HTML atributu | Tutisella! qarşılığı |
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

Məsələn, bir düyməyə izah əlavə edək və düyməni deaktiv edək.

```dart
Block.button(
  text: 'Yadda saxla',
  attributes: Attributes(
    title: HtmlTitle('Dəyişiklikləri yadda saxla'),
    disabled: HtmlDisabled.yes,
    ariaLabel: HtmlAriaLabel('Yadda saxla'),
  ),
)
```

Bəzi atributlar əvvəlcədən təyin edilmiş dəyərlər təqdim edir.

```dart
HtmlDisabled.yes
HtmlDisabled.no

HtmlRequired.yes
HtmlRequired.no
```

Dart-ın kontekstə əsaslanan qısa yazılış xüsusiyyətindən istifadə edərək bu ifadələri sadələşdirə bilərsən.

```dart
Block.button(
  text: 'Yadda saxla',
  attributes: Attributes(
    disabled: .yes,
    required: .no,
  ),
)
```

Bir atributun müvafiq HTML elementi tərəfindən dəstəklənib-dəstəklənmədiyinə diqqət yetirməlisən. Məsələn, `required` atributu mətn daxiletmə sahəsində mənalı olduğu halda, adi bir düymədə funksional deyil.

### Hazır Block parametrləri

Bəzi hazır Block metodları tez-tez istifadə olunan HTML atributlarını birbaşa parametr kimi təqdim edir.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'İstifadəçi adı',
  maxLength: 30,
  isRequired: true,
)
```

Bu istifadənin arxa planında da müvafiq atributlar yaradılaraq Block obyektinə ötürülür.

[Mənbə kodunu nəzərdən keçir | Block yaratma mexanizmi](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

[Bütün HTML atributlarını nəzərdən keçir](https://github.com/Welverus/Tutisella/tree/main/lib/src/attributes)

## 3. Raw ilə xüsusi atributlar təyin etmək

Hazır sinfi olmayan və ya birbaşa təyin etmək istədiyin HTML atributları üçün `raw` parametrindən istifadə edə bilərsən.

```dart
Block(
  tag: 'article',
  text: 'Çalıkuşu',
  attributes: Attributes(
    raw: {
      'data-book-id': '42',
      'data-category': 'roman',
      'data-price': 150,
    },
  ),
)
```

Yaradılan HTML sənədində müvafiq element əsasən aşağıdakı atributlara malik olacaq.

```html
<article
  data-book-id="42"
  data-category="roman"
  data-price="150"
>
  Çalıkuşu
</article>
```

`raw` parametri `Map<String, Object?>` növündə bir dəyər qəbul edir.

Dəstəklənən əsas dəyər növləri bunlardır.

- `String`
- `num`
- `bool`
- `null`

Eyni atribut həm növü müəyyən edilmiş bir parametrlə, həm də `raw` daxilində təyin edilərsə, `Attributes.toMap()` yaradılarkən `raw` daxilindəki dəyər üstünlük təşkil edir.

### DataAttributes

HTML-in `data-*` atributları bir elementə tətbiqə məxsus əlavə məlumatlar bağlamağa imkan verir.

Tutisella! bu məqsədlə xüsusi `dataAttributes` parametri təqdim edir.

```dart
Block(
  tag: 'article',
  text: 'Çalıkuşu',
  attributes: Attributes(
    dataAttributes: {
      'book-id': HtmlDataValue.text('42'),
      'price': HtmlDataValue.number(150),
      'available': HtmlDataValue.boolean(true),
    },
  ),
)
```

Bu təyinat nəticəsində aşağıdakı HTML atributları yaradılır.

```html
data-book-id="42"
data-price="150"
data-available="true"
```

`data-*` atributlarının istifadəçi tərəfindən görülə biləcəyini unutma. Bu sahələrdə parol, API açarı və ya digər həssas məlumatları saxlamamalısan.

[MDN | HTML dataset xüsusiyyəti](https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/dataset)

## 4. Atributları yoxlamaq və test etmək

`Attributes` sinfi yaratdığın atributları müxtəlif məlumat formatlarında yoxlamağa imkan verən metodlar təqdim edir.

```dart
final attributes = Attributes(
  placeholder: HtmlPlaceholder('Kitab adı'),
  required: HtmlRequired.yes,
  raw: {
    'data-source': 'catalog',
  },
);
```

### toMap()

Atributları bir Dart kolleksiyasına çevirir.

```dart
final values = attributes.toMap();

print(values['placeholder']);
print(values['required']);
print(values.containsKey('data-source'));
```

Çıxış:

```text
Kitab adı
true
true
```

Bu üsulla bir atributun təyin edilib-edilmədiyini və hansı dəyərə malik olduğunu yoxlaya bilərsən.

### toHTML()

Atributları HTML daxilində istifadə oluna bilən bir mətnə çevirir.

```dart
print(attributes.toHTML());
```

Çıxış:

```html
placeholder="Kitab adı" required data-source="catalog"
```

### toJson()

Atributları JSON formatında bir `String` dəyərinə çevirir.

```dart
print(attributes.toJson());
```

```json
{
  "placeholder": "Kitab adı",
  "required": true,
  "data-source": "catalog"
}
```

Hadisə funksiyaları bu çevirmələrə daxil edilmir. Tutisella! hadisələri və HTML atributlarını ayrı strukturlarda idarə edir.

### copyWith()

Mövcud bir `Attributes` obyektinin müəyyən xüsusiyyətlərini dəyişdirərək yeni bir obyekt yarada bilərsən.

```dart
final updatedAttributes = attributes.copyWith(
  placeholder: HtmlPlaceholder('Müəllif adı'),
  required: HtmlRequired.no,
);
```

Bu əməliyyat orijinal `attributes` obyektini dəyişdirmir.

## 5. Hadisələr nədir?

Veb tətbiqlərdə istifadəçi və ya brauzer tərəfindən həyata keçirilən müəyyən əməliyyatlara **event**, Azərbaycan dilində qarşılığı ilə **hadisə** deyilir.

Bir düyməyə kliklənməsi, klaviaturadan bir düyməyə basılması, səhifənin sürüşdürülməsi və ya bir formun göndərilməsi bu hala nümunə kimi göstərilə bilər.

Tutisella! daxilində hadisələri Dart funksiyaları ilə dinləyə bilərik.

Ən sadə nümunəni bir düymə üzərindən nəzərdən keçirək.

```dart
Block.button(
  text: 'Mənə kliklə',
  onClick: (details) {
    print('Düyməyə klikləndi.');
  },
)
```

İstifadəçi düyməyə hər kliklədikdə `onClick` parametrinə verdiyimiz funksiya işə düşür.

Eyni davranışı `Attributes` vasitəsilə də təyin edə bilərik.

```dart
Block.button(
  text: 'Mənə kliklə',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('Düyməyə klikləndi.');
    }),
  ),
)
```

`Attributes` vasitəsilə hadisə təyin etmək, müvafiq hadisə parametrini birbaşa təqdim etməyən Block metodlarında da qarşılıqlı əlaqə yaratmağa imkan verir.

Məsələn, bir paraqrafın üzərinə klikləndiyini aşkarlaya bilərik.

```dart
Block.p(
  'Bu mətnə kliklə.',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('Paraqrafa klikləndi.');
    }),
  ),
)
```

İstifadəçi əməliyyatı yerinə yetirəcək komponent dizayn edirsənsə, klaviatura əlçatanlığı baxımından `Block.button` kimi məqsədinə uyğun HTML elementlərinə üstünlük verməlisən.

## 6. EventDetails sinfi

Tutisella! daxilində hadisə funksiyalarının əsas növü aşağıdakı şəkildə təyin edilmişdir.

```dart
typedef EventCallback = void Function(EventDetails details);
```

Bir hadisə baş verdikdə Tutisella! müvafiq funksiyaya bir `EventDetails` obyekti göndərir.

Bu obyekt hadisənin növü, baş verdiyi element, siçan koordinatları və klaviatura məlumatları kimi müxtəlif verilənlərə çıxış əldə etməyə imkan verir.

```dart
Block.button(
  id: 'save-button',
  text: 'Yadda saxla',
  onClick: (details) {
    print(details.type);
    print(details.id);
    print(details.clientX);
    print(details.clientY);
  },
)
```

Mümkün çıxış aşağıdakı kimidir.

```text
click
save-button
425
280
```

### Tez-tez istifadə olunan EventDetails xüsusiyyətləri

| Xüsusiyyət | İzah |
|---|---|
| `type` | Baş verən hadisənin növü. |
| `id` | Hadisə dinləyicisinin bağlı olduğu elementin identifikatoru. |
| `target` | Hadisənin başladığı hədəf. |
| `currentTarget` | Hadisə dinləyicisinin bağlı olduğu hədəf. |
| `value` | Hədəf daxiletmə sahəsinin cari dəyəri. |
| `checked` | Hədəf elementin işarələnmə vəziyyəti. |
| `key` | Klaviaturada basılan düymənin dəyəri. |
| `code` | Klaviaturadakı fiziki düymənin kodu. |
| `clientX` | Görünüş sahəsinə görə üfüqi koordinat. |
| `clientY` | Görünüş sahəsinə görə şaquli koordinat. |
| `pageX` | Sənədə görə üfüqi koordinat. |
| `pageY` | Sənədə görə şaquli koordinat. |
| `button` | Müvafiq siçan düyməsi. |
| `ctrlKey` | Ctrl düyməsinin basılı olma vəziyyəti. |
| `shiftKey` | Shift düyməsinin basılı olma vəziyyəti. |
| `altKey` | Alt düyməsinin basılı olma vəziyyəti. |
| `timeStamp` | Hadisənin baş verdiyi vaxt məlumatı. |

Hər hadisə bütün xüsusiyyətləri təqdim etmir. Məsələn, bir klaviatura hadisəsində siçan koordinatları olmaya bilər. Bu səbəbdən bir çox xüsusiyyət nullable olaraq təyin edilmişdir.

[Mənbə kodunu nəzərdən keçir | EventDetails və EventCallback](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/event_details.dart)

## 7. Target və CurrentTarget arasındakı fərq

İç-içə yerləşmiş Block strukturlarında `target` və `currentTarget` anlayışlarını düzgün başa düşmək vacibdir.

Aşağıdakı nümunəni nəzərdən keçirək.

```dart
Block.button(
  id: 'save-button',
  contents: [
    Block.span(
      'Yadda saxla',
      id: 'save-text',
    ),
  ],
  onClick: (details) {
    print(details.target.id);
    print(details.currentTarget.id);
  },
)
```

Bu nümunədə bir düymənin daxilində bir `span` elementi yerləşir.

```text
button (save-button)
└── span (save-text)
```

İstifadəçi birbaşa yazının üzərinə kliklədikdə aşağıdakı çıxış əldə edilir.

```text
save-text
save-button
```

Çünki hadisə `span` elementində başlamış və üst element olan `button` üzərindəki hadisə dinləyicisinə çatmışdır.

| Xüsusiyyət | Dəyər |
|---|---|
| `details.target.id` | `save-text` |
| `details.currentTarget.id` | `save-button` |
| `details.id` | `save-button` |

Bir hadisənin başladığı elementdən üst elementlərinə doğru yayılmasına **Event Bubbling** deyilir.

### Hədəf elementin xüsusiyyətlərini oxumaq

`target` və `currentTarget`, `EventTargetDetails` növündə obyektlərdir.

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

Hazır qarşılığı olmayan brauzer xüsusiyyətlərini `get<T>()` metodu ilə də oxuya bilərsən.

```dart
final title = details.currentTarget.get<String>('title');
```

Xüsusi məlumat atributlarına da çıxış əldə etmək mümkündür.

```dart
final bookId = details.currentTarget.get<String>(
  'dataset.bookId',
);
```

Bu ifadə HTML daxilindəki `data-book-id` atributunun dəyərini oxuyur.

[MDN | Event.currentTarget](https://developer.mozilla.org/en-US/docs/Web/API/Event/currentTarget)

## 8. Siçan hadisələri

Siçan hadisələri istifadəçinin kursor hərəkətlərini və siçan düymələri ilə yerinə yetirdiyi əməliyyatları izləməyə imkan verir.

| Hadisə | Başvermə halı |
|---|---|
| `onClick` | Elementə klikləndikdə |
| `onMouseEnter` | Siçan elementin sahəsinə daxil olduqda |
| `onMouseLeave` | Siçan elementin sahəsindən çıxdıqda |
| `onMouseMove` | Siçan elementin üzərində hərəkət etdikdə |
| `onMouseDown` | Siçan düyməsinə basıldıqda |
| `onMouseUp` | Siçan düyməsi buraxıldıqda |
| `onMouseOver` | Siçan elementin və ya alt elementlərinin üzərinə gəldikdə |
| `onMouseOut` | Siçan müvafiq hədəfin sahəsindən çıxdıqda |
| `onWheel` | Siçan təkərciyi hərəkət etdirildikdə |

İndi siçan kursorunun bir düymənin üzərinə gəldiyini aşkarlayan bir nümunə yaradaq.

```dart
Page(
  path: '/',
  builder: (data) => [
    Block.button(
      text: 'Kitab təfərrüatları',
      attributes: Attributes(
        onMouseEnter: HtmlOnMouseEnter((details) {
          State('info').setText('Kitabın təfərrüatlarına bax.');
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

Siçan düymənin üzərinə gəldikdə izah göstərilir. Düymədən uzaqlaşdıqda isə izah silinir.

Burada `State` sinfindən istifadə edərək yalnız `info` identifikatoruna malik komponentin mətnini dəyişdirdik.

### MouseEnter və MouseOver arasındakı fərq

`mouseenter` hadisəsi bir elementin sərhədlərinə daxil olduqda baş verir və üst elementlərə doğru yayılmır.

`mouseover` hadisəsi isə yayıla bilər. Alt elementlər arasında keçid edilməsi üst elementdəki dinləyicinin yenidən işə düşməsinə səbəb ola bilər.

İç-içə komponentlərdən ibarət bir kartın üzərinə gəlindiyini aşkarlamaq istəyirsənsə, adətən `onMouseEnter` və `onMouseLeave` istifadə etmək daha uyğundur.

[MDN | MouseEnter və MouseOver müqayisəsi](https://developer.mozilla.org/en-US/docs/Web/API/Element/mouseenter_event)

## 9. Klaviatura hadisələri

Klaviatura hadisələrindən istifadə edərək istifadəçinin hansı düyməyə basdığını və köməkçi düymələrin basılı olub-olmadığını yoxlaya bilərsən.

```dart
Block.inputText(
  id: 'search',
  placeholder: 'Kitab axtar',
  attributes: Attributes(
    onKeyDown: HtmlOnKeyDown((details) {
      if (details.key == 'Enter') {
        final query = details.value;

        print('Axtarılacaq kitab: $query');
      }
    }),
  ),
)
```

İstifadəçi mətn sahəsində Enter düyməsinə basdıqda axtarış əməliyyatını başlada bilərik.

Birdən çox düymənin birlikdə istifadə olunmasını da yoxlaya bilərik.

```dart
onKeyDown: HtmlOnKeyDown((details) {
  if (details.ctrlKey == true &&
      details.key?.toLowerCase() == 's') {
    details.preventDefault();

    print('Yadda saxlama əməliyyatı başladıldı.');
  }
}),
```

Bu nümunədə istifadəçi Ctrl + S düymələrinə basdıqda dinləyiciyə çatan hadisənin standart davranışının qarşısı alınır və öz əməliyyatımız yerinə yetirilir.

| Xüsusiyyət | Vəzifəsi |
|---|---|
| `onKeyDown` | Bir düyməyə basıldıqda işləyir. |
| `onKeyUp` | Bir düymə buraxıldıqda işləyir. |
| `details.key` | Düymənin yaratdığı dəyəri verir. |
| `details.code` | Fiziki düymənin kodunu verir. |
| `details.repeat` | Düymənin basılı saxlanılması səbəbindən hadisənin təkrarlandığını bildirir. |

## 10. Form və daxiletmə hadisələri

İstifadəçidən məlumat aldığımız tətbiqlərdə ən tez-tez qarşılaşacağımız hadisələrdən bəziləri `onInput`, `onChange` və `onSubmit` hadisələridir.

### OnInput

Daxiletmə sahəsinin dəyəri istifadəçi tərəfindən dəyişdirildikdə işləyir.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'İstifadəçi adı',
  onInput: (details) {
    print(details.value);
  },
)
```

İstifadəçi ardıcıllıqla `D`, `a`, `r` və `t` simvollarını yazarsa, aşağıdakı çıxışlar əldə edilir.

```text
D
Da
Dar
Dart
```

Bu hadisə canlı axtarış, simvol sayğacı və ani yoxlama əməliyyatlarında istifadə oluna bilər.

### OnChange

Bir daxiletmə sahəsindəki dəyişiklik brauzer tərəfindən təsdiqləndikdə işləyir. Hadisənin başvermə vaxtı istifadə olunan HTML elementindən asılıdır.

```dart
Block.inputText(
  placeholder: 'E-poçt ünvanı',
  onChange: (details) {
    print('Yeni dəyər: ${details.value}');
  },
)
```

Mətn sahələrində adətən istifadəçi dəyəri dəyişdirdikdən sonra sahənin fokusunu itirməsi ilə baş verir.

### OnSubmit

Bir form göndərildikdə işləyir.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final username = State('username').getValue();

    print('İstifadəçi adı: $username');
  },
  contents: [
    Block.formLabel(
      'İstifadəçi adı',
      forId: 'username',
    ),
    Block.inputText(
      id: 'username',
      isRequired: true,
    ),
    Block.submit('Göndər'),
  ],
)
```

`preventDefault()` istifadə edərək brauzerin standart form göndərmə davranışının qarşısını aldıq. Beləliklə, form məlumatlarını Dart kodlarımız daxilində emal edə bilərik.

## 11. Hadisələrin davranışlarını idarə etmək

`EventDetails` sinfi hadisələrin standart davranışlarını və yayılma formalarını idarə edə bilmək üçün üç mühüm metod təqdim edir.

### preventDefault()

Ləğv edilə bilən bir hadisənin brauzer tərəfindən yerinə yetiriləcək standart davranışının qarşısını alır.

```dart
details.preventDefault();
```

Məsələn, bir formun standart HTTP göndəriminin qarşısını almaq üçün istifadə oluna bilər.

### stopPropagation()

Hadisənin digər elementlərə yayılmasını dayandırır.

```dart
Block(
  tag: 'div',
  onClick: (details) {
    print('Xarici sahəyə klikləndi.');
  },
  contents: [
    Block.button(
      text: 'Sil',
      onClick: (details) {
        details.stopPropagation();

        print('Silmə düyməsinə klikləndi.');
      },
    ),
  ],
)
```

İstifadəçi silmə düyməsinə kliklədikdə yalnız aşağıdakı mesaj göstərilir.

```text
Silmə düyməsinə klikləndi.
```

`stopPropagation()` istifadə edilməsəydi, klikləmə hadisəsi üst elementdəki dinləyiciyə də çatacaqdı.

### stopImmediatePropagation()

Hadisənin yayılmasını dayandırır və eyni hədəf üzərində hələ işə düşməmiş digər hadisə dinləyicilərinin işləməsinin qarşısını alır.

```dart
details.stopImmediatePropagation();
```

| Metod | Standart davranışın qarşısını alır | Yayılmanı dayandırır |
|---|---|---|
| `preventDefault()` | Bəli, hadisə ləğv edilə bilirsə | Xeyr |
| `stopPropagation()` | Xeyr | Bəli |
| `stopImmediatePropagation()` | Xeyr | Bəli |

Daha ətraflı məlumat üçün müvafiq brauzer sənədlərini nəzərdən keçirə bilərsən.

- [MDN | preventDefault](https://developer.mozilla.org/en-US/docs/Web/API/Event/preventDefault)
- [MDN | stopPropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopPropagation)
- [MDN | stopImmediatePropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopImmediatePropagation)

## 12. İş zamanı atributları dəyişdirmək

Bir Block yaradıldıqdan sonra atributlarını oxumaq və ya dəyişdirmək üçün `State` sinfindən yararlana bilərsən.

Əvvəlcə bir düymə təyin edək.

```dart
Block.button(
  id: 'save-button',
  text: 'Yadda saxla',
  disabled: true,
)
```

### Mövcud atributları oxumaq

```dart
final attributes = State('save-button').getAttributes();

print(attributes);
```

Müəyyən bir atributun olub-olmadığını yoxlaya bilərik.

```dart
final isDisabled = State('save-button')
    .getAttributes()
    .containsKey('disabled');

print(isDisabled);
```

HTML daxilində `disabled` kimi məntiqi atributların mövcudluğu müvafiq xüsusiyyətin aktiv olduğunu göstərir.

Bu səbəbdən `disabled` atributunu yoxlayarkən atributun mövcud olub-olmadığını araşdırmaq uyğundur.

### Atributları yeniləmək

```dart
State('save-button').setAttributes(
  Attributes(
    disabled: .no,
    title: HtmlTitle('Artıq yadda saxlaya bilərsən.'),
  ),
);
```

Düymənin aktivlik vəziyyətini dəyişdirmək üçün daha qısa bir üsul da mövcuddur.

```dart
State('save-button').setEnabled(true);
```

### Hadisələri yeniləmək

Bir Block üzərində olan hadisə dinləyicilərini iş zamanı dəyişdirə bilərsən.

```dart
State('save-button').setEvents({
  'click': (details) {
    print('Yeni klikləmə əməliyyatı işə salındı.');
  },
  'mouseenter': (details) {
    print('Siçan düymənin üzərindədir.');
  },
});
```

`setEvents()` mövcud hadisə dəstini verilən yeni hadisə dəsti ilə əvəz edir.

Bütün hadisə dinləyicilərini silmək üçün boş bir kolleksiya göndərə bilərsən.

```dart
State('save-button').setEvents({});
```

Bu əməliyyatlarda istifadə olunan `State` metodları brauzerdəki elementlərlə işləyir. Ona görə də müvafiq Block-un yaradılmış və əlçatan vəziyyətdə olması lazımdır.

[Mənbə kodunu nəzərdən keçir | State əməliyyatları](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)

## 13. Tətbiqi nümunə: Sevimli düyməsi

İndi öyrəndiyimiz xüsusiyyətləri bir araya gətirərək bir kitabın sevimli vəziyyətini dəyişdirə biləcəyimiz bir interfeys yaradaq.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Çalıkuşu'),

      Block.button(
        id: 'favorite',
        text: 'Sevimli',
        attributes: Attributes(
          ariaPressed: .falseValue,

          dataAttributes: {
            'book-id': HtmlDataValue.text('42'),
          },

          onMouseEnter: HtmlOnMouseEnter((details) {
            State('hint').setText(
              'Sevimli vəziyyətini dəyişdirmək üçün kliklə.',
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
                  ? 'Sevimlilərdən çıxarıldı.'
                  : 'Sevimlilərə əlavə edildi.',
            );
          }),
        ),
      ),

      Block.p('', id: 'hint'),

      Block.p(
        'Hələ seçilməyib.',
        id: 'result',
      ),
    ],
  ),
];
```

Bu tətbiqdə yerinə yetirdiyimiz əməliyyatları nəzərdən keçirək.

1. `dataAttributes` ilə düyməyə bir kitab nömrəsi bağladıq.
2. `ariaPressed` ilə düymənin başlanğıc vəziyyətini müəyyən etdik.
3. `onMouseEnter` ilə siçan kursorunun düymənin üzərinə gəldiyini aşkarladıq.
4. `onMouseLeave` ilə izah mətnini sildik.
5. `onClick` ilə istifadəçinin klikləmə əməliyyatını tutduq.
6. `getAttributes()` ilə mövcud sevimli vəziyyətini oxuduq.
7. `setAttributes()` ilə düymənin vəziyyətini dəyişdirdik.
8. `setText()` ilə əməliyyatın nəticəsini istifadəçiyə bildirdik.

`aria-pressed` atributu açılıb-bağlana bilən düymələrin vəziyyətini köməkçi texnologiyalara bildirmək üçün istifadə olunur.

Bu nümunədə sevimli məlumatı yalnız mövcud interfeys üzərində saxlanılır. Məlumatın qalıcı olmasını istəyirsənsə, bir saxlama sistemi və ya server xidməti istifadə etməlisən.

[MDN | aria-pressed atributu](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-pressed)

## 14. Hadisələr arxa planda necə işləyir?

Tutisella! daxilində təyin etdiyimiz Dart funksiyalarının HTML sənədinə necə ötürüldüyünü maraqlandıra bilər.

Aşağıdakı Block-u nəzərdən keçirək.

```dart
Block.button(
  id: 'example',
  text: 'Kliklə',
  onClick: (details) {
    print('Klikləndi.');
  },
)
```

Server bu komponenti HTML formatına çevirdikdə aşağıdakına bənzər bir çıxış yaradır.

```html
<button
  id="example"
  type="button"
  data-tutisella-id="0"
>
  Kliklə
</button>
```

HTML daxilində bir `onclick` atributunun olmadığını fərq edə bilərsən.

Tutisella! hadisə funksiyalarını HTML atributlarından ayrı bir kolleksiyada saxlayır.

`Attributes` sinfində olan `events` xüsusiyyəti əsasən aşağıdakı məntiqlə işləyir.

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

Müştəri tərəfindəki JavaScript işə salındıqda Tutisella!, Block ağacını qiymətləndirərək müvafiq HTML elementlərini tapır və hadisə dinləyicilərini brauzerin `addEventListener()` mexanizmi ilə bağlayır.

Bu prosesi sadələşdirərək aşağıdakı şəkildə göstərə bilərik.

```text
Attributes
    │
    ├── toMap()
    │     └── HTML atributları
    │
    └── events
          └── Dart hadisə funksiyaları
                    │
                    ▼
            Müştəri işə salınır
                    │
                    ▼
          data-tutisella-id ilə
          HTML elementi tapılır
                    │
                    ▼
            addEventListener()
                    │
                    ▼
             İstifadəçi əməliyyatı
                    │
                    ▼
          EventDetails yaradılır
                    │
                    ▼
          Dart funksiyası işləyir
```

İnterfeys yenidən qiymətləndirildikdə Tutisella! mövcud hadisə əlaqələrini də yoxlayır. İstifadə olunmağa davam edən dinləyicilərin funksiyalarını yeniləyir və artıq istifadə olunmayan əlaqələri silir.

Bu mexanizm interfeys yeniləmələri zamanı eyni hadisənin lazımsız yerə birdən çox dəfə bağlanmasının qarşısını alır.

- [Mənbə kodunu nəzərdən keçir | HTML atributlarının yaradılması](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/html_attribute_value.dart)
- [Mənbə kodunu nəzərdən keçir | Hadisə kolleksiyasının yaradılması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/attributes/attributes.dart#L1016-L1131)
- [Mənbə kodunu nəzərdən keçir | Hadisələrin HTML elementlərinə bağlanması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/state/reactive_web.dart#L168-L297)

## Xülasə

Tutisella! daxilində bir komponentin strukturu, görünüşü, atributları və istifadəçi qarşılıqlı əlaqələri bir-biri ilə əlaqəli fərqli siniflər vasitəsilə idarə olunur.

| Sinif | Məsuliyyət |
|---|---|
| `Block` | Komponentin strukturu və məzmunu |
| `Decoration` | Komponentin CSS xüsusiyyətləri |
| `Attributes` | HTML atributları və hadisə təyinatları |
| `EventDetails` | Baş verən hadisəyə aid məlumatlar |
| `EventTargetDetails` | Hadisə ilə əlaqəli hədəfin xüsusiyyətləri |
| `State` | İş zamanı komponentin oxunması və yenilənməsi |

Bu strukturları birlikdə istifadə edərək istifadəçi qarşılıqlı əlaqələrinə cavab verən, öz vəziyyətini yeniləyə bilən və brauzer xüsusiyyətlərindən yararlanan komponentlər hazırlaya bilərsən.

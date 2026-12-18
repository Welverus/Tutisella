# Attributes ve Olaylar

Bir web sayfasında bulunan bileşenlerin görünümünü `Decoration` sınıfıyla yönetebiliriz. Ancak bir bileşenin kullanıcıyla nasıl etkileşime gireceğini, hangi HTML niteliklerine sahip olacağını ve belirli durumlarda hangi işlemleri gerçekleştireceğini de tanımlamamız gerekir.

Örneğin bir butona tıklandığında işlem gerçekleştirmek, bir metin alanına yazılan değeri okumak veya fare imlecinin bir bileşenin üzerine geldiğini algılamak isteyebiliriz.

Tutisella! içerisinde bu işlemleri `Attributes` sınıfı ve olay fonksiyonları aracılığıyla gerçekleştirebiliriz.

## 1. Attributes nedir?

HTML içerisinde bir elemana ek bilgiler ve davranışlar kazandıran özelliklere **attribute**, Türkçe karşılığıyla **nitelik** adı verilir.

Aşağıdaki HTML kodunu inceleyelim.

```html
<input
  type="text"
  placeholder="Kitap adı"
  required
  maxlength="100"
>
```

Bu örnekte `input` elemanına dört farklı nitelik tanımlanmıştır.

| Nitelik | Görevi |
|---|---|
| `type` | Giriş alanının türünü belirler. |
| `placeholder` | Alan boşken gösterilecek açıklamayı belirler. |
| `required` | Alanın doldurulmasını zorunlu hâle getirir. |
| `maxlength` | Girilebilecek maksimum karakter sayısını sınırlar. |

Tutisella! içerisinde aynı yapıyı aşağıdaki şekilde oluşturabiliriz.

```dart
Block.inputText(
  attributes: Attributes(
    placeholder: HtmlPlaceholder('Kitap adı'),
    required: HtmlRequired.yes,
    maxLength: HtmlMaxLength(100),
  ),
)
```

Tutisella!, HTML niteliklerini Dart sınıfları üzerinden temsil eder. Böylece geliştirme ortamının otomatik tamamlama ve tür denetimi özelliklerinden yararlanabilirsin.

> Tutisella! kaynak kodunda `Attributes` sınıfı için `Attributes` adında bir tür takma adı da tanımlanmıştır. Her iki sınıf adını kullanabilirsin. Ancak Block üzerinde bulunan parametrenin adı `attributes` şeklindedir.

```dart
typedef Attributes = Attributes;
```

[Kaynak kodu incele | Attributes sınıfı](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/attributes.dart)

## 2. Niteliklerin tanımlanması

Tutisella! içerisinde birçok HTML niteliğinin kendisine ait bir Dart sınıfı bulunmaktadır.

| HTML niteliği | Tutisella! karşılığı |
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

Örneğin bir butona açıklama ekleyelim ve butonu devre dışı bırakalım.

```dart
Block.button(
  text: 'Kaydet',
  attributes: Attributes(
    title: HtmlTitle('Değişiklikleri kaydet'),
    disabled: HtmlDisabled.yes,
    ariaLabel: HtmlAriaLabel('Kaydet'),
  ),
)
```

Bazı nitelikler önceden tanımlanmış değerler sunar.

```dart
HtmlDisabled.yes
HtmlDisabled.no

HtmlRequired.yes
HtmlRequired.no
```

Dart'ın bağlama dayalı kısa yazım özelliğini kullanarak bu ifadeleri sadeleştirebilirsin.

```dart
Block.button(
  text: 'Kaydet',
  attributes: Attributes(
    disabled: .yes,
    required: .no,
  ),
)
```

Bir niteliğin ilgili HTML elemanı tarafından desteklenip desteklenmediğine dikkat etmelisin. Örneğin `required` niteliği bir metin giriş alanında anlamlıyken normal bir butonda işlevsel değildir.

### Hazır Block parametreleri

Bazı hazır Block metotları sık kullanılan HTML niteliklerini doğrudan parametre olarak sunar.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Kullanıcı adı',
  maxLength: 30,
  isRequired: true,
)
```

Bu kullanımın arka planında da ilgili nitelikler oluşturularak Block nesnesine aktarılır.

[Kaynak kodu incele | Block oluşturma mekanizması](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

[Tüm HTML niteliklerini incele](https://github.com/Welverus/Tutisella/tree/main/lib/src/attributes)

## 3. Raw ile özel nitelikler tanımlamak

Hazır bir sınıfı bulunmayan veya doğrudan tanımlamak istediğin HTML nitelikleri için `raw` parametresini kullanabilirsin.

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

Oluşturulan HTML belgesinde ilgili eleman temel olarak aşağıdaki niteliklere sahip olacaktır.

```html
<article
  data-book-id="42"
  data-category="roman"
  data-price="150"
>
  Çalıkuşu
</article>
```

`raw` parametresi `Map<String, Object?>` türünde bir değer kabul eder.

Desteklenen temel değer türleri şunlardır.

- `String`
- `num`
- `bool`
- `null`

Aynı nitelik hem türü belirlenmiş bir parametreyle hem de `raw` içerisinde tanımlanırsa `Attributes.toMap()` oluşturulurken `raw` içerisindeki değer öncelikli olur.

### DataAttributes

HTML'in `data-*` nitelikleri, bir elemana uygulamaya özgü ek bilgiler iliştirmemizi sağlar.

Tutisella! bu amaçla özel bir `dataAttributes` parametresi sunar.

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

Bu tanımlama sonucunda aşağıdaki HTML nitelikleri oluşturulur.

```html
data-book-id="42"
data-price="150"
data-available="true"
```

`data-*` niteliklerinin kullanıcı tarafından görüntülenebileceğini unutma. Bu alanlarda parola, API anahtarı veya diğer hassas bilgileri saklamamalısın.

[MDN | HTML dataset özelliği](https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/dataset)

## 4. Nitelikleri incelemek ve test etmek

`Attributes` sınıfı, oluşturduğun nitelikleri farklı veri biçimlerinde inceleyebilmeni sağlayan metotlar sunar.

```dart
final attributes = Attributes(
  placeholder: HtmlPlaceholder('Kitap adı'),
  required: HtmlRequired.yes,
  raw: {
    'data-source': 'catalog',
  },
);
```

### toMap()

Nitelikleri bir Dart koleksiyonuna dönüştürür.

```dart
final values = attributes.toMap();

print(values['placeholder']);
print(values['required']);
print(values.containsKey('data-source'));
```

Çıktı:

```text
Kitap adı
true
true
```

Bu yöntemle bir niteliğin tanımlanıp tanımlanmadığını ve hangi değere sahip olduğunu kontrol edebilirsin.

### toHTML()

Nitelikleri HTML içerisinde kullanılabilecek bir metne dönüştürür.

```dart
print(attributes.toHTML());
```

Çıktı:

```html
placeholder="Kitap adı" required data-source="catalog"
```

### toJson()

Nitelikleri JSON biçiminde bir `String` değerine dönüştürür.

```dart
print(attributes.toJson());
```

```json
{
  "placeholder": "Kitap adı",
  "required": true,
  "data-source": "catalog"
}
```

Olay fonksiyonları bu dönüşümlere dahil edilmez. Tutisella! olayları ve HTML niteliklerini ayrı yapılarda yönetir.

### copyWith()

Mevcut bir `Attributes` nesnesinin belirli özelliklerini değiştirerek yeni bir nesne oluşturabilirsin.

```dart
final updatedAttributes = attributes.copyWith(
  placeholder: HtmlPlaceholder('Yazar adı'),
  required: HtmlRequired.no,
);
```

Bu işlem orijinal `attributes` nesnesini değiştirmez.

## 5. Olaylar nedir?

Web uygulamalarında kullanıcı veya tarayıcı tarafından gerçekleştirilen belirli işlemlere **event**, Türkçe karşılığıyla **olay** adı verilir.

Bir butona tıklanması, klavyeden bir tuşa basılması, sayfanın kaydırılması veya bir formun gönderilmesi bu duruma örnek olarak gösterilebilir.

Tutisella! içerisinde olayları Dart fonksiyonlarıyla dinleyebiliriz.

En basit örneği bir buton üzerinden inceleyelim.

```dart
Block.button(
  text: 'Bana tıkla',
  onClick: (details) {
    print('Butona tıklandı.');
  },
)
```

Kullanıcı butona her tıkladığında `onClick` parametresine verdiğimiz fonksiyon çalıştırılır.

Aynı davranışı `Attributes` üzerinden de tanımlayabiliriz.

```dart
Block.button(
  text: 'Bana tıkla',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('Butona tıklandı.');
    }),
  ),
)
```

`Attributes` üzerinden olay tanımlamak, ilgili olay parametresini doğrudan sunmayan Block metotlarında da etkileşim oluşturabilmemizi sağlar.

Örneğin bir paragrafın üzerine tıklandığını algılayabiliriz.

```dart
Block.p(
  'Bu metne tıkla.',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('Paragrafa tıklandı.');
    }),
  ),
)
```

Bir kullanıcı işlemi gerçekleştirecek bileşen tasarlıyorsan klavye erişilebilirliği açısından `Block.button` gibi amacına uygun HTML elemanlarını tercih etmelisin.

## 6. EventDetails sınıfı

Tutisella! içerisinde olay fonksiyonlarının temel türü aşağıdaki şekilde tanımlanmıştır.

```dart
typedef EventCallback = void Function(EventDetails details);
```

Bir olay gerçekleştiğinde Tutisella! ilgili fonksiyona bir `EventDetails` nesnesi gönderir.

Bu nesne olayın türü, gerçekleştiği eleman, fare koordinatları ve klavye bilgileri gibi çeşitli verilere erişmemizi sağlar.

```dart
Block.button(
  id: 'save-button',
  text: 'Kaydet',
  onClick: (details) {
    print(details.type);
    print(details.id);
    print(details.clientX);
    print(details.clientY);
  },
)
```

Olası bir çıktı aşağıdaki gibidir.

```text
click
save-button
425
280
```

### Sık kullanılan EventDetails özellikleri

| Özellik | Açıklama |
|---|---|
| `type` | Gerçekleşen olayın türü. |
| `id` | Olay dinleyicisinin bağlı olduğu elemanın kimliği. |
| `target` | Olayın başladığı hedef. |
| `currentTarget` | Olay dinleyicisinin bağlı olduğu hedef. |
| `value` | Hedef giriş alanının güncel değeri. |
| `checked` | Hedef elemanın işaretlenme durumu. |
| `key` | Klavyede basılan tuşun değeri. |
| `code` | Klavyedeki fiziksel tuşun kodu. |
| `clientX` | Görüntüleme alanına göre yatay koordinat. |
| `clientY` | Görüntüleme alanına göre dikey koordinat. |
| `pageX` | Belgeye göre yatay koordinat. |
| `pageY` | Belgeye göre dikey koordinat. |
| `button` | İlgili fare düğmesi. |
| `ctrlKey` | Ctrl tuşunun basılı olma durumu. |
| `shiftKey` | Shift tuşunun basılı olma durumu. |
| `altKey` | Alt tuşunun basılı olma durumu. |
| `timeStamp` | Olayın gerçekleştiği zaman bilgisi. |

Her olay bütün özellikleri sağlamaz. Örneğin bir klavye olayında fare koordinatları bulunmayabilir. Bu nedenle birçok özellik nullable olarak tanımlanmıştır.

[Kaynak kodu incele | EventDetails ve EventCallback](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/event_details.dart)

## 7. Target ve CurrentTarget arasındaki fark

İç içe geçmiş Block yapılarında `target` ve `currentTarget` kavramlarını doğru anlamak önemlidir.

Aşağıdaki örneği inceleyelim.

```dart
Block.button(
  id: 'save-button',
  contents: [
    Block.span(
      'Kaydet',
      id: 'save-text',
    ),
  ],
  onClick: (details) {
    print(details.target.id);
    print(details.currentTarget.id);
  },
)
```

Bu örnekte bir butonun içerisinde bir `span` elemanı bulunmaktadır.

```text
button (save-button)
└── span (save-text)
```

Kullanıcı doğrudan yazının üzerine tıkladığında aşağıdaki çıktı elde edilir.

```text
save-text
save-button
```

Çünkü olay `span` elemanında başlamış ve üst eleman olan `button` üzerinde bulunan olay dinleyicisine ulaşmıştır.

| Özellik | Değer |
|---|---|
| `details.target.id` | `save-text` |
| `details.currentTarget.id` | `save-button` |
| `details.id` | `save-button` |

Bir olayın başladığı elemandan üst elemanlarına doğru yayılmasına **Event Bubbling** adı verilir.

### Hedef elemanın özelliklerini okumak

`target` ve `currentTarget`, `EventTargetDetails` türünde nesnelerdir.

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

Hazır bir karşılığı bulunmayan tarayıcı özelliklerini `get<T>()` metoduyla da okuyabilirsin.

```dart
final title = details.currentTarget.get<String>('title');
```

Özel veri niteliklerine erişmek de mümkündür.

```dart
final bookId = details.currentTarget.get<String>(
  'dataset.bookId',
);
```

Bu ifade HTML içerisindeki `data-book-id` niteliğinin değerini okur.

[MDN | Event.currentTarget](https://developer.mozilla.org/en-US/docs/Web/API/Event/currentTarget)

## 8. Fare olayları

Fare olayları, kullanıcının imleç hareketlerini ve fare düğmeleriyle gerçekleştirdiği işlemleri takip etmemizi sağlar.

| Olay | Gerçekleşme durumu |
|---|---|
| `onClick` | Elemana tıklandığında |
| `onMouseEnter` | Fare elemanın alanına girdiğinde |
| `onMouseLeave` | Fare elemanın alanından ayrıldığında |
| `onMouseMove` | Fare elemanın üzerinde hareket ettiğinde |
| `onMouseDown` | Fare düğmesine basıldığında |
| `onMouseUp` | Fare düğmesi bırakıldığında |
| `onMouseOver` | Fare elemanın veya alt elemanlarının üzerine geldiğinde |
| `onMouseOut` | Fare ilgili hedefin alanından ayrıldığında |
| `onWheel` | Fare tekerleği hareket ettirildiğinde |

Şimdi fare imlecinin bir butonun üzerine geldiğini algılayan bir örnek oluşturalım.

```dart
Page(
  path: '/',
  builder: (data) => [
    Block.button(
      text: 'Kitap detayları',
      attributes: Attributes(
        onMouseEnter: HtmlOnMouseEnter((details) {
          State('info').setText('Kitabın detaylarını görüntüle.');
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

Fare butonun üzerine geldiğinde açıklama görüntülenir. Butondan ayrıldığında ise açıklama kaldırılır.

Burada `State` sınıfını kullanarak yalnızca `info` kimliğine sahip bileşenin metnini değiştirdik.

### MouseEnter ve MouseOver arasındaki fark

`mouseenter` olayı bir elemanın sınırlarına giriş yapıldığında gerçekleşir ve üst elemanlara doğru yayılmaz.

`mouseover` olayı ise yayılabilir. Alt elemanlar arasında geçiş yapılması, üst elemandaki dinleyicinin yeniden çalışmasına neden olabilir.

İç içe bileşenlerden oluşan bir kartın üzerine gelindiğini algılamak istiyorsan genellikle `onMouseEnter` ve `onMouseLeave` kullanmak daha uygundur.

[MDN | MouseEnter ve MouseOver karşılaştırması](https://developer.mozilla.org/en-US/docs/Web/API/Element/mouseenter_event)

## 9. Klavye olayları

Klavye olaylarını kullanarak kullanıcının hangi tuşa bastığını ve yardımcı tuşların basılı olup olmadığını kontrol edebilirsin.

```dart
Block.inputText(
  id: 'search',
  placeholder: 'Kitap ara',
  attributes: Attributes(
    onKeyDown: HtmlOnKeyDown((details) {
      if (details.key == 'Enter') {
        final query = details.value;

        print('Aranacak kitap: $query');
      }
    }),
  ),
)
```

Kullanıcı metin alanında Enter tuşuna bastığında arama işlemini başlatabiliriz.

Birden fazla tuşun birlikte kullanılmasını da kontrol edebiliriz.

```dart
onKeyDown: HtmlOnKeyDown((details) {
  if (details.ctrlKey == true &&
      details.key?.toLowerCase() == 's') {
    details.preventDefault();

    print('Kaydetme işlemi başlatıldı.');
  }
}),
```

Bu örnekte kullanıcı Ctrl + S tuşlarına bastığında dinleyiciye ulaşan olayın varsayılan davranışı engellenir ve kendi işlemimiz gerçekleştirilir.

| Özellik | Görevi |
|---|---|
| `onKeyDown` | Bir tuşa basıldığında çalışır. |
| `onKeyUp` | Bir tuş bırakıldığında çalışır. |
| `details.key` | Tuşun ürettiği değeri verir. |
| `details.code` | Fiziksel tuşun kodunu verir. |
| `details.repeat` | Tuşun basılı tutulması nedeniyle olayın tekrarlandığını belirtir. |

## 10. Form ve giriş olayları

Kullanıcıdan veri aldığımız uygulamalarda en sık karşılaşacağımız olaylardan bazıları `onInput`, `onChange` ve `onSubmit` olaylarıdır.

### OnInput

Giriş alanının değeri kullanıcı tarafından değiştirildiğinde çalışır.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Kullanıcı adı',
  onInput: (details) {
    print(details.value);
  },
)
```

Kullanıcı sırasıyla `D`, `a`, `r` ve `t` karakterlerini yazarsa aşağıdaki çıktılar elde edilir.

```text
D
Da
Dar
Dart
```

Bu olay canlı arama, karakter sayacı ve anlık doğrulama işlemlerinde kullanılabilir.

### OnChange

Bir giriş alanındaki değişiklik tarayıcı tarafından kesinleştirildiğinde çalışır. Olayın gerçekleşme zamanı kullanılan HTML elemanına bağlıdır.

```dart
Block.inputText(
  placeholder: 'E-posta adresi',
  onChange: (details) {
    print('Yeni değer: ${details.value}');
  },
)
```

Metin alanlarında genellikle kullanıcı değeri değiştirdikten sonra alanın odağını kaybetmesiyle gerçekleşir.

### OnSubmit

Bir form gönderildiğinde çalışır.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final username = State('username').getValue();

    print('Kullanıcı adı: $username');
  },
  contents: [
    Block.formLabel(
      'Kullanıcı adı',
      forId: 'username',
    ),
    Block.inputText(
      id: 'username',
      isRequired: true,
    ),
    Block.submit('Gönder'),
  ],
)
```

`preventDefault()` kullanarak tarayıcının varsayılan form gönderme davranışını engelledik. Böylece form verilerini Dart kodlarımız içerisinde işleyebiliriz.

## 11. Olayların davranışlarını kontrol etmek

`EventDetails` sınıfı olayların varsayılan davranışlarını ve yayılma biçimlerini kontrol edebilmek için üç önemli metot sunar.

### preventDefault()

İptal edilebilir bir olayın tarayıcı tarafından gerçekleştirilecek varsayılan davranışını engeller.

```dart
details.preventDefault();
```

Örneğin bir formun standart HTTP gönderimini engellemek için kullanılabilir.

### stopPropagation()

Olayın diğer elemanlara yayılmasını durdurur.

```dart
Block(
  tag: 'div',
  onClick: (details) {
    print('Dış alan tıklandı.');
  },
  contents: [
    Block.button(
      text: 'Sil',
      onClick: (details) {
        details.stopPropagation();

        print('Silme butonu tıklandı.');
      },
    ),
  ],
)
```

Kullanıcı silme butonuna tıkladığında yalnızca aşağıdaki mesaj görüntülenir.

```text
Silme butonu tıklandı.
```

`stopPropagation()` kullanılmasaydı tıklama olayı üst elemandaki dinleyiciye de ulaşacaktı.

### stopImmediatePropagation()

Olayın yayılmasını durdurur ve aynı hedef üzerinde henüz çalıştırılmamış diğer olay dinleyicilerinin çalışmasını engeller.

```dart
details.stopImmediatePropagation();
```

| Metot | Varsayılan davranışı engeller | Yayılmayı durdurur |
|---|---|---|
| `preventDefault()` | Evet, olay iptal edilebiliyorsa | Hayır |
| `stopPropagation()` | Hayır | Evet |
| `stopImmediatePropagation()` | Hayır | Evet |

Daha ayrıntılı bilgi için ilgili tarayıcı dokümanlarını inceleyebilirsin.

- [MDN | preventDefault](https://developer.mozilla.org/en-US/docs/Web/API/Event/preventDefault)
- [MDN | stopPropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopPropagation)
- [MDN | stopImmediatePropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopImmediatePropagation)

## 12. Çalışma sırasında nitelikleri değiştirmek

Bir Block oluşturulduktan sonra niteliklerini okumak veya değiştirmek için `State` sınıfından yararlanabilirsin.

Öncelikle bir buton tanımlayalım.

```dart
Block.button(
  id: 'save-button',
  text: 'Kaydet',
  disabled: true,
)
```

### Mevcut nitelikleri okumak

```dart
final attributes = State('save-button').getAttributes();

print(attributes);
```

Belirli bir niteliğin bulunup bulunmadığını kontrol edebiliriz.

```dart
final isDisabled = State('save-button')
    .getAttributes()
    .containsKey('disabled');

print(isDisabled);
```

HTML içerisinde `disabled` gibi mantıksal niteliklerin varlığı, ilgili özelliğin etkin olduğunu gösterir.

Bu nedenle `disabled` niteliğini kontrol ederken niteliğin mevcut olup olmadığını incelemek uygundur.

### Nitelikleri güncellemek

```dart
State('save-button').setAttributes(
  Attributes(
    disabled: .no,
    title: HtmlTitle('Artık kaydedebilirsin.'),
  ),
);
```

Butonun etkinlik durumunu değiştirmek için daha kısa bir yöntem de bulunmaktadır.

```dart
State('save-button').setEnabled(true);
```

### Olayları güncellemek

Bir Block üzerinde bulunan olay dinleyicilerini çalışma sırasında değiştirebilirsin.

```dart
State('save-button').setEvents({
  'click': (details) {
    print('Yeni tıklama işlemi çalıştırıldı.');
  },
  'mouseenter': (details) {
    print('Fare butonun üzerinde.');
  },
});
```

`setEvents()` mevcut olay kümesini verilen yeni olay kümesiyle değiştirir.

Bütün olay dinleyicilerini kaldırmak için boş bir koleksiyon gönderebilirsin.

```dart
State('save-button').setEvents({});
```

Bu işlemlerde kullanılan `State` metotları tarayıcıdaki elemanlarla çalışır. Dolayısıyla ilgili Block'un oluşturulmuş ve erişilebilir durumda olması gerekir.

[Kaynak kodu incele | State işlemleri](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)

## 13. Uygulamalı örnek: Favori butonu

Şimdi öğrendiğimiz özellikleri bir araya getirerek bir kitabın favori durumunu değiştirebileceğimiz bir arayüz oluşturalım.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Çalıkuşu'),

      Block.button(
        id: 'favorite',
        text: 'Favori',
        attributes: Attributes(
          ariaPressed: .falseValue,

          dataAttributes: {
            'book-id': HtmlDataValue.text('42'),
          },

          onMouseEnter: HtmlOnMouseEnter((details) {
            State('hint').setText(
              'Favori durumunu değiştirmek için tıkla.',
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
                  ? 'Favorilerden çıkarıldı.'
                  : 'Favorilere eklendi.',
            );
          }),
        ),
      ),

      Block.p('', id: 'hint'),

      Block.p(
        'Henüz seçilmedi.',
        id: 'result',
      ),
    ],
  ),
];
```

Bu uygulamada gerçekleştirdiğimiz işlemleri inceleyelim.

1. `dataAttributes` ile butona bir kitap numarası iliştirdik.
2. `ariaPressed` ile butonun başlangıç durumunu belirledik.
3. `onMouseEnter` ile fare imlecinin butonun üzerine geldiğini algıladık.
4. `onMouseLeave` ile açıklama metnini kaldırdık.
5. `onClick` ile kullanıcının tıklama işlemini yakaladık.
6. `getAttributes()` ile mevcut favori durumunu okuduk.
7. `setAttributes()` ile butonun durumunu değiştirdik.
8. `setText()` ile işlem sonucunu kullanıcıya bildirdik.

`aria-pressed` niteliği, açılıp kapatılabilen butonların durumunu yardımcı teknolojilere bildirmek için kullanılır.

Bu örnekte favori bilgisi yalnızca mevcut arayüz üzerinde tutulmaktadır. Bilginin kalıcı olmasını istiyorsan bir depolama sistemi veya sunucu servisi kullanmalısın.

[MDN | aria-pressed niteliği](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-pressed)

## 14. Olaylar arka planda nasıl çalışıyor?

Tutisella! içerisinde tanımladığımız Dart fonksiyonlarının HTML belgesine nasıl aktarıldığını merak ediyor olabilirsin.

Aşağıdaki Block'u inceleyelim.

```dart
Block.button(
  id: 'example',
  text: 'Tıkla',
  onClick: (details) {
    print('Tıklandı.');
  },
)
```

Sunucu bu bileşeni HTML biçimine dönüştürdüğünde aşağıdakine benzer bir çıktı oluşturur.

```html
<button
  id="example"
  type="button"
  data-tutisella-id="0"
>
  Tıkla
</button>
```

HTML içerisinde bir `onclick` niteliği bulunmadığını fark edebilirsin.

Tutisella! olay fonksiyonlarını HTML niteliklerinden ayrı bir koleksiyonda saklar.

`Attributes` sınıfında bulunan `events` özelliği temel olarak aşağıdaki mantıkla çalışır.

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

İstemci tarafındaki JavaScript çalıştırıldığında Tutisella!, Block ağacını değerlendirerek ilgili HTML elemanlarını bulur ve olay dinleyicilerini tarayıcının `addEventListener()` mekanizmasıyla bağlar.

Bu süreci sadeleştirerek aşağıdaki şekilde gösterebiliriz.

```text
Attributes
    │
    ├── toMap()
    │     └── HTML nitelikleri
    │
    └── events
          └── Dart olay fonksiyonları
                    │
                    ▼
            İstemci başlatılır
                    │
                    ▼
          data-tutisella-id ile
          HTML elemanı bulunur
                    │
                    ▼
            addEventListener()
                    │
                    ▼
             Kullanıcı işlemi
                    │
                    ▼
          EventDetails oluşturulur
                    │
                    ▼
          Dart fonksiyonu çalışır
```

Arayüz yeniden değerlendirildiğinde Tutisella! mevcut olay bağlantılarını da kontrol eder. Kullanılmaya devam eden dinleyicilerin fonksiyonlarını günceller ve artık kullanılmayan bağlantıları kaldırır.

Bu mekanizma, arayüz güncellemeleri sırasında aynı olayın gereksiz yere birden fazla kez bağlanmasını önler.

- [Kaynak kodu incele | HTML niteliklerinin oluşturulması](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/html_attribute_value.dart)
- [Kaynak kodu incele | Olay koleksiyonunun oluşturulması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/attributes/attributes.dart#L1016-L1131)
- [Kaynak kodu incele | Olayların HTML elemanlarına bağlanması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/state/reactive_web.dart#L168-L297)

## Özet

Tutisella! içerisinde bir bileşenin yapısı, görünümü, nitelikleri ve kullanıcı etkileşimleri birbirleriyle ilişkili farklı sınıflar üzerinden yönetilir.

| Sınıf | Sorumluluk |
|---|---|
| `Block` | Bileşenin yapısı ve içeriği |
| `Decoration` | Bileşenin CSS özellikleri |
| `Attributes` | HTML nitelikleri ve olay tanımlamaları |
| `EventDetails` | Gerçekleşen olaya ait bilgiler |
| `EventTargetDetails` | Olayla ilişkili hedefin özellikleri |
| `State` | Çalışma sırasında bileşenin okunması ve güncellenmesi |

Bu yapıları birlikte kullanarak kullanıcı etkileşimlerine yanıt veren, kendi durumunu güncelleyebilen ve tarayıcı özelliklerinden yararlanan bileşenler geliştirebilirsin.
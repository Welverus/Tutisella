# Block Yapısı ve Blocklar

Tutisella! içerisinde bir kullanıcı arayüzü oluştururken en sık kullanacağın sınıf `Block` sınıfıdır. Bir başlıktan karmaşık bir form yapısına, bir görselden animasyonlu bir bileşene kadar bütün arayüz elemanları bu sınıf üzerinden temsil edilir.

Tutisella!, 110 (veya daha fazla!) hazır bileşen metodunun yanı sıra Markdown desteği ve özel HTML elemanları oluşturabileceğin genel bir Block yapısı sunar.

Bu bölümde hazır bileşenleri, nasıl kullanıldıklarını ve arka planda hangi işlemlerden geçtiklerini inceleyeceğiz.

## 1. Block sınıfının yapısı

Bir Block nesnesi oluşturmanın en temel yolu, doğrudan `Block` sınıfının kurucu metodunu kullanmaktır.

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
    .h1('Merhaba Dünya!'),
    .p('Tutisella uygulamama hoş geldiniz.'),
  ],
)
```

Bu örnekte bir HTML `div` elemanı oluşturduk, görünümünü belirledik ve içerisine iki farklı bileşen yerleştirdik.

### Block parametreleri

| Parametre | Tür | Açıklama |
|---|---|---|
| `tag` | `String` | Oluşturulacak HTML etiketini belirler. |
| `id` | `String` | Bileşenin kimliğini belirler. |
| `text` | `String?` | Bileşenin metin içeriğini belirler. |
| `contents` | `List<Block>?` | Alt bileşenleri içerir. |
| `decoration` | `Decoration?` | CSS özelliklerini tanımlar. |
| `attributes` | `Attributes?` | HTML niteliklerini ve olayları tanımlar. |
| `className` | `String?` | CSS sınıflarını belirler. |
| `title` | `String?` | Bileşen hakkında ek bilgi sağlar. |
| `role` | `String?` | Bileşenin erişilebilirlik rolünü belirler. |
| `tabindex` | `String?` | Klavye ile odaklanma davranışını düzenler. |
| `lang` | `String?` | İçeriğin dilini belirtir. |
| `dir` | `String?` | Metnin yazım yönünü belirler. |
| `dataName` | `String?` | HTML elemanına `data-name` niteliği ekler. |
| `onClick` | `EventCallback?` | Tıklama olayını yönetir. |

Genel Block kurucusunun zorunlu olan tek parametresi `tag` değeridir. Hazır bileşenlerin ise kullanım amaçlarına göre farklı zorunlu parametreleri bulunabilir.

[Kaynak kodu incele | Block sınıfı](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart)

## 2. Hazır Blocklar nasıl çalışır?

Tutisella!, her HTML elemanını elle oluşturmak zorunda kalmaman için çeşitli yardımcı metotlar sunar.

Örneğin bir başlık oluşturmak istediğimizi düşünelim.

```dart
Block(
  tag: 'h1',
  text: 'Merhaba Dünya!',
)
```

Aynı bileşeni aşağıdaki ifadeyle de oluşturabiliriz.

```dart
Block.h1('Merhaba Dünya!')
```

`Block` sınıfının kaynak kodunu incelediğimizde şu tanımlamalarla karşılaşırız.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

Burada Dart'ın fonksiyonları birer değer olarak kullanabilme özelliğinden yararlanılır. `Block.h1`, doğrudan `Text.h1` fonksiyonunu referans alır.

Dolayısıyla aşağıdaki üç kullanım eşdeğerdir.

```dart
Block first = Block.h1('Merhaba!');
Block second = Text.h1('Merhaba!');
Block third = .h1('Merhaba!');
```

Üçüncü kullanım Dart'ın **dot shorthand** özelliğinden yararlanır. Beklenen veri türü bilindiği için sınıf adının tekrar yazılması gerekmez.

### buildBlock fonksiyonu

Butonlar, form elemanları, medya bileşenleri ve tablolar gibi birçok hazır bileşen, arka planda `buildBlock()` isimli ortak bir yardımcı fonksiyondan yararlanır.

Örneğin:

```dart
Block.button(
  text: 'Kaydet',
  disabled: false,
  onClick: (details) {
    print('Kaydet butonuna tıklandı.');
  },
)
```

Bu çağrı aşağıdaki aşamalardan geçer.

```text
Block.button()
      │
      ▼
Button.create()
      │
      ▼
buildBlock()
      │
      ├── HTML niteliklerini hazırlar
      ├── Olay fonksiyonlarını eşleştirir
      ├── Görsel özellikleri aktarır
      └── Block nesnesini oluşturur
```

Her bileşen bu yardımcı fonksiyonu kullanmak zorunda değildir. Örneğin metin ve yerleşim bileşenleri kendi oluşturma mekanizmalarına sahiptir.

`buildBlock()` framework'ün iç mekanizmasında kullanılır. Uygulama geliştirirken genel `Block` sınıfını ve hazır metotları kullanman yeterlidir.

- [Block metotlarının tanımları](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L351-L460)
- [buildBlock fonksiyonunun kaynak kodu](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

## 3. Metin bileşenleri

Metin bileşenleri `Text` sınıfı içerisinde tanımlanır.

Tutisella!, HTML'in anlamsal yapısını koruyarak farklı amaçlara yönelik metin elemanları oluşturabilmeni sağlar.

| Block | Kullanım amacı |
|---|---|
| `.h1()` – `.h6()` | Farklı seviyelerde başlıklar |
| `.p()` | Paragraf |
| `.span()` | Satır içi metin grubu |
| `.b()` | Görsel olarak dikkat çekilen metin |
| `.strong()` | Önemli içerik |
| `.i()` | Farklı bir anlatım veya terim |
| `.em()` | Anlamsal vurgu |
| `.u()` | Metinsel işaretleme |
| `.s()` | Güncelliğini kaybetmiş içerik |
| `.small()` | Ek açıklamalar ve küçük metinler |
| `.mark()` | Vurgulanmış metin |
| `.del()` | Silinmiş içerik |
| `.ins()` | Sonradan eklenmiş içerik |
| `.sub()` | Alt simge |
| `.sup()` | Üst simge |
| `.code()` | Kaynak kod |
| `.pre()` | Önceden biçimlendirilmiş metin |
| `.blockquote()` | Blok seviyesinde alıntı |
| `.q()` | Satır içi alıntı |
| `.cite()` | Eser adı veya kaynak başlığı |
| `.abbr()` | Kısaltma |
| `.kbd()` | Klavye girdisi |
| `.samp()` | Program çıktısı örneği |
| `.variable()` | Değişken veya matematiksel ifade |
| `.dfn()` | Tanımlanan terim |
| `.time()` | Tarih veya zaman |
| `.address()` | İletişim bilgileri |
| `.label()` | Etiket |
| `.a()` | HTML bağlantı elemanı |
| `.br()` | Satır sonu |
| `.wbr()` | Olası satır kırılma noktası |
| `.rich()` | Birden fazla metin bileşenini birleştirme |

Örneğin:

```dart
Block.column(
  contents: [
    .h1('Tutisella!'),
    .h2('Kurulum'),
    .p('Terminal üzerinden aşağıdaki komutu çalıştırın.'),
    .code('dart pub add tutisella'),
    .small('Dart SDK gereklidir.'),
  ],
)
```

### Zengin metinler

Bir metnin yalnızca belirli bir bölümüne farklı bir görünüm veya anlam kazandırmak istediğinde `.rich()` kullanabilirsin.

```dart
Block.rich(
  contents: [
    .span('Bu işlem '),
    .strong('geri alınamaz'),
    .span('. Devam etmek istiyor musunuz?'),
  ],
)
```

### Kod renklendirme

`Decoration` içerisindeki `highlightLanguage` özelliğiyle kaynak kodların sözdizimine göre renklendirilmesini sağlayabilirsin.

```dart
Block.pre(
  '''
void main() {
  print("Merhaba Dünya!");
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

Dart, Java, Kotlin, JavaScript, TypeScript, Python, HTML, CSS, SQL, JSON, YAML, Bash, PowerShell, C, C++ ve CSV gibi biçimler desteklenir.

- [Text kaynak kodu](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Kod renklendirme mekanizması](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/highlight_text.dart)

## 4. Yerleşim bileşenleri

Yerleşim bileşenleri, diğer Block nesnelerinin sayfa içerisinde nasıl konumlandırılacağını belirler.

Bu bileşenler `Layout` sınıfı içerisinde tanımlanır ve ağırlıklı olarak CSS Flexbox ve Grid özelliklerinden yararlanır.

| Block | Açıklama |
|---|---|
| `.row()` | Bileşenleri yatay olarak sıralar. |
| `.column()` | Bileşenleri dikey olarak sıralar. |
| `.stack()` | Bileşenlerin üst üste yerleştirilmesini sağlar. |
| `.positioned()` | Bir bileşenin mutlak konumunu belirler. |
| `.wrap()` | Alana sığmayan bileşenleri alt satıra taşır. |
| `.grid()` | Belirlenen sütun sayısına göre ızgara oluşturur. |
| `.center()` | Bir bileşeni yatay ve dikey olarak ortalar. |
| `.spacer()` | Esnek boşluk oluşturur. |
| `.sizedBox()` | Belirli ölçülere sahip bir alan oluşturur. |

### Row ve Column

```dart
Block.column(
  gap: .px(16),
  contents: [
    .h1('Kullanıcı profili'),
    .row(
      gap: .px(8),
      contents: [
        .image('/assets/profile.png', width: 48),
        .strong('JeaFriday'),
        .spacer(),
        .button(text: 'Düzenle'),
      ],
    ),
  ],
)
```

`Row` ve `Column` içerisinde sıklıkla karşılaşacağın parametreler şunlardır.

| Parametre | Açıklama |
|---|---|
| `mainAlignment` | Ana eksendeki hizalamayı belirler. |
| `crossAlignment` | Çapraz eksendeki hizalamayı belirler. |
| `gap` | Bileşenler arasındaki mesafeyi belirler. |
| `scrollable` | Ana eksende kaydırmayı etkinleştirir. |
| `isExpanded` | Bileşenin esnek yerleşimde kullanılabilir alanı doldurmasını sağlar. |

`Row` için ana eksen yatay, `Column` için ise dikeydir. Bu durum hizalama parametrelerinin davranışını doğrudan etkiler.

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

Bu örnek üç sütunlu bir yerleşim oluşturur.

```text
┌───────────┬───────────┬───────────┐
│ Birinci   │ İkinci    │ Üçüncü    │
├───────────┼───────────┼───────────┤
│ Dördüncü  │ Beşinci   │ Altıncı   │
└───────────┴───────────┴───────────┘
```

### Stack ve Positioned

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

`Stack`, alt bileşenleri aynı CSS Grid alanına yerleştirir. `Positioned` ise verilen bileşenin CSS konumlandırma özelliklerini değiştirir.

Bu iki bileşen birlikte kullanıldığında görsellerin üzerine etiketler, butonlar veya açıklamalar yerleştirilebilir.

### content ve contents arasındaki fark

Tutisella! içerisinde bu iki parametre farklı veri türlerini ifade eder.

```dart
Block.center(
  content: .p('Tek bir bileşen'),
)
```

```dart
Block.column(
  contents: [
    .p('Birinci bileşen'),
    .p('İkinci bileşen'),
  ],
)
```

`content` tek bir Block, `contents` ise bir `List<Block>` kabul eder.

[Kaynak kodu incele | Layout](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)

## 5. Butonlar

Buton bileşenleri `Button` sınıfında tanımlanır.

| Block | Açıklama |
|---|---|
| `.button()` | Genel amaçlı, özelleştirilebilir buton oluşturur. |
| `.normal()` | Standart bir buton oluşturur. |
| `.submit()` | Form gönderme işlemini başlatır. |
| `.reset()` | Form elemanlarını başlangıç değerlerine döndürür. |

```dart
Block.button(
  text: 'Kaydet',
  onClick: (details) {
    showSuccessToast('Kaydedildi.');
  },
)
```

Bir butonun içerisinde başka bileşenler de kullanabilirsin.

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

`.button()` metodunun varsayılan HTML türü `button` olarak belirlenmiştir. Bu nedenle bir form içerisine yerleştirildiğinde kendiliğinden form gönderme işlemi gerçekleştirmez.

[Kaynak kodu incele | Button](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)

## 6. Girdi bileşenleri

Girdi bileşenleri, kullanıcıdan farklı türlerde veri almak için kullanılır.

| Block | Kullanım amacı |
|---|---|
| `.input()` | HTML girdi türünü doğrudan belirleme |
| `.inputText()` | Tek satırlık metin |
| `.password()` | Parola girişi |
| `.email()` | E-posta adresi |
| `.number()` | Sayısal değer |
| `.checkbox()` | İşaretlenebilir seçim |
| `.radio()` | Bir grup içerisinden tek seçim |
| `.range()` | Kaydırıcı üzerinden sayısal seçim |
| `.file()` | Dosya seçimi |
| `.date()` | Tarih seçimi |
| `.color()` | Renk seçimi |
| `.hidden()` | Görünmeyen form alanı |
| `.textarea()` | Çok satırlı metin |
| `.select()` | Seçim listesi |
| `.option()` | Seçim listesindeki seçenek |
| `.optionGroup()` | Seçenekleri gruplandırma |

### Metin girişi

```dart
Block.inputText(
  id: 'username',
  name: 'username',
  placeholder: 'Kullanıcı adınız',
  maxLength: 32,
  isRequired: true,
  onInput: (details) {
    print(details.value);
  },
)
```

Kullanıcının girdiği değeri daha sonra ID üzerinden de okuyabilirsin.

```dart
final username = State('username').getValue();
```

### Seçim listesi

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

### Onay kutusu

```dart
Block.checkbox(
  id: 'agreement',
  checked: false,
  onChange: (details) {
    print(details.checked);
  },
)
```

Metin alanlarının değerleri `details.value` üzerinden, işaretlenebilir elemanların durumları ise `details.checked` üzerinden okunabilir.

Girdi bileşenlerinin tarayıcı tarafında gerçekleştirdiği doğrulamalar kullanıcı deneyimini iyileştirir. Sunucuya gönderilen verilerin ayrıca sunucu tarafında doğrulanması gerekir.

[Kaynak kodu incele | Input](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 7. Form bileşenleri

Formlar, birbiriyle ilişkili kullanıcı girdilerini mantıksal bir bütün hâline getirmek için kullanılır.

| Block | HTML karşılığı | Açıklama |
|---|---|---|
| `.form()` | `form` | Form oluşturur. |
| `.fieldset()` | `fieldset` | İlişkili alanları gruplandırır. |
| `.legend()` | `legend` | Alan grubuna başlık ekler. |
| `.formLabel()` | `label` | Girdi elemanına açıklayıcı etiket bağlar. |
| `.output()` | `output` | Bir işlemin sonucunu gösterir. |

Basit bir kitap arama formu oluşturalım.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final name = State('book-name').getValue();

    if (name == null || name.trim().isEmpty) {
      showWarningToast('Bir kitap adı giriniz.');
      return;
    }

    State('result').setText('Aranan kitap: $name');
  },
  contents: [
    .column(
      gap: .px(12),
      contents: [
        .formLabel(
          'Kitap adı',
          forId: 'book-name',
        ),
        .inputText(
          id: 'book-name',
          isRequired: true,
        ),
        .submit('Ara'),
        .p('', id: 'result'),
      ],
    ),
  ],
)
```

`details.preventDefault()` tarayıcının varsayılan form gönderme davranışını engeller. Böylece form verilerini Dart üzerinden işleyebiliriz.

`formLabel` içerisindeki `forId` parametresi ise etiket ile ilgili girdi alanı arasında anlamsal bir bağlantı kurar. Bu bağlantı klavye ve ekran okuyucu kullanan ziyaretçiler açısından önemlidir.

[Kaynak kodu incele | Form](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/form.dart)

## 8. Medya bileşenleri

Tutisella! görselleri, sesleri, videoları ve vektörel çizimleri `Media` sınıfı üzerinden yönetir.

| Block | Kullanım amacı |
|---|---|
| `.icon()` | Hazır vektörel ikon |
| `.image()` | Görsel |
| `.video()` | Video oynatıcı |
| `.audio()` | Ses oynatıcı |
| `.source()` | Alternatif medya kaynağı |
| `.track()` | Altyazı ve metin parçası |
| `.picture()` | Farklı koşullara uygun görsel kaynakları |
| `.iframe()` | Harici HTML belgesi |
| `.canvas()` | Programatik çizim alanı |
| `.svg()` | Vektörel grafik |
| `.svgPath()` | SVG çizim yolu |

### Görsel kullanımı

```dart
Block.image(
  Assets.get('images/book.png'),
  alt: 'Kitabın ön kapağı',
  width: 240,
  lazy: true,
  decoration: Decoration(
    borderRadius: .px(12),
  ),
)
```

`alt` parametresi görselin metinsel karşılığını sağlar. `lazy` özelliği ise görselin yüklenmesinin tarayıcı tarafından ertelenebilmesine olanak tanır.

### İkon kullanımı

```dart
Block.icon(
  Icons.user,
  size: 32,
  color: Colors.turquoise,
  label: 'Kullanıcı profili',
)
```

Tutisella!'nın hazır ikonları SVG bileşenleri olarak oluşturulur. `IconWeight` üzerinden desteklenen farklı ikon ağırlıklarını seçebilirsin.

### Video kullanımı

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
      label: 'Türkçe',
    ),
  ],
)
```

- [Media kaynak kodu](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [İkon sistemi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icon.dart)
- [Hazır ikonların listesi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icons.dart)

## 9. Liste bileşenleri

HTML içerisinde sıralı, sırasız ve açıklamalı listeler oluşturmak için farklı elemanlar bulunur. Tutisella! bu elemanları `ListView` sınıfı üzerinden sunar.

| Block | HTML karşılığı |
|---|---|
| `.ordered()` | `ol` |
| `.unordered()` | `ul` |
| `.item()` | `li` |
| `.description()` | `dl` |
| `.term()` | `dt` |
| `.definition()` | `dd` |

### Sıralı liste

```dart
Block.ordered(
  contents: [
    .item(text: 'Dart SDK kurulumunu gerçekleştir.'),
    .item(text: 'Yeni bir proje oluştur.'),
    .item(text: 'Tutisella paketini ekle.'),
  ],
)
```

### Dinamik liste

Dart'ın koleksiyon oluşturma özelliklerini kullanarak bir veri listesini doğrudan arayüze dönüştürebilirsin.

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

### Açıklamalı liste

```dart
Block.description(
  contents: [
    .term('Page'),
    .definition('Bir web sayfasını temsil eder.'),
    .term('Block'),
    .definition('Bir arayüz bileşenini temsil eder.'),
  ],
)
```

[Kaynak kodu incele | ListView](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/list_view.dart)

## 10. Tablo bileşenleri

Tablolar, satır ve sütun ilişkisine sahip verilerin gösterilmesi için kullanılır.

| Block | HTML karşılığı | Görevi |
|---|---|---|
| `.table()` | `table` | Tablo oluşturur. |
| `.tableHead()` | `thead` | Başlık bölümünü oluşturur. |
| `.tableBody()` | `tbody` | Veri bölümünü oluşturur. |
| `.tableFoot()` | `tfoot` | Alt bölümü oluşturur. |
| `.tableRow()` | `tr` | Satır oluşturur. |
| `.tableCell()` | `td` | Veri hücresi oluşturur. |
| `.tableHeader()` | `th` | Başlık hücresi oluşturur. |

```dart
Block.table(
  caption: 'Kitap listesi',
  headers: [
    .tableRow(
      contents: [
        .tableHeader(text: 'Kitap', scope: 'col'),
        .tableHeader(text: 'Yazar', scope: 'col'),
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

Oluşturulan tablo aşağıdaki verileri gösterir.

| Kitap | Yazar |
|---|---|
| Çalıkuşu | Reşat Nuri Güntekin |
| İnce Memed | Yaşar Kemal |

`Block.table()` metodu `headers`, `rows` ve `footer` parametrelerini kullanarak ilgili HTML bölümlerini otomatik olarak oluşturur.

Hücreleri birleştirmek için `colSpan` ve `rowSpan` özelliklerinden yararlanabilirsin.

[Kaynak kodu incele | Table](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/table.dart)

## 11. Navigasyon bileşenleri

Navigasyon bileşenleri, kullanıcıların farklı sayfalara ulaşabilmesi ve dosya indirebilmesi için kullanılır.

| Block | Açıklama |
|---|---|
| `.link()` | Bir bağlantı oluşturur. |
| `.nav()` | Navigasyon bağlantılarını gruplandırır. |
| `.download()` | Dosya indirme bağlantısı oluşturur. |

```dart
Block.nav(
  label: 'Ana menü',
  contents: [
    .row(
      gap: .px(16),
      contents: [
        .link('/', text: 'Ana Sayfa'),
        .link('/books', text: 'Kitaplar'),
        .link('/about', text: 'Hakkımızda'),
      ],
    ),
  ],
)
```

`Block.link()` gerçek bir HTML `a` elemanı oluşturur. Uygun bağlantılar Tutisella!'nın istemci tarafındaki navigasyon sistemi tarafından yönetilebilir.

Tarayıcının standart yönlendirme davranışını kullanmak istediğinde `native` parametresini etkinleştirebilirsin.

```dart
Block.link(
  'https://dart.dev',
  text: 'Dart dokümanları',
  target: '_blank',
  native: true,
)
```

Dosya indirme bağlantısı oluşturmak için:

```dart
Block.download(
  Assets.get('documents/guide.pdf'),
  text: 'Kılavuzu indir',
  fileName: 'guide.pdf',
)
```

[Kaynak kodu incele | Navigation](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 12. Markdown bileşeni

Tutisella!, Markdown biçimindeki metinleri doğrudan Block ağacına dönüştürebilir.

```dart
Block.markdown('''
# Tutisella!

Bu bir **Markdown** örneğidir.

- Birinci madde
- İkinci madde
- Üçüncü madde
''')
```

Markdown içeriği işlenirken aşağıdaki aşamalar gerçekleştirilir.

1. Metin, Markdown ayrıştırıcısı tarafından okunur.
2. Başlıklar, paragraflar, listeler ve diğer içerikler ayrıştırılır.
3. Desteklenen elemanlar Block nesnelerine dönüştürülür.
4. Bağlantı ve görsel adresleri kontrol edilir.
5. Dil bilgisi belirtilmiş kod bloklarına sözdizimi renklendirmesi uygulanır.

Markdown desteği GitHub Flavored Markdown uzantılarından yararlanır. Tutisella!, ayrıştırılan elemanları kendi desteklediği etiketlerle sınırlandırır.

Bir Markdown dosyasını `Assets.readFile()` ile de okuyabilirsin.

```dart
final content = await Assets.readFile(
  'docs/introduction.md',
);
```

Ardından elde edilen metni arayüze aktarabilirsin.

```dart
Block.markdown(content)
```

Dosya okuma işlemi asenkron olduğundan bu işlemi doğrudan senkron çalışan `Page.builder` içerisinde gerçekleştirmemelisin.

[Kaynak kodu incele | Markdown mekanizması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L221-L327)

## 13. Animasyonlu bileşenler

Tutisella!, durum değişiklikleri sırasında bileşenlerin görsel özellikleri arasında geçiş oluşturabilmek için animasyonlu Block metotları sunar.

| Block | Kontrol ettiği özellik |
|---|---|
| `.animatedOpacity()` | Saydamlık |
| `.animatedScale()` | Ölçek |
| `.animatedRotation()` | Dönüş |
| `.animatedSlide()` | Yatay ve dikey hareket |
| `.animatedPadding()` | İç boşluk |
| `.animatedContainer()` | Birden fazla görsel özellik |
| `.animatedPositioned()` | Konum ve boyut |
| `.animatedAlign()` | Hizalama |
| `.animatedSwitcher()` | İçerik değişimi |
| `.animatedSize()` | İçeriğe bağlı boyut değişimi |
| `.animatedCrossFade()` | İki bileşen arasında saydamlık geçişi |

Basit bir saydamlık animasyonu oluşturalım.

```dart
bool visible = true;

Block animationExample() {
  return .column(
    gap: .px(12),
    contents: [
      .animatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        content: .h2('Merhaba Dünya!'),
      ),
      .button(
        text: 'Görünürlüğü değiştir',
        onClick: (_) {
          visible = !visible;
          setState();
        },
      ),
    ],
  );
}
```

`visible` değişkeni güncellendiğinde `setState()` arayüzü yeniden değerlendirir. Saydamlık değeri değişen bileşen, tanımlanan geçiş özelliklerine göre animasyon oynatır.

Animasyonların süresi ve geçiş davranışı `Motion` sınıfı üzerinden yapılandırılabilir.

- [AnimatedBlocks kaynak kodu](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animated_blocks.dart)
- [Motion kaynak kodu](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/motion.dart)

## 14. Oyun yüzeyi

Tutisella!, iki boyutlu oyunların ve gerçek zamanlı çizimlerin oluşturulabilmesi için özel bir oyun yüzeyi sunar.

```dart
Block.gameSurface(
  id: 'game',
  width: 800,
  height: 600,
)
```

Bu bileşen, oyun motorunun tanıyabileceği özel niteliklere sahip bir HTML Canvas elemanı oluşturur.

Oyun döngüsü `startGame()` fonksiyonuyla başlatılır.

```dart
startGame(
  'game',
  update: (game, delta) {
    // Oyun durumunu güncelle.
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

`update` fonksiyonu oyun mantığını, `draw` fonksiyonu ise çizim işlemlerini yönetir. Bu fonksiyonu oyun yüzeyi oluşturulduktan sonra, örneğin `pageStarted` içerisinde çağırabilirsin.

[Kaynak kodu incele | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

## 15. Bir Block nasıl HTML'e dönüşür?

Tutisella!'nın arayüz oluşturma mekanizmasının merkezinde `toHTML()` metodu bulunur.

```dart
final block = Block.p(
  'Dart & HTML',
  id: 'example',
);

print(block.toHTML());
```

Üretilen çıktı şöyledir.

```html
<p id="example" data-tutisella-id="0">Dart &amp; HTML</p>
```

Burada dikkat edilmesi gereken birkaç önemli işlem bulunmaktadır.

### Kimlik oluşturma

Bir bileşene ID verilmediğinde Tutisella!, bileşenin ağaç içerisindeki konumundan yararlanarak otomatik bir kimlik oluşturur.

```dart
Block.column(
  contents: [
    .h1('Başlık'),
    .p('Açıklama'),
    .button(text: 'Kaydet'),
  ],
)
```

Bu yapının ilk üst seviye bileşen olduğunu varsayarsak otomatik kimlikler aşağıdaki şekilde oluşur.

```text
tutisella-auto-0
├── tutisella-auto-0-0
├── tutisella-auto-0-1
└── tutisella-auto-0-2
```

`data-tutisella-id` niteliği ise bileşenin ağaç içerisindeki konumunu belirtir. Framework, olay dinleyicilerini ilgili HTML elemanlarıyla eşleştirirken bu bilgiden yararlanır.

Otomatik kimlikler bileşenlerin sıralaması değiştiğinde değişebilir. `State` ile yöneteceğin bileşenlere kendin benzersiz ve sabit bir ID vermelisin.

### Metinlerin işlenmesi

HTML içerisinde özel anlam taşıyan karakterler metin içeriğinde kullanıldığında uygun HTML karakter karşılıklarına dönüştürülür.

Örneğin:

```dart
Block.p('<strong>Merhaba</strong>')
```

Bu kullanım, kullanıcıya HTML etiketlerini metin olarak gösterir. Kalın bir metin oluşturmak için ilgili bileşeni kullanmalısın.

```dart
Block.strong('Merhaba')
```

Tutisella! ayrıca satır sonları, sekmeler veya art arda gelen boşluklar içeren metinler için gerekli durumlarda `white-space: pre-wrap` stilini otomatik olarak ekler.

### Alt bileşenlerin oluşturulması

Bir Block içerisinde başka Block nesneleri bulunuyorsa her birinin `toHTML()` metodu çağrılır.

Kaynak kodunda bu işlem aşağıdaki şekilde gerçekleştirilir.

```dart
String content = "";

for (int i = 0; i < (contents?.length ?? 0); i++) {
  content += contents![i].toHTML(path: "$path-$i");
}
```

Bu işlem bütün alt bileşenler oluşturulana kadar devam eder.

`img`, `input`, `br` ve `source` gibi içerik kabul etmeyen HTML elemanlarına metin veya alt bileşen verilmesi durumunda framework bir uyarı üretir ve ilgili içeriği atlar.

[Kaynak kodu incele | Block.toHTML()](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L66-L185)

## 16. Block nesnelerini kopyalamak ve dönüştürmek

Block sınıfı, mevcut bileşenlerden yeni bileşenler oluşturmak ve bileşenlerin verilerini farklı biçimlerde temsil etmek için çeşitli metotlar sunar.

### copyWith()

Mevcut bir Block nesnesinin belirli özelliklerini değiştirerek yeni bir Block oluşturur.

```dart
final original = Block.p(
  'Birinci metin',
  decoration: Decoration(
    color: Colors.white,
    fontSize: .px(16),
  ),
);

final modified = original.copyWith(
  text: 'İkinci metin',
);
```

`original` nesnesinin metni değişmez. `modified` nesnesi ise aynı görünüm özelliklerini koruyarak yeni metni kullanır.

### toMap()

Block nesnesinin desteklenen özelliklerini bir `Map<String, dynamic>` yapısına dönüştürür.

```dart
final block = Block.h1(
  'Merhaba',
  id: 'title',
);

final map = block.toMap();
```

Elde edilen veri:

```json
{
  "tag": "h1",
  "id": "title",
  "text": "Merhaba"
}
```

### toJson()

`toMap()` tarafından üretilen veriyi JSON biçiminde bir String'e dönüştürür.

```dart
final json = block.toJson();
```

Olay fonksiyonları gibi çalıştırılabilir Dart kodları bu dönüşüme dahil edilmez. Dolayısıyla JSON çıktısı, bir bileşenin bütün çalışma davranışlarını saklamaz.

## 17. Blocklar ve durum yönetimi arasındaki ilişki

Bir Block oluşturduğunda arayüzün nasıl görünmesi gerektiğini tanımlamış olursun. Tarayıcıda görüntülenen bileşen ise bu tanım sonucunda oluşturulan DOM elemanıdır.

Tutisella!, bu iki yapı arasındaki ilişkiyi reaktif durum yönetimiyle sürdürür.

Örneğin tekrar kullanılabilir bir kitap kartı oluşturalım.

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
        'Yazar henüz gösterilmedi.',
        id: 'author-$id',
      ),
      .button(
        text: 'Yazarı göster',
        onClick: (_) {
          State('author-$id').setText(author);
        },
      ),
    ],
  );
}
```

Bu bileşeni sayfa içerisinde kullanalım.

```dart
Page(
  path: '/',
  builder: (_) => [
    .h1('Kitaplığım'),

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

Her kitap kartı aynı fonksiyon tarafından oluşturulmasına rağmen farklı kimliklere sahiptir. Kullanıcı birinci kartın butonuna tıkladığında yalnızca `author-42` kimliğine sahip bileşenin metni güncellenir.

Genel çalışma akışı şöyledir.

```text
Block tanımları
       │
       ▼
HTML oluşturma
       │
       ▼
Tarayıcı DOM ağacı
       │
       ▼
Olay dinleyicilerinin bağlanması
       │
       ▼
Kullanıcı etkileşimi
       │
       ├── setState()
       │     └── Sayfa ağacını yeniden değerlendir
       │
       └── State(id)
             └── İlgili bileşeni güncelle
                      │
                      ▼
                DOM güncellemesi
```

`setState()` çağrıldığında sayfanın Block ağacı yeniden değerlendirilir ve mevcut DOM ile karşılaştırılır. `State(id)` üzerinden gerçekleştirilen değişikliklerde ise ilgili bileşen ve gerektiğinde alt bileşenleri üzerinde işlem yapılır.

Bu farklılık, özellikle çok sayıda bileşen içeren sayfalarda hangi durum yönetimi yöntemini kullanacağına karar verirken önemlidir.

İlgili mekanizmaların kaynak kodlarını aşağıdaki dosyalardan inceleyebilirsin.

- [Reaktif arayüz ve DOM güncelleme sistemi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)
- [Block üzerinde gerçekleştirilen durum işlemleri](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)
- [Girdi alanlarının durum yönetimi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/input_state.dart)
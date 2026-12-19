# Durum Yönetimi

Bir uygulama, kullanıcı ile konuşan bir yapıdır. Kullanıcı butona basar, bir şey yazar, bir seçim yapar ve ekranın buna göre değişmesini bekler. Ekranda görünen verinin zamanla değişmesine **durum** denir.

Tutisella!'da durumu yönetmek için iki araç vardır.

| Araç | Ne yapar? |
|---|---|
| `setState()` | Sayfanın tamamını yeniden değerlendirir ve yalnızca değişen yerleri günceller. |
| `State('id')` | Tek bir bloğu, kimliği üzerinden doğrudan değiştirir. |

Bu bölümde ikisinin nasıl çalıştığını, ne zaman hangisinin seçilmesi gerektiğini ve sık yapılan hataları öğreneceksin.

## 1. Durum nerede tutulur?

Tutisella!'da durum, özel bir sınıf içinde değil, düz Dart değişkenlerinde tutulur.

```dart
int counter = 0;
```

Bu değişken `builder` fonksiyonunun dışında tanımlanır. Böylece sayfa yeniden çizildiğinde değerini korur.

> Durum değişkenleri tarayıcının belleğinde yaşar. Sayfa tamamen yenilendiğinde başlangıç değerine döner. Sunucu bu değerleri görmez. Kalıcı veri için [Oturum ve Depolama](/docs/storage) bölümüne bak.

### Değişkeni builder içinde tanımlama

En sık yapılan hata budur.

```dart
Page(
  path: '/',
  builder: (data) {
    int counter = 0;
    return [
      .p('Değer: $counter'),
      .button(
        text: 'Artır',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

Bu kodda sayaç hiçbir zaman artmaz. Çünkü `setState()` çağrıldığında `builder` yeniden çalışır ve `counter` her seferinde sıfırdan tanımlanır. Değişkeni `builder` dışına taşı.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .p('Değer: $counter'),
      .button(
        text: 'Artır',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

## 2. setState() nasıl çalışır?

`setState()` çağrıldığında sırasıyla şunlar olur.

1. Sayfanın `builder` fonksiyonu yeniden çalıştırılır.
2. Ortaya çıkan yeni arayüz, tarayıcıdaki mevcut arayüzle karşılaştırılır.
3. Yalnızca değişen elemanlar, nitelikler ve metinler güncellenir.
4. Olay fonksiyonları yeni değerlerle yeniden kaydedilir.

Sayfa yeniden yüklenmez ve sunucuya istek gitmez. Her şey tarayıcıda gerçekleşir.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .column(
        gap: .px(12),
        contents: [
          .h1('Sayaç'),
          .p('Mevcut değer: $counter'),
          .button(
            text: 'Artır',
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

Burada yalnızca `Mevcut değer` yazısı güncellenir. Başlık ve buton olduğu gibi kalır.

### Olay fonksiyonları her zaman güncel kalır

`setState()` her çağrıldığında olay fonksiyonları da yenilenir. Bu yüzden bir olay fonksiyonu, değişkenlerin her zaman en son değerini görür.

## 3. Hangi eleman hangisidir?

Tarayıcı, yeni arayüzü eskisiyle eşleştirirken her elemanın kim olduğunu bilmek zorundadır. Tutisella! bunu iki yolla yapar.

- Bloğa bir `id` verdiysen, eşleştirme bu kimlik üzerinden yapılır.
- `id` vermediysen, bloğun yapıdaki sırası ve stili kullanılır.

Çoğu zaman ikincisi yeterlidir. Ancak liste gibi öğelerin eklenip çıkarılabildiği yapılarda her öğeye sabit bir `id` vermek daha güvenlidir.

```dart
List<String> tasks = ['Süt al', 'Kod yaz'];

.column(
  contents: [
    for (final task in tasks)
      .p(task, id: 'task-$task'),
  ],
)
```

`id` değerleri sayfada benzersiz olmalıdır.

### Giriş alanları

Kullanıcı bir giriş alanına bir şey yazdığında `setState()` bu yazıyı silmez. Alan, yalnızca `builder` içindeki `value` değeri değiştiğinde güncellenir.

```dart
String name = '';

.inputText(
  id: 'name',
  placeholder: 'Adın',
  onInput: (details) {
    name = details.value;
  },
),
.p('Merhaba $name'),
```

Kullanıcı yazarken `setState()` çağırmasan bile, değişkeni güncel tutmuş olursun. Gerekirse butona basıldığında çağırırsın.

## 4. State sınıfı

Bazen yalnızca tek bir yeri değiştirmek istersin. Bunun için sayfanın tamamını yeniden değerlendirmek gereksizdir. `State`, bir bloğu kimliği üzerinden doğrudan değiştirir.

```dart
.inputText(
  id: 'comment',
  placeholder: 'Yorum yaz',
  onInput: (details) {
    State('counter').setText('${details.value.length} / 200');
  },
),
.p('0 / 200', id: 'counter'),
```

Kullanıcı her harf yazdığında yalnızca `counter` yazısı değişir. `builder` yeniden çalışmaz.

> `State` yalnızca `id` verilmiş bloklarda çalışır. Kimliği bulunamayan bir bloğa yapılan çağrı hata vermez, hiçbir şey yapmaz.

### Değiştirme işlemleri

| Yöntem | Açıklama |
|---|---|
| `setText(metin)` | Metni değiştirir ve alt blokları temizler. |
| `setDecoration(decoration)` | Mevcut stile yeni stili ekler. |
| `setAttributes(attributes)` | Nitelikleri günceller. `id` değiştirilemez. |
| `setContents(liste)` | Alt blokların tamamını değiştirir. |
| `setBlock(blok)` | Bloğun tamamını yenisiyle değiştirir. |
| `setValue(deger)` | Giriş alanının değerini değiştirir. |
| `setChecked(secili)` | Onay kutusunu işaretler ya da kaldırır. |
| `setEnabled(acik)` | Bloğu etkinleştirir ya da devre dışı bırakır. |
| `setVisible(gorunur)` | Bloğu gösterir ya da gizler. |
| `setEvents(olaylar)` | Olay fonksiyonlarını değiştirir. |
| `addContent(blok)` | Sona yeni bir alt blok ekler. |
| `removeContent(id)` | Kimliği verilen alt bloğu kaldırır. |
| `clearContents()` | Tüm alt blokları kaldırır. |
| `remove()` | Bloğu sayfadan kaldırır. |
| `reset()` | `State` ile yapılan tüm değişiklikleri geri alır. |

Dosya seçen (`file`) bir giriş alanına `setValue` ile boş olmayan bir değer verilemez. Bu tarayıcı güvenliği gereğidir.

### Okuma işlemleri

| Yöntem | Döndürdüğü değer |
|---|---|
| `getText()` | Bloğun metni. |
| `getValue()` | Giriş alanının değeri. |
| `getChecked()` | Onay kutusunun durumu. |
| `getDecoration()` | Bloğun satır içi CSS değerleri. |
| `getAttributes()` | Bloğun nitelikleri. |
| `getWidth()` | Genişlik, piksel cinsinden. |
| `getHeight()` | Yükseklik, piksel cinsinden. |
| `exists()` | Blok sayfada var mı? |

Blok bulunamazsa okuma yöntemleri `null` döndürür.

### Odak ve kaydırma

| Yöntem | Açıklama |
|---|---|
| `focus()` | Bloğa odaklanır. |
| `blur()` | Odağı bırakır. |
| `scrollTo()` | Bloğu görünür alana kaydırır. |

```dart
.button(
  text: 'Hatalı alana git',
  onClick: (details) {
    State('email').scrollTo();
    State('email').focus();
  },
)
```

### State değişiklikleri kalıcıdır

Bu, `State` kullanırken bilmen gereken en önemli davranıştır.

`State` ile yaptığın değişiklikler, sonraki `setState()` çağrılarında da korunur. `builder` ne üretirse üretsin, `State` değişikliği onun üstüne uygulanır.

```dart
String title = 'Merhaba';

Page(
  path: '/',
  builder: (data) => [
    .h1(title, id: 'title'),
    .button(
      text: 'Değiştir',
      onClick: (details) {
        State('title').setText('Değişti!');
      },
    ),
    .button(
      text: 'Yeniden çiz',
      onClick: (details) {
        title = 'Yeni başlık';
        setState();
      },
    ),
  ],
)
```

Önce "Değiştir", sonra "Yeniden çiz" butonuna bastığında başlık hâlâ `Değişti!` olarak kalır. `State` değişikliği, `title` değişkeninin önüne geçer.

Değişiklikleri geri almak için `reset()` kullan.

```dart
State('title').reset();
```

`reset()`, o bloktaki tüm `State` değişikliklerini siler ve `setState()` ile sayfayı yeniler. Blok `builder` çıktısından çıktığında, onun için tutulan değişiklikler de otomatik olarak silinir.

## 5. Hangisini seçmeliyim?

| Durum | Öneri |
|---|---|
| Birden çok yer aynı veriye bağlı. | `setState()` |
| Liste, koşullu blok ya da sayfa yapısı değişiyor. | `setState()` |
| Tek bir metin ya da stil değişiyor. | `State` |
| Her tuş vuruşunda çalışan bir işlem. | `State` |
| Giriş alanının değerini okumak. | `State(...).getValue()` |
| Bir bloğa odaklanmak ya da kaydırmak. | `State` |

Basit bir kural: Veriyi değişkende tutuyorsan `setState()`, ekranda tek bir yeri anlık değiştiriyorsan `State` kullan.

İkisini aynı sayfada karıştırabilirsin. Ancak aynı bloğu hem `State` ile hem `builder` değişkeniyle yönetirsen, `State` değişikliği baskın olur. Bir bloğu tek yolla yönetmeye çalış.

## 6. Uygulamalı örnek: Görev listesi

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
            .h1('Görevler'),
            .inputText(
              id: 'task-input',
              placeholder: 'Yeni görev',
            ),
            .button(
              text: 'Ekle',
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
            .p('${tasks.length} görev var', id: 'summary'),
            for (int i = 0; i < tasks.length; i++)
              .row(
                id: 'task-$i',
                gap: .px(8),
                contents: [
                  .p(tasks[i]),
                  .button(
                    text: 'Sil',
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

Bu örnekte iki aracın birlikte kullanıldığına dikkat et.

- Görev listesi bir değişkende durduğu için `setState()` kullanıldı.
- Giriş alanının değeri `State` ile okundu ve temizlendi. Çünkü bu bir veri değil, anlık bir arayüz işlemidir.

## 7. Overlay yapıları

`showToast`, `showModal` ve `showDialog` ile açılan bildirimler ve pencereler, `setState()` çağrıldığında kaybolmaz. Sayfa yeniden çizilirken bu yapılar korunur.

Ayrıntılar için [Toast, Modal ve Dialog](/docs/toast-modal-dialog) bölümüne bak.

## 8. Sayfa değiştiğinde

`setState()`, yalnızca o anda açık olan sayfa için çalışır. Kullanıcı başka bir sayfaya geçtiyse, eski sayfadan gelen gecikmiş bir `setState()` çağrısı sessizce yok sayılır. Bu sayede zamanlayıcılar ya da bekleyen işlemler yanlış sayfayı bozmaz.

Aynı kural `State` için de geçerlidir.

## 9. Sunucuda davranış

`setState()` ve `State` yalnızca tarayıcıda anlam taşır.

- Sunucuda `setState()` hiçbir şey yapmaz.
- Sunucuda `State` yöntemleri hiçbir şey yapmaz, okuma yöntemleri `null` döndürür.

Bu yüzden bu çağrıları olay fonksiyonlarında ya da `pageStarted` içinde yap. Sunucu ve istemci ayrımı için [Sunucu ve İstemci İletişimi](/docs/server-and-client) bölümüne bak.

## 10. Sık yapılan hatalar

**Sayaç artmıyor.**
Değişkeni `builder` içinde tanımlamışsındır. Her yeniden çizimde sıfırlanır. Değişkeni `builder` dışına al.

**Değişken değişti ama ekran değişmedi.**
`setState()` çağırmayı unutmuşsundur. Değişken tek başına arayüzü güncellemez.

**`State` çağrısı hiçbir şey yapmıyor.**
Bloğa `id` vermemişsindir, `id` yanlış yazılmıştır ya da blok o anda sayfada yoktur. `State('id').exists()` ile kontrol edebilirsin.

**`builder` değişince ekran değişmiyor.**
Daha önce o bloğa `State` ile bir değişiklik yapmışsındır. Değişiklik kalıcıdır. `reset()` ile temizle.

**Liste öğeleri karışıyor.**
Öğelere sabit ve benzersiz `id` ver.

**Sayfa donuyor.**
`builder` içinde `setState()` çağırmışsındır. Her çizim yeniden bir çizim tetikler. `setState()` yalnızca olay fonksiyonlarında ya da gecikmeli işlemlerde çağrılmalıdır.

**Çok sık `setState()` çağırıyorum, sayfa yavaşladı.**
Her çağrı `builder` fonksiyonunu çalıştırır. Birden çok değişkeni değiştirdiysen önce hepsini güncelle, sonra tek bir `setState()` çağır. Sık tekrarlanan küçük güncellemelerde `State` kullan.

## Özet

| Bilgi | Açıklama |
|---|---|
| Durum nerede? | `builder` dışındaki Dart değişkenlerinde. |
| `setState()` | `builder`'ı yeniden çalıştırır, yalnızca farkları günceller. |
| `State('id')` | Tek bir bloğu doğrudan değiştirir ya da okur. |
| `State` kalıcıdır | `builder` çıktısının üstüne uygulanır, `reset()` ile silinir. |
| `id` önemlidir | Eşleştirme ve `State` için gereklidir. |
| Yalnızca tarayıcıda | Sunucuda bu çağrılar boşa gider. |
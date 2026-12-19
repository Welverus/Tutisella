# Animasyon Sınıfı

Kullanıcılar bir arayüzün değiştiğini fark ettiğinde, değişimin ani olması yerine yumuşak ilerlemesi hem hoş hem de anlaşılır bir deneyim sunar. Açılan bir menü, kaybolan bir uyarı ya da yerinden kayan bir kart buna örnek verilebilir.

Tutisella!, bu tür hareketler için tarayıcının kendi animasyon sistemini kullanır. Ek bir kütüphane gerekmez. Tüm animasyon sistemi iki katmandan oluşur.

| Katman | Ne zaman kullanılır? |
|---|---|
| Animasyonlu bloklar | Bir değer değiştiğinde arayüzün yumuşakça geçiş yapmasını istediğinde. |
| `animate()` fonksiyonu | Bir bloğu kare kare kendin hareket ettirmek istediğinde. |

Her iki katman da `Motion` sınıfını kullanır. Önce onu tanıyalım.

> Parçacık efektleri ve fizik, [Oyun Kodlama](/docs/game) bölümünde anlatılır. Bu sayfa arayüz animasyonlarına odaklanır.

## 1. Motion sınıfı

`Motion`, bir hareketin ne kadar süreceğini ve nasıl hızlanıp yavaşlayacağını belirler.

```dart
const Motion(
  duration: Duration(milliseconds: 300),
  easing: 'ease-in-out',
)
```

| Parametre | Tür | Açıklama |
|---|---|---|
| `duration` | `Duration` | Hareketin süresi. Varsayılan 300 milisaniyedir. |
| `easing` | `String` | Hızlanma eğrisi. Herhangi bir CSS eğrisi olabilir. |

### Hazır hareketler

Çoğu durumda eğriyi kendin yazmana gerek kalmaz.

| Hareket | Süre | Açıklama |
|---|---|---|
| `Motion()` | 300 ms | Başı ve sonu yumuşak, genel amaçlı geçiş. |
| `Motion.linear()` | 300 ms | Sabit hızda ilerler. |
| `Motion.smooth()` | 300 ms | `Motion()` ile aynıdır. |
| `Motion.fast()` | 200 ms | Hızlı başlar, yumuşak biter. |
| `Motion.easeIn()` | 300 ms | Yavaş başlar. |
| `Motion.easeOut()` | 300 ms | Yavaş biter. |
| `Motion.spring()` | yaklaşık 700 ms | Yay gibi hafifçe sallanarak durur. |
| `Motion.elastic()` | yaklaşık 700 ms | Güçlü bir yay hareketidir. |
| `Motion.bounce()` | yaklaşık 750 ms | Zıplayarak durur. |

Hazır hareketlerin süresini değiştirebilirsin.

```dart
Motion.fast(duration: Duration(milliseconds: 120))
```

### Yay, esneme ve zıplama

Bu üç hareket, süre yerine hız ve güç alır.

```dart
Motion.spring(speed: 1.5, bounce: 0.5)
Motion.elastic(speed: 1)
Motion.bounce(speed: 1, strength: 0.8)
```

| Parametre | Aralık | Açıklama |
|---|---|---|
| `speed` | 0.1 ile 10 | Büyüdükçe hareket kısalır. |
| `bounce` | 0 ile 1 | Yayın ne kadar sallanacağını belirler. |
| `strength` | 0 ile 1 | Zıplamanın şiddetini belirler. |

Aralık dışındaki değerler otomatik olarak sınırlanır.

### Kendi eğrini yazmak

CSS eğrisini doğrudan verebilirsin.

```dart
Motion.custom(
  easing: 'cubic-bezier(0.2, 0, 0, 1)',
  duration: Duration(milliseconds: 400),
)
```

Eğriyi Dart fonksiyonu olarak da tanımlayabilirsin. `Motion.sampled`, fonksiyonunu belirli aralıklarla ölçüp tarayıcının anlayacağı bir eğriye dönüştürür.

```dart
Motion.sampled(
  duration: Duration(milliseconds: 500),
  curve: (t) => t * t,
)
```

`t`, hareketin ilerlemesidir. 0 ile 1 arasında değer alır. `samples` parametresi ölçüm sayısını belirler. Varsayılan 48'dir ve 2 ile 120 arasında tutulur.

## 2. Animasyonlu bloklar

En kolay yöntem budur. Bir değeri değiştirirsin, Tutisella! geçişi kendisi yapar.

```dart
import 'package:tutisella/tutisella.dart';

bool visible = true;

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(16),
          contents: [
            .animatedOpacity(
              opacity: visible ? 1 : 0,
              motion: Motion.smooth(),
              content: .h1('Merhaba!'),
            ),
            .button(
              text: 'Göster / Gizle',
              onClick: (details) {
                visible = !visible;
                setState();
              },
            ),
          ],
        ),
      ];
    },
  ),
];
```

Butona basıldığında `visible` değeri değişir ve `setState()` arayüzü yeniden değerlendirir. Başlık aniden kaybolmaz, 300 milisaniye boyunca solar.

Animasyonlu bloklar, içeriklerini bir `div` ile sarar ve ilgili CSS özelliğine geçiş tanımlar. Bu yüzden blokların içine istediğin başka bir bloğu koyabilirsin.

### Ortak parametreler

Tüm animasyonlu blokların ortak parametreleri vardır.

| Parametre | Açıklama |
|---|---|
| `id` | Bloğun kimliği. İsteğe bağlıdır. |
| `content` | Hareket edecek içerik. Zorunludur. |
| `motion` | Geçişin süresi ve eğrisi. Varsayılan `Motion()` değeridir. |

### Blok listesi

| Blok | Değiştirdiği özellik | Özel parametreler |
|---|---|---|
| `animatedOpacity` | Saydamlık | `opacity` (0 ile 1 arası) |
| `animatedScale` | Ölçek | `scale`, `origin` |
| `animatedRotation` | Dönüş | `turns` (tam tur sayısı), `origin` |
| `animatedSlide` | Kayma | `x`, `y` (piksel) |
| `animatedPadding` | İç boşluk | `padding`, `top`, `right`, `bottom`, `left` |
| `animatedContainer` | Birçok CSS özelliği | `decoration`, `properties` |
| `animatedPositioned` | Konum ve boyut | `left`, `right`, `top`, `bottom`, `width`, `height` |
| `animatedAlign` | Hizalama | `x`, `y` (-1 ile 1 arası), `decoration` |
| `animatedSwitcher` | İçerik değişimi | `switchKey` |
| `animatedSize` | Boyut | `animateWidth` |
| `animatedCrossFade` | İki içerik arası geçiş | `showSecond`, `first`, `second` |

Bazı örnekler.

```dart
.animatedScale(
  scale: hovered ? 1.2 : 1,
  motion: Motion.spring(),
  content: .p('Beni büyüt'),
)
```

```dart
.animatedRotation(
  turns: opened ? 0.5 : 0,
  content: .span('▼'),
)
```

```dart
.animatedSlide(
  x: 0,
  y: shown ? 0 : 40,
  motion: Motion.easeOut(),
  content: .p('Aşağıdan gelir'),
)
```

`turns` değeri tam tur sayısıdır. 0.5 yarım tur, yani 180 derece demektir.

### animatedContainer

Bu blok bir `Decoration` alır ve değişen CSS özelliklerini yumuşakça geçirir.

```dart
.animatedContainer(
  decoration: Decoration(
    width: .px(selected ? 200 : 100),
    height: .px(100),
    backgroundColor: selected ? Colors.turquoise : Color(0x444444),
  ),
  motion: Motion.smooth(),
  content: .p('Kutu'),
)
```

Varsayılan olarak genişlik, yükseklik, renkler, kenarlık, gölge, boşluklar, saydamlık ve dönüşüm özellikleri izlenir. Yalnızca belirli özellikleri izlemek istersen `properties` parametresini kullan.

```dart
.animatedContainer(
  properties: ['background-color'],
  decoration: Decoration(
    backgroundColor: active ? Colors.turquoise : Color(0x444444),
  ),
  content: .p('Sadece renk geçişi'),
)
```

### animatedAlign

`x` ve `y` değerleri -1 ile 1 arasındadır. `(-1, -1)` sol üst, `(0, 0)` orta, `(1, 1)` sağ alt köşedir.

```dart
.animatedAlign(
  x: right ? 1 : -1,
  y: 0,
  decoration: Decoration(
    width: .px(300),
    height: .px(80),
  ),
  content: .p('Nokta'),
)
```

## 3. İçerik değişimini canlandırmak

Bazı geçişler tek bir değerden ibaret değildir. Bunun için üç özel blok vardır.

### animatedSwitcher

İçerik, `switchKey` değiştiğinde yumuşakça yenilenir.

```dart
.animatedSwitcher(
  switchKey: 'sayfa-$pageIndex',
  motion: Motion.fast(),
  content: .p('Sayfa $pageIndex'),
)
```

Anahtar aynı kaldığı sürece içerik değişse bile animasyon oynamaz. Anahtarı, içeriği tanımlayan bir değerle üret.

### animatedSize

İçerik uzayıp kısaldığında boyut ani sıçramaz, yumuşakça uyum sağlar. Varsayılan olarak yalnızca yükseklik canlandırılır.

```dart
.animatedSize(
  motion: Motion.smooth(),
  animateWidth: false,
  content: .column(
    contents: [
      .p('Başlık'),
      if (expanded) .p('Ayrıntılı açıklama burada görünür.'),
    ],
  ),
)
```

### animatedCrossFade

İki içerikten biri solarken diğeri belirir. İkisi aynı alanı paylaşır.

```dart
.animatedCrossFade(
  showSecond: loggedIn,
  first: .p('Giriş yap'),
  second: .p('Hoş geldin!'),
  motion: Motion.smooth(),
)
```

Gizli olan içerik tıklanamaz ve ekran okuyuculardan da gizlenir.

## 4. animate() ile kare kare hareket

Animasyonlu bloklar iki durum arasında geçiş yapar. Daha karmaşık hareketler için `animate()` fonksiyonunu kullan. Örneğin sallanan bir kutu ya da ekrana süzülerek giren bir kart.

`animate()`, bir bloğu kimliği (`id`) üzerinden bulur. Bu yüzden hareket ettireceğin bloğa bir `id` vermelisin.

```dart
.column(
  contents: [
    .p('Beni salla', id: 'kutu'),
    .button(
      text: 'Salla',
      onClick: (details) {
        animate(
          'kutu',
          motion: Motion(duration: Duration(milliseconds: 400)),
          frames: [
            MotionFrame(styles: {'transform': 'translateX(0)'}),
            MotionFrame(styles: {'transform': 'translateX(-12px)'}),
            MotionFrame(styles: {'transform': 'translateX(12px)'}),
            MotionFrame(styles: {'transform': 'translateX(0)'}),
          ],
        );
      },
    ),
  ],
)
```

Burada `setState()` çağırmana gerek yoktur. `animate()` arayüzü yeniden oluşturmaz, tarayıcıdaki mevcut elemanı doğrudan hareket ettirir.

### MotionFrame

Her kare, o andaki CSS değerlerini tanımlar.

| Parametre | Tür | Açıklama |
|---|---|---|
| `styles` | `Map<String, String>` | CSS özellikleri ve değerleri. Zorunludur. |
| `offset` | `double?` | Karenin hareket içindeki yeri. 0 başlangıç, 1 bitiştir. |
| `easing` | `String?` | Bu kareden sonraki parçanın eğrisi. |

`offset` verilmezse kareler eşit aralıklarla dağıtılır. En az iki kare vermelisin. Daha azı verirsen animasyon başlamaz.

```dart
frames: [
  MotionFrame(offset: 0, styles: {'opacity': '0'}),
  MotionFrame(offset: 0.8, styles: {'opacity': '1'}),
  MotionFrame(offset: 1, styles: {'opacity': '1'}),
]
```

### animate() parametreleri

| Parametre | Varsayılan | Açıklama |
|---|---|---|
| `id` | zorunlu | Hareket edecek bloğun kimliği. |
| `frames` | zorunlu | `MotionFrame` listesi. |
| `motion` | `Motion()` | Süre ve eğri. |
| `delay` | sıfır | Başlamadan önceki bekleme. |
| `repeat` | `1` | Tekrar sayısı. `0` sonsuz tekrar demektir. |
| `direction` | `normal` | Hareketin yönü. |
| `keepEnd` | `false` | `true` ise hareket bitince son karede kalır. |
| `respectReducedMotion` | `true` | Kullanıcı hareketi azaltmak istiyorsa animasyonu atlar. |

### Yön

| Değer | Anlamı |
|---|---|
| `MotionDirection.normal` | Baştan sona. |
| `MotionDirection.reverse` | Sondan başa. |
| `MotionDirection.alternate` | Gidiş ve dönüş sırayla. |
| `MotionDirection.alternateReverse` | Önce dönüş, sonra gidiş. |

Sonsuza kadar nefes alan bir kutu şöyle yazılır.

```dart
animate(
  'kutu',
  motion: Motion.smooth(duration: Duration(seconds: 1)),
  repeat: 0,
  direction: .alternate,
  frames: [
    MotionFrame(styles: {'scale': '1'}),
    MotionFrame(styles: {'scale': '1.1'}),
  ],
);
```

### Hareket bitince son karede kalmak

Varsayılan olarak hareket bittiğinde eleman eski haline döner. Son halinde kalmasını istiyorsan `keepEnd: true` kullan.

```dart
animate(
  'kart',
  keepEnd: true,
  frames: [
    MotionFrame(styles: {'opacity': '0', 'translate': '0 24px'}),
    MotionFrame(styles: {'opacity': '1', 'translate': '0 0'}),
  ],
);
```

### Aynı bloğa yeni animasyon

Bir bloğa yeni `animate()` çağrısı yapıldığında, o bloktaki önceki animasyon iptal edilir. Aynı anda iki animasyon çakışmaz.

## 5. MotionPlayer ile kontrol

`animate()`, bir `MotionPlayer` döndürür. Bunu saklayıp animasyonu yönetebilirsin. Fonksiyon `Future` döndürdüğü için `await` ile beklenir.

```dart
MotionPlayer? oyuncu;

.button(
  text: 'Başlat',
  onClick: (details) async {
    oyuncu = await animate('kutu', frames: kareler, repeat: 0);
  },
),
.button(
  text: 'Duraklat',
  onClick: (details) => oyuncu?.pause(),
),
```

| Üye | Açıklama |
|---|---|
| `finished` | Animasyon bitince tamamlanan `Future<bool>`. Normal bitişte `true`, iptalde `false` döner. |
| `isPlaying` | Animasyon şu an çalışıyor mu? |
| `pause()` | Duraklatır. |
| `resume()` | Kaldığı yerden devam ettirir. |
| `reverse()` | Yönü tersine çevirir. |
| `cancel()` | İptal eder. Eleman eski haline döner. |
| `finish()` | Hemen son kareye atlar. |
| `seek(zaman)` | Belirtilen ana gider. |
| `setSpeed(hız)` | Oynatma hızını değiştirir. 1 normal, 2 iki katıdır. |

Bir animasyon bitince bir şey yapmak istersen `finished` değerini beklemen yeterlidir.

```dart
final oyuncu = await animate('kutu', frames: kareler);
final bitti = await oyuncu?.finished ?? false;
if (bitti) {
  print('Animasyon tamamlandı.');
}
```

### Tek bloğu durdurmak

```dart
stopAnimation('kutu');
stopAllAnimations();
```

`stopAnimation` bir bloğun, `stopAllAnimations` sayfadaki tüm animasyonları iptal eder.

## 6. MotionPath ile eğri üzerinde hareket

`MotionPath.quadratic`, başlangıç ve bitiş noktası arasında kavisli bir yol için hazır kareler üretir. Kontrol noktası, eğrinin hangi yöne büküleceğini belirler.

```dart
animate(
  'top',
  motion: Motion.easeOut(duration: Duration(milliseconds: 800)),
  frames: MotionPath.quadratic(
    startX: 0,
    startY: 0,
    controlX: 120,
    controlY: -160,
    endX: 240,
    endY: 0,
  ),
);
```

Koordinatlar piksel cinsindendir ve bloğun bulunduğu yere göre hesaplanır. `samples` ile eğrinin kare sayısını belirleyebilirsin. Varsayılan 32'dir ve 2 ile 120 arasında tutulur.

## 7. MotionTimeline ile sıralı ve eş zamanlı hareket

Birden fazla animasyonu düzenli çalıştırmak için `MotionTimeline` kullanılır. Her adım, bir animasyonu başlatan fonksiyondur.

### Sıralı

```dart
final zaman = MotionTimeline([
  () => animate('a', frames: [
    MotionFrame(styles: {'opacity': '0'}),
    MotionFrame(styles: {'opacity': '1'}),
  ]),
  () => animate('b', frames: [
    MotionFrame(styles: {'opacity': '0'}),
    MotionFrame(styles: {'opacity': '1'}),
  ]),
]);
await zaman.play();
```

`a` bitince `b` başlar.

### Eş zamanlı

```dart
await zaman.play(parallel: true);
```

Tüm adımlar aynı anda başlar.

`play()` bir `Future<bool>` döndürür. Tüm adımlar kesintisiz tamamlanırsa `true` verir. Biri iptal edilirse ya da bulunamazsa `false` verir. Zaman çizelgesi zaten çalışırken tekrar `play()` çağırırsan hemen `false` döner.

| Üye | Açıklama |
|---|---|
| `play({parallel})` | Çizelgeyi başlatır. |
| `pause()` | Çalışan adımları duraklatır. |
| `resume()` | Duraklatılanları devam ettirir. |
| `cancel()` | Çizelgeyi ve çalışan adımları iptal eder. |

## 8. Hareketi azaltma tercihi

Bazı kullanıcılar, hareketli içerikten rahatsız oldukları için işletim sistemlerinde "hareketi azalt" ayarını açarlar. Tutisella! bu ayara saygı duyar.

- `animate()` çağrıları, ayar açıksa süresiz ve gecikmesiz, tek seferde uygulanır.
- `animatedSwitcher` ve `animatedSize` geçişleri atlanır.

Bir animasyon bilgi taşıyorsa ve her durumda görülmesi gerekiyorsa `respectReducedMotion: false` verebilirsin. Ancak bunu yalnızca gerçekten gerekli olduğunda yap.

## 9. Sunucu ve istemci

Animasyonlar tarayıcıda çalışır.

- Animasyonlu blokların başlangıç değerleri sunucuda HTML olarak üretilir.
- `animate()`, `stopAnimation()` ve `stopAllAnimations()` sunucuda hiçbir şey yapmaz. `animate()` sunucuda `null` döndürür.

Bu yüzden `animate()` fonksiyonunu olay fonksiyonlarında ya da `pageStarted` içinde çağır. Sayfa oluşturulurken, yani `builder` içinde çağırırsan eleman henüz tarayıcıda olmadığı için hiçbir şey olmaz.

```dart
Page(
  path: '/',
  pageStarted: () {
    animate(
      'baslik',
      frames: [
        MotionFrame(styles: {'opacity': '0', 'translate': '0 16px'}),
        MotionFrame(styles: {'opacity': '1', 'translate': '0 0'}),
      ],
    );
  },
  builder: (data) => [
    .h1('Hoş geldin', id: 'baslik'),
  ],
)
```

## 10. Sık yapılan hatalar

**Animasyon hiç oynamıyor.**
`animate()` ile verdiğin `id` değerinin, bloktaki `id` ile aynı olduğundan emin ol. Bulunamayan bir kimlik hata vermez, yalnızca `null` döndürür.

**Animasyonlu blokta geçiş görünmüyor.**
Değeri değiştirdikten sonra `setState()` çağırdığından emin ol. Ayrıca `animatedOpacity` için `opacity`, `animatedScale` için `scale` gibi doğru parametrenin değiştiğini kontrol et.

**Animasyon bitince eski haline dönüyor.**
`keepEnd: true` kullan.

**Tek kare verdim, animasyon başlamadı.**
En az iki `MotionFrame` gerekir.

**Hareket çok sert.**
`Motion.spring()` yerine `Motion.smooth()` ya da `Motion.easeOut()` dene. Süreyi 200 ile 400 milisaniye arasında tutmak çoğu arayüz için yeterlidir.

**Animasyonlar bazı kullanıcılarda hiç görünmüyor.**
Kullanıcının işletim sisteminde hareketi azaltma ayarı açık olabilir. Bu beklenen davranıştır.
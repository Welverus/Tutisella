# Oyun Kodlama

Tutisella! içerisinde web siteleri ve kullanıcı arayüzlerinin yanı sıra iki boyutlu tarayıcı oyunları da geliştirebilirsin.

Tutisella!, oyun geliştirme sürecinde ihtiyaç duyabileceğin çizim yüzeyi, oyun döngüsü, klavye kontrolleri, dokunmatik ekran desteği, fizik hesaplamaları, çarpışma algılama ve parçacık efektleri gibi çeşitli mekanizmalar sunar.

Bu bölümde bu mekanizmaların nasıl çalıştığını inceleyecek ve öğrendiklerimizi kullanarak oynanabilir bir oyun geliştireceğiz.

## 1. Tutisella!'nın oyun mimarisi

Bir web oyunu geliştirirken kullanıcı arayüzlerinden farklı bir çalışma modeline ihtiyaç duyarız.

Normal bir web uygulamasında arayüz genellikle bir kullanıcı etkileşimi veya veri değişikliği sonucunda güncellenir. Bir oyunda ise nesnelerin konumları, fiziksel durumları ve görüntüleri sürekli olarak değerlendirilir.

Tutisella!'nın oyun sistemi bu işlemleri gerçekleştirmek için aşağıdaki yapıları sunar.

| Sınıf veya fonksiyon | Görevi |
|---|---|
| `Block.gameSurface()` | Oyun yüzeyini oluşturur. |
| `startGame()` | Oyun döngüsünü başlatır. |
| `GameLoop` | Oyun döngüsünü ve kullanıcı girdilerini yönetir. |
| `GameCanvas` | İki boyutlu çizim işlemlerini gerçekleştirir. |
| `PhysicsWorld` | Fizik simülasyonunu yönetir. |
| `PhysicsBody` | Fiziksel oyun nesnelerini temsil eder. |
| `PhysicsCollision` | Çarpışma bilgilerini taşır. |
| `ParticleEmitter` | Parçacık efektleri oluşturur. |
| `getGame()` | Başlatılmış bir oyun döngüsüne erişir. |
| `stopGame()` | Belirtilen oyunu durdurur. |
| `stopAllGames()` | Bütün oyun döngülerini durdurur. |

Bu yapılar Tutisella! paketinin içerisinde bulunmaktadır. Temel bir iki boyutlu oyun geliştirmek için ek bir oyun kütüphanesi kurmana gerek yoktur.

## 2. Oyun yüzeyi oluşturmak

İlk olarak oyunumuzun görüntüleneceği bir alan oluşturmamız gerekir.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
)
```

`gameSurface()` metodu tarayıcı içerisinde bir HTML `canvas` elemanı oluşturur.

Canvas, JavaScript aracılığıyla programatik olarak çizim yapabileceğimiz bir HTML elemanıdır.

| Parametre | Tür | Varsayılan | Açıklama |
|---|---|---|---|
| `id` | `String` | Zorunlu | Oyun yüzeyinin kimliğini belirler. |
| `width` | `int` | `800` | Çizim alanının genişliğini belirler. |
| `height` | `int` | `600` | Çizim alanının yüksekliğini belirler. |
| `decoration` | `Decoration?` | `null` | Oyun yüzeyinin CSS görünümünü düzenler. |

Diğer Block yapılarında olduğu gibi oyun yüzeyinin görünümünü de özelleştirebilirsin.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
  decoration: Decoration(
    borderRadius: .px(16),
  ),
)
```

Tutisella! oyun yüzeyine varsayılan olarak aşağıdaki CSS özelliklerini uygular.

```css
display: block;
max-width: 100%;
height: auto;
touch-action: none;
```

Bu özellikler oyun yüzeyinin dar ekranlara uyum sağlamasına ve dokunmatik etkileşimlerin yönetilmesine yardımcı olur.

### Koordinat sistemi

Canvas üzerinde koordinat sisteminin başlangıç noktası sol üst köşedir.

```text
(0, 0) ──────────────────────► X
   │
   │
   │           (400, 300)
   │                ●
   │
   │
   ▼
   Y                       (800, 600)
```

- `x` değeri arttıkça nesne sağa hareket eder.
- `x` değeri azaldıkça nesne sola hareket eder.
- `y` değeri arttıkça nesne aşağı hareket eder.
- `y` değeri azaldıkça nesne yukarı hareket eder.

800 × 600 boyutlarındaki bir oyun yüzeyinin merkezi `(400, 300)` koordinatıdır.

[Kaynak kodu incele | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

[MDN | Canvas API](https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API)

## 3. İlk oyunumuzu başlatmak

Oyun yüzeyini oluşturduktan sonra `startGame()` fonksiyonuyla oyun döngüsünü başlatabiliriz.

Aşağıdaki örneği `app.dart` içerisinde kullanabilirsin.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: () {
      startGame(
        'my-game',

        update: (game, delta) {
          // Oyun mantığı
        },

        draw: (game) {
          final canvas = game.canvas;

          canvas.clear('#171717');

          canvas.circle(
            400,
            300,
            40,
            color: '#40E0D0',
          );
        },
      );
    },

    builder: (data) => [
      Block.gameSurface(
        id: 'my-game',
        width: 800,
        height: 600,
      ),
    ],
  ),
];
```

Bu örneği çalıştırdığında koyu renkli bir arka planın merkezinde turkuaz bir daire göreceksin.

Burada `startGame()` fonksiyonunu `pageStarted` içerisinde çağırdığımıza dikkat et.

Oyun sistemi tarayıcıdaki Canvas elemanına ihtiyaç duyar. `pageStarted`, sayfanın istemci tarafında hazırlanmasının ardından çalıştığı için oyun döngüsünü başlatmak açısından uygun bir noktadır.

`builder` fonksiyonu birden fazla kez çalıştırılabileceğinden oyun döngüsünü doğrudan `builder` içerisinde başlatmamalısın.

## 4. Oyun döngüsü nasıl çalışır?

Oyun programlamasının temel kavramlarından biri **Game Loop**, Türkçe karşılığıyla **Oyun Döngüsü** kavramıdır.

Bir oyun çalıştığı sürece genellikle aşağıdaki işlemler tekrarlanır.

```text
Oyun başlatılır
       │
       ▼
Kullanıcı girdilerini oku
       │
       ▼
Oyun mantığını güncelle
       │
       ▼
Fizik hesaplamalarını gerçekleştir
       │
       ▼
Çarpışmaları değerlendir
       │
       ▼
Görüntüyü çiz
       │
       └──────► Döngüyü tekrarla
```

Tutisella! bu işlemleri iki temel fonksiyon üzerinden organize eder.

```dart
startGame(
  'my-game',
  update: (game, delta) {},
  draw: (game) {},
);
```

### Update

`update` fonksiyonu oyun durumunun güncellenmesinden sorumludur.

Bu fonksiyon içerisinde aşağıdaki işlemleri gerçekleştirebilirsin.

- Oyuncunun hareket ettirilmesi.
- Klavye ve dokunmatik girdilerin değerlendirilmesi.
- Düşmanların konumlarının güncellenmesi.
- Fizik simülasyonunun ilerletilmesi.
- Puan ve can hesaplamaları.
- Oyunun kazanma veya kaybetme koşullarının kontrol edilmesi.

### Draw

`draw` fonksiyonu oyunun mevcut durumunun çizilmesinden sorumludur.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.circle(
    playerX,
    playerY,
    20,
    color: '#FFFFFF',
  );
},
```

Her çizimden önce Canvas temizlenmezse önceki karelerde çizilmiş nesneler yüzey üzerinde kalabilir.

Bazı görsel efektlerde bu davranış bilinçli olarak kullanılabilir.

### StartGame parametreleri

```dart
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
})
```

| Parametre | Açıklama |
|---|---|
| `id` | Oyun yüzeyinin kimliği. |
| `update` | Oyun mantığını güncelleyen fonksiyon. |
| `draw` | Oyun görüntüsünü oluşturan fonksiyon. |
| `updatesPerSecond` | Saniye başına hedeflenen mantıksal güncelleme sayısı. |
| `maxStepsPerFrame` | Bir görüntü karesinde gerçekleştirilebilecek maksimum güncelleme sayısı. |

`updatesPerSecond` değeri 1 ile 240, `maxStepsPerFrame` değeri ise 1 ile 30 arasında olmalıdır.

Geçersiz bir yapılandırma kullanıldığında veya Canvas elemanı bulunamadığında `startGame()` geriye `null` döndürebilir.

[Kaynak kodu incele | Oyun döngüsü](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart)

## 5. Delta Time ve FPS

Oyun programlamasında sık yapılan hatalardan biri hareket miktarını doğrudan görüntülenen kare sayısına bağlamaktır.

Aşağıdaki kodu inceleyelim.

```dart
double playerX = 0;

draw: (game) {
  playerX += 5;
},
```

Oyuncu her çizim karesinde 5 birim hareket edecektir.

| FPS | Bir saniyede hareket edilen mesafe |
|---|---|
| 30 FPS | 150 birim |
| 60 FPS | 300 birim |
| 120 FPS | 600 birim |

Bu durumda farklı görüntüleme hızlarına sahip cihazlarda oyun farklı hızlarda çalışacaktır.

Bu problemi çözmek için zaman tabanlı hareket hesaplamaları kullanabiliriz.

```dart
double playerX = 0;
double speed = 300;

update: (game, delta) {
  playerX += speed * delta;
},
```

Burada kullandığımız matematiksel ilişki oldukça basittir.

```text
Mesafe = Hız × Zaman
```

`speed` değişkeni saniyede hareket edilmesini istediğimiz mesafeyi, `delta` ise güncelleme adımının saniye cinsinden süresini temsil eder.

### Tutisella!'da sabit zaman adımı

Tutisella! oyun döngüsünde **Fixed Timestep**, yani sabit zaman adımı yaklaşımını kullanır.

Varsayılan yapılandırmada saniyede 120 mantıksal güncelleme hedeflenir.

```text
delta = 1 / 120

delta ≈ 0.008333 saniye
```

Bir görüntü karesinde birden fazla `update` işlemi gerçekleştirilebilir.

```text
60 FPS görüntüleme
120 güncelleme/saniye

Kare 1 → Update → Update → Draw
Kare 2 → Update → Update → Draw
Kare 3 → Update → Update → Draw
```

Bu gösterim ideal zamanlama koşullarını temsil eder. Gerçek güncelleme sayısı tarayıcı zamanlamasına ve sistem performansına bağlıdır.

Tutisella!, uzun süreli gecikmelerde biriken güncellemelerin kontrolsüz biçimde çalışmasını engellemek için bir karede işlenecek süreyi ve güncelleme sayısını sınırlandırır.

Görüntü karelerinin zamanlanması tarayıcının `requestAnimationFrame()` mekanizmasıyla gerçekleştirilir.

[Kaynak kodu incele | Sabit zaman adımı algoritması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L255-L283)

[MDN | requestAnimationFrame](https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame)

## 6. GameLoop sınıfı

`update` ve `draw` fonksiyonlarında kullandığımız `game` parametresi bir `GameLoop` nesnesidir.

```dart
update: (GameLoop game, double delta) {
  // ...
},
```

Bu nesne üzerinden oyunun çalışma durumuna, zaman bilgilerine ve kullanıcı girdilerine erişebiliriz.

| Özellik | Tür | Açıklama |
|---|---|---|
| `canvas` | `GameCanvas` | Oyunun çizim yüzeyi. |
| `isRunning` | `bool` | Oyun döngüsünün çalışma durumu. |
| `fps` | `double` | Yumuşatılmış görüntüleme hızı tahmini. |
| `elapsed` | `double` | Simülasyonda geçen toplam süre. |
| `delta` | `double` | Son görüntü kareleri arasında geçen süre. |
| `pointerX` | `double` | İşaretçinin yatay koordinatı. |
| `pointerY` | `double` | İşaretçinin dikey koordinatı. |
| `pointerDown` | `bool` | İşaretçinin basılı olma durumu. |
| `keyDown()` | `bool` | Belirtilen tuşun basılı olup olmadığı. |

Örneğin oyunun FPS ve süre bilgilerini ekrana yazdırabiliriz.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.text(
    'FPS: ${game.fps.toStringAsFixed(0)}',
    20,
    30,
  );

  canvas.text(
    'Süre: ${game.elapsed.toStringAsFixed(1)}',
    20,
    60,
  );
},
```

> `update` fonksiyonuna verilen `delta` ile `game.delta` farklı değerleri temsil eder. Hareket ve fizik hesaplamalarında `update` fonksiyonuna verilen sabit zaman adımını kullanmalısın.

[Kaynak kodu incele | GameLoop ve GameCanvas](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart)

## 7. GameCanvas ile çizim yapmak

`GameCanvas`, Tutisella!'nın iki boyutlu çizim işlemlerini gerçekleştiren sınıfıdır.

```dart
final canvas = game.canvas;
```

### Arka planı temizlemek

```dart
canvas.clear('#171717');
```

Herhangi bir renk vermeden de yüzeyi temizleyebilirsin.

```dart
canvas.clear();
```

### Dikdörtgen çizmek

```dart
canvas.rectangle(
  100,
  150,
  200,
  80,
  color: '#2196F3',
);
```

Parametreler sırasıyla `x`, `y`, genişlik ve yüksekliği temsil eder.

Dikdörtgen çiziminde koordinatlar sol üst köşeyi belirtir.

### Daire çizmek

```dart
canvas.circle(
  400,
  300,
  50,
  color: '#FF9800',
);
```

Parametreler sırasıyla merkez koordinatları ve yarıçapı temsil eder.

### Çizgi çizmek

```dart
canvas.line(
  100,
  100,
  500,
  300,
  color: '#FFFFFF',
  width: 4,
);
```

İlk iki değer başlangıç noktasını, diğer iki değer bitiş noktasını belirtir.

### Metin çizmek

```dart
canvas.text(
  'Puan: 150',
  20,
  40,
  color: '#FFFFFF',
  font: 'bold 24px Arial',
);
```

### Çizim yüzeyinin boyutlarını okumak

```dart
final width = canvas.width;
final height = canvas.height;
```

Böylece çizimlerini belirli bir çözünürlüğe bağımlı olmadan konumlandırabilirsin.

```dart
canvas.circle(
  canvas.width / 2,
  canvas.height / 2,
  30,
  color: '#40E0D0',
);
```

### Dönüşüm işlemleri

GameCanvas aşağıdaki dönüşüm metotlarını da destekler.

| Metot | Görevi |
|---|---|
| `save()` | Mevcut çizim durumunu saklar. |
| `restore()` | Saklanan çizim durumunu geri yükler. |
| `translate(x, y)` | Koordinat sisteminin başlangıç noktasını taşır. |
| `rotate(radians)` | Koordinat sistemini radyan cinsinden döndürür. |
| `scale(x, y)` | Koordinat sistemini ölçeklendirir. |
| `opacity(value)` | Çizimlerin saydamlığını belirler. |

Örneğin sürekli dönen bir kare oluşturalım.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.save();

  canvas.translate(
    canvas.width / 2,
    canvas.height / 2,
  );

  canvas.rotate(game.elapsed);

  canvas.rectangle(
    -40,
    -40,
    80,
    80,
    color: '#40E0D0',
  );

  canvas.restore();
},
```

`save()` ve `restore()` kullanarak dönüşüm işlemlerinin daha sonra yapılacak çizimleri etkilemesini önledik.

## 8. Klavye kontrolleri

Bir oyundaki karakteri klavye üzerinden hareket ettirmek için `keyDown()` metodundan yararlanabiliriz.

```dart
double playerX = 400;
double playerY = 300;

const speed = 250.0;
```

Oyuncunun konumunu `update` içerisinde değiştirelim.

```dart
update: (game, delta) {
  if (game.keyDown('ArrowLeft')) {
    playerX -= speed * delta;
  }

  if (game.keyDown('ArrowRight')) {
    playerX += speed * delta;
  }

  if (game.keyDown('ArrowUp')) {
    playerY -= speed * delta;
  }

  if (game.keyDown('ArrowDown')) {
    playerY += speed * delta;
  }
},
```

Ardından oyuncuyu çizelim.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.circle(
    playerX,
    playerY,
    20,
    color: '#40E0D0',
  );
},
```

Tutisella! klavye girdilerini tarayıcının `KeyboardEvent.code` değerleri üzerinden takip eder.

| Tuş | Kullanılan kod |
|---|---|
| A | `KeyA` |
| D | `KeyD` |
| W | `KeyW` |
| S | `KeyS` |
| Boşluk | `Space` |
| Enter | `Enter` |
| Escape | `Escape` |
| Sol ok | `ArrowLeft` |
| Sağ ok | `ArrowRight` |
| Yukarı ok | `ArrowUp` |
| Aşağı ok | `ArrowDown` |

Klavye olayları oyun yüzeyine bağlanır. Bu nedenle klavye kontrollerini kullanabilmek için Canvas elemanının odaklanmış olması gerekir.

Oyun yüzeyine tıklamak veya dokunmak otomatik olarak odaklanmasını sağlar.

İstersen odağı programatik olarak da verebilirsin.

```dart
State('my-game').focus();
```

### Oyuncuyu oyun alanında tutmak

Oyuncunun ekranın dışına çıkmasını önlemek için Dart'ın `clamp()` metodunu kullanabiliriz.

```dart
const radius = 20.0;

playerX = playerX.clamp(
  radius,
  game.canvas.width - radius,
).toDouble();

playerY = playerY.clamp(
  radius,
  game.canvas.height - radius,
).toDouble();
```

Böylece oyuncunun tamamı oyun yüzeyinin sınırları içerisinde tutulur.

## 9. Fare ve dokunmatik ekran kontrolleri

Tutisella! fare, dokunmatik ekran ve kalem gibi işaretçi aygıtlarını Pointer Events mekanizması üzerinden yönetir.

```dart
update: (game, delta) {
  if (game.pointerDown) {
    playerX = game.pointerX;
    playerY = game.pointerY;
  }
},
```

Bu örnekte oyuncu, kullanıcı fare düğmesine bastığında veya ekrana dokunduğunda ilgili koordinata taşınır.

| Özellik | Açıklama |
|---|---|
| `pointerX` | İşaretçinin oyun yüzeyindeki yatay konumu |
| `pointerY` | İşaretçinin oyun yüzeyindeki dikey konumu |
| `pointerDown` | İşaretçinin basılı olup olmadığı |

Tutisella! işaretçi koordinatlarını Canvas'ın gerçek çizim çözünürlüğüne dönüştürür.

Örneğin 800 piksel genişliğinde bir oyun yüzeyinin CSS ile 400 piksel genişliğinde görüntülendiğini düşünelim.

Kullanıcı görüntülenen alanın yatay merkezine dokunduğunda `pointerX` değeri yaklaşık olarak `400` olur.

Böylece farklı ekran boyutlarında koordinat dönüşümünü ayrıca gerçekleştirmen gerekmez.

[Kaynak kodu incele | Klavye ve işaretçi yönetimi](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L167-L253)

## 10. Fizik sistemi

Tutisella! iki boyutlu oyun nesneleri arasında hareket, yer çekimi, sürtünme, sekme ve çarpışma hesaplamaları gerçekleştirebilen bir fizik sistemi sunar.

Bu sistemin merkezinde iki temel sınıf bulunmaktadır.

- `PhysicsWorld`
- `PhysicsBody`

### PhysicsWorld

`PhysicsWorld`, fiziksel nesnelerin bulunduğu simülasyon ortamını temsil eder.

```dart
final world = PhysicsWorld(
  gravityX: 0,
  gravityY: 980,
  collisionIterations: 3,
);
```

| Parametre | Varsayılan | Açıklama |
|---|---|---|
| `gravityX` | `0` | Yatay yer çekimi ivmesi |
| `gravityY` | `980` | Dikey yer çekimi ivmesi |
| `collisionIterations` | `3` | Çarpışma çözümleme tekrar sayısı |
| `onCollision` | `null` | Çarpışma gerçekleştiğinde çağrılan fonksiyon |

### PhysicsBody

`PhysicsBody`, fizik simülasyonuna katılan bir nesneyi temsil eder.

Dikdörtgen bir nesne oluşturalım.

```dart
final player = PhysicsBody(
  id: 'player',
  x: 200,
  y: 100,
  width: 50,
  height: 80,
  mass: 1,
);
```

Dairesel bir nesne oluşturmak için `PhysicsBody.circle()` kurucusunu kullanabiliriz.

```dart
final ball = PhysicsBody.circle(
  id: 'ball',
  x: 400,
  y: 100,
  radius: 25,
  bounce: 0.8,
);
```

Fizik nesnelerinde `x` ve `y` değerleri nesnenin merkezini temsil eder. Bu ayrıntı özellikle dikdörtgen çizimlerinde önemlidir.

### Fizik nesnesinin özellikleri

| Özellik | Açıklama |
|---|---|
| `x`, `y` | Nesnenin merkez koordinatları |
| `width`, `height` | Nesnenin boyutları |
| `velocityX`, `velocityY` | Yatay ve dikey hız |
| `accelerationX`, `accelerationY` | Yatay ve dikey ivme |
| `mass` | Nesnenin kütlesi |
| `gravity` | Yer çekiminin nesne üzerindeki etkisini belirleyen çarpan |
| `bounce` | Çarpışma sonrası sekme katsayısı |
| `friction` | Temas sırasındaki sürtünme katsayısı |
| `drag` | Hareket direnci |
| `fixed` | Nesnenin fizik hesaplamalarıyla hareket ettirilmesini engeller. |
| `solid` | Çarpışmalara fiziksel tepki uygulanmasını yönetir. |
| `speed` | Nesnenin anlık hız büyüklüğü |
| `left`, `right` | Nesnenin yatay sınırları |
| `top`, `bottom` | Nesnenin dikey sınırları |

### Fizik dünyasına nesne eklemek

```dart
world.add(player);
world.add(ball);
```

Nesnelerin fiziksel güncellemelerini gerçekleştirmek için oyun döngüsünde `step()` metodunu çağırmalısın.

```dart
update: (game, delta) {
  world.step(delta);
},
```

Fizik nesnelerini görüntülemek için `GameCanvas.body()` metodundan yararlanabiliriz.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.body(
    player,
    color: '#2196F3',
  );

  canvas.body(
    ball,
    color: '#FF9800',
  );
},
```

Fizik sistemi nesnelerin konumlarını hesaplar. Bu nesnelerin hangi renklerle ve nasıl görüntüleneceğini ise çizim fonksiyonu belirler.

## 11. Yer çekimi ve çarpışma

Basit bir fizik simülasyonu oluşturalım.

Amacımız yer çekiminin etkisiyle aşağı düşen ve zemine çarptığında seken bir top oluşturmak.

```dart
void startSimulation() {
  final world = PhysicsWorld(
    gravityY: 980,
  );

  final ball = PhysicsBody.circle(
    x: 400,
    y: 100,
    radius: 30,
    bounce: 0.85,
    velocityX: 150,
  );

  world.add(ball);

  world.addBounds(
    width: 800,
    height: 600,
    bounce: 1,
  );

  startGame(
    'my-game',

    update: (game, delta) {
      world.step(delta);
    },

    draw: (game) {
      final canvas = game.canvas;

      canvas.clear('#171717');

      canvas.body(
        ball,
        color: '#FF9800',
      );
    },
  );
}
```

Bu fonksiyonu sayfa başlatıldığında çağırabiliriz.

```dart
Page(
  path: '/',
  pageStarted: startSimulation,
  builder: (data) => [
    Block.gameSurface(
      id: 'my-game',
      width: 800,
      height: 600,
    ),
  ],
)
```

`addBounds()` metodu fizik dünyasının çevresine dört sabit sınır nesnesi ekler.

```text
┌──────────────────────────┐
│                          │
│          ●               │
│          ↓               │
│          ↓               │
│                          │
│                          │
└──────────────────────────┘
```

Top zemine ulaştığında fizik sistemi çarpışmayı algılar ve sekme katsayısına göre hızını günceller.

### Çarpışmaları dinlemek

```dart
final world = PhysicsWorld(
  onCollision: (collision) {
    print(collision.first.id);
    print(collision.second.id);
  },
);
```

`PhysicsCollision` nesnesi aşağıdaki bilgileri taşır.

| Özellik | Açıklama |
|---|---|
| `first` | Çarpışmaya katılan ilk nesne |
| `second` | Çarpışmaya katılan ikinci nesne |
| `normalX` | Temas normalinin yatay bileşeni |
| `normalY` | Temas normalinin dikey bileşeni |
| `depth` | Nesnelerin birbirine nüfuz etme miktarı |

Tutisella!'nın fizik sistemi aşağıdaki şekil eşleşmelerini destekler.

- Dikdörtgen – Dikdörtgen
- Daire – Daire
- Daire – Dikdörtgen

Mevcut fizik sistemi eksenlere hizalı dikdörtgenlerle çalışır. Döndürülmüş çokgenlerin fiziksel çarpışmalarını hesaplamaz.

### Solid ve Fixed arasındaki fark

```dart
final platform = PhysicsBody(
  x: 400,
  y: 550,
  width: 300,
  height: 30,
  fixed: true,
);
```

`fixed: true` fiziksel kuvvetler sonucunda hareket etmeyen bir platform oluşturmamızı sağlar.

```dart
final coin = PhysicsBody.circle(
  x: 300,
  y: 200,
  radius: 15,
  gravity: 0,
  solid: false,
);
```

`solid: false` kullanıldığında temas algılanabilir ancak nesnelerin birbirlerini fiziksel olarak uzaklaştırması engellenir.

Bu özellik toplanabilir nesneler, kontrol noktaları ve tetikleme alanları oluşturmak için kullanışlıdır.

> Birbirleriyle temas etmeye devam eden nesneler birden fazla fizik adımında çarpışma bildirimi üretebilir. Puanlama işlemlerinde aynı nesnenin tekrar tekrar sayılmasını önlemelisin.

[Kaynak kodu incele | Fizik sistemi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart)

[MDN | İki boyutlu çarpışma algılama](https://developer.mozilla.org/en-US/docs/Games/Techniques/2D_collision_detection)

## 12. Fizik nesnelerini kontrol etmek

`PhysicsBody` sınıfı nesneleri programatik olarak yönetebilmek için çeşitli metotlar sunar.

### Nesnenin konumunu değiştirmek

```dart
player.moveTo(400, 300);
```

### Nesneye hız vermek

```dart
player.setVelocity(200, 0);
```

### Mevcut hıza ekleme yapmak

```dart
player.push(0, -350);
```

Bu işlem yukarı yönlü ani bir hız değişikliği oluşturur. Örneğin bir karakterin zıplamasında kullanılabilir.

### Kuvvet uygulamak

```dart
player.applyForce(500, 0);
```

`applyForce()` uygulanan kuvveti nesnenin kütlesine göre ivmeye dönüştürür.

```text
İvme = Kuvvet / Kütle
```

Fizik sistemi her `step()` işleminin ardından biriktirilmiş ivme değerlerini sıfırlar. Sürekli bir kuvvet uygulamak istiyorsan ilgili işlemi `update` içerisinde tekrarlamalısın.

### Nesneyi durdurmak

```dart
player.stop();
```

Bu işlem mevcut hız ve ivmeleri sıfırlar. Yer çekimi etkinse nesne sonraki fizik adımında tekrar hareket edebilir.

### Belirli bir noktadaki nesneyi bulmak

```dart
final selected = world.bodyAt(
  game.pointerX,
  game.pointerY,
);
```

Bir nesnenin belirli bir koordinatı içerip içermediğini de kontrol edebilirsin.

```dart
if (player.contains(game.pointerX, game.pointerY)) {
  print('İşaretçi oyuncunun üzerinde.');
}
```

## 13. ParticleEmitter ile parçacık efektleri

Oyunlarda patlama, kıvılcım, konfeti ve benzeri görsel efektleri oluşturmak için parçacık sistemlerinden yararlanılır.

Tutisella! bu amaçla `ParticleEmitter` sınıfını sunar.

```dart
final particles = ParticleEmitter(
  capacity: 1000,
);
```

`capacity`, aynı anda aktif olabilecek maksimum parçacık sayısını belirler.

### Parçacık oluşturmak

```dart
particles.emit(
  x: 400,
  y: 300,
  count: 50,
  speed: 200,
  spread: 360,
  gravity: 100,
  lifetime: 1.5,
  size: 5,
  colors: [
    '#FF9800',
    '#FFEB3B',
    '#FFFFFF',
  ],
);
```

| Parametre | Açıklama |
|---|---|
| `x`, `y` | Parçacıkların başlangıç konumu |
| `count` | Oluşturulacak parçacık sayısı |
| `speed` | Başlangıç hızının üst değeri |
| `direction` | Yayılma yönü, derece cinsinden |
| `spread` | Yayılma açısı, derece cinsinden |
| `gravity` | Dikey ivme |
| `lifetime` | Parçacık ömrünün saniye cinsinden üst değeri |
| `size` | Parçacık boyutunun üst değeri |
| `colors` | Kullanılabilecek renkler |

Parçacıkların hareket edebilmesi için `update`, görüntülenebilmesi için `draw` metotlarını çağırmalısın.

```dart
startGame(
  'my-game',

  update: (game, delta) {
    particles.update(delta);
  },

  draw: (game) {
    game.canvas.clear('#171717');

    particles.draw(game.canvas);
  },
);
```

### Hazır patlama efekti

```dart
particles.explosion(
  400,
  300,
  count: 100,
);
```

### Hazır konfeti efekti

```dart
particles.confetti(
  400,
  300,
  count: 80,
);
```

### Parçacıkları temizlemek

```dart
particles.clear();
```

Tutisella! yaşam süresi sona eren parçacıkları daha sonra yeniden kullanabilmek için bir nesne havuzunda saklar.

Bu yaklaşım **Object Pooling** olarak adlandırılır ve sürekli yeni nesneler oluşturulmasından kaynaklanan bellek maliyetini azaltmaya yardımcı olur.

[Kaynak kodu incele | ParticleEmitter](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart)

## 14. Oyunu duraklatmak ve yönetmek

Başlatılmış bir oyun döngüsüne `getGame()` fonksiyonuyla erişebilirsin.

```dart
final game = getGame('my-game');
```

İlgili kimliğe sahip bir oyun bulunamıyorsa `null` döndürülür.

### Duraklatmak

```dart
game?.pause();
```

### Devam ettirmek

```dart
game?.resume();
```

### Tamamen durdurmak

```dart
game?.stop();
```

Alternatif olarak oyun kimliği üzerinden de durdurabilirsin.

```dart
stopGame('my-game');
```

### Bütün oyunları durdurmak

```dart
stopAllGames();
```

`pause()` ile duraklatılmış bir oyun `resume()` ile devam ettirilebilir. `stop()` ise oyun döngüsünü sonlandırır ve ilgili olay dinleyicilerini kaldırır. Durdurulmuş bir oyunu tekrar başlatmak için `startGame()` çağrılmalıdır.

Bu işlemleri normal Block bileşenlerine bağlayabiliriz.

```dart
Block.button(
  text: 'Duraklat',
  onClick: (_) {
    getGame('my-game')?.pause();
  },
)
```

```dart
Block.button(
  text: 'Devam et',
  onClick: (_) {
    getGame('my-game')?.resume();

    State('my-game').focus();
  },
)
```

Tutisella!, aynı oyun kimliğiyle yeni bir oyun başlatıldığında önceki döngüyü durdurur.

Ayrıca uygulama içi sayfa geçişlerinde mevcut oyun döngülerini otomatik olarak temizler.

## 15. Uygulamalı örnek: Işık Avı

Şimdiye kadar öğrendiğimiz özellikleri kullanarak küçük bir oyun geliştirelim.

Oyunumuzun kuralları aşağıdaki gibi olacaktır.

- Oyuncu ekranın altındaki platformu kontrol eder.
- Yukarıdan düşen ışık kürelerini yakalamaya çalışır.
- Yakalanan her küre bir puan kazandırır.
- Kaçırılan her küre bir can kaybettirir.
- Puan arttıkça kürelerin başlangıç hızı artar.
- Oyuncunun üç canı bulunmaktadır.
- Her başarılı yakalamada parçacık efekti oluşturulur.

Aşağıdaki kodu doğrudan `app.dart` içerisinde kullanabilirsin.

```dart
import 'dart:math';

import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: startRound,

    builder: (_) => [
      Block.h1('Işık Avı'),

      Block.p(
        'Ok tuşlarıyla hareket et veya ekranda '
        'parmağını sürükle.',
      ),

      Block.gameSurface(
        id: 'arena',
        width: 640,
        height: 360,
      ),

      Block.button(
        text: 'Sıfırla',
        onClick: (_) => startRound(),
      ),
    ],
  ),
];

void startRound() {
  final random = Random();

  final sparks = ParticleEmitter(
    capacity: 100,
  );

  var score = 0;
  var lives = 3;
  var started = false;

  final paddle = PhysicsBody(
    x: 320,
    y: 326,
    width: 100,
    height: 16,
    fixed: true,
  );

  final light = PhysicsBody.circle(
    x: 320,
    y: 56,
    radius: 12,
    velocityY: 60,
    solid: false,
  );

  void drop() {
    light.moveTo(
      16 + random.nextDouble() * 608,
      56,
    );

    light.velocityY = 60.0 + min(score, 10) * 8;
  }

  final world = PhysicsWorld(
    gravityY: 160,

    onCollision: (_) {
      score++;

      sparks.emit(
        x: light.x,
        y: light.y,
        count: 16,
        direction: -90,
        spread: 140,
        lifetime: 0.4,
        colors: const [
          '#FFD166',
          '#FFFFFF',
        ],
      );

      drop();
    },
  )
    ..add(paddle)
    ..add(light);

  startGame(
    'arena',

    update: (game, dt) {
      if (lives == 0) return;

      if (!started) {
        started =
            game.pointerDown || game.keyDown('Space');

        return;
      }

      if (game.keyDown('ArrowLeft')) {
        paddle.x -= 520 * dt;
      }

      if (game.keyDown('ArrowRight')) {
        paddle.x += 520 * dt;
      }

      if (game.pointerDown) {
        paddle.x = game.pointerX;
      }

      paddle.x = paddle.x
          .clamp(50.0, 590.0)
          .toDouble();

      world.step(dt);

      sparks.update(dt);

      if (light.top > game.canvas.height) {
        lives--;

        drop();
      }
    },

    draw: (game) {
      final canvas = game.canvas;

      canvas.clear('#101A32');

      canvas.text(
        'Puan: $score',
        20,
        28,
      );

      canvas.text(
        'Can: $lives',
        550,
        28,
      );

      if (lives == 0) {
        canvas.text(
          'Oyun bitti! Puan: $score',
          215,
          180,
          font: '22px sans-serif',
        );

        game.pause();

        return;
      }

      if (!started) {
        canvas.text(
          'Başlamak için dokun veya boşluk tuşuna bas.',
          150,
          180,
        );
      }

      canvas.body(
        paddle,
        color: '#54E4CF',
      );

      canvas.circle(
        light.x,
        light.y,
        19,
        color: '#FFD16633',
      );

      canvas.body(
        light,
        color: '#FFD166',
      );

      sparks.draw(canvas);
    },
  );
}
```

### Oyunun çalışma prensibi

Oyuncunun kontrol ettiği platform `fixed: true` olarak tanımlanmıştır.

```dart
final paddle = PhysicsBody(
  x: 320,
  y: 326,
  width: 100,
  height: 16,
  fixed: true,
);
```

Böylece platform yer çekiminden etkilenmez. Konumunu klavye ve işaretçi girdilerine göre kendimiz değiştiririz.

Işık küresinde ise `solid: false` kullanılmıştır.

```dart
solid: false,
```

Bu özellik küre ile platformun temasını algılamamızı sağlarken fiziksel bir sekme oluşmasını engeller.

Fizik dünyasında yalnızca iki nesne bulunduğu için gerçekleşen her çarpışma başarılı bir yakalama anlamına gelir.

```dart
onCollision: (_) {
  score++;

  drop();
},
```

`drop()` fonksiyonuyla küreyi yeni bir başlangıç konumuna taşıyoruz.

```dart
light.moveTo(
  16 + random.nextDouble() * 608,
  56,
);
```

Oyuncu puan kazandıkça kürenin başlangıç hızını artırıyoruz.

```dart
light.velocityY = 60.0 + min(score, 10) * 8;
```

Bu hesaplama sonucunda aşağıdaki hız değerleri elde edilir.

| Puan | Başlangıç hızı |
|---|---|
| 0 | 60 |
| 1 | 68 |
| 5 | 100 |
| 10 | 140 |
| 20 | 140 |

`min()` fonksiyonu hız artışını sınırlandırır. Böylece oyunun ilerleyen aşamalarda kontrol edilemeyecek kadar hızlanmasını önleriz.

Son olarak kürenin tamamı oyun alanının altına geçtiğinde oyuncunun canını azaltırız.

```dart
if (light.top > game.canvas.height) {
  lives--;

  drop();
}
```

Can sayısı sıfıra ulaştığında oyun sonu mesajı çizilir ve oyun döngüsü duraklatılır.

Sıfırla butonu `startRound()` fonksiyonunu yeniden çağırarak yeni bir oyun durumu oluşturur.

## 16. Oyun geliştirirken performans

Gerçek zamanlı oyunlarda bir saniye içerisinde yüzlerce hesaplama ve çizim işlemi gerçekleştirilebilir.

Bu nedenle normal web uygulamalarında küçük maliyetlere sahip olan bazı işlemler oyun döngüsü içerisinde önemli performans sorunlarına yol açabilir.

### Her karede yeni nesneler oluşturmaktan kaçın

Aşağıdaki kullanım her güncelleme adımında yeni bir nesne oluşturur.

```dart
update: (game, delta) {
  final player = PhysicsBody(
    x: 100,
    y: 100,
  );
},
```

Nesneyi oyun döngüsünün dışında oluşturup mevcut değerlerini güncellemek daha uygundur.

```dart
final player = PhysicsBody(
  x: 100,
  y: 100,
);

startGame(
  'my-game',

  update: (game, delta) {
    player.x += 100 * delta;
  },

  draw: (game) {
    game.canvas.clear('#171717');
    game.canvas.body(player);
  },
);
```

### Her karede setState çağırma

```dart
update: (game, delta) {
  setState();
},
```

Bu kullanım bütün sayfanın gereksiz yere tekrar değerlendirilmesine neden olabilir.

Oyun içerisindeki sürekli değişen nesneleri `GameCanvas` üzerinden çizmelisin.

Normal Block bileşenlerinde bulunan puan veya envanter gibi bilgileri ise yalnızca değerleri değiştiğinde güncelleyebilirsin.

### Fizik hesaplamalarını sınırlandır

Fizik dünyasına eklenen nesne sayısı arttıkça çarpışma hesaplamalarının maliyeti de artabilir.

Tutisella! çarpışma adaylarını belirlerken nesneleri yatay sınırlarına göre sıralar ve birbirleriyle çarpışması mümkün olmayan bazı nesne çiftlerini erken aşamada eler.

Bununla birlikte artık kullanılmayan nesneleri fizik dünyasından kaldırmak önemlidir.

```dart
world.remove(enemy);
```

Bütün nesneleri kaldırmak için aşağıdaki metodu kullanabilirsin.

```dart
world.clear();
```

### Güncelleme sıklığını ihtiyacına göre belirle

```dart
startGame(
  'my-game',
  updatesPerSecond: 60,
  maxStepsPerFrame: 5,

  update: (game, delta) {
    world.step(delta);
  },

  draw: (game) {
    // Çizimler
  },
);
```

Daha yüksek güncelleme sıklığı hızlı hareket eden nesnelerin fizik simülasyonunu iyileştirebilir. Bunun karşılığında işlemci maliyeti artar.

Tutisella!'nın mevcut `PhysicsWorld.step()` uygulaması tek bir fizik adımını en fazla `1 / 30` saniye olarak değerlendirir. Fizik tabanlı oyunlarda güncelleme sıklığını belirlerken bu sınırı dikkate almalısın.

### Oyun durumunu sunucuyla paylaşmak

Çevrim içi bir oyun veya skor tablosu geliştiriyorsan istemciden gönderilen puanların kullanıcı tarafından değiştirilebileceğini unutma.

```dart
await Client.send(
  '/api/game/score',
  {
    'score': score,
  },
);
```

Bu istek sunucuya yalnızca istemcinin bildirdiği puanı iletir. Puanın gerçekten oyun kurallarına uygun şekilde elde edildiğini kanıtlamaz.

Rekabetçi oyunlarda kritik oyun kurallarının, skorların ve ödüllerin güvenilir şekilde doğrulanması için sunucu tarafında ek mekanizmalar oluşturmalısın.

## 17. Kaynak kodları

Tutisella!'nın oyun sistemi ağırlıklı olarak `lib/src/utils/animation/` dizininde bulunmaktadır.

| Kaynak dosyası | Sorumluluk |
|---|---|
| [game_surface.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart) | HTML Canvas elemanının oluşturulması |
| [game_types.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart) | GameLoop, GameCanvas ve olay türleri |
| [game_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart) | Oyun döngüsü, çizim ve kullanıcı girdileri |
| [physics.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart) | Fizik simülasyonu ve çarpışma hesaplamaları |
| [particles.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart) | Parçacık sistemi ve nesne havuzu |
| [animation_server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animation_server.dart) | Sunucu ortamındaki oyun ve animasyon karşılıkları |

## Özet

Tutisella! ile bir oyun geliştirirken temel olarak aşağıdaki çalışma düzenini uygulayabilirsin.

1. `Block.gameSurface()` ile bir oyun yüzeyi oluştur.
2. `pageStarted` içerisinde oyun nesnelerini hazırla.
3. `startGame()` ile oyun döngüsünü başlat.
4. `update` içerisinde kullanıcı girdilerini ve oyun mantığını değerlendir.
5. Fizik kullanıyorsan `PhysicsWorld.step()` ile simülasyonu ilerlet.
6. `draw` içerisinde oyun dünyasını `GameCanvas` üzerinden çiz.
7. Gerektiğinde `ParticleEmitter` ile görsel efektler oluştur.
8. Oyun döngüsünü `pause()`, `resume()` ve `stop()` metotlarıyla yönet.

Bu mekanizmaları kullanarak platform oyunları, refleks oyunları, fizik tabanlı bulmacalar, eğitim simülasyonları ve çeşitli iki boyutlu tarayıcı oyunları geliştirebilirsin.
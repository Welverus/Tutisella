# Oyun Kodlaşdırma

Tutisella! daxilində veb saytlar və istifadəçi interfeysləri ilə yanaşı ikiölçülü brauzer oyunları da inkişaf etdirə bilərsən.

Tutisella!, oyun inkişaf etdirmə prosesində ehtiyac duya biləcəyin rəsm səthi, oyun dövrəsi, klaviatura idarəetmələri, toxunma ekran dəstəyi, fizika hesablamaları, toqquşma aşkarlanması və hissəcik effektləri kimi müxtəlif mexanizmlər təqdim edir.

Bu bölmədə bu mexanizmlərin necə işlədiyini araşdıracaq və öyrəndiklərimizdən istifadə edərək oynanıla bilən bir oyun inkişaf etdirəcəyik.

## 1. Tutisella!-nın oyun arxitekturası

Bir veb oyunu inkişaf etdirərkən istifadəçi interfeyslərindən fərqli bir iş modelinə ehtiyac duyuruq.

Normal bir veb tətbiqində interfeys adətən bir istifadəçi qarşılıqlı əlaqəsi və ya məlumat dəyişikliyi nəticəsində yenilənir. Bir oyunda isə obyektlərin mövqeləri, fiziki vəziyyətləri və görüntüləri davamlı olaraq qiymətləndirilir.

Tutisella!-nın oyun sistemi bu əməliyyatları yerinə yetirmək üçün aşağıdakı strukturları təqdim edir.

| Sinif və ya funksiya | Vəzifəsi |
|---|---|
| `Block.gameSurface()` | Oyun səthini yaradır. |
| `startGame()` | Oyun dövrəsini başladır. |
| `GameLoop` | Oyun dövrəsini və istifadəçi daxiletmələrini idarə edir. |
| `GameCanvas` | İkiölçülü rəsm əməliyyatlarını yerinə yetirir. |
| `PhysicsWorld` | Fizika simulyasiyasını idarə edir. |
| `PhysicsBody` | Fiziki oyun obyektlərini təmsil edir. |
| `PhysicsCollision` | Toqquşma məlumatlarını daşıyır. |
| `ParticleEmitter` | Hissəcik effektləri yaradır. |
| `getGame()` | Başladılmış bir oyun dövrəsinə daxil olur. |
| `stopGame()` | Göstərilən oyunu dayandırır. |
| `stopAllGames()` | Bütün oyun dövrələrini dayandırır. |

Bu strukturlar Tutisella! paketinin daxilində yerləşir. Əsas bir ikiölçülü oyun inkişaf etdirmək üçün əlavə bir oyun kitabxanası quraşdırmağına ehtiyac yoxdur.

## 2. Oyun səthi yaratmaq

İlk olaraq oyunumuzun göstəriləcəyi bir sahə yaratmalıyıq.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
)
```

`gameSurface()` metodu brauzer daxilində bir HTML `canvas` elementi yaradır.

Canvas, JavaScript vasitəsilə proqramatik olaraq rəsm çəkə biləcəyimiz bir HTML elementidir.

| Parametr | Növ | Varsayılan | İzah |
|---|---|---|---|
| `id` | `String` | Məcburi | Oyun səthinin identifikatorunu müəyyən edir. |
| `width` | `int` | `800` | Rəsm sahəsinin enini müəyyən edir. |
| `height` | `int` | `600` | Rəsm sahəsinin hündürlüyünü müəyyən edir. |
| `decoration` | `Decoration?` | `null` | Oyun səthinin CSS görünüşünü tənzimləyir. |

Digər Block strukturlarında olduğu kimi oyun səthinin görünüşünü də fərdiləşdirə bilərsən.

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

Tutisella! oyun səthinə varsayılan olaraq aşağıdakı CSS xüsusiyyətlərini tətbiq edir.

```css
display: block;
max-width: 100%;
height: auto;
touch-action: none;
```

Bu xüsusiyyətlər oyun səthinin dar ekranlara uyğunlaşmasına və toxunma qarşılıqlı əlaqələrinin idarə olunmasına kömək edir.

### Koordinat sistemi

Canvas üzərində koordinat sisteminin başlanğıc nöqtəsi sol üst küncdür.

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

- `x` dəyəri artdıqca obyekt sağa hərəkət edir.
- `x` dəyəri azaldıqca obyekt sola hərəkət edir.
- `y` dəyəri artdıqca obyekt aşağı hərəkət edir.
- `y` dəyəri azaldıqca obyekt yuxarı hərəkət edir.

800 × 600 ölçülərindəki bir oyun səthinin mərkəzi `(400, 300)` koordinatıdır.

[Mənbə kodunu araşdır | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

[MDN | Canvas API](https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API)

## 3. İlk oyunumuzu başlatmaq

Oyun səthini yaratdıqdan sonra `startGame()` funksiyası ilə oyun dövrəsini başlada bilərik.

Aşağıdakı nümunəni `app.dart` daxilində istifadə edə bilərsən.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: () {
      startGame(
        'my-game',

        update: (game, delta) {
          // Oyun məntiqi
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

Bu nümunəni işə saldıqda tünd rəngli bir arxa planın mərkəzində firuzəyi bir dairə görəcəksən.

Burada `startGame()` funksiyasını `pageStarted` daxilində çağırdığımıza diqqət yetir.

Oyun sistemi brauzerdəki Canvas elementinə ehtiyac duyur. `pageStarted`, səhifənin müştəri tərəfində hazırlanmasından sonra işlədiyi üçün oyun dövrəsini başlatmaq baxımından uyğun bir nöqtədir.

`builder` funksiyası birdən çox dəfə işlədilə biləcəyindən oyun dövrəsini birbaşa `builder` daxilində başlatmamalısan.

## 4. Oyun dövrəsi necə işləyir?

Oyun proqramlaşdırmasının əsas anlayışlarından biri **Game Loop**, Azərbaycan dilindəki qarşılığı ilə **Oyun Dövrəsi** anlayışıdır.

Bir oyun işlədiyi müddətcə adətən aşağıdakı əməliyyatlar təkrarlanır.

```text
Oyun başladılır
       │
       ▼
İstifadəçi daxiletmələrini oxu
       │
       ▼
Oyun məntiqini yenilə
       │
       ▼
Fizika hesablamalarını yerinə yetir
       │
       ▼
Toqquşmaları qiymətləndir
       │
       ▼
Görüntünü çək
       │
       └──────► Dövrəni təkrarla
```

Tutisella! bu əməliyyatları iki əsas funksiya üzərindən təşkil edir.

```dart
startGame(
  'my-game',
  update: (game, delta) {},
  draw: (game) {},
);
```

### Update

`update` funksiyası oyun vəziyyətinin yenilənməsindən məsuldur.

Bu funksiya daxilində aşağıdakı əməliyyatları yerinə yetirə bilərsən.

- Oyunçunun hərəkət etdirilməsi.
- Klaviatura və toxunma daxiletmələrinin qiymətləndirilməsi.
- Düşmənlərin mövqelərinin yenilənməsi.
- Fizika simulyasiyasının irəlilədilməsi.
- Xal və can hesablamaları.
- Oyunun qazanma və ya uduzma şərtlərinin yoxlanılması.

### Draw

`draw` funksiyası oyunun mövcud vəziyyətinin çəkilməsindən məsuldur.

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

Hər rəsmdən əvvəl Canvas təmizlənməzsə əvvəlki kadrlarda çəkilmiş obyektlər səth üzərində qala bilər.

Bəzi vizual effektlərdə bu davranış şüurlu olaraq istifadə edilə bilər.

### StartGame parametrləri

```dart
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
})
```

| Parametr | İzah |
|---|---|
| `id` | Oyun səthinin identifikatoru. |
| `update` | Oyun məntiqini yeniləyən funksiya. |
| `draw` | Oyun görüntüsünü yaradan funksiya. |
| `updatesPerSecond` | Saniyə başına hədəflənən məntiqi yeniləmə sayı. |
| `maxStepsPerFrame` | Bir görüntü kadrında yerinə yetirilə biləcək maksimum yeniləmə sayı. |

`updatesPerSecond` dəyəri 1 ilə 240, `maxStepsPerFrame` dəyəri isə 1 ilə 30 arasında olmalıdır.

Etibarsız bir konfiqurasiya istifadə edildikdə və ya Canvas elementi tapılmadıqda `startGame()` geriyə `null` qaytara bilər.

[Mənbə kodunu araşdır | Oyun dövrəsi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart)

## 5. Delta Time və FPS

Oyun proqramlaşdırmasında tez-tez edilən səhvlərdən biri hərəkət miqdarını birbaşa göstərilən kadr sayına bağlamaqdır.

Aşağıdakı kodu araşdıraq.

```dart
double playerX = 0;

draw: (game) {
  playerX += 5;
},
```

Oyunçu hər rəsm kadrında 5 vahid hərəkət edəcəkdir.

| FPS | Bir saniyədə hərəkət edilən məsafə |
|---|---|
| 30 FPS | 150 vahid |
| 60 FPS | 300 vahid |
| 120 FPS | 600 vahid |

Bu halda fərqli görüntüləmə sürətlərinə sahib cihazlarda oyun fərqli sürətlərdə işləyəcəkdir.

Bu problemi həll etmək üçün zaman əsaslı hərəkət hesablamalarından istifadə edə bilərik.

```dart
double playerX = 0;
double speed = 300;

update: (game, delta) {
  playerX += speed * delta;
},
```

Burada istifadə etdiyimiz riyazi əlaqə olduqca sadədir.

```text
Məsafə = Sürət × Zaman
```

`speed` dəyişəni saniyədə hərəkət edilməsini istədiyimiz məsafəni, `delta` isə yeniləmə addımının saniyə cinsindən müddətini təmsil edir.

### Tutisella!-da sabit zaman addımı

Tutisella! oyun dövrəsində **Fixed Timestep**, yəni sabit zaman addımı yanaşmasından istifadə edir.

Varsayılan konfiqurasiyada saniyədə 120 məntiqi yeniləmə hədəflənir.

```text
delta = 1 / 120

delta ≈ 0.008333 saniyə
```

Bir görüntü kadrında birdən çox `update` əməliyyatı yerinə yetirilə bilər.

```text
60 FPS görüntüləmə
120 yeniləmə/saniyə

Kadr 1 → Update → Update → Draw
Kadr 2 → Update → Update → Draw
Kadr 3 → Update → Update → Draw
```

Bu göstərim ideal zamanlama şərtlərini təmsil edir. Həqiqi yeniləmə sayı brauzer zamanlamasına və sistem performansına bağlıdır.

Tutisella!, uzun müddətli gecikmələrdə yığılan yeniləmələrin nəzarətsiz şəkildə işləməsinin qarşısını almaq üçün bir kadrda emal ediləcək müddəti və yeniləmə sayını məhdudlaşdırır.

Görüntü kadrlarının zamanlanması brauzerin `requestAnimationFrame()` mexanizmi ilə yerinə yetirilir.

[Mənbə kodunu araşdır | Sabit zaman addımı alqoritmi](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L255-L283)

[MDN | requestAnimationFrame](https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame)

## 6. GameLoop sinfi

`update` və `draw` funksiyalarında istifadə etdiyimiz `game` parametri bir `GameLoop` obyektidir.

```dart
update: (GameLoop game, double delta) {
  // ...
},
```

Bu obyekt üzərindən oyunun işləmə vəziyyətinə, zaman məlumatlarına və istifadəçi daxiletmələrinə daxil ola bilərik.

| Xüsusiyyət | Növ | İzah |
|---|---|---|
| `canvas` | `GameCanvas` | Oyunun rəsm səthi. |
| `isRunning` | `bool` | Oyun dövrəsinin işləmə vəziyyəti. |
| `fps` | `double` | Yumşaldılmış görüntüləmə sürəti təxmini. |
| `elapsed` | `double` | Simulyasiyada keçən ümumi müddət. |
| `delta` | `double` | Son görüntü kadrları arasında keçən müddət. |
| `pointerX` | `double` | Göstəricinin üfüqi koordinatı. |
| `pointerY` | `double` | Göstəricinin şaquli koordinatı. |
| `pointerDown` | `bool` | Göstəricinin basılı olma vəziyyəti. |
| `keyDown()` | `bool` | Göstərilən düymənin basılı olub-olmadığı. |

Məsələn, oyunun FPS və müddət məlumatlarını ekrana yazdıra bilərik.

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
    'Müddət: ${game.elapsed.toStringAsFixed(1)}',
    20,
    60,
  );
},
```

> `update` funksiyasına verilən `delta` ilə `game.delta` fərqli dəyərləri təmsil edir. Hərəkət və fizika hesablamalarında `update` funksiyasına verilən sabit zaman addımından istifadə etməlisən.

[Mənbə kodunu araşdır | GameLoop və GameCanvas](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart)

## 7. GameCanvas ilə rəsm çəkmək

`GameCanvas`, Tutisella!-nın ikiölçülü rəsm əməliyyatlarını yerinə yetirən sinfidir.

```dart
final canvas = game.canvas;
```

### Arxa planı təmizləmək

```dart
canvas.clear('#171717');
```

Hər hansı bir rəng vermədən də səthi təmizləyə bilərsən.

```dart
canvas.clear();
```

### Düzbucaqlı çəkmək

```dart
canvas.rectangle(
  100,
  150,
  200,
  80,
  color: '#2196F3',
);
```

Parametrlər sıra ilə `x`, `y`, en və hündürlüyü təmsil edir.

Düzbucaqlı çəkməkdə koordinatlar sol üst küncü bildirir.

### Dairə çəkmək

```dart
canvas.circle(
  400,
  300,
  50,
  color: '#FF9800',
);
```

Parametrlər sıra ilə mərkəz koordinatlarını və radiusu təmsil edir.

### Xətt çəkmək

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

İlk iki dəyər başlanğıc nöqtəsini, digər iki dəyər bitiş nöqtəsini bildirir.

### Mətn çəkmək

```dart
canvas.text(
  'Xal: 150',
  20,
  40,
  color: '#FFFFFF',
  font: 'bold 24px Arial',
);
```

### Rəsm səthinin ölçülərini oxumaq

```dart
final width = canvas.width;
final height = canvas.height;
```

Beləliklə, rəsmlərini müəyyən bir ekran ölçüsünə bağlı olmadan yerləşdirə bilərsən.

```dart
canvas.circle(
  canvas.width / 2,
  canvas.height / 2,
  30,
  color: '#40E0D0',
);
```

### Çevirmə əməliyyatları

GameCanvas aşağıdakı çevirmə metodlarını da dəstəkləyir.

| Metod | Vəzifəsi |
|---|---|
| `save()` | Mövcud rəsm vəziyyətini saxlayır. |
| `restore()` | Saxlanılan rəsm vəziyyətini geri yükləyir. |
| `translate(x, y)` | Koordinat sisteminin başlanğıc nöqtəsini köçürür. |
| `rotate(radians)` | Koordinat sistemini radian cinsindən fırladır. |
| `scale(x, y)` | Koordinat sistemini miqyaslandırır. |
| `opacity(value)` | Rəsmlərin şəffaflığını müəyyən edir. |

Məsələn, davamlı fırlanan bir kvadrat yaradaq.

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

`save()` və `restore()` istifadə edərək çevirmə əməliyyatlarının daha sonra ediləcək rəsmlərə təsir etməsinin qarşısını aldıq.

## 8. Klaviatura idarəetmələri

Bir oyundakı personajı klaviatura üzərindən hərəkət etdirmək üçün `keyDown()` metodundan yararlana bilərik.

```dart
double playerX = 400;
double playerY = 300;

const speed = 250.0;
```

Oyunçunun mövqeyini `update` daxilində dəyişdirək.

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

Ardınca oyunçunu çəkək.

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

Tutisella! klaviatura daxiletmələrini brauzerin `KeyboardEvent.code` dəyərləri üzərindən izləyir.

| Düymə | İstifadə olunan kod |
|---|---|
| A | `KeyA` |
| D | `KeyD` |
| W | `KeyW` |
| S | `KeyS` |
| Boşluq | `Space` |
| Enter | `Enter` |
| Escape | `Escape` |
| Sol ox | `ArrowLeft` |
| Sağ ox | `ArrowRight` |
| Yuxarı ox | `ArrowUp` |
| Aşağı ox | `ArrowDown` |

Klaviatura hadisələri oyun səthinə bağlanır. Bu səbəbdən klaviatura idarəetmələrindən istifadə edə bilmək üçün Canvas elementinin fokuslanmış olması lazımdır.

Oyun səthinə klikləmək və ya toxunmaq avtomatik olaraq fokuslanmasını təmin edir.

İstəsən fokusu proqramatik olaraq da verə bilərsən.

```dart
State('my-game').focus();
```

### Oyunçunu oyun sahəsində saxlamaq

Oyunçunun ekrandan kənara çıxmasının qarşısını almaq üçün Dart-ın `clamp()` metodundan istifadə edə bilərik.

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

Beləliklə, oyunçunun tamamı oyun səthinin sərhədləri daxilində saxlanılır.

## 9. Siçan və toxunma ekran idarəetmələri

Tutisella! siçan, toxunma ekran və qələm kimi göstərici cihazlarını Pointer Events mexanizmi üzərindən idarə edir.

```dart
update: (game, delta) {
  if (game.pointerDown) {
    playerX = game.pointerX;
    playerY = game.pointerY;
  }
},
```

Bu nümunədə oyunçu, istifadəçi siçan düyməsini basdıqda və ya ekrana toxunduqda müvafiq koordinata köçürülür.

| Xüsusiyyət | İzah |
|---|---|
| `pointerX` | Göstəricinin oyun səthindəki üfüqi mövqeyi |
| `pointerY` | Göstəricinin oyun səthindəki şaquli mövqeyi |
| `pointerDown` | Göstəricinin basılı olub-olmadığı |

Tutisella! göstərici koordinatlarını Canvas-ın həqiqi rəsm həllinə çevirir.

Məsələn, 800 piksel enində bir oyun səthinin CSS ilə 400 piksel enində göstərildiyini düşünək.

İstifadəçi göstərilən sahənin üfüqi mərkəzinə toxunduqda `pointerX` dəyəri təxminən `400` olur.

Beləliklə, fərqli ekran ölçülərində koordinat çevirməsini ayrıca yerinə yetirməyinə ehtiyac qalmır.

[Mənbə kodunu araşdır | Klaviatura və göstərici idarəetməsi](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L167-L253)

## 10. Fizika sistemi

Tutisella! ikiölçülü oyun obyektləri arasında hərəkət, cazibə qüvvəsi, sürtünmə, sıçrama və toqquşma hesablamaları yerinə yetirə bilən bir fizika sistemi təqdim edir.

Bu sistemin mərkəzində iki əsas sinif yerləşir.

- `PhysicsWorld`
- `PhysicsBody`

### PhysicsWorld

`PhysicsWorld`, fiziki obyektlərin yerləşdiyi simulyasiya mühitini təmsil edir.

```dart
final world = PhysicsWorld(
  gravityX: 0,
  gravityY: 980,
  collisionIterations: 3,
);
```

| Parametr | Varsayılan | İzah |
|---|---|---|
| `gravityX` | `0` | Üfüqi cazibə təcili |
| `gravityY` | `980` | Şaquli cazibə təcili |
| `collisionIterations` | `3` | Toqquşma həlli təkrar sayı |
| `onCollision` | `null` | Toqquşma baş verdikdə çağırılan funksiya |

### PhysicsBody

`PhysicsBody`, fizika simulyasiyasına qatılan bir obyekti təmsil edir.

Düzbucaqlı bir obyekt yaradaq.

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

Dairəvi bir obyekt yaratmaq üçün `PhysicsBody.circle()` konstruktorundan istifadə edə bilərik.

```dart
final ball = PhysicsBody.circle(
  id: 'ball',
  x: 400,
  y: 100,
  radius: 25,
  bounce: 0.8,
);
```

Fizika obyektlərində `x` və `y` dəyərləri obyektin mərkəzini təmsil edir. Bu təfərrüat xüsusilə düzbucaqlı rəsmlərində vacibdir.

### Fizika obyektinin xüsusiyyətləri

| Xüsusiyyət | İzah |
|---|---|
| `x`, `y` | Obyektin mərkəz koordinatları |
| `width`, `height` | Obyektin ölçüləri |
| `velocityX`, `velocityY` | Üfüqi və şaquli sürət |
| `accelerationX`, `accelerationY` | Üfüqi və şaquli təcil |
| `mass` | Obyektin kütləsi |
| `gravity` | Cazibə qüvvəsinin obyekt üzərindəki təsirini müəyyən edən vuruq |
| `bounce` | Toqquşmadan sonra sıçrama əmsalı |
| `friction` | Təmas zamanı sürtünmə əmsalı |
| `drag` | Hərəkət müqaviməti |
| `fixed` | Obyektin fizika hesablamaları ilə hərəkət etdirilməsinin qarşısını alır. |
| `solid` | Toqquşmalara fiziki reaksiya tətbiq olunmasını idarə edir. |
| `speed` | Obyektin anlıq sürət böyüklüyü |
| `left`, `right` | Obyektin üfüqi sərhədləri |
| `top`, `bottom` | Obyektin şaquli sərhədləri |

### Fizika dünyasına obyekt əlavə etmək

```dart
world.add(player);
world.add(ball);
```

Obyektlərin fiziki yeniləmələrini yerinə yetirmək üçün oyun dövrəsində `step()` metodunu çağırmalısan.

```dart
update: (game, delta) {
  world.step(delta);
},
```

Fizika obyektlərini göstərmək üçün `GameCanvas.body()` metodundan yararlana bilərik.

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

Fizika sistemi obyektlərin mövqelərini hesablayır. Bu obyektlərin hansı rənglərlə və necə göstəriləcəyini isə rəsm funksiyası müəyyən edir.

## 11. Cazibə qüvvəsi və toqquşma

Sadə bir fizika simulyasiyası yaradaq.

Məqsədimiz cazibə qüvvəsinin təsiri ilə aşağı düşən və yerə dəydikdə sıçrayan bir top yaratmaqdır.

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

Bu funksiyanı səhifə başladıldıqda çağıra bilərik.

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

`addBounds()` metodu fizika dünyasının ətrafına dörd sabit sərhəd obyekti əlavə edir.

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

Top yerə çatdıqda fizika sistemi toqquşmanı aşkarlayır və sıçrama əmsalına görə sürətini yeniləyir.

### Toqquşmaları dinləmək

```dart
final world = PhysicsWorld(
  onCollision: (collision) {
    print(collision.first.id);
    print(collision.second.id);
  },
);
```

`PhysicsCollision` obyekti aşağıdakı məlumatları daşıyır.

| Xüsusiyyət | İzah |
|---|---|
| `first` | Toqquşmaya qatılan ilk obyekt |
| `second` | Toqquşmaya qatılan ikinci obyekt |
| `normalX` | Təmas normalının üfüqi komponenti |
| `normalY` | Təmas normalının şaquli komponenti |
| `depth` | Obyektlərin bir-birinə nüfuz etmə miqdarı |

Tutisella!-nın fizika sistemi aşağıdakı forma uyğunluqlarını dəstəkləyir.

- Düzbucaqlı – Düzbucaqlı
- Dairə – Dairə
- Dairə – Düzbucaqlı

Mövcud fizika sistemi oxlara uyğunlaşdırılmış düzbucaqlılarla işləyir. Fırladılmış çoxbucaqlıların fiziki toqquşmalarını hesablamır.

### Solid və Fixed arasındakı fərq

```dart
final platform = PhysicsBody(
  x: 400,
  y: 550,
  width: 300,
  height: 30,
  fixed: true,
);
```

`fixed: true` fiziki qüvvələr nəticəsində hərəkət etməyən bir platforma yaratmağımızı təmin edir.

```dart
final coin = PhysicsBody.circle(
  x: 300,
  y: 200,
  radius: 15,
  gravity: 0,
  solid: false,
);
```

`solid: false` istifadə edildikdə təmas aşkarlana bilər, lakin obyektlərin bir-birini fiziki olaraq uzaqlaşdırmasının qarşısı alınır.

Bu xüsusiyyət toplana bilən obyektlər, nəzarət nöqtələri və tətikləmə sahələri yaratmaq üçün əlverişlidir.

> Bir-biri ilə təmasda olmağa davam edən obyektlər birdən çox fizika addımında toqquşma bildirişi yarada bilər. Xal hesablamalarında eyni obyektin təkrar-təkrar sayılmasının qarşısını almalısan.

[Mənbə kodunu araşdır | Fizika sistemi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart)

[MDN | İkiölçülü toqquşma aşkarlanması](https://developer.mozilla.org/en-US/docs/Games/Techniques/2D_collision_detection)

## 12. Fizika obyektlərini idarə etmək

`PhysicsBody` sinfi obyektləri proqramatik olaraq idarə edə bilmək üçün müxtəlif metodlar təqdim edir.

### Obyektin mövqeyini dəyişdirmək

```dart
player.moveTo(400, 300);
```

### Obyektə sürət vermək

```dart
player.setVelocity(200, 0);
```

### Mövcud sürətə əlavə etmək

```dart
player.push(0, -350);
```

Bu əməliyyat yuxarı istiqamətli ani bir sürət dəyişikliyi yaradır. Məsələn, bir personajın tullanmasında istifadə edilə bilər.

### Qüvvə tətbiq etmək

```dart
player.applyForce(500, 0);
```

`applyForce()` tətbiq olunan qüvvəni obyektin kütləsinə görə təcilə çevirir.

```text
Təcil = Qüvvə / Kütlə
```

Fizika sistemi hər `step()` əməliyyatından sonra toplanmış təcil dəyərlərini sıfırlayır. Davamlı bir qüvvə tətbiq etmək istəyirsənsə müvafiq əməliyyatı `update` daxilində təkrarlamalısan.

### Obyekti dayandırmaq

```dart
player.stop();
```

Bu əməliyyat mövcud sürət və təcilləri sıfırlayır. Cazibə qüvvəsi aktivdirsə obyekt növbəti fizika addımında yenidən hərəkət edə bilər.

### Müəyyən bir nöqtədəki obyekti tapmaq

```dart
final selected = world.bodyAt(
  game.pointerX,
  game.pointerY,
);
```

Bir obyektin müəyyən bir koordinatı ehtiva edib-etmədiyini də yoxlaya bilərsən.

```dart
if (player.contains(game.pointerX, game.pointerY)) {
  print('Göstərici oyunçunun üzərindədir.');
}
```

## 13. ParticleEmitter ilə hissəcik effektləri

Oyunlarda partlayış, qığılcım, konfeti və bənzəri vizual effektləri yaratmaq üçün hissəcik sistemlərindən istifadə olunur.

Tutisella! bu məqsədlə `ParticleEmitter` sinfini təqdim edir.

```dart
final particles = ParticleEmitter(
  capacity: 1000,
);
```

`capacity`, eyni anda aktiv ola biləcək maksimum hissəcik sayını müəyyən edir.

### Hissəcik yaratmaq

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

| Parametr | İzah |
|---|---|
| `x`, `y` | Hissəciklərin başlanğıc mövqeyi |
| `count` | Yaradılacaq hissəcik sayı |
| `speed` | Başlanğıc sürətinin üst dəyəri |
| `direction` | Yayılma istiqaməti, dərəcə cinsindən |
| `spread` | Yayılma bucağı, dərəcə cinsindən |
| `gravity` | Şaquli təcil |
| `lifetime` | Hissəcik ömrünün saniyə cinsindən üst dəyəri |
| `size` | Hissəcik ölçüsünün üst dəyəri |
| `colors` | İstifadə edilə biləcək rənglər |

Hissəciklərin hərəkət edə bilməsi üçün `update`, göstərilə bilməsi üçün `draw` metodlarını çağırmalısan.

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

### Hazır partlayış effekti

```dart
particles.explosion(
  400,
  300,
  count: 100,
);
```

### Hazır konfeti effekti

```dart
particles.confetti(
  400,
  300,
  count: 80,
);
```

### Hissəcikləri təmizləmək

```dart
particles.clear();
```

Tutisella! ömür müddəti başa çatan hissəcikləri daha sonra yenidən istifadə edə bilmək üçün bir obyekt hovuzunda saxlayır.

Bu yanaşma **Object Pooling** adlandırılır və davamlı yeni obyektlər yaradılmasından qaynaqlanan yaddaş xərcini azaltmağa kömək edir.

[Mənbə kodunu araşdır | ParticleEmitter](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart)

## 14. Oyunu fasiləyə almaq və idarə etmək

Başladılmış bir oyun dövrəsinə `getGame()` funksiyası ilə daxil ola bilərsən.

```dart
final game = getGame('my-game');
```

Müvafiq identifikatora sahib bir oyun tapılmazsa `null` qaytarılır.

### Fasiləyə almaq

```dart
game?.pause();
```

### Davam etdirmək

```dart
game?.resume();
```

### Tamamilə dayandırmaq

```dart
game?.stop();
```

Alternativ olaraq oyun identifikatoru üzərindən də dayandıra bilərsən.

```dart
stopGame('my-game');
```

### Bütün oyunları dayandırmaq

```dart
stopAllGames();
```

`pause()` ilə fasiləyə alınmış bir oyun `resume()` ilə davam etdirilə bilər. `stop()` isə oyun dövrəsini sonlandırır və müvafiq hadisə dinləyicilərini silir. Dayandırılmış bir oyunu yenidən başlatmaq üçün `startGame()` çağırılmalıdır.

Bu əməliyyatları normal Block komponentlərinə bağlaya bilərik.

```dart
Block.button(
  text: 'Fasilə ver',
  onClick: (_) {
    getGame('my-game')?.pause();
  },
)
```

```dart
Block.button(
  text: 'Davam et',
  onClick: (_) {
    getGame('my-game')?.resume();

    State('my-game').focus();
  },
)
```

Tutisella!, eyni oyun identifikatoru ilə yeni bir oyun başladıldıqda əvvəlki dövrəni dayandırır.

Həmçinin tətbiq daxilindəki səhifə keçidlərində mövcud oyun dövrələrini avtomatik olaraq təmizləyir.

## 15. Tətbiqi nümunə: İşıq Ovu

İndiyə qədər öyrəndiyimiz xüsusiyyətlərdən istifadə edərək kiçik bir oyun inkişaf etdirək.

Oyunumuzun qaydaları aşağıdakı kimi olacaq.

- Oyunçu ekranın altındakı platformanı idarə edir.
- Yuxarıdan düşən işıq kürələrini tutmağa çalışır.
- Tutulan hər kürə bir xal qazandırır.
- Qaçırılan hər kürə bir can itirir.
- Xal artdıqca kürələrin başlanğıc sürəti artır.
- Oyunçunun üç canı var.
- Hər uğurlu tutmada hissəcik effekti yaradılır.

Aşağıdakı kodu birbaşa `app.dart` daxilində istifadə edə bilərsən.

```dart
import 'dart:math';

import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: startRound,

    builder: (_) => [
      Block.h1('İşıq Ovu'),

      Block.p(
        'Ox düymələri ilə hərəkət et və ya ekranda '
        'barmağını sürüşdür.',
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
        'Xal: $score',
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
          'Oyun bitdi! Xal: $score',
          215,
          180,
          font: '22px sans-serif',
        );

        game.pause();

        return;
      }

      if (!started) {
        canvas.text(
          'Başlamaq üçün toxun və ya boşluq düyməsini bas.',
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

### Oyunun işləmə prinsipi

Oyunçunun idarə etdiyi platforma `fixed: true` olaraq təyin edilmişdir.

```dart
final paddle = PhysicsBody(
  x: 320,
  y: 326,
  width: 100,
  height: 16,
  fixed: true,
);
```

Beləliklə, platforma cazibə qüvvəsindən təsirlənmir. Mövqeyini klaviatura və göstərici daxiletmələrinə görə özümüz dəyişdiririk.

İşıq kürəsində isə `solid: false` istifadə edilmişdir.

```dart
solid: false,
```

Bu xüsusiyyət kürə ilə platformanın təmasını aşkarlamağımızı təmin edərkən fiziki bir sıçrama yaranmasının qarşısını alır.

Fizika dünyasında yalnız iki obyekt yerləşdiyi üçün baş verən hər toqquşma uğurlu bir tutma mənasını verir.

```dart
onCollision: (_) {
  score++;

  drop();
},
```

`drop()` funksiyası ilə kürəni yeni bir başlanğıc mövqeyinə köçürürük.

```dart
light.moveTo(
  16 + random.nextDouble() * 608,
  56,
);
```

Oyunçu xal qazandıqca kürənin başlanğıc sürətini artırırıq.

```dart
light.velocityY = 60.0 + min(score, 10) * 8;
```

Bu hesablama nəticəsində aşağıdakı sürət dəyərləri əldə edilir.

| Xal | Başlanğıc sürəti |
|---|---|
| 0 | 60 |
| 1 | 68 |
| 5 | 100 |
| 10 | 140 |
| 20 | 140 |

`min()` funksiyası sürət artımını məhdudlaşdırır. Beləliklə, oyunun irəliləyən mərhələlərdə idarə olunmayacaq qədər sürətlənməsinin qarşısını alırıq.

Son olaraq kürənin tamamı oyun sahəsinin altına keçdikdə oyunçunun canını azaldırıq.

```dart
if (light.top > game.canvas.height) {
  lives--;

  drop();
}
```

Can sayı sıfıra çatdıqda oyun sonu mesajı çəkilir və oyun dövrəsi fasiləyə alınır.

Sıfırla düyməsi `startRound()` funksiyasını yenidən çağıraraq yeni bir oyun vəziyyəti yaradır.

## 16. Oyun inkişaf etdirərkən performans

Real zamanlı oyunlarda bir saniyə ərzində yüzlərlə hesablama və rəsm əməliyyatı yerinə yetirilə bilər.

Bu səbəbdən normal veb tətbiqlərində kiçik xərclərə sahib olan bəzi əməliyyatlar oyun dövrəsi daxilində əhəmiyyətli performans problemlərinə səbəb ola bilər.

### Hər kadrda yeni obyektlər yaratmaqdan çəkin

Aşağıdakı istifadə hər yeniləmə addımında yeni bir obyekt yaradır.

```dart
update: (game, delta) {
  final player = PhysicsBody(
    x: 100,
    y: 100,
  );
},
```

Obyekti oyun dövrəsinin xaricində yaradıb mövcud dəyərlərini yeniləmək daha uyğundur.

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

### Hər kadrda setState çağırma

```dart
update: (game, delta) {
  setState();
},
```

Bu istifadə bütün səhifənin lazımsız yerə təkrar qiymətləndirilməsinə səbəb ola bilər.

Oyun daxilindəki davamlı dəyişən obyektləri `GameCanvas` üzərindən çəkməlisən.

Normal Block komponentlərində yerləşən xal və ya inventar kimi məlumatları isə yalnız dəyərləri dəyişdikdə yeniləyə bilərsən.

### Fizika hesablamalarını məhdudlaşdır

Fizika dünyasına əlavə edilən obyekt sayı artdıqca toqquşma hesablamalarının xərci də arta bilər.

Tutisella! toqquşma namizədlərini müəyyən edərkən obyektləri üfüqi sərhədlərinə görə sıralayır və bir-biri ilə toqquşması mümkün olmayan bəzi obyekt cütlərini erkən mərhələdə çıxarır.

Bununla yanaşı artıq istifadə olunmayan obyektləri fizika dünyasından silmək vacibdir.

```dart
world.remove(enemy);
```

Bütün obyektləri silmək üçün aşağıdakı metoddan istifadə edə bilərsən.

```dart
world.clear();
```

### Yeniləmə tezliyini ehtiyacına görə müəyyən et

```dart
startGame(
  'my-game',
  updatesPerSecond: 60,
  maxStepsPerFrame: 5,

  update: (game, delta) {
    world.step(delta);
  },

  draw: (game) {
    // Rəsmlər
  },
);
```

Daha yüksək yeniləmə tezliyi sürətli hərəkət edən obyektlərin fizika simulyasiyasını yaxşılaşdıra bilər. Bunun qarşılığında prosessor xərci artır.

Tutisella!-nın mövcud `PhysicsWorld.step()` tətbiqi tək bir fizika addımını ən çox `1 / 30` saniyə olaraq qiymətləndirir. Fizika əsaslı oyunlarda yeniləmə tezliyini müəyyən edərkən bu sərhədi nəzərə almalısan.

### Oyun vəziyyətini serverlə paylaşmaq

Onlayn bir oyun və ya xal cədvəli inkişaf etdirirsənsə müştəridən göndərilən xalların istifadəçi tərəfindən dəyişdirilə biləcəyini unutma.

```dart
await Client.send(
  '/api/game/score',
  {
    'score': score,
  },
);
```

Bu sorğu serverə yalnız müştərinin bildirdiyi xalı ötürür. Xalın həqiqətən oyun qaydalarına uyğun şəkildə əldə edildiyini sübut etmir.

Rəqabətli oyunlarda kritik oyun qaydalarının, xalların və mükafatların etibarlı şəkildə təsdiqlənməsi üçün server tərəfində əlavə mexanizmlər yaratmalısan.

## 17. Mənbə kodları

Tutisella!-nın oyun sistemi əsasən `lib/src/utils/animation/` qovluğunda yerləşir.

| Mənbə faylı | Məsuliyyət |
|---|---|
| [game_surface.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart) | HTML Canvas elementinin yaradılması |
| [game_types.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart) | GameLoop, GameCanvas və hadisə növləri |
| [game_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart) | Oyun dövrəsi, rəsm və istifadəçi daxiletmələri |
| [physics.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart) | Fizika simulyasiyası və toqquşma hesablamaları |
| [particles.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart) | Hissəcik sistemi və obyekt hovuzu |
| [animation_server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animation_server.dart) | Server mühitindəki oyun və animasiya qarşılıqları |

## Xülasə

Tutisella! ilə bir oyun inkişaf etdirərkən əsas olaraq aşağıdakı iş qaydasını tətbiq edə bilərsən.

1. `Block.gameSurface()` ilə bir oyun səthi yarat.
2. `pageStarted` daxilində oyun obyektlərini hazırla.
3. `startGame()` ilə oyun dövrəsini başlat.
4. `update` daxilində istifadəçi daxiletmələrini və oyun məntiqini qiymətləndir.
5. Fizikadan istifadə edirsənsə `PhysicsWorld.step()` ilə simulyasiyanı irəlilət.
6. `draw` daxilində oyun dünyasını `GameCanvas` üzərindən çək.
7. Lazım olduqda `ParticleEmitter` ilə vizual effektlər yarat.
8. Oyun dövrəsini `pause()`, `resume()` və `stop()` metodları ilə idarə et.

Bu mexanizmlərdən istifadə edərək platforma oyunları, refleks oyunları, fizika əsaslı tapmacalar, təhsil simulyasiyaları və müxtəlif ikiölçülü brauzer oyunları inkişaf etdirə bilərsən.

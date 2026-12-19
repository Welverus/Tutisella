# Animasiya Sinfi

İstifadəçilər interfeysin dəyişdiyini gördükdə, dəyişikliyin qəfil olması yerinə yumşaq şəkildə irəliləməsi həm xoş, həm də anlaşılan təcrübə yaradır. Açılan menyu, yox olan bildiriş və ya yerindən sürüşən kart buna misal ola bilər.

Tutisella! bu cür hərəkətlər üçün brauzerin öz animasiya sistemindən istifadə edir. Əlavə kitabxanaya ehtiyac yoxdur. Bütün animasiya sistemi iki qatdan ibarətdir.

| Qat | Nə vaxt istifadə olunur? |
|---|---|
| Animasiyalı bloklar | Bir dəyər dəyişdikdə interfeysin yumşaq keçid etməsini istədikdə. |
| `animate()` funksiyası | Bir bloku kadr-kadr özün hərəkət etdirmək istədikdə. |

Hər iki qat `Motion` sinfindən istifadə edir. Əvvəlcə onu tanıyaq.

> Zərrəcik effektləri və fizika [Oyun Proqramlaşdırma](/docs/game) bölməsində izah olunur. Bu səhifə interfeys animasiyalarına fokuslanır.

## 1. Motion sinfi

`Motion` bir hərəkətin nə qədər davam edəcəyini və necə sürətlənib yavaşlayacağını müəyyən edir.

```dart
const Motion(
  duration: Duration(milliseconds: 300),
  easing: 'ease-in-out',
)
```

| Parametr | Növ | İzah |
|---|---|---|
| `duration` | `Duration` | Hərəkətin müddəti. Standart olaraq 300 millisaniyədir. |
| `easing` | `String` | Sürətlənmə əyrisi. İstənilən CSS əyrisi ola bilər. |

### Hazır hərəkətlər

Əksər hallarda əyrini özün yazmağa ehtiyac qalmır.

| Hərəkət | Müddət | İzah |
|---|---|---|
| `Motion()` | 300 ms | Başlanğıcı və sonu yumşaq, ümumi məqsədli keçid. |
| `Motion.linear()` | 300 ms | Sabit sürətlə irəliləyir. |
| `Motion.smooth()` | 300 ms | `Motion()` ilə eynidir. |
| `Motion.fast()` | 200 ms | Sürətli başlayır, yumşaq bitir. |
| `Motion.easeIn()` | 300 ms | Yavaş başlayır. |
| `Motion.easeOut()` | 300 ms | Yavaş bitir. |
| `Motion.spring()` | təxminən 700 ms | Yay kimi yüngülcə yellənərək dayanır. |
| `Motion.elastic()` | təxminən 700 ms | Güclü bir yay hərəkətidir. |
| `Motion.bounce()` | təxminən 750 ms | Sıçrayaraq dayanır. |

Hazır hərəkətlərin müddətini dəyişə bilərsən.

```dart
Motion.fast(duration: Duration(milliseconds: 120))
```

### Yay, elastiklik və sıçrama

Bu üç hərəkət müddət əvəzinə sürət və güc qəbul edir.

```dart
Motion.spring(speed: 1.5, bounce: 0.5)
Motion.elastic(speed: 1)
Motion.bounce(speed: 1, strength: 0.8)
```

| Parametr | Aralıq | İzah |
|---|---|---|
| `speed` | 0.1 ilə 10 | Böyüdükcə hərəkət qısalır. |
| `bounce` | 0 ilə 1 | Yayın nə qədər yellənəcəyini müəyyən edir. |
| `strength` | 0 ilə 1 | Sıçramanın şiddətini müəyyən edir. |

Aralıqdan kənar dəyərlər avtomatik olaraq məhdudlaşdırılır.

### Öz əyrini yazmaq

CSS əyrisini birbaşa verə bilərsən.

```dart
Motion.custom(
  easing: 'cubic-bezier(0.2, 0, 0, 1)',
  duration: Duration(milliseconds: 400),
)
```

Əyrini Dart funksiyası kimi də təyin edə bilərsən. `Motion.sampled` funksiyanı müəyyən aralıqlarla ölçüb brauzerin başa düşəcəyi əyriyə çevirir.

```dart
Motion.sampled(
  duration: Duration(milliseconds: 500),
  curve: (t) => t * t,
)
```

`t` hərəkətin irəliləyişidir. 0 ilə 1 arasında dəyər alır. `samples` parametri ölçmə sayını müəyyən edir. Standart 48-dir və 2 ilə 120 arasında saxlanılır.

## 2. Animasiyalı bloklar

Ən asan üsul budur. Bir dəyəri dəyişirsən, Tutisella! keçidi özü edir.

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

Düyməyə basıldıqda `visible` dəyəri dəyişir və `setState()` interfeysi yenidən qiymətləndirir. Başlıq qəfil yox olmur, 300 millisaniyə ərzində solur.

Animasiyalı bloklar məzmunlarını `div` ilə əhatə edir və uyğun CSS xüsusiyyətinə keçid təyin edir. Buna görə blokların içinə istədiyin başqa bir bloku qoya bilərsən.

### Ortaq parametrlər

Bütün animasiyalı blokların ortaq parametrləri var.

| Parametr | İzah |
|---|---|
| `id` | Blokun identifikatoru. İxtiyaridir. |
| `content` | Hərəkət edəcək məzmun. Məcburidir. |
| `motion` | Keçidin müddəti və əyrisi. Standart `Motion()` dəyəridir. |

### Blok siyahısı

| Blok | Dəyişdirdiyi xüsusiyyət | Xüsusi parametrlər |
|---|---|---|
| `animatedOpacity` | Şəffaflıq | `opacity` (0 ilə 1 arası) |
| `animatedScale` | Miqyas | `scale`, `origin` |
| `animatedRotation` | Fırlanma | `turns` (tam dövrə sayı), `origin` |
| `animatedSlide` | Sürüşmə | `x`, `y` (piksel) |
| `animatedPadding` | Daxili boşluq | `padding`, `top`, `right`, `bottom`, `left` |
| `animatedContainer` | Bir çox CSS xüsusiyyəti | `decoration`, `properties` |
| `animatedPositioned` | Mövqe və ölçü | `left`, `right`, `top`, `bottom`, `width`, `height` |
| `animatedAlign` | Düzləndirmə | `x`, `y` (-1 ilə 1 arası), `decoration` |
| `animatedSwitcher` | Məzmun dəyişməsi | `switchKey` |
| `animatedSize` | Ölçü | `animateWidth` |
| `animatedCrossFade` | İki məzmun arası keçid | `showSecond`, `first`, `second` |

Bəzi nümunələr.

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

`turns` dəyəri tam dövrə sayıdır. 0.5 yarım dövrə, yəni 180 dərəcə deməkdir.

### animatedContainer

Bu blok bir `Decoration` qəbul edir və dəyişən CSS xüsusiyyətlərini yumşaq şəkildə keçirir.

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

Standart olaraq en, hündürlük, rənglər, kənarlıq, kölgə, boşluqlar, şəffaflıq və transformasiya xüsusiyyətləri izlənilir. Yalnız müəyyən xüsusiyyətləri izləmək istəyirsənsə `properties` parametrindən istifadə et.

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

`x` və `y` dəyərləri -1 ilə 1 arasındadır. `(-1, -1)` sol üst, `(0, 0)` mərkəz, `(1, 1)` sağ alt küncdür.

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

## 3. Məzmun dəyişməsini canlandırmaq

Bəzi keçidlər tək bir dəyərdən ibarət olmur. Bunun üçün üç xüsusi blok var.

### animatedSwitcher

Məzmun `switchKey` dəyişdikdə yumşaq şəkildə yenilənir.

```dart
.animatedSwitcher(
  switchKey: 'sayfa-$pageIndex',
  motion: Motion.fast(),
  content: .p('Sayfa $pageIndex'),
)
```

Açar eyni qaldığı müddətcə məzmun dəyişsə belə animasiya oynamır. Açarı məzmunu müəyyən edən bir dəyərlə yarat.

### animatedSize

Məzmun uzanıb qısaldıqda ölçü qəfil sıçramır, yumşaq şəkildə uyğunlaşır. Standart olaraq yalnız hündürlük canlandırılır.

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

İki məzmundan biri solarkən digəri görünür. İkisi eyni sahəni paylaşır.

```dart
.animatedCrossFade(
  showSecond: loggedIn,
  first: .p('Giriş yap'),
  second: .p('Hoş geldin!'),
  motion: Motion.smooth(),
)
```

Gizli olan məzmun kliklənə bilməz və ekran oxuyucularından da gizlənir.

## 4. animate() ilə kadr-kadr hərəkət

Animasiyalı bloklar iki vəziyyət arasında keçid edir. Daha mürəkkəb hərəkətlər üçün `animate()` funksiyasından istifadə et. Məsələn, yellənən bir qutu və ya ekrana süzülərək daxil olan bir kart.

`animate()` bir bloku identifikatoru (`id`) vasitəsilə tapır. Buna görə hərəkət etdirəcəyin bloka bir `id` verməlisən.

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

Burada `setState()` çağırmağa ehtiyac yoxdur. `animate()` interfeysi yenidən qurmur, brauzerdəki mövcud elementi birbaşa hərəkət etdirir.

### MotionFrame

Hər kadr həmin andakı CSS dəyərlərini təyin edir.

| Parametr | Növ | İzah |
|---|---|---|
| `styles` | `Map<String, String>` | CSS xüsusiyyətləri və dəyərləri. Məcburidir. |
| `offset` | `double?` | Kadrın hərəkət daxilindəki yeri. 0 başlanğıc, 1 bitişdir. |
| `easing` | `String?` | Bu kadrdan sonrakı hissənin əyrisi. |

`offset` verilməzsə kadrlar bərabər aralıqlarla paylanır. Ən azı iki kadr verməlisən. Daha az versən animasiya başlamaz.

```dart
frames: [
  MotionFrame(offset: 0, styles: {'opacity': '0'}),
  MotionFrame(offset: 0.8, styles: {'opacity': '1'}),
  MotionFrame(offset: 1, styles: {'opacity': '1'}),
]
```

### animate() parametrləri

| Parametr | Standart | İzah |
|---|---|---|
| `id` | məcburi | Hərəkət edəcək blokun identifikatoru. |
| `frames` | məcburi | `MotionFrame` siyahısı. |
| `motion` | `Motion()` | Müddət və əyri. |
| `delay` | sıfır | Başlamazdan əvvəlki gözləmə. |
| `repeat` | `1` | Təkrar sayı. `0` sonsuz təkrar deməkdir. |
| `direction` | `normal` | Hərəkətin istiqaməti. |
| `keepEnd` | `false` | `true` olarsa hərəkət bitdikdə son kadrda qalır. |
| `respectReducedMotion` | `true` | İstifadəçi hərəkəti azaltmaq istəyirsə animasiyanı ötürür. |

### İstiqamət

| Dəyər | Mənası |
|---|---|
| `MotionDirection.normal` | Başdan sona. |
| `MotionDirection.reverse` | Sondan başa. |
| `MotionDirection.alternate` | Gediş və dönüş növbə ilə. |
| `MotionDirection.alternateReverse` | Əvvəl dönüş, sonra gediş. |

Sonsuza qədər nəfəs alan bir qutu belə yazılır.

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

### Hərəkət bitdikdə son kadrda qalmaq

Standart olaraq hərəkət bitdikdə element əvvəlki halına qayıdır. Son halında qalmasını istəyirsənsə `keepEnd: true` istifadə et.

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

### Eyni bloka yeni animasiya

Bir bloka yeni `animate()` çağırışı edildikdə, həmin blokdakı əvvəlki animasiya ləğv edilir. Eyni anda iki animasiya toqquşmur.

## 5. MotionPlayer ilə nəzarət

`animate()` bir `MotionPlayer` qaytarır. Bunu saxlayıb animasiyanı idarə edə bilərsən. Funksiya `Future` qaytardığı üçün `await` ilə gözlənilir.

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

| Üzv | İzah |
|---|---|
| `finished` | Animasiya bitdikdə tamamlanan `Future<bool>`. Normal bitişdə `true`, ləğvdə `false` qaytarır. |
| `isPlaying` | Animasiya hazırda işləyirmi? |
| `pause()` | Dayandırır. |
| `resume()` | Qaldığı yerdən davam etdirir. |
| `reverse()` | İstiqaməti tərsinə çevirir. |
| `cancel()` | Ləğv edir. Element əvvəlki halına qayıdır. |
| `finish()` | Dərhal son kadra keçir. |
| `seek(zaman)` | Göstərilən ana gedir. |
| `setSpeed(sürət)` | Oynatma sürətini dəyişir. 1 normal, 2 iki qatıdır. |

Bir animasiya bitdikdə nə isə etmək istəyirsənsə `finished` dəyərini gözləməyin kifayətdir.

```dart
final oyuncu = await animate('kutu', frames: kareler);
final bitti = await oyuncu?.finished ?? false;
if (bitti) {
  print('Animasyon tamamlandı.');
}
```

### Tək bloku dayandırmaq

```dart
stopAnimation('kutu');
stopAllAnimations();
```

`stopAnimation` bir blokun, `stopAllAnimations` isə səhifədəki bütün animasiyaları ləğv edir.

## 6. MotionPath ilə əyri üzərində hərəkət

`MotionPath.quadratic` başlanğıc və bitiş nöqtəsi arasında qövslü bir yol üçün hazır kadrlar yaradır. Nəzarət nöqtəsi əyrinin hansı istiqamətə əyiləcəyini müəyyən edir.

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

Koordinatlar piksel ilədir və blokun yerləşdiyi yerə görə hesablanır. `samples` ilə əyrinin kadr sayını müəyyən edə bilərsən. Standart 32-dir və 2 ilə 120 arasında saxlanılır.

## 7. MotionTimeline ilə ardıcıl və eyni vaxtda hərəkət

Birdən çox animasiyanı nizamlı işlətmək üçün `MotionTimeline` istifadə olunur. Hər addım bir animasiyanı başladan funksiyadır.

### Ardıcıl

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

`a` bitdikdə `b` başlayır.

### Eyni vaxtda

```dart
await zaman.play(parallel: true);
```

Bütün addımlar eyni anda başlayır.

`play()` bir `Future<bool>` qaytarır. Bütün addımlar fasiləsiz tamamlanarsa `true` verir. Biri ləğv edilərsə və ya tapılmazsa `false` verir. Zaman cədvəli artıq işləyərkən yenidən `play()` çağırsan dərhal `false` qaytarır.

| Üzv | İzah |
|---|---|
| `play({parallel})` | Cədvəli başladır. |
| `pause()` | İşləyən addımları dayandırır. |
| `resume()` | Dayandırılanları davam etdirir. |
| `cancel()` | Cədvəli və işləyən addımları ləğv edir. |

## 8. Hərəkəti azaltma üstünlüyü

Bəzi istifadəçilər hərəkətli məzmundan narahat olduqları üçün əməliyyat sistemlərində "hərəkəti azalt" ayarını aktivləşdirirlər. Tutisella! bu ayara hörmət edir.

- `animate()` çağırışları ayar aktivdirsə müddətsiz və gecikməsiz, bir dəfəyə tətbiq olunur.
- `animatedSwitcher` və `animatedSize` keçidləri ötürülür.

Bir animasiya məlumat daşıyırsa və hər halda görünməsi lazımdırsa `respectReducedMotion: false` verə bilərsən. Lakin bunu yalnız həqiqətən zəruri olduqda et.

## 9. Server və müştəri

Animasiyalar brauzerdə işləyir.

- Animasiyalı blokların başlanğıc dəyərləri serverdə HTML kimi yaradılır.
- `animate()`, `stopAnimation()` və `stopAllAnimations()` serverdə heç nə etmir. `animate()` serverdə `null` qaytarır.

Buna görə `animate()` funksiyasını hadisə funksiyalarında və ya `pageStarted` daxilində çağır. Səhifə yaradılarkən, yəni `builder` daxilində çağırsan element hələ brauzerdə olmadığı üçün heç nə baş verməz.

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

## 10. Tez-tez edilən səhvlər

**Animasiya heç oynamır.**
`animate()` ilə verdiyin `id` dəyərinin blokdakı `id` ilə eyni olduğundan əmin ol. Tapılmayan identifikator xəta vermir, yalnız `null` qaytarır.

**Animasiyalı blokda keçid görünmür.**
Dəyəri dəyişdikdən sonra `setState()` çağırdığından əmin ol. Həmçinin `animatedOpacity` üçün `opacity`, `animatedScale` üçün `scale` kimi düzgün parametrin dəyişdiyini yoxla.

**Animasiya bitdikdə əvvəlki halına qayıdır.**
`keepEnd: true` istifadə et.

**Tək kadr verdim, animasiya başlamadı.**
Ən azı iki `MotionFrame` tələb olunur.

**Hərəkət çox sərtdir.**
`Motion.spring()` yerinə `Motion.smooth()` və ya `Motion.easeOut()` sına. Müddəti 200 ilə 400 millisaniyə arasında saxlamaq əksər interfeyslər üçün kifayətdir.

**Animasiyalar bəzi istifadəçilərdə heç görünmür.**
İstifadəçinin əməliyyat sistemində hərəkəti azaltma ayarı aktiv ola bilər. Bu, gözlənilən davranışdır.

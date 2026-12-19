# Vəziyyətin İdarə Edilməsi

Tətbiq istifadəçi ilə ünsiyyət quran bir quruluşdur. İstifadəçi düyməyə basır, nəsə yazır, seçim edir və ekranın buna uyğun dəyişməsini gözləyir. Ekranda görünən məlumatın zamanla dəyişməsinə **vəziyyət** deyilir.

Tutisella!-da vəziyyəti idarə etmək üçün iki vasitə var.

| Vasitə | Nə edir? |
|---|---|
| `setState()` | Səhifənin hamısını yenidən qiymətləndirir və yalnız dəyişən yerləri yeniləyir. |
| `State('id')` | Tək bir bloku öz identifikatoru vasitəsilə birbaşa dəyişdirir. |

Bu bölmədə hər ikisinin necə işlədiyini, nə vaxt hansının seçilməli olduğunu və tez-tez edilən səhvləri öyrənəcəksən.

## 1. Vəziyyət harada saxlanılır?

Tutisella!-da vəziyyət xüsusi bir sinif daxilində deyil, sadə Dart dəyişənlərində saxlanılır.

```dart
int counter = 0;
```

Bu dəyişən `builder` funksiyasından kənarda təyin edilir. Beləliklə, səhifə yenidən çəkildikdə dəyərini qoruyur.

> Vəziyyət dəyişənləri brauzerin yaddaşında yaşayır. Səhifə tam yeniləndikdə başlanğıc dəyərinə qayıdır. Server bu dəyərləri görmür. Daimi məlumat üçün [Sessiya və Saxlama](/docs/storage) bölməsinə bax.

### Dəyişəni builder daxilində təyin etmə

Ən çox edilən səhv budur.

```dart
Page(
  path: '/',
  builder: (data) {
    int counter = 0;
    return [
      .p('Dəyər: $counter'),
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

Bu kodda sayğac heç vaxt artmır. Çünki `setState()` çağırıldıqda `builder` yenidən işləyir və `counter` hər dəfə sıfırdan təyin edilir. Dəyişəni `builder` xaricində təyin et.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .p('Dəyər: $counter'),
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

## 2. setState() necə işləyir?

`setState()` çağırıldıqda ardıcıllıqla bunlar baş verir.

1. Səhifənin `builder` funksiyası yenidən işə salınır.
2. Yaranan yeni interfeys brauzerdəki mövcud interfeyslə müqayisə edilir.
3. Yalnız dəyişən elementlər, atributlar və mətnlər yenilənir.
4. Hadisə funksiyaları yeni dəyərlərlə yenidən qeydiyyata alınır.

Səhifə yenidən yüklənmir və serverə sorğu getmir. Hər şey brauzerdə baş verir.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .column(
        gap: .px(12),
        contents: [
          .h1('Sayğac'),
          .p('Cari dəyər: $counter'),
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

Burada yalnız `Cari dəyər` yazısı yenilənir. Başlıq və düymə olduğu kimi qalır.

### Hadisə funksiyaları həmişə aktual qalır

`setState()` hər çağırıldıqda hadisə funksiyaları da yenilənir. Buna görə bir hadisə funksiyası dəyişənlərin həmişə ən son dəyərini görür.

## 3. Hansı element hansıdır?

Brauzer yeni interfeysi köhnəsi ilə uyğunlaşdırarkən hər elementin kim olduğunu bilməlidir. Tutisella! bunu iki yolla edir.

- Bloka bir `id` vermisənsə, uyğunlaşdırma bu identifikator üzərindən aparılır.
- `id` verməmisənsə, blokun strukturdakı sırası və stili istifadə olunur.

Çox vaxt ikincisi kifayət edir. Lakin siyahı kimi elementlərin əlavə edilib silinə bildiyi strukturlarda hər elementə sabit bir `id` vermək daha təhlükəsizdir.

```dart
List<String> tasks = ['Süd al', 'Kod yaz'];

.column(
  contents: [
    for (final task in tasks)
      .p(task, id: 'task-$task'),
  ],
)
```

`id` dəyərləri səhifədə unikal olmalıdır.

### Daxiletmə sahələri

İstifadəçi bir daxiletmə sahəsinə nəsə yazdıqda `setState()` bu yazını silmir. Sahə yalnız `builder` daxilindəki `value` dəyəri dəyişdikdə yenilənir.

```dart
String name = '';

.inputText(
  id: 'name',
  placeholder: 'Adın',
  onInput: (details) {
    name = details.value;
  },
),
.p('Salam $name'),
```

İstifadəçi yazarkən `setState()` çağırmasan belə, dəyişəni aktual saxlamış olursan. Lazım olarsa, düyməyə basıldıqda çağırarsan.

## 4. State sinfi

Bəzən yalnız tək bir yeri dəyişdirmək istəyirsən. Bunun üçün səhifənin hamısını yenidən qiymətləndirmək artıqdır. `State` bir bloku identifikatoru vasitəsilə birbaşa dəyişdirir.

```dart
.inputText(
  id: 'comment',
  placeholder: 'Şərh yaz',
  onInput: (details) {
    State('counter').setText('${details.value.length} / 200');
  },
),
.p('0 / 200', id: 'counter'),
```

İstifadəçi hər hərf yazdıqda yalnız `counter` yazısı dəyişir. `builder` yenidən işləmir.

> `State` yalnız `id` verilmiş bloklarda işləyir. İdentifikatoru tapılmayan bir bloka edilən çağırış xəta vermir, heç nə etmir.

### Dəyişdirmə əməliyyatları

| Metod | İzah |
|---|---|
| `setText(mətn)` | Mətni dəyişdirir və alt blokları təmizləyir. |
| `setDecoration(decoration)` | Mövcud stilə yeni stili əlavə edir. |
| `setAttributes(attributes)` | Atributları yeniləyir. `id` dəyişdirilə bilməz. |
| `setContents(siyahı)` | Alt blokların hamısını dəyişdirir. |
| `setBlock(blok)` | Blokun hamısını yenisi ilə əvəz edir. |
| `setValue(dəyər)` | Daxiletmə sahəsinin dəyərini dəyişdirir. |
| `setChecked(seçili)` | Təsdiq qutusunu işarələyir və ya işarəni götürür. |
| `setEnabled(aktiv)` | Bloku aktivləşdirir və ya deaktiv edir. |
| `setVisible(görünən)` | Bloku göstərir və ya gizlədir. |
| `setEvents(hadisələr)` | Hadisə funksiyalarını dəyişdirir. |
| `addContent(blok)` | Sona yeni bir alt blok əlavə edir. |
| `removeContent(id)` | İdentifikatoru verilmiş alt bloku silir. |
| `clearContents()` | Bütün alt blokları silir. |
| `remove()` | Bloku səhifədən silir. |
| `reset()` | `State` ilə edilən bütün dəyişiklikləri geri qaytarır. |

Fayl seçən (`file`) bir daxiletmə sahəsinə `setValue` ilə boş olmayan dəyər verilə bilməz. Bu brauzer təhlükəsizliyi tələbidir.

### Oxuma əməliyyatları

| Metod | Qaytardığı dəyər |
|---|---|
| `getText()` | Blokun mətni. |
| `getValue()` | Daxiletmə sahəsinin dəyəri. |
| `getChecked()` | Təsdiq qutusunun vəziyyəti. |
| `getDecoration()` | Blokun sətirdaxili CSS dəyərləri. |
| `getAttributes()` | Blokun atributları. |
| `getWidth()` | En, piksel ilə. |
| `getHeight()` | Hündürlük, piksel ilə. |
| `exists()` | Blok səhifədə mövcuddurmu? |

Blok tapılmazsa, oxuma metodları `null` qaytarır.

### Fokus və sürüşdürmə

| Metod | İzah |
|---|---|
| `focus()` | Bloka fokuslanır. |
| `blur()` | Fokusu buraxır. |
| `scrollTo()` | Bloku görünən sahəyə sürüşdürür. |

```dart
.button(
  text: 'Xətalı sahəyə keç',
  onClick: (details) {
    State('email').scrollTo();
    State('email').focus();
  },
)
```

### State dəyişiklikləri daimidir

Bu, `State` istifadə edərkən bilməli olduğun ən vacib davranışdır.

`State` ilə etdiyin dəyişikliklər sonrakı `setState()` çağırışlarında da qorunur. `builder` nə istehsal edirsə etsin, `State` dəyişikliyi onun üstünə tətbiq olunur.

```dart
String title = 'Salam';

Page(
  path: '/',
  builder: (data) => [
    .h1(title, id: 'title'),
    .button(
      text: 'Dəyişdir',
      onClick: (details) {
        State('title').setText('Dəyişdi!');
      },
    ),
    .button(
      text: 'Yenidən çək',
      onClick: (details) {
        title = 'Yeni başlıq';
        setState();
      },
    ),
  ],
)
```

Əvvəl "Dəyişdir", sonra "Yenidən çək" düyməsinə basdıqda başlıq hələ də `Dəyişdi!` olaraq qalır. `State` dəyişikliyi `title` dəyişəninin önünə keçir.

Dəyişiklikləri geri qaytarmaq üçün `reset()` istifadə et.

```dart
State('title').reset();
```

`reset()` həmin blokdakı bütün `State` dəyişikliklərini silir və `setState()` ilə səhifəni yeniləyir. Blok `builder` çıxışından çıxdıqda onun üçün saxlanılan dəyişikliklər də avtomatik olaraq silinir.

## 5. Hansını seçməliyəm?

| Vəziyyət | Tövsiyə |
|---|---|
| Birdən çox yer eyni məlumatdan asılıdır. | `setState()` |
| Siyahı, şərtli blok və ya səhifə strukturu dəyişir. | `setState()` |
| Tək bir mətn və ya stil dəyişir. | `State` |
| Hər düymə basımında işləyən bir əməliyyat. | `State` |
| Daxiletmə sahəsinin dəyərini oxumaq. | `State(...).getValue()` |
| Bir bloka fokuslanmaq və ya sürüşdürmək. | `State` |

Sadə bir qayda: Məlumatı dəyişəndə saxlayırsansa `setState()`, ekranda tək bir yeri anlıq dəyişdirirsənsə `State` istifadə et.

İkisini eyni səhifədə qarışdıra bilərsən. Lakin eyni bloku həm `State` ilə, həm də `builder` dəyişəni ilə idarə etsən, `State` dəyişikliyi üstün gəlir. Bir bloku tək yolla idarə etməyə çalış.

## 6. Praktiki nümunə: Tapşırıq siyahısı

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
            .h1('Tapşırıqlar'),
            .inputText(
              id: 'task-input',
              placeholder: 'Yeni tapşırıq',
            ),
            .button(
              text: 'Əlavə et',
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
            .p('${tasks.length} tapşırıq var', id: 'summary'),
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

Bu nümunədə iki vasitənin birlikdə istifadə edildiyinə diqqət yetir.

- Tapşırıq siyahısı bir dəyişəndə qaldığı üçün `setState()` istifadə olundu.
- Daxiletmə sahəsinin dəyəri `State` ilə oxundu və təmizləndi. Çünki bu məlumat deyil, anlıq bir interfeys əməliyyatıdır.

## 7. Overlay strukturları

`showToast`, `showModal` və `showDialog` ilə açılan bildirişlər və pəncərələr `setState()` çağırıldıqda itmir. Səhifə yenidən çəkilərkən bu strukturlar qorunur.

Təfərrüatlar üçün [Toast, Modal və Dialog](/docs/toast-modal-dialog) bölməsinə bax.

## 8. Səhifə dəyişdikdə

`setState()` yalnız həmin anda açıq olan səhifə üçün işləyir. İstifadəçi başqa bir səhifəyə keçibsə, köhnə səhifədən gələn gecikmiş bir `setState()` çağırışı səssizcə nəzərə alınmır. Bu sayədə taymerlər və ya gözləyən əməliyyatlar yanlış səhifəni pozmur.

Eyni qayda `State` üçün də keçərlidir.

## 9. Serverdə davranış

`setState()` və `State` yalnız brauzerdə məna daşıyır.

- Serverdə `setState()` heç nə etmir.
- Serverdə `State` metodları heç nə etmir, oxuma metodları `null` qaytarır.

Buna görə bu çağırışları hadisə funksiyalarında və ya `pageStarted` daxilində et. Server və müştəri ayrımı üçün [Server və Müştəri Əlaqəsi](/docs/server-and-client) bölməsinə bax.

## 10. Tez-tez edilən səhvlər

**Sayğac artmır.**
Dəyişəni `builder` daxilində təyin etmisən. Hər yenidən çəkilmədə sıfırlanır. Dəyişəni `builder` xaricində təyin et.

**Dəyişən dəyişdi, amma ekran dəyişmədi.**
`setState()` çağırmağı unutmusan. Dəyişən təkbaşına interfeysi yeniləmir.

**`State` çağırışı heç nə etmir.**
Bloka `id` verməmisən, `id` səhv yazılıb və ya blok həmin anda səhifədə yoxdur. `State('id').exists()` ilə yoxlaya bilərsən.

**`builder` dəyişəndə ekran dəyişmir.**
Daha əvvəl həmin bloka `State` ilə bir dəyişiklik etmisən. Dəyişiklik daimidir. `reset()` ilə təmizlə.

**Siyahı elementləri qarışır.**
Elementlərə sabit və unikal `id` ver.

**Səhifə donur.**
`builder` daxilində `setState()` çağırmısan. Hər çəkilmə yenidən bir çəkilməni işə salır. `setState()` yalnız hadisə funksiyalarında və ya gecikməli əməliyyatlarda çağırılmalıdır.

**Çox tez-tez `setState()` çağırıram, səhifə yavaşladı.**
Hər çağırış `builder` funksiyasını işə salır. Birdən çox dəyişəni dəyişdirmisənsə, əvvəl hamısını yenilə, sonra tək bir `setState()` çağır. Tez-tez təkrarlanan kiçik yeniləmələrdə `State` istifadə et.

## Xülasə

| Məlumat | İzah |
|---|---|
| Vəziyyət haradadır? | `builder` xaricindəki Dart dəyişənlərində. |
| `setState()` | `builder`-i yenidən işə salır, yalnız fərqləri yeniləyir. |
| `State('id')` | Tək bir bloku birbaşa dəyişdirir və ya oxuyur. |
| `State` daimidir | `builder` çıxışının üstünə tətbiq olunur, `reset()` ilə silinir. |
| `id` vacibdir | Uyğunlaşdırma və `State` üçün lazımdır. |
| Yalnız brauzerdə | Serverdə bu çağırışlar boşa gedir. |
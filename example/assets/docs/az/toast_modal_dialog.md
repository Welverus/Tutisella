# Toast, Modal və Dialog

İstifadəçiyə əməliyyatın nəticəsini göstərmək, aşağıdan seçim menyusu açmaq və ya səhifənin ortasında təsdiq pəncərəsi çıxarmaq üçün səhifə düzənini pozmağa ehtiyac yoxdur. Tutisella!, bunları səhifənin üzərində üzən qatlar kimi təqdim edir.

| Vasitə | Nə vaxt istifadə olunur? |
|---|---|
| `showToast` | Qısa məlumatlandırma, uğur və ya xəta bildirişi göstərmək üçün. |
| `showModal` | Ekranın aşağısından açılan düymə və ya əməliyyat siyahısı göstərmək üçün. |
| `showDialog` | Ekranın ortasında xüsusi məzmunlu təsdiq və ya məlumat pəncərəsi açmaq üçün. |

Bu üç struktur `setState()` çağırıldıqda itmir və mövcud səhifədə yerlərini qoruyur. İçəridəki bloklara `id` verərək `State` ilə yeniləmə də edə bilərsən.

## 1. Toast bildirişləri

Sürətli mesajlar üçün hazır köməkçi funksiyalardan istifadə edə bilərsən.

```dart
.button(
  text: 'Yadda saxla',
  onClick: (details) {
    showSuccessToast('Dəyişikliklər yadda saxlanıldı.');
  },
)
```

Hazır dörd bildiriş növü var. Hər biri sol kənarında rəngli bir zolaq ilə görünür.

| Funksiya | Rəng | İstifadə |
|---|---|---|
| `showSuccessToast` | Yaşıl | Uğurlu əməliyyat |
| `showErrorToast` | Qırmızı | Xəta halı |
| `showWarningToast` | Narıncı | Xəbərdarlıq |
| `showInfoToast` | Mavi | Ümumi məlumat |

Bunların hamısı `position` və `duration` parametrlərini alır.

```dart
showErrorToast(
  'Bağlantı qurula bilmədi.',
  position: .topRight,
  duration: Duration(seconds: 3),
);
```

### Xüsusi məzmunlu Toast

Mətn əvəzinə istənilən `Block` göstərmək və ya bütün tənzimləmələri idarə etmək üçün `showToast` istifadə et.

```dart
showToast(
  content: .row(
    gap: .px(8),
    contents: [
      .p('Fayl yükləndi.'),
      .button(
        text: 'Geri Al',
        onClick: (details) {
          print('Geri alındı.');
        },
      ),
    ],
  ),
  position: .bottomRight,
  duration: Duration(seconds: 6),
);
```

| Parametr | Susmaya görə | Açıqlama |
|---|---|---|
| `content` | məcburi | Bildirişin içində görünəcək blok. |
| `position` | `bottomCenter` | Ekrandakı mövqe. |
| `duration` | 5 saniyə | Avtomatik bağlanma müddəti. |
| `animationDuration` | 400 ms | Açılma və bağlanma müddəti. |
| `autoDismiss` | `true` | Müddət bitdikdə öz-özünə bağlansınmı? |
| `swipeToDismiss` | `true` | Yana sürüşdürərək bağlana bilsinmi? |
| `pauseOnHover` | `true` | Siçan üzərinə gəldikdə müddət dayansınmı? |
| `showCloseButton` | `true` | Sağda bağlama düyməsi görünsünmü? |
| `decoration` | `null` | Bildiriş qutusunun əlavə CSS xüsusiyyətləri. |
| `onTap` | `null` | Bildirişə klikləndikdə işləyir. |
| `onClose` | `null` | Bildiriş tam bağlandıqda işləyir. |

### Bildiriş mövqeləri (ToastPosition)

| Dəyər | Mövqe |
|---|---|
| `ToastPosition.topLeft` | Sol yuxarı |
| `ToastPosition.topCenter` | Yuxarı orta |
| `ToastPosition.topRight` | Sağ yuxarı |
| `ToastPosition.bottomLeft` | Sol aşağı |
| `ToastPosition.bottomCenter` | Aşağı orta |
| `ToastPosition.bottomRight` | Sağ aşağı |

### Bildirişi kodla bağlamaq

`showToast` və hazır köməkçilər bildirişin identifikatorunu (`String?`) qaytarır. Bu identifikatorla bildirişi istədiyin vaxt bağlaya bilərsən.

```dart
final toastId = showInfoToast(
  'Yüklənir...',
  duration: Duration(seconds: 30),
);

removeToast(toastId);
```

Səhifədəki bütün bildirişləri bir dəfəyə bağlamaq üçün `removeAllToasts()` istifadə olunur.

## 2. Modal (Aşağı menyu)

`showModal`, ekranın aşağısından yuxarı sürüşərək açılan bir seçim menyusudur. Xüsusilə əməliyyat siyahıları üçün uyğundur.

```dart
.button(
  text: 'Əməliyyatlar',
  onClick: (details) async {
    final secim = await showModal(
      title: 'Fayl Əməliyyatları',
      buttons: [
        modalButton(
          'Redaktə et',
          result: 'edit',
        ),
        modalButton(
          'Sil',
          result: 'delete',
          decoration: Decoration(color: Color(0xEF4444)),
        ),
      ],
    );
    if (secim == 'delete') {
      showWarningToast('Silmə seçildi.');
    }
  },
)
```

`showModal` bir `Future` qaytarır. Hansı düyməyə basılarsa, həmin düymənin `result` dəyəri qayıdır. İstifadəçi kənara klikləyərək və ya `Esc` düyməsi ilə bağlayarsa `null` qayıdır.

### modalButton

`modalButton`, modal içinə uyğun hazır bir düymə yaradır. Klikləndikdə modalı `result` dəyəri ilə bağlayır və varsa `onTap` funksiyasını işə salır.

| Parametr | Növ | Açıqlama |
|---|---|---|
| `text` | `String` | Düymə yazısı. Məcburidir. |
| `icon` | `Block?` | Yazının solunda görünəcək nişan və ya blok. |
| `decoration` | `Decoration?` | Əlavə görünüş tənzimləmələri. |
| `onTap` | `Function?` | Klikləndikdə işləyəcək əlavə əməliyyat. |
| `result` | `dynamic` | `showModal` dönüş dəyəri. |

### showModal parametrləri

| Parametr | Susmaya görə | Açıqlama |
|---|---|---|
| `title` | məcburi | Menyunun yuxarısındakı başlıq. |
| `buttons` | məcburi | Menyu içində sıralanacaq blok siyahısı. |
| `decoration` | `null` | Menyu gövdəsinin əlavə CSS xüsusiyyətləri. |
| `titleDecoration` | `null` | Başlıq yazısının əlavə CSS xüsusiyyətləri. |
| `maxHeight` | `70` | Menyunun maksimum hündürlüyü (ekran faizi, 10 ilə 100 arası). |
| `dismissible` | `true` | Arxa fona kliklədikdə bağlansınmı? |
| `closeOnEscape` | `true` | `Esc` düyməsi ilə bağlansınmı? |
| `animationDuration` | 300 ms | Açılma və bağlanma müddəti. |

Öz xüsusi düyməndən istifadə edirsənsə modalı bağlamaq üçün `closeModal(deger)` çağıra bilərsən.

```dart
closeModal('tamam');
```

## 3. Dialog (Orta pəncərə)

`showDialog`, səhifənin ortasında açılan sərbəst məzmunlu bir pəncərədir. Təsdiq soruşmaq, xəbərdarlıq göstərmək və ya içində forma saxlamaq üçün istifadə olunur.

```dart
.button(
  text: 'Hesabı Sil',
  onClick: (details) async {
    final onay = await showDialog(
      label: 'Silmə Təsdiqi',
      content: .column(
        gap: .px(16),
        decoration: Decoration(
          width: .px(320),
        ),
        contents: [
          .h3('Əminsən?'),
          .p('Bu əməliyyat geri qaytarıla bilməz.'),
          .row(
            gap: .px(8),
            contents: [
              .button(
                text: 'Ləğv et',
                onClick: (details) => closeDialog(false),
              ),
              .button(
                text: 'Bəli, Sil',
                decoration: Decoration(backgroundColor: Color(0xEF4444)),
                onClick: (details) => closeDialog(true),
              ),
            ],
          ),
        ],
      ),
    );
    if (onay == true) {
      showSuccessToast('Hesab silindi.');
    }
  },
)
```

`showDialog` da `Future` qaytarır. `closeDialog(deger)` ilə göndərdiyin dəyər, `await showDialog(...)` nəticəsinə gəlir. İstifadəçi pəncərəni özü bağlayarsa `null` qayıdır.

### showDialog parametrləri

| Parametr | Susmaya görə | Açıqlama |
|---|---|---|
| `content` | məcburi | Pəncərənin içində görünəcək blok. |
| `dismissible` | `true` | Arxa fona kliklədikdə bağlansınmı? |
| `closeOnEscape` | `true` | `Esc` düyməsi ilə bağlansınmı? |
| `animationDuration` | 200 ms | Açılma və bağlanma müddəti. |
| `label` | `'Dialog'` | Ekran oxuyucuları üçün əlçatanlıq etiketi. |

> Modal və ya Dialog açıq ikən arxa səhifənin sürüşdürülməsi avtomatik olaraq kilidlənir. Pəncərə bağlandıqda kilid açılır.

## 4. Tema ilə ortaq biçimləndirmə

`TutisellaTheme` üzərindən bütün bildirişlərin, modalların və dialoqların susmaya görə üslubunu bir yerdən təyin edə bilərsən.

```dart
final theme = TutisellaTheme(
  toast: Decoration(
    borderRadius: .px(14),
  ),
  modal: Decoration(
    backgroundColor: Color(0x141414),
  ),
  dialog: Decoration(
    borderRadius: .px(16),
    padding: .px(24),
  ),
);
```

## 5. Hərəkətin azaldılması və səhifə keçidləri

- İstifadəçinin əməliyyat sistemində hərəkəti azaltma tənzimləməsi aktivdirsə, Modal və Dialog açılış animasiyaları sıfır müddətdə baş verir.
- `Navigator` ilə başqa bir səhifəyə keçildikdə açıq olan bütün Toast, Modal və Dialog pəncərələri avtomatik olaraq bağlanır.

## 6. Server və müştəri

Bu pəncərələr və bildirişlər yalnız brauzerdə işləyir.

- Server tərəfində `showToast`, `showModal` və `showDialog` çağırılarsa xəbərdarlıq jurnalı yazılır və `null` qayıdır.
- `removeToast`, `removeAllToasts`, `closeModal` və `closeDialog` serverdə heç nə etmir.

Buna görə bu funksiyaları yalnız klikləmə, forma göndərmə və ya `pageStarted` kimi brauzer tərəfi hadisələrdə istifadə et.

## 7. Tez-tez edilən səhvlər

**`showDialog` və ya `showModal` çağırdım, amma pəncərə bağlanmadan növbəti sətir işlədi.**
Nəticəni gözləmək üçün çağırışın əvvəlinə `await`, hadisə funksiyasının əvvəlinə də `async` əlavə etməlisən.

**`showToast` içindəki bağlama düyməsi əvəzinə bütün bildirişə klikləmə hadisəsi də işə düşdü.**
Daxili bağlama düyməsi hadisə yayılmasını özü dayandırır. Sən `content` içinə öz düyməni qoymusansa və `onTap` təyin olunubsa, düymənin içində `details.stopPropagation()` çağır.

**İstifadəçi pəncərə xaricinə kliklədikdə bağlanmasını istəmirəm.**
Məcburi bir təsdiq pəncərəsində `dismissible: false` və `closeOnEscape: false` ver. Bağlanmanı yalnız öz düymələrinlə `closeDialog(...)` və ya `closeModal(...)` üzərindən idarə et.

**`builder` içində çağırdım, amma heç nə görünmədi.**
`builder` serverdə və çəkmə zamanı işləyir. Bildiriş və ya pəncərə göstərmək üçün hadisə funksiyalarından və ya `pageStarted` həyat dövründən istifadə et.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Sürətli vəziyyət bildirişi | `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Fərdiləşdirilə bilən bildiriş | `showToast`, `removeToast`, `removeAllToasts` |
| Aşağıdan açılan seçim menyusu | `showModal`, `modalButton`, `closeModal` |
| Ortada açılan xüsusi pəncərə | `showDialog`, `closeDialog` |
| Tema ilə ümumi üslub vermək | `TutisellaTheme(toast: ..., modal: ..., dialog: ...)` |
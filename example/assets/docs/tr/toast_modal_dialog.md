# Toast, Modal ve Dialog

Kullanıcıya işlem sonucunu göstermek, alttan bir seçenek menüsü açmak veya sayfa ortasında onay penceresi çıkarmak için sayfa düzenini bozmana gerek yoktur. Tutisella!, bunları sayfanın üzerinde yüzen katmanlar olarak sunar.

| Araç | Ne zaman kullanılır? |
|---|---|
| `showToast` | Kısa bilgilendirme, başarı veya hata bildirimi göstermek için. |
| `showModal` | Ekranın altından açılan düğme veya işlem listesi göstermek için. |
| `showDialog` | Ekranın ortasında özel içerikli onay veya bilgi penceresi açmak için. |

Bu üç yapı `setState()` çağrıldığında kaybolmaz ve mevcut sayfada yerlerini korur. İçerideki bloklara `id` vererek `State` ile güncelleme de yapabilirsin.

## 1. Toast bildirimleri

Hızlı mesajlar için hazır yardımcı fonksiyonları kullanabilirsin.

```dart
.button(
  text: 'Kaydet',
  onClick: (details) {
    showSuccessToast('Değişiklikler kaydedildi.');
  },
)
```

Hazır dört bildirim türü vardır. Her biri sol kenarında renkli bir şerit ile görünür.

| Fonksiyon | Renk | Kullanım |
|---|---|---|
| `showSuccessToast` | Yeşil | Başarılı işlem |
| `showErrorToast` | Kırmızı | Hata durumu |
| `showWarningToast` | Turuncu | Uyarı |
| `showInfoToast` | Mavi | Genel bilgi |

Bunların hepsi `position` ve `duration` parametrelerini alır.

```dart
showErrorToast(
  'Bağlantı kurulamadı.',
  position: .topRight,
  duration: Duration(seconds: 3),
);
```

### Özel içerikli Toast

Metin yerine herhangi bir `Block` göstermek veya tüm ayarları yönetmek için `showToast` kullan.

```dart
showToast(
  content: .row(
    gap: .px(8),
    contents: [
      .p('Dosya yüklendi.'),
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

| Parametre | Varsayılan | Açıklama |
|---|---|---|
| `content` | zorunlu | Bildirimin içinde görünecek blok. |
| `position` | `bottomCenter` | Ekrandaki konum. |
| `duration` | 5 saniye | Otomatik kapanma süresi. |
| `animationDuration` | 400 ms | Açılma ve kapanma süresi. |
| `autoDismiss` | `true` | Süre dolunca kendiliğinden kapansın mı? |
| `swipeToDismiss` | `true` | Yana kaydırarak kapatılabilsin mi? |
| `pauseOnHover` | `true` | Fare üzerine gelince süre dursun mu? |
| `showCloseButton` | `true` | Sağda kapatma düğmesi görünsün mü? |
| `decoration` | `null` | Bildirim kutusunun ek CSS özellikleri. |
| `onTap` | `null` | Bildirime tıklandığında çalışır. |
| `onClose` | `null` | Bildirim tamamen kapandığında çalışır. |

### Bildirim konumları (ToastPosition)

| Değer | Konum |
|---|---|
| `ToastPosition.topLeft` | Sol üst |
| `ToastPosition.topCenter` | Üst orta |
| `ToastPosition.topRight` | Sağ üst |
| `ToastPosition.bottomLeft` | Sol alt |
| `ToastPosition.bottomCenter` | Alt orta |
| `ToastPosition.bottomRight` | Sağ alt |

### Bildirimi kodla kapatmak

`showToast` ve hazır yardımcılar bildirimin kimliğini (`String?`) döndürür. Bu kimlikle bildirimi istediğin zaman kapatabilirsin.

```dart
final toastId = showInfoToast(
  'Yükleniyor...',
  duration: Duration(seconds: 30),
);

removeToast(toastId);
```

Sayfadaki tüm bildirimleri tek seferde kapatmak için `removeAllToasts()` kullanılır.

## 2. Modal (Alt menü)

`showModal`, ekranın altından yukarı kayarak açılan bir seçenek menüsüdür. Özellikle işlem listeleri için uygundur.

```dart
.button(
  text: 'İşlemler',
  onClick: (details) async {
    final secim = await showModal(
      title: 'Dosya İşlemleri',
      buttons: [
        modalButton(
          'Düzenle',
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
      showWarningToast('Silme seçildi.');
    }
  },
)
```

`showModal` bir `Future` döndürür. Hangi düğmeye basılırsa, o düğmenin `result` değeri döner. Kullanıcı dışarıya tıklayarak veya `Esc` tuşuyla kapatırsa `null` döner.

### modalButton

`modalButton`, modal içine uyumlu hazır bir düğme oluşturur. Tıklandığında modalı `result` değeriyle kapatır ve varsa `onTap` fonksiyonunu çalıştırır.

| Parametre | Tür | Açıklama |
|---|---|---|
| `text` | `String` | Düğme yazısı. Zorunludur. |
| `icon` | `Block?` | Yazının solunda görünecek simge veya blok. |
| `decoration` | `Decoration?` | Ek görünüm ayarları. |
| `onTap` | `Function?` | Tıklanınca çalışacak ek işlem. |
| `result` | `dynamic` | `showModal` dönüş değeri. |

### showModal parametreleri

| Parametre | Varsayılan | Açıklama |
|---|---|---|
| `title` | zorunlu | Menünün üstündeki başlık. |
| `buttons` | zorunlu | Menü içinde sıralanacak blok listesi. |
| `decoration` | `null` | Menü gövdesinin ek CSS özellikleri. |
| `titleDecoration` | `null` | Başlık yazısının ek CSS özellikleri. |
| `maxHeight` | `70` | Menünün azami yüksekliği (ekran yüzdesi, 10 ile 100 arası). |
| `dismissible` | `true` | Arka plana tıklayınca kapansın mı? |
| `closeOnEscape` | `true` | `Esc` tuşuyla kapansın mı? |
| `animationDuration` | 300 ms | Açılma ve kapanma süresi. |

Kendi özel düğmeni kullanıyorsan modalı kapatmak için `closeModal(deger)` çağırabilirsin.

```dart
closeModal('tamam');
```

## 3. Dialog (Orta pencere)

`showDialog`, sayfanın ortasında açılan serbest içerikli bir penceredir. Onay sormak, uyarı göstermek veya içinde form barındırmak için kullanılır.

```dart
.button(
  text: 'Hesabı Sil',
  onClick: (details) async {
    final onay = await showDialog(
      label: 'Silme Onayı',
      content: .column(
        gap: .px(16),
        decoration: Decoration(
          width: .px(320),
        ),
        contents: [
          .h3('Emin misin?'),
          .p('Bu işlem geri alınamaz.'),
          .row(
            gap: .px(8),
            contents: [
              .button(
                text: 'Vazgeç',
                onClick: (details) => closeDialog(false),
              ),
              .button(
                text: 'Evet, Sil',
                decoration: Decoration(backgroundColor: Color(0xEF4444)),
                onClick: (details) => closeDialog(true),
              ),
            ],
          ),
        ],
      ),
    );
    if (onay == true) {
      showSuccessToast('Hesap silindi.');
    }
  },
)
```

`showDialog` da `Future` döndürür. `closeDialog(deger)` ile gönderdiğin değer, `await showDialog(...)` sonucuna gelir. Kullanıcı pencereyi kendisi kapatırsa `null` döner.

### showDialog parametreleri

| Parametre | Varsayılan | Açıklama |
|---|---|---|
| `content` | zorunlu | Pencerenin içinde görünecek blok. |
| `dismissible` | `true` | Arka plana tıklayınca kapansın mı? |
| `closeOnEscape` | `true` | `Esc` tuşuyla kapansın mı? |
| `animationDuration` | 200 ms | Açılma ve kapanma süresi. |
| `label` | `'Dialog'` | Ekran okuyucular için erişilebilirlik etiketi. |

> Modal veya Dialog açıkken arka sayfanın kaydırılması otomatik olarak kilitlenir. Pencere kapandığında kilit kalkar.

## 4. Temayla ortak biçimlendirme

`TutisellaTheme` üzerinden tüm bildirimlerin, modalların ve diyalogların varsayılan stilini tek yerden belirleyebilirsin.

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

## 5. Hareket azaltma ve sayfa geçişleri

- Kullanıcının işletim sisteminde hareketi azaltma ayarı açıksa, Modal ve Dialog açılış animasyonları sıfır sürede gerçekleşir.
- `Navigator` ile başka bir sayfaya geçildiğinde açık olan tüm Toast, Modal ve Dialog pencereleri otomatik olarak kapatılır.

## 6. Sunucu ve istemci

Bu pencereler ve bildirimler yalnızca tarayıcıda çalışır.

- Sunucu tarafında `showToast`, `showModal` ve `showDialog` çağrılırsa uyarı günlüğü yazılır ve `null` döner.
- `removeToast`, `removeAllToasts`, `closeModal` ve `closeDialog` sunucuda hiçbir şey yapmaz.

Bu yüzden bu fonksiyonları yalnızca tıklama, form gönderme veya `pageStarted` gibi tarayıcı tarafı olaylarda kullan.

## 7. Sık yapılan hatalar

**`showDialog` veya `showModal` çağırdım ama pencere kapanmadan sonraki satır çalıştı.**
Sonucu beklemek için çağrının başına `await`, olay fonksiyonunun başına da `async` eklemelisin.

**`showToast` içindeki kapatma düğmesi yerine tüm bildirime tıklama olayı da tetiklendi.**
Yerleşik kapatma düğmesi olay yayılımını kendisi durdurur. Sen `content` içine kendi butonunu koyduysan ve `onTap` tanımlıysa, butonun içinde `details.stopPropagation()` çağır.

**Kullanıcı pencere dışına tıklayınca kapanmasını istemiyorum.**
Zorunlu bir onay penceresinde `dismissible: false` ve `closeOnEscape: false` ver. Kapanışı yalnızca kendi butonlarınla `closeDialog(...)` veya `closeModal(...)` üzerinden yönet.

**`builder` içinde çağırdım ama hiçbir şey görünmedi.**
`builder` sunucuda ve çizim sırasında çalışır. Bildirim veya pencere göstermek için olay fonksiyonlarını ya da `pageStarted` yaşam döngüsünü kullan.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Hızlı durum bildirimi | `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Özelleştirilebilir bildirim | `showToast`, `removeToast`, `removeAllToasts` |
| Alttan açılan seçenek menüsü | `showModal`, `modalButton`, `closeModal` |
| Ortada açılan özel pencere | `showDialog`, `closeDialog` |
| Tema ile genel stil vermek | `TutisellaTheme(toast: ..., modal: ..., dialog: ...)` |
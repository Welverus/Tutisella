# Simgeler ve Pano

Arayüzde her simge için harici dosya veya yazı tipi paketi eklemene gerek yoktur. Tutisella!, kendi içinde 1500'ün üzerinde hazır vektörel simge ve tarayıcı panosuna erişmek için basit bir `Clipboard` sınıfı sunar.

| Araç | Ne işe yarar? |
|---|---|
| `Icons` ve `.icon()` | Hazır vektörel simgeleri (`svg`) gösterir. |
| `Clipboard` | Panoya metin kopyalar, panodan metin okur ve panoyu temizler. |

## 1. Simgeler (Icons)

Bir simge göstermek için `Block.icon(...)` veya kısaca `.icon(...)` kullanılır.

```dart
.icon(
  Icons.user,
  size: 28,
  color: Colors.turquoise,
)
```

| Parametre | Varsayılan | Açıklama |
|---|---|---|
| `icon` | zorunlu | `Icons` sınıfından seçilen `IconData` simgesi. |
| `id` | `null` | Bloğun kimliği. |
| `weight` | `.regular` | Simge kalınlığı ve stili (`IconWeight`). |
| `size` | `24` | Genişlik ve yükseklik (piksel). |
| `color` | `null` | Simge rengi. Boşsa üst bloğun metin rengini alır. |
| `label` | `null` | Ekran okuyucular için erişilebilirlik açıklaması. |
| `decoration` | `null` | Ek CSS özellikleri. |
| `attributes` | `null` | HTML nitelikleri ve olaylar. |
| `onClick` | `null` | Tıklama olayı. |

> `color` belirtmezsen simge `currentColor` kullanır. Yani bir butonun veya metnin içine koyduğunda bulunduğu yerin rengini kendiliğinden alır.

### Simge ağırlıkları (IconWeight)

Her simge altı farklı ağırlık ve görünümde gelir.

| Değer | Açıklama |
|---|---|
| `IconWeight.regular` | Standart çizgi kalınlığı (varsayılan). |
| `IconWeight.thin` | İnce çizgili. |
| `IconWeight.light` | Hafif çizgili. |
| `IconWeight.bold` | Kalın çizgili. |
| `IconWeight.fill` | İçi dolu. |
| `IconWeight.duotone` | İki tonlu (yarı saydam dolgulu). |

```dart
.row(
  gap: .px(12),
  contents: [
    .icon(Icons.heart, weight: .thin),
    .icon(Icons.heart, weight: .regular),
    .icon(Icons.heart, weight: .bold),
    .icon(Icons.heart, weight: .fill, color: Color(0xEF4444)),
    .icon(Icons.heart, weight: .duotone, color: Colors.turquoise),
  ],
)
```

### Buton içinde simge kullanmak

`.button(...)` içine `contents` ile simge ve metin yerleştirebilirsin.

```dart
.button(
  contents: [
    .icon(Icons.trash, size: 18),
    .span('Sil'),
  ],
  onClick: (details) {
    print('Silindi.');
  },
)
```

### Erişilebilirlik

Simge yalnızca görsel süsleme amaçlıysa `label` boş bırakılabilir (ekran okuyuculardan gizlenir). Simge tek başına bir anlam taşıyorsa (örneğin yalnızca simgeden oluşan bir buton) `label` vermen gerekir.

```dart
.icon(
  Icons.magnifyingGlass,
  size: 20,
  label: 'Ara',
)
```

## 2. Pano (Clipboard)

`Clipboard` sınıfı, kullanıcının sistem panosuna metin yazmanı, panodaki metni okumanı ve panoyu temizlemeni sağlar.

| Yöntem | Dönüş | Açıklama |
|---|---|---|
| `Clipboard.copy(text)` | `Future<bool>` | Verilen metni panoya kopyalar. Başarılıysa `true` döner. |
| `Clipboard.paste()` | `Future<String?>` | Panodaki metni okur. Başarısızsa `null` döner. |
| `Clipboard.clear()` | `Future<bool>` | Panoyu boş metinle temizler. |

### Panoya kopyalama

```dart
bool copied = false;

Page(
  path: '/',
  builder: (data) => [
    .button(
      contents: [
        .icon(copied ? Icons.check : Icons.copy, size: 18),
        .span(copied ? 'Kopyalandı' : 'Bağlantıyı Kopyala'),
      ],
      onClick: (details) async {
        final ok = await Clipboard.copy('https://welverus.com');
        if (ok) {
          copied = true;
          setState();
          showSuccessToast('Panoya kopyalandı.');
        } else {
          showErrorToast('Kopyalama izni verilmedi.');
        }
      },
    ),
  ],
)
```

### Panodan okuma ve temizleme

```dart
.row(
  gap: .px(8),
  contents: [
    .button(
      contents: [
        .icon(Icons.clipboard, size: 18),
        .span('Yapıştır'),
      ],
      onClick: (details) async {
        final text = await Clipboard.paste();
        if (text != null) {
          State('code-input').setValue(text);
        }
      },
    ),
    .button(
      text: 'Panoyu Temizle',
      onClick: (details) async {
        await Clipboard.clear();
        showInfoToast('Pano temizlendi.');
      },
    ),
  ],
)
```

### Tarayıcı izinleri ve güvenlik kuralları

Tarayıcılar panoyu korumak için iki kural uygular:

- Pano erişimi yalnızca güvenli bağlantılarda (`https://` veya yerel geliştirme için `http://localhost`) çalışır.
- `Clipboard.paste()` çağrıldığında tarayıcı kullanıcıdan pano okuma izni ister. Kullanıcı reddederse `null` döner.
- Pano işlemlerini sayfa açılışında değil, kullanıcının tıkladığı bir buton gibi doğrudan bir etkileşim içinde çağır.

## 3. Sunucu ve istemci

- **Simgeler** sunucuda doğrudan SVG HTML kodu olarak üretilir ve her iki tarafta da çalışır.
- **Pano (`Clipboard`)** yalnızca tarayıcıda çalışır. Sunucuda çağrılırsa uyarı günlüğü yazılır; `copy` ve `clear` için `false`, `paste` için `null` döner.

## 4. Sık yapılan hatalar

**`Clipboard.copy` veya `paste` her zaman `false` / `null` dönüyor.**
Site `http://` üzerinden yerel olmayan bir alan adında açılmış olabilir veya kullanıcı pano iznini reddetmiş olabilir. Yerelde `http://localhost:8884`, yayında `https://` kullan ve çağrıyı doğrudan bir tıklama olayının içinde yap.

**Simge rengi buton veya yazıyla uyuşmuyor.**
`color` parametresini elle verdiysen üst bloğun rengini ezer. Üst bloğun rengine uyması için `color` parametresini boş bırak.

**`Icons` içinde aradığım simgeyi bulamıyorum.**
Tutisella! Phosphor simge setini kullanır. Simge adları küçük harfle başlayan deve hörgücü (`magnifyingGlass`, `house`, `arrowRight`) biçimindedir.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Ekrana simge koymak | `.icon(Icons.user, size: 24)` |
| Simge stilini seçmek | `weight: .bold`, `.fill`, `.duotone` |
| Metni panoya kopyalamak | `await Clipboard.copy('metin')` |
| Panodan metin okumak | `await Clipboard.paste()` |
| Panoyu boşaltmak | `await Clipboard.clear()` |
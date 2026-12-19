# Tutisella!

Dart ile yazılmış, sunucu ve istemci tarafını tek projede toplayan web çatısı. Sahibi ve geliştiricisi kullanıcıdır.

## Yapı
- `lib/tutisella.dart` ana giriş noktası. Koşullu export'larla sunucu (`dart.library.io`) ve web (`dart.library.js_interop`) kodunu ayırır.
- `lib/client.dart` tarayıcı tarafının başlangıcı.
- `lib/src/blocks/` arayüz blokları. Hepsi `buildBlock` üzerinden üretilir.
- `lib/src/attributes/` HTML nitelikleri. Her biri `attributes.dart` dosyasına `part` ile bağlıdır.
- `lib/src/decoration/` CSS özellikleri (`.pxResponsive` dahil).
- `lib/src/utils/` durum, ağ, derleme, gezinme, animasyon, seçiciler, dil (`Lang`) vb.
- `example/` hem örnek proje hem dokümantasyon sitesidir:
  - Arayüz çevirileri: `example/assets/lang/<dil>.json` (11 dil: `tr`, `en`, `de`, `fr`, `zh`, `pt`, `ar`, `hi`, `az`, `ko`, `ja`).
  - Dokümanlar: `example/assets/docs/<dil>/*.md` ve `example/assets/docs/<dil>/docs.json`.
  - Dosya adı eşlemesi: `example/bin/constants/docs_file_names.dart` (`"id": "dosya.md"` biçiminde, `docs/` ön eki olmadan).
  - Sunucu ve sayfa okuma: `Lang.current` üzerinden `docs/${Lang.current}/...` yolunu kullanır.

## Belgeleme ve Yorum Kuralları
- Kod içinde sıradan `//` yorum satırı bırakma.
- Dışa aktarılan yapılara belge satırı eklerken:
  - Açıklamayı `[🇬🇧]`, `[🇹🇷]`, `[🇮🇳]` bayraklarıyla her dil ayrı satırda olacak şekilde alt alta yaz.
  - Basit kullanım örneğini yalnızca İngilizce yaz.
  - İlgili referans bağlantısı ekle.

## Dikkat
- `buildBlock` içinde `attributes` (tür `Attributes`) ve `raw` (harita) ayrı parametrelerdir. Toplu yeniden adlandırmada karıştırma.
- Toplu yeniden adlandırmadan önce `part` ve `part of` yollarını kontrol et.
- Yeniden adlandırma gibi riskli değişiklikleri önce `/tmp` altındaki bir kopyada `dart analyze` ile dene.

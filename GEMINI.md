# Tutisella!

Dart ile yazılmış, sunucu ve istemci tarafını tek projede toplayan web çatısı. Sahibi ve geliştiricisi kullanıcıdır.

## Yapı
- `lib/tutisella.dart` ana giriş noktası. Koşullu export'larla sunucu (`dart.library.io`) ve web (`dart.library.js_interop`) kodunu ayırır.
- `lib/client.dart` tarayıcı tarafının başlangıcı.
- `lib/src/blocks/` arayüz blokları. Hepsi `buildBlock` üzerinden üretilir.
- `lib/src/attributes/` HTML nitelikleri. Her biri `attributes.dart` dosyasına `part` ile bağlıdır.
- `lib/src/decoration/` CSS özellikleri.
- `lib/src/utils/` durum, ağ, derleme, gezinme, animasyon, seçiciler vb.
- `example/` hem örnek proje hem dokümantasyon sitesidir. Dokümanlar `example/assets/docs/*.md` ve `docs.json` içindedir.

## Dikkat
- `buildBlock` içinde `attributes` (tür `Attributes`) ve `raw` (harita) ayrı parametrelerdir. Toplu yeniden adlandırmada karıştırma.
- Toplu yeniden adlandırmadan önce `part` ve `part of` yollarını kontrol et.
- Yeniden adlandırma gibi riskli değişiklikleri önce `/tmp` altındaki bir kopyada `dart analyze` ile dene.

---
name: tutisella-docs
description: >-
  Use when adding, updating, or translating Tutisella documentation pages
  and language assets across the 11 supported locales in example/assets/docs/.
---

# Tutisella Çok Dilli Dokümantasyon Akışı

## Desteklenen Diller
`tr`, `en`, `de`, `fr`, `zh`, `pt`, `ar`, `hi`, `az`, `ko`, `ja`

## Yeni Doküman Ekleme veya Güncelleme Adımları
1. Kaynak `.md` dosyasını `example/assets/docs/tr/<dosya>.md` içine yaz. Mevcut dokümanların sade, doğrudan ve kod odaklı anlatım biçimini koru; "Sonraki sayfa" gibi yönlendirmeler ekleme.
2. `example/bin/constants/docs_file_names.dart` dosyasına `"<id>": "<dosya>.md"` satırını ekle (`docs/` ön eki koyma).
3. `example/assets/docs/tr/docs.json` içine yeni doküman kaydını ekle (`"file": "/assets/docs/tr/<dosya>.md"`).
4. Yeni veya değişen `.md` içeriğini ve `docs.json` kaydını kalan 10 dile (`en`, `de`, `fr`, `zh`, `pt`, `ar`, `hi`, `az`, `ko`, `ja`) çevir; her dilin `docs.json` içindeki `"file"` yolunu `/assets/docs/<dil>/<dosya>.md` olarak ayarla.
5. Toplu çeviride `run_workflow` kullanıyorsan kota ve tüketimi azaltmak için küçük dosyaları en fazla 4 dosya / 24 KB gruplar halinde ve kısa istemlerle çalıştır.

## Doğrulama
1. Tüm 11 dil klasöründe dosya sayısının ve `docs.json` kimliklerinin (`id`) Türkçe ile birebir eşleştiğini, uzun tire (`\u2014`) veya kapanmamış kod bloğu (` ``` `) olmadığını kontrol et.
2. `example/` dizininde `dart analyze` çalıştırıp sıfır hata olduğunu doğrula.

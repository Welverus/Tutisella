# Xəta Sazlama

Brauzerdə işləyən kodun nə yaratdığını görmək, xəta baş verdikdə dərhal xəbərdar olmaq və kod dəyişdikcə səhifəni əllə yeniləməmək inkişaf sürətinə birbaşa təsir edir.

Tutisella! brauzerdəki xətaları və `print()` çıxışlarını birbaşa server terminalına daşıyır; inkişaf rejimində də faylları izləyib səhifəni avtomatik yeniləyir.

| Alət | Vəzifəsi |
|---|---|
| `isDebugMode: true` | Faylları izləyir, avtomatik yenidən tərtib edir və brauzeri yeniləyir. |
| `onClientLOG` | Brauzerdən gələn `print()` jurnallarını serverdə tutur. |
| `onClientError` | Brauzerdə tutulmamış xətaları serverdə tutur. |
| `systemLanguage` | Çərçivə jurnallarının dilini (`trTR` və ya `enEN`) müəyyən edir. |

## 1. İnkişaf rejimi (isDebugMode)

Yerli inkişaf apararkən `Tutisella().init()` içinə `isDebugMode: true` verə bilərsən.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

`isDebugMode: true` aktiv olduqda bu xüsusiyyətlər işə düşür:

- **Fayl izləmə:** Tutisella! hər 500 millisaniyədən bir layihədəki `.dart` fayllarını yoxlayır. Dəyişiklik aşkar edildikdə müştəri kodunu yenidən tərtib edir.
- **Canlı yeniləmə:** Tərtib uğurlu olduqda versiya nömrəsi artır. Açıq brauzer vərəqləri `/_tutisella/version` üzərindən bunu aşkarlayır və səhifəni avtomatik olaraq yeniləyir.
- **Xəta qorunması:** Adi bir tərtib xətası etsən, terminalda qırmızı xəta göstərilir, lakin əvvəlki işlək `main.js` qorunur. Asılılıq yoxlaması uğursuz olarsa, təhlükəsizlik səbəbindən JavaScript təqdimatı dayandırılır (`503`).
- **Axtarış sistemi qorunması:** Səhifələrə `noindex` əlavə edilir və `robots.txt` bütün taramanı əngəlləyir.

> Yayıma buraxarkən `isDebugMode: false` etməyi unutma. Həmçinin `TUTISELLA_CONTAINER=1` mühit dəyişəni varsa, `isDebugMode` avtomatik olaraq `false` olur.

## 2. Müştəri jurnalları və print()

Brauzer tərəfində (hadisə funksiyaları, `pageStarted` və s.) yazdığın hər `print(...)` çağırışı və çərçivə daxili xəbərdarlıqlar brauzer tərəfindən `navigator.sendBeacon('/_tutisella/log', ...)` ilə avtomatik olaraq serverə göndərilir.

```dart
.button(
  text: 'Test Et',
  onClick: (details) {
    print('Butona tıklandı.');
  },
)
```

Bu sətir işlədikdə həm brauzer tərtibatçı konsolunda, həm də server terminalında `[CLIENT]` etiketi ilə görünür.

### Jurnal ön şəkilçiləri

Müştəridən göndərilən jurnallar ön şəkilçisinə görə terminalda fərqli rənglərlə göstərilir:

| Ön şəkilçi | Server terminalındakı görünüş |
|---|---|
| `[ERROR] ` | Qırmızı xəta (`[CLIENT]`) |
| `[WARNING] ` | Sarı xəbərdarlıq (`[CLIENT]`) |
| `[INFO] ` | Mavi/firuzəyi məlumat (`[CLIENT]`) |
| `[SUCCESS] ` | Yaşıl uğur (`[CLIENT]`) |
| Ön şəkilçisiz düz mətn | Mavi müştəri jurnalı (`[CLIENT]`) |

### Jurnal hədləri

Server jurnal ucluğunu həddindən artıq yüklənmədən qorumaq üçün üç hədd tətbiq edir:

- Tək bir jurnal ən çoxu `8192` bayt ola bilər. Aşarsa `413` qaytarır.
- Saniyədə ən çoxu `100` jurnal qəbul edilir. Hədd aşılarsa `429` qaytarır.
- Yalnız eyni mənbədən (`same-origin`) gələn `POST` sorğuları qəbul edilir.

### Statik səhifələrdə vəziyyət

Səhifə `exportStatic: true` ilə statik olaraq yaradılıbsa, arxasında Tutisella! serveri yoxdur. Buna görə brauzer `sendBeacon` sorğusu göndərmir; yalnız `[ERROR] ` ilə başlayan xətaları brauzerin öz xəta konsoluna (`console.error`) yazır.

## 3. onClientLOG və onClientError

Brauzerdən gələn jurnalları və xətaları yalnız terminala yazdırmaqla kifayətlənməyib fayla saxlamaq, bildiriş göndərmək və ya verilənlər bazasına yazmaq istəyə bilərsən. Bunun üçün `onClientLOG` və `onClientError` geri çağırışlarından istifadə et.

```dart
import 'dart:io';
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    onClientLOG: (log) {
      File('client.log').writeAsStringSync(
        '${DateTime.now()} $log\n',
        mode: FileMode.append,
      );
    },
    onClientError: (error) {
      File('client_errors.log').writeAsStringSync(
        '${DateTime.now()} HATA: $error\n',
        mode: FileMode.append,
      );
    },
  );
}
```

### Tutulmamış xətalar

Müştəri tərəfi `runZonedGuarded` içində işləyir. Yəni bir düymə kliklənməsində və ya asinxron əməliyyatda tutulmamış bir xəta atılarsa, tətbiq səssizcə susmur; xəta `[ERROR] ...` ön şəkilçisi ilə serverə ötürülür və `onClientError` işə düşür.

`onClientError` içinə gələn mətndə başındakı `[ERROR] ` hissəsi avtomatik olaraq təmizlənir.

## 4. Çərçivə çıxış dili (PrintLang)

Tutisella!-nın terminal çıxışları və xəta mesajları türk və ya ingilis dilində ola bilər. Standart dil `PrintLang.enEN` dəyəridir. Türk dilində çıxışlar üçün `systemLanguage: .trTR` ver.

```dart
Tutisella().init(
  pages,
  systemLanguage: .trTR,
);
```

## 5. Addım-addım xəta tapma

1. **Brauzer səhifəsi boş və ya köhnə görünür:** Server terminalında qırmızı bir tərtib xətası olub-olmadığını yoxla. Tərtib uğursuz olduqda `DebugCompiler` yeni çıxışı yaratmır.
2. **Səhifə dəyişiklikləri əks olunmur:** `isDebugMode: true` aktivdirmi yoxla. Həmçinin redaktə etdiyin faylın `app.dart` tərəfindən həqiqətən istifadə edildiyindən əmin ol.
3. **Versiya uyğunsuzluğu xətası:** Brauzer konsolunda `Sayfa ve JavaScript sürümleri uyuşmuyor` görürsənsə, səhifəni sərt yenilə (`Ctrl + Shift + R`). HTML ilə keşdəki `main.js` fərqli tərtiblərə aid ola bilər.
4. **Düyməyə basanda heç nə olmur:** Terminalda `[CLIENT]` qırmızı xəta sətri çıxıb-çıxmadığına bax və brauzer tərtibatçı alətlərindən Şəbəkə (`Network`) vərəqini yoxla.

## 6. Tez-tez edilən xətalar

**`onClientLOG` işlədi, amma `onClientError` işə düşmədi.**
`print('Hata: ...')` yazmaq xəta sayılmır, `onClientLOG` içinə gedir. `onClientError` yalnız əsl atılmış xəta (və ya `[ERROR] ` ön şəkilçili jurnal) gəldikdə işə düşür.

**`print` çıxışlarını terminalda görürəm, amma brauzerdə görünmür.**
`print` iki fərqli yerdə işləyir: `builder` ilk dəfə serverdə işləyərkən yalnız server terminalında görünür. Hadisə funksiyaları içində işləyən `print` həm brauzer konsolunda, həm də server terminalında görünür.

**Dəyişiklik etdim, amma `DebugCompiler` görmədi.**
`DebugCompiler` yalnız `.dart` uzantılı faylları izləyir (`build`, `assets`, `.` ilə başlayan qovluqlar istisna olmaqla). HTML, JSON və ya resurs (`assets`) faylları dəyişdikdə serveri yenidən başlatmaq lazım gələ bilər.

**`onClientLOG` və `onClientError` içinə serverdənkənar kod yazdım, problem olar?**
Bu iki geri çağırış `Tutisella().init()` içində olduğu üçün yalnız serverdə işləyir. Fayl yazma və verilənlər bazası əməliyyatlarını burada təhlükəsiz şəkildə edə bilərsən.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Avtomatik tərtib və canlı yeniləmə | `isDebugMode: true` |
| Çərçivə mesajlarını türk dilinə çevirmək | `systemLanguage: .trTR` |
| Müştəri jurnallarını emal etmək | `onClientLOG: (log) { ... }` |
| Müştəri xətalarını tutmaq | `onClientError: (error) { ... }` |
| Brauzerdən serverə jurnal göndərmək | Müştəri hadisələrində `print(...)` |

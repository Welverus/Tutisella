import '../../decoration.dart';
import '../pickers/picker_options.dart';

/// [🇬🇧] Defines global colors, typography, color scheme, and default block decorations for pages.
///
/// [🇹🇷] Sayfalar için genel renkleri, yazı tipini, renk düzenini ve varsayılan blok stillerini tanımlar.
///
/// [🇮🇳] पेजों के लिए ग्लोबल रंग, फ़ॉन्ट, कलर स्कीम और डिफ़ॉल्ट ब्लॉक स्टाइल परिभाषित करता है।
///
/// Example:
/// ```dart
/// final theme = TutisellaTheme(colorScheme: .dark);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class TutisellaTheme {
  /// [🇬🇧] Includes Tutisella's built-in base CSS styles for HTML elements when `true`.
  ///
  /// [🇹🇷] `true` olduğunda HTML öğeleri için Tutisella'nın yerleşik temel CSS stillerini ekler.
  ///
  /// [🇮🇳] `true` होने पर HTML तत्वों के लिए Tutisella की अंतर्निहित बेस CSS स्टाइल शामिल करता है।
  final bool useDefaults;
  /// [🇬🇧] Default page background color token (`--tutisella-background`).
  ///
  /// [🇹🇷] Varsayılan sayfa arka plan rengi belirtecidir (`--tutisella-background`).
  ///
  /// [🇮🇳] डिफ़ॉल्ट पेज बैकग्राउंड रंग टोकन (`--tutisella-background`) है।
  final Color? background;
  /// [🇬🇧] Primary brand accent color token (`--tutisella-primary`).
  ///
  /// [🇹🇷] Ana marka vurgu rengi belirtecidir (`--tutisella-primary`).
  ///
  /// [🇮🇳] प्राथमिक ब्रांड एक्सेंट रंग टोकन (`--tutisella-primary`) है।
  final Color? primary;
  /// [🇬🇧] Foreground text or icon color placed on top of [primary] (`--tutisella-on-primary`).
  ///
  /// [🇹🇷] [primary] rengi üzerinde kullanılan ön plan metin veya simge rengidir (`--tutisella-on-primary`).
  ///
  /// [🇮🇳] [primary] रंग के ऊपर उपयोग होने वाला टेक्स्ट या आइकन रंग (`--tutisella-on-primary`) है।
  final Color? onPrimary;
  /// [🇬🇧] Elevated surface or card background color token (`--tutisella-surface`).
  ///
  /// [🇹🇷] Kart veya panel yüzeyi arka plan rengi belirtecidir (`--tutisella-surface`).
  ///
  /// [🇮🇳] कार्ड या पैनल सतह का बैकग्राउंड रंग टोकन (`--tutisella-surface`) है।
  final Color? surface;
  /// [🇬🇧] Secondary surface and subtle border background token (`--tutisella-second-surface`).
  ///
  /// [🇹🇷] İkincil yüzey ve yumuşak arka plan rengi belirtecidir (`--tutisella-second-surface`).
  ///
  /// [🇮🇳] द्वितीयक सतह और हल्का बैकग्राउंड रंग टोकन (`--tutisella-second-surface`) है।
  final Color? secondSurface;
  /// [🇬🇧] Default foreground text color token (`--tutisella-text`).
  ///
  /// [🇹🇷] Varsayılan ana metin rengi belirtecidir (`--tutisella-text`).
  ///
  /// [🇮🇳] डिफ़ॉल्ट मुख्य टेक्स्ट रंग टोकन (`--tutisella-text`) है।
  final Color? textColor;
  /// [🇬🇧] Muted or secondary text color token (`--tutisella-secondary-text`).
  ///
  /// [🇹🇷] İkincil veya soluk metin rengi belirtecidir (`--tutisella-secondary-text`).
  ///
  /// [🇮🇳] हल्के या द्वितीयक टेक्स्ट का रंग टोकन (`--tutisella-secondary-text`) है।
  final Color? secondaryTextColor;
  /// [🇬🇧] Default border color token (`--tutisella-border`).
  ///
  /// [🇹🇷] Varsayılan kenarlık rengi belirtecidir (`--tutisella-border`).
  ///
  /// [🇮🇳] डिफ़ॉल्ट बॉर्डर रंग टोकन (`--tutisella-border`) है।
  final Color? borderColor;
  /// [🇬🇧] Default font family applied across the themed page.
  ///
  /// [🇹🇷] Temalı sayfa genelinde uygulanan varsayılan yazı tipidir.
  ///
  /// [🇮🇳] थीम वाले पूरे पेज पर लागू होने वाला डिफ़ॉल्ट फ़ॉन्ट परिवार है।
  final FontFamily? fontFamily;
  /// [🇬🇧] Explicit CSS `color-scheme` preference (`light`, `dark`, etc.).
  ///
  /// [🇹🇷] Açık veya koyu renk şeması tercihidir (`ColorScheme.light`, `ColorScheme.dark` vb.).
  ///
  /// [🇮🇳] स्पष्ट CSS `color-scheme` प्राथमिकता (`light`, `dark` आदि) है।
  final ColorScheme? colorScheme;
  /// [🇬🇧] Base [Decoration] applied to `<body>`.
  ///
  /// [🇹🇷] `<body>` öğesine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<body>` पर लागू होने वाला बेस [Decoration] है।
  final Decoration? body;
  /// [🇬🇧] Base [Decoration] applied to inline text spans (`<span>`).
  ///
  /// [🇹🇷] Satır içi metinlere (`<span>`) uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] इनलाइन टेक्स्ट (`<span>`) पर लागू होने वाला बेस [Decoration] है।
  final Decoration? text;
  /// [🇬🇧] Base [Decoration] applied to `<h1>` headings.
  ///
  /// [🇹🇷] `<h1>` başlıklarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<h1>` शीर्षकों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? h1;
  /// [🇬🇧] Base [Decoration] applied to `<h2>` headings.
  ///
  /// [🇹🇷] `<h2>` başlıklarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<h2>` शीर्षकों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? h2;
  /// [🇬🇧] Base [Decoration] applied to `<h3>` headings.
  ///
  /// [🇹🇷] `<h3>` başlıklarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<h3>` शीर्षकों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? h3;
  /// [🇬🇧] Base [Decoration] applied to `<h4>` headings.
  ///
  /// [🇹🇷] `<h4>` başlıklarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<h4>` शीर्षकों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? h4;
  /// [🇬🇧] Base [Decoration] applied to `<h5>` headings.
  ///
  /// [🇹🇷] `<h5>` başlıklarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<h5>` शीर्षकों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? h5;
  /// [🇬🇧] Base [Decoration] applied to `<h6>` headings.
  ///
  /// [🇹🇷] `<h6>` başlıklarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<h6>` शीर्षकों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? h6;
  /// [🇬🇧] Base [Decoration] applied to `<p>` paragraph elements.
  ///
  /// [🇹🇷] `<p>` paragraf öğelerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<p>` पैराग्राफ तत्वों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? paragraph;
  /// [🇬🇧] Base [Decoration] applied to `<img>` image elements.
  ///
  /// [🇹🇷] `<img>` görsel öğelerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<img>` इमेज तत्वों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? image;
  /// [🇬🇧] Base [Decoration] applied to `<video>` elements.
  ///
  /// [🇹🇷] `<video>` öğelerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<video>` तत्वों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? video;
  /// [🇬🇧] Base [Decoration] applied to `<audio>` elements.
  ///
  /// [🇹🇷] `<audio>` öğelerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<audio>` तत्वों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? audio;
  /// [🇬🇧] Base [Decoration] applied to `<button>` elements.
  ///
  /// [🇹🇷] `<button>` düğmelerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<button>` तत्वों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? button;
  /// [🇬🇧] Base [Decoration] applied to `<input>` fields.
  ///
  /// [🇹🇷] `<input>` giriş alanlarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<input>` फ़ील्ड्स पर लागू होने वाला बेस [Decoration] है।
  final Decoration? input;
  /// [🇬🇧] Base [Decoration] applied to `<input type="checkbox">` elements.
  ///
  /// [🇹🇷] `<input type="checkbox">` onay kutularına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<input type="checkbox">` तत्वों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? checkbox;
  /// [🇬🇧] Base [Decoration] applied to `<input type="radio">` elements.
  ///
  /// [🇹🇷] `<input type="radio">` seçenek düğmelerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<input type="radio">` तत्वों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? radio;
  /// [🇬🇧] Base [Decoration] applied to `<input type="range">` sliders.
  ///
  /// [🇹🇷] `<input type="range">` kaydırıcılarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<input type="range">` स्लाइडर्स पर लागू होने वाला बेस [Decoration] है।
  final Decoration? range;
  /// [🇬🇧] Base [Decoration] applied to `<select>` dropdowns.
  ///
  /// [🇹🇷] `<select>` açılır listelerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<select>` ड्रॉपडाउन पर लागू होने वाला बेस [Decoration] है।
  final Decoration? select;
  /// [🇬🇧] Base [Decoration] applied to `<textarea>` elements.
  ///
  /// [🇹🇷] `<textarea>` çok satırlı metin alanlarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<textarea>` तत्वों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? textarea;
  /// [🇬🇧] Base [Decoration] applied to `<form>` containers.
  ///
  /// [🇹🇷] `<form>` kapsayıcılarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<form>` कंटेनर पर लागू होने वाला बेस [Decoration] है।
  final Decoration? form;
  /// [🇬🇧] Base [Decoration] applied to `<label>` elements.
  ///
  /// [🇹🇷] `<label>` etiketlerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<label>` तत्वों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? label;
  /// [🇬🇧] Base [Decoration] applied to `<table>` elements.
  ///
  /// [🇹🇷] `<table>` tablolarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<table>` तत्वों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? table;
  /// [🇬🇧] Base [Decoration] applied to `<th>` table header cells.
  ///
  /// [🇹🇷] `<th>` tablo başlık hücrelerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<th>` टेबल हेडर सेल पर लागू होने वाला बेस [Decoration] है।
  final Decoration? tableHeader;
  /// [🇬🇧] Base [Decoration] applied to `<tr>` table rows.
  ///
  /// [🇹🇷] `<tr>` tablo satırlarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<tr>` टेबल पंक्तियों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? tableRow;
  /// [🇬🇧] Base [Decoration] applied to `<td>` table data cells.
  ///
  /// [🇹🇷] `<td>` tablo veri hücrelerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<td>` टेबल डेटा सेल पर लागू होने वाला बेस [Decoration] है।
  final Decoration? tableCell;
  /// [🇬🇧] Base [Decoration] applied to `<a>` links.
  ///
  /// [🇹🇷] `<a>` bağlantılarına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<a>` लिंक पर लागू होने वाला बेस [Decoration] है।
  final Decoration? link;
  /// [🇬🇧] Base [Decoration] applied to `<nav>` navigation landmarks.
  ///
  /// [🇹🇷] `<nav>` gezinme bölgelerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<nav>` नेविगेशन तत्वों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? navigation;
  /// [🇬🇧] Base [Decoration] applied to `<ul>` and `<ol>` lists.
  ///
  /// [🇹🇷] `<ul>` ve `<ol>` listelerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<ul>` और `<ol>` सूचियों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? list;
  /// [🇬🇧] Base [Decoration] applied to `<li>` list items.
  ///
  /// [🇹🇷] `<li>` liste öğelerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `<li>` सूची आइटम पर लागू होने वाला बेस [Decoration] है।
  final Decoration? listItem;
  /// [🇬🇧] Base [Decoration] applied to centered dialogs opened by [showDialog].
  ///
  /// [🇹🇷] [showDialog] ile açılan ortalı pencerelere uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] [showDialog] द्वारा खोले गए डायलॉग पर लागू होने वाला बेस [Decoration] है।
  final Decoration? dialog;
  /// [🇬🇧] Base [Decoration] applied to bottom modals opened by [showModal].
  ///
  /// [🇹🇷] [showModal] ile açılan alt pencerelere uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] [showModal] द्वारा खोले गए मोडल पर लागू होने वाला बेस [Decoration] है।
  final Decoration? modal;
  /// [🇬🇧] Base [Decoration] applied to toast notifications opened by [showToast].
  ///
  /// [🇹🇷] [showToast] bildirimlerine uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] [showToast] सूचनाओं पर लागू होने वाला बेस [Decoration] है।
  final Decoration? toast;
  /// [🇬🇧] Base [Decoration] applied to `.tutisella-popup` popup containers.
  ///
  /// [🇹🇷] `.tutisella-popup` açılır kutularına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `.tutisella-popup` पॉपअप कंटेनरों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? popup;
  /// [🇬🇧] Base [Decoration] applied to `.tutisella-card` card containers.
  ///
  /// [🇹🇷] `.tutisella-card` kart kutularına uygulanan temel [Decoration] stilidir.
  ///
  /// [🇮🇳] `.tutisella-card` कार्ड कंटेनरों पर लागू होने वाला बेस [Decoration] है।
  final Decoration? card;
  /// [🇬🇧] Additional raw CSS selector-to-[Decoration] rules appended to the theme stylesheet.
  ///
  /// [🇹🇷] Tema stil dosyasına eklenen ek CSS seçici ve [Decoration] kurallarıdır.
  ///
  /// [🇮🇳] थीम स्टाइलशीट में जोड़े जाने वाले अतिरिक्त CSS सेलेक्टर और [Decoration] नियम हैं।
  final Map<String, Decoration> cssRules;
  /// [🇬🇧] Default visual styling theme applied to Tutisella pickers.
  ///
  /// [🇹🇷] Tutisella seçicilerine uygulanan varsayılan görsel tema ayarlarıdır.
  ///
  /// [🇮🇳] Tutisella पिकर्स पर लागू होने वाली डिफ़ॉल्ट विज़ुअल थीम सेटिंग्स हैं।
  final PickerTheme pickerTheme;
  /// [🇬🇧] Default localized text labels applied to Tutisella pickers.
  ///
  /// [🇹🇷] Tutisella seçicilerine uygulanan varsayılan yerelleştirilmiş metinlerdir.
  ///
  /// [🇮🇳] Tutisella पिकर्स पर लागू होने वाले डिफ़ॉल्ट टेक्स्ट लेबल हैं।
  final PickerTexts pickerTexts;
  /// [🇬🇧] Default behavioral configuration applied to Tutisella pickers.
  ///
  /// [🇹🇷] Tutisella seçicilerine uygulanan varsayılan davranış ayarlarıdır.
  ///
  /// [🇮🇳] Tutisella पिकर्स पर लागू होने वाली डिफ़ॉल्ट व्यवहार सेटिंग्स हैं।
  final PickerSettings pickerSettings;
  const TutisellaTheme({
    this.useDefaults = true,
    this.background,
    this.primary,
    this.onPrimary,
    this.surface,
    this.secondSurface,
    this.textColor,
    this.secondaryTextColor,
    this.borderColor,
    this.fontFamily,
    this.colorScheme,
    this.body,
    this.text,
    this.h1,
    this.h2,
    this.h3,
    this.h4,
    this.h5,
    this.h6,
    this.paragraph,
    this.image,
    this.video,
    this.audio,
    this.button,
    this.input,
    this.checkbox,
    this.radio,
    this.range,
    this.select,
    this.textarea,
    this.form,
    this.label,
    this.table,
    this.tableHeader,
    this.tableRow,
    this.tableCell,
    this.link,
    this.navigation,
    this.list,
    this.listItem,
    this.dialog,
    this.modal,
    this.toast,
    this.popup,
    this.card,
    this.cssRules = const {},
    this.pickerTheme = const PickerTheme(),
    this.pickerTexts = const PickerTexts(),
    this.pickerSettings = const PickerSettings(),
  });
  String toCSS() {
    final css = StringBuffer();
    final variables = <String, String>{
      "--tutisella-background":
          background?.toCss() ?? "light-dark(oklch(1 0 0), oklch(0.145 0 0))",
      "--tutisella-primary":
          primary?.toCss() ?? "light-dark(oklch(0.205 0 0), oklch(0.922 0 0))",
      "--tutisella-on-primary":
          onPrimary?.toCss() ??
          "light-dark(oklch(0.985 0 0), oklch(0.205 0 0))",
      "--tutisella-surface":
          surface?.toCss() ?? "light-dark(oklch(1 0 0), oklch(0.205 0 0))",
      "--tutisella-second-surface":
          secondSurface?.toCss() ??
          "light-dark(oklch(0.97 0 0), oklch(0.269 0 0))",
      "--tutisella-text":
          textColor?.toCss() ??
          "light-dark(oklch(0.145 0 0), oklch(0.985 0 0))",
      "--tutisella-secondary-text":
          secondaryTextColor?.toCss() ??
          "light-dark(oklch(0.556 0 0), oklch(0.708 0 0))",
      "--tutisella-border":
          borderColor?.toCss() ??
          "light-dark(oklch(0.922 0 0), oklch(1 0 0 / 10%))",
      "--tutisella-font":
          fontFamily?.toCss() ?? "'Geist Sans', system-ui, sans-serif",
      if (useDefaults || colorScheme != null)
        "color-scheme": colorScheme?.toCss() ?? "dark",
    };
    css.write(_rule(":root", variables));
    if (useDefaults) {
      css.write(_defaults);
    }
    final decorations = <String, Decoration?>{
      "body": body,
      "h1,h2,h3,h4,h5,h6,p,span,strong,b,i,em,u,s,small,mark,del,ins,sub,sup,pre,code,blockquote,q,cite,abbr,kbd,samp,var,dfn,time,address":
          text,
      "h1": h1,
      "h2": h2,
      "h3": h3,
      "h4": h4,
      "h5": h5,
      "h6": h6,
      "p": paragraph,
      "img": image,
      "video": video,
      "audio": audio,
      "button,input[type=button],input[type=submit],input[type=reset]": button,
      "input,textarea,select": input,
      "input[type=checkbox]": checkbox,
      "input[type=radio]": radio,
      "input[type=range]": range,
      "select": select,
      "textarea": textarea,
      "form": form,
      "label": label,
      "table": table,
      "th": tableHeader,
      "tr": tableRow,
      "td": tableCell,
      "a": link,
      "nav": navigation,
      "ul,ol,dl": list,
      "li": listItem,
      "dialog": dialog,
      ".tutisella-modal": modal,
      ".tutisella-toast": toast,
      ".tutisella-popup": popup,
      ".tutisella-card": card,
    };
    for (final entry in decorations.entries) {
      if (entry.value == null) continue;
      css.write(_rule(":where(${entry.key})", entry.value!.toMap()));
    }
    css.write(ScrollBar.rules());
    for (final entry in decorations.entries) {
      final decoration = entry.value;
      if (decoration == null) continue;
      final selector = ":where(${entry.key})";
      if (decoration.scrollBar != null) {
        css.write(ScrollBar.rules(selector));
      }
      css.write(_rule(selector, decoration.toMap()));
    }
    for (final entry in cssRules.entries) {
      if (entry.value.scrollBar != null) {
        css.write(ScrollBar.rules(":is(${entry.key})"));
      }
      css.write(_rule(entry.key, entry.value.toMap()));
    }
    return css.toString();
  }

  String toHTML() {
    final fonts = StringBuffer();
    if (useDefaults) {
      for (final weight in [400, 500, 600, 700]) {
        fonts.write("""
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: $weight;
  font-display: swap;
  src: url('/_tutisella/assets/fonts/poppins-latin-$weight-normal.woff2') format('woff2');
}
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: $weight;
  font-display: swap;
  src: url('/_tutisella/assets/fonts/poppins-latin-ext-$weight-normal.woff2') format('woff2');
  unicode-range: U+0100-024F,U+0259,U+1E00-1EFF,U+2020,U+20A0-20CF,U+2113,U+2C60-2C7F,U+A720-A7FF;
}
""");
      }
      fonts.write("""
@font-face {
  font-family: 'Geist Sans';
  font-style: normal;
  font-weight: 100 900;
  font-display: swap;
  src: url('/_tutisella/assets/fonts/geist-sans.woff2') format('woff2');
}
@font-face {
  font-family: 'Geist Mono';
  font-style: normal;
  font-weight: 100 900;
  font-display: swap;
  src: url('/_tutisella/assets/fonts/geist-mono.woff2') format('woff2');
}
""");
    }
    return '<style id="tutisella-theme">$fonts${toCSS()}</style>';
  }

  static String _rule(String selector, Map<String, String> styles) {
    if (styles.isEmpty) return "";
    final css = styles.entries.map((e) => "${e.key}:${e.value};").join();
    return "$selector{$css}\n";
  }

  static const String _defaults = """
:where(*) {
  box-sizing: border-box;
}
:where(html) {
  background: var(--tutisella-background);
  accent-color: var(--tutisella-primary);
  font-size: 16px;
  --tutisella-radius-sm: 4px;
  --tutisella-radius-md: 6px;
  --tutisella-radius-lg: 8px;
  --tutisella-radius-xl: 12px;
  --tutisella-ring: color-mix(in srgb, var(--tutisella-secondary-text) 65%, transparent);
  --tutisella-shadow-xs: 0 1px 2px 0 rgb(0 0 0 / 5%);
  --tutisella-shadow-sm: 0 1px 3px 0 rgb(0 0 0 / 10%), 0 1px 2px -1px rgb(0 0 0 / 10%);
  --tutisella-shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 10%), 0 4px 6px -4px rgb(0 0 0 / 10%);
}
:where(body) {
  margin: 0;
  min-height: 100vh;
  background: var(--tutisella-background);
  color: var(--tutisella-text);
  font-family: var(--tutisella-font);
  font-size: 16px;
  line-height: 1.5;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}
:where(dialog:focus, dialog:focus-visible) {
  outline: none;
}
:where(h1,h2,h3,h4,h5,h6) {
  margin: 0;
  font-weight: 600;
  line-height: 1.25;
  letter-spacing: -0.025em;
}
:where(h1) {
  font-size: 36px;
  font-weight: 800;
}
:where(h2) {
  font-size: 30px;
}
:where(h3) {
  font-size: 24px;
}
:where(h4) {
  font-size: 20px;
}
:where(h5) {
  font-size: 18px;
}
:where(h6) {
  font-size: 16px;
}
:where(p) {
  margin: 0;
  line-height: 1.75;
}
:where(strong,b) {
  font-weight: 600;
}
:where(small) {
  font-size: 14px;
  font-weight: 500;
  color: var(--tutisella-secondary-text);
}
:where(a) {
  color: var(--tutisella-primary);
  text-decoration: none;
  text-underline-offset: 4px;
  font-weight: 500;
}
:where(a:hover) {
  text-decoration: underline;
}
:where(img,video,canvas,iframe) {
  max-width: 100%;
}
:where(button,input[type=button],input[type=submit],input[type=reset]) {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  gap: 8px;
  min-height: 36px;
  padding: 8px 16px;
  border: 1px solid transparent;
  border-radius: var(--tutisella-radius-md);
  background: var(--tutisella-primary);
  color: var(--tutisella-on-primary);
  font-family: inherit;
  font-size: 14px;
  font-weight: 500;
  line-height: 20px;
  white-space: nowrap;
  cursor: pointer;
  outline: none;
  transition: color 150ms, background-color 150ms, border-color 150ms, box-shadow 150ms;
}
:where(button:hover,input[type=button]:hover,input[type=submit]:hover,input[type=reset]:hover) {
  background: color-mix(in srgb, var(--tutisella-primary) 90%, var(--tutisella-background));
}
:where(button:has(> svg)) {
  padding-inline: 12px;
}
:where(button > svg) {
  flex-shrink: 0;
  pointer-events: none;
}
:where(button > svg:not([width]):not([height])) {
  width: 16px;
  height: 16px;
}
:where(input,textarea,select) {
  font-family: inherit;
  font-size: 14px;
  line-height: 20px;
}
:where(input:not([type=checkbox],[type=radio],[type=range],[type=hidden],[type=button],[type=submit],[type=reset],[type=image],[type=color]),textarea,select) {
  min-width: 0;
  min-height: 36px;
  max-width: 100%;
  padding: 4px 12px;
  background: light-dark(transparent, color-mix(in srgb, var(--tutisella-border) 30%, transparent));
  color: var(--tutisella-text);
  border: 1px solid var(--tutisella-border);
  border-radius: var(--tutisella-radius-md);
  box-shadow: var(--tutisella-shadow-xs);
  outline: none;
  transition: color 150ms, border-color 150ms, box-shadow 150ms;
}
:where(input:not([type=checkbox],[type=radio],[type=range],[type=hidden],[type=button],[type=submit],[type=reset],[type=image],[type=color]),textarea) {
  width: 100%;
}
:where(input,textarea)::placeholder {
  color: var(--tutisella-secondary-text);
  opacity: 1;
}
:where(input,textarea)::selection {
  background: var(--tutisella-primary);
  color: var(--tutisella-on-primary);
}
:where(button,input,textarea,select,a,summary):focus-visible {
  outline: none;
  border-color: var(--tutisella-secondary-text);
  box-shadow: 0 0 0 3px var(--tutisella-ring);
}
:where(input,textarea,select)[aria-invalid="true"] {
  border-color: #ef4444;
}
:where(input,textarea,select)[aria-invalid="true"]:focus-visible {
  box-shadow: 0 0 0 3px rgb(239 68 68 / 20%);
}
:where(input[type=checkbox],input[type=radio]) {
  width: 16px;
  height: 16px;
  margin: 0;
  accent-color: var(--tutisella-primary);
  cursor: pointer;
  vertical-align: middle;
}
:where(input[type=range]) {
  accent-color: var(--tutisella-primary);
  cursor: pointer;
}
:where(input[type=color]) {
  width: 36px;
  height: 36px;
  padding: 3px;
  background: transparent;
  border: 1px solid var(--tutisella-border);
  border-radius: var(--tutisella-radius-md);
  cursor: pointer;
}
:where(input[type=file])::file-selector-button {
  height: 28px;
  padding: 0 8px 0 0;
  border: 0;
  background: transparent;
  color: var(--tutisella-text);
  font-family: inherit;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
}
:where(textarea) {
  min-height: 64px;
  padding: 8px 12px;
  resize: vertical;
}
:where(select) {
  min-height: 36px;
  cursor: pointer;
}
:where(option,optgroup) {
  background: var(--tutisella-surface);
  color: var(--tutisella-text);
}
:where(button,input,textarea,select):disabled {
  opacity: 0.5;
  cursor: not-allowed;
}
:where(label) {
  font-size: 14px;
  font-weight: 500;
  line-height: 1;
}
:where(table) {
  width: 100%;
  border-collapse: collapse;
  caption-side: bottom;
  text-align: left;
  font-size: 14px;
}
:where(tr) {
  border-bottom: 1px solid var(--tutisella-border);
  transition: background-color 150ms;
}
:where(th,td) {
  padding: 8px;
  text-align: left;
  vertical-align: middle;
}
:where(th) {
  height: 40px;
  background: transparent;
  color: var(--tutisella-text);
  font-weight: 500;
  white-space: nowrap;
}
:where(td) {
  white-space: nowrap;
}
:where(tbody tr:hover) {
  background: color-mix(in srgb, var(--tutisella-second-surface) 50%, transparent);
}
:where(tbody tr:last-child) {
  border-bottom: 0;
}
:where(tfoot) {
  border-top: 1px solid var(--tutisella-border);
  background: color-mix(in srgb, var(--tutisella-second-surface) 50%, transparent);
  font-weight: 500;
}
:where(caption) {
  margin-top: 16px;
  color: var(--tutisella-secondary-text);
  font-size: 14px;
}
:where(hr) {
  height: 1px;
  margin: 16px 0;
  border: 0;
  background: var(--tutisella-border);
}
:where(pre) {
  margin: 0;
  padding: 16px;
  overflow: auto;
  background: var(--tutisella-second-surface);
  border-radius: var(--tutisella-radius-lg);
  font-family: 'Geist Mono', monospace;
  font-size: 14px;
}
:where(code,kbd,samp) {
  font-family: 'Geist Mono', monospace;
  font-size: 14px;
}
:where(code) {
  padding: 3px 5px;
  background: var(--tutisella-second-surface);
  border-radius: var(--tutisella-radius-sm);
  font-weight: 600;
}
:where(pre code) {
  padding: 0;
  background: transparent;
  font-weight: 400;
}
:where(kbd) {
  padding: 2px 5px;
  background: var(--tutisella-second-surface);
  color: var(--tutisella-secondary-text);
  border-radius: var(--tutisella-radius-sm);
  font-size: 12px;
  font-weight: 500;
}
:where(blockquote) {
  margin: 24px 0 0;
  padding: 0 0 0 24px;
  border-left: 2px solid var(--tutisella-border);
  font-style: italic;
}
:where(fieldset,details) {
  min-width: 0;
  padding: 16px;
  border: 1px solid var(--tutisella-border);
  border-radius: var(--tutisella-radius-lg);
}
:where(summary) {
  cursor: pointer;
  font-size: 14px;
  font-weight: 500;
}
:where(progress,meter) {
  accent-color: var(--tutisella-primary);
}
:where(progress) {
  height: 8px;
  overflow: hidden;
  appearance: none;
  border: 0;
  border-radius: 9999px;
  background: var(--tutisella-second-surface);
}
:where(progress)::-webkit-progress-bar {
  background: var(--tutisella-second-surface);
  border-radius: 9999px;
}
:where(progress)::-webkit-progress-value {
  background: var(--tutisella-primary);
  border-radius: 9999px;
}
:where(progress)::-moz-progress-bar {
  background: var(--tutisella-primary);
  border-radius: 9999px;
}
:where(dialog,.tutisella-modal,.tutisella-toast,.tutisella-popup,.tutisella-card) {
  background: var(--tutisella-surface);
  color: var(--tutisella-text);
  border: 1px solid var(--tutisella-border);
}
:where(.tutisella-card) {
  padding: 24px;
  border-radius: var(--tutisella-radius-xl);
  box-shadow: var(--tutisella-shadow-sm);
}
:where(dialog,.tutisella-modal) {
  padding: 24px;
  border-radius: var(--tutisella-radius-lg);
  box-shadow: var(--tutisella-shadow-lg);
}
:where(.tutisella-popup) {
  padding: 16px;
  border-radius: var(--tutisella-radius-md);
  box-shadow: var(--tutisella-shadow-lg);
}
:where(.tutisella-toast) {
  padding: 16px;
  border-radius: var(--tutisella-radius-lg);
  box-shadow: var(--tutisella-shadow-lg);
  font-size: 14px;
}
:where(dialog)::backdrop {
  background: rgb(0 0 0 / 50%);
}
:where(*)::selection {
  background: var(--tutisella-primary);
  color: var(--tutisella-on-primary);
}
@media (max-width: 767px) {
  :where(input,textarea,select) {
    font-size: 16px;
  }
}
@media (prefers-reduced-motion: reduce) {
  :where(button,input,textarea,select,tr) {
    transition: none;
  }
}
""";
}

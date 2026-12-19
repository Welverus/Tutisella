import '../../decoration.dart';

/// [🇬🇧] Date display and parsing order options for date pickers.
///
/// [🇹🇷] Tarih seçiciler için tarih gösterim ve ayrıştırma sırası seçenekleridir.
///
/// [🇮🇳] दिनांक चयनकर्ता के लिए दिनांक प्रारूप विकल्प हैं।
///
/// Example:
/// ```dart
/// const PickerSettings(dateFormat: PickerDateFormat.dayMonthYear)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
enum PickerDateFormat { yearMonthDay, dayMonthYear, monthDayYear }

/// [🇬🇧] Behavioral options for Tutisella pickers such as language, date format, and dismissal.
///
/// [🇹🇷] Dil, tarih biçimi ve kapatılma gibi seçici davranış ayarlarını tutar.
///
/// [🇮🇳] भाषा, दिनांक प्रारूप और डिसमिस जैसे पिकर व्यवहार विकल्प रखता है।
///
/// Example:
/// ```dart
/// const PickerSettings(use24HourFormat: true)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class PickerSettings {
  /// [🇬🇧] Language code (such as `"tr"` or `"en"`) used for built-in picker labels.
  ///
  /// [🇹🇷] Yerleşik seçici etiketleri için kullanılan dil kodudur (`"tr"` veya `"en"` gibi).
  ///
  /// [🇮🇳] बिल्ट-इन पिकर लेबल्स के लिए उपयोग होने वाला भाषा कोड (`"tr"` या `"en"`) है।
  final String? language;
  /// [🇬🇧] Date display and input ordering format (`yearMonthDay`, `dayMonthYear`, `monthDayYear`).
  ///
  /// [🇹🇷] Tarih gösterim ve giriş sırası biçimidir.
  ///
  /// [🇮🇳] दिनांक प्रदर्शन और इनपुट क्रम प्रारूप है।
  final PickerDateFormat? dateFormat;
  /// [🇬🇧] Starts calendar weeks on Monday when `true` or Sunday when `false`.
  ///
  /// [🇹🇷] `true` olduğunda takvim haftasını Pazartesi, `false` olduğunda Pazar günü başlatır.
  ///
  /// [🇮🇳] `true` होने पर सप्ताह सोमवार से और `false` होने पर रविवार से शुरू करता है।
  final bool? mondayFirst;
  /// [🇬🇧] Displays time pickers in 24-hour mode when `true`.
  ///
  /// [🇹🇷] `true` olduğunda saat seçicileri 24 saat biçiminde gösterir.
  ///
  /// [🇮🇳] `true` होने पर समय पिकर को 24-घंटे के प्रारूप में दिखाता है।
  final bool? use24HourFormat;
  /// [🇬🇧] Allows closing the picker by clicking the backdrop when `true`.
  ///
  /// [🇹🇷] `true` olduğunda arka plana tıklayarak seçiciyi kapatmaya izin verir.
  ///
  /// [🇮🇳] `true` होने पर बाहर क्लिक करके पिकर बंद करने की अनुमति देता है।
  final bool? dismissible;
  const PickerSettings({
    this.language,
    this.dateFormat,
    this.mondayFirst,
    this.use24HourFormat,
    this.dismissible,
  });
}

/// [🇬🇧] Custom button labels, headings, and localized month or weekday names for pickers.
///
/// [🇹🇷] Seçiciler için özel başlık, düğme metni, ay ve gün adlarını sağlar.
///
/// [🇮🇳] पिकर के लिए कस्टम शीर्षक, बटन लेबल और महीने या सप्ताह के नाम प्रदान करता है।
///
/// Example:
/// ```dart
/// const PickerTexts(title: "Select Date", confirm: "Apply")
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class PickerTexts {
  /// [🇬🇧] Custom dialog heading displayed at the top of the picker.
  ///
  /// [🇹🇷] Seçicinin üst kısmında gösterilen özel pencere başlığıdır.
  ///
  /// [🇮🇳] पिकर के शीर्ष पर दिखने वाला कस्टम डायलॉग शीर्षक है।
  final String? title;
  /// [🇬🇧] Label for the cancel button.
  ///
  /// [🇹🇷] İptal düğmesinin metnidir.
  ///
  /// [🇮🇳] रद्द करें बटन का लेबल है।
  final String? cancel;
  /// [🇬🇧] Label for the confirm/apply button.
  ///
  /// [🇹🇷] Onayla/uygula düğmesinin metnidir.
  ///
  /// [🇮🇳] पुष्टि/लागू करें बटन का लेबल है।
  final String? confirm;
  /// [🇬🇧] Custom list of 12 localized month names.
  ///
  /// [🇹🇷] 12 yerelleştirilmiş ay adından oluşan özel listedir.
  ///
  /// [🇮🇳] 12 स्थानीयकृत महीनों के नामों की कस्टम सूची है।
  final List<String>? months;
  /// [🇬🇧] Custom list of 7 localized weekday abbreviations.
  ///
  /// [🇹🇷] 7 yerelleştirilmiş hafta günü kısaltmasından oluşan özel listedir.
  ///
  /// [🇮🇳] 7 स्थानीयकृत सप्ताह के दिनों के संक्षिप्त नामों की सूची है।
  final List<String>? weekdays;
  /// [🇬🇧] Override map for built-in picker validation and helper strings.
  ///
  /// [🇹🇷] Yerleşik seçici doğrulama ve yardımcı metinlerini ezen sözlüktür.
  ///
  /// [🇮🇳] बिल्ट-इन पिकर सत्यापन और सहायक संदेशों को बदलने का मैप है।
  final Map<String, String> messages;
  const PickerTexts({
    this.title,
    this.cancel,
    this.confirm,
    this.months,
    this.weekdays,
    this.messages = const {},
  });
}

/// [🇬🇧] Visual theme colors, typography, spacing, and dimensions for picker dialogs.
///
/// [🇹🇷] Seçici pencereleri için renk, yazı tipi, boşluk ve boyut tema ayarlarını içerir.
///
/// [🇮🇳] पिकर डायलॉग के लिए रंग, फ़ॉन्ट, पैडिंग और आकार थीम सेटिंग्स रखता है।
///
/// Example:
/// ```dart
/// const PickerTheme(borderRadius: 12)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class PickerTheme {
  /// [🇬🇧] Background color of the picker dialog panel.
  ///
  /// [🇹🇷] Seçici penceresinin arka plan rengidir.
  ///
  /// [🇮🇳] पिकर डायलॉग का बैकग्राउंड रंग है।
  final Color? backgroundColor;
  /// [🇬🇧] Primary text color inside the picker.
  ///
  /// [🇹🇷] Seçici içindeki ana metin rengidir.
  ///
  /// [🇮🇳] पिकर के भीतर मुख्य टेक्स्ट रंग है।
  final Color? textColor;
  /// [🇬🇧] Accent color for active selections and primary buttons.
  ///
  /// [🇹🇷] Etkin seçimler ve ana düğmeler için vurgu rengidir.
  ///
  /// [🇮🇳] सक्रिय चयन और मुख्य बटन के लिए एक्सेंट रंग है।
  final Color? primaryColor;
  /// [🇬🇧] Text and icon color shown on top of [primaryColor].
  ///
  /// [🇹🇷] [primaryColor] üzerinde gösterilen metin ve simge rengidir.
  ///
  /// [🇮🇳] [primaryColor] के ऊपर दिखने वाला टेक्स्ट और आइकन रंग है।
  final Color? onPrimaryColor;
  /// [🇬🇧] Surface color of inner cards, fields, and list items.
  ///
  /// [🇹🇷] İç kutular, alanlar ve liste öğelerinin yüzey rengidir.
  ///
  /// [🇮🇳] आंतरिक कार्ड, फ़ील्ड और सूची आइटम का सतह रंग है।
  final Color? containerColor;
  /// [🇬🇧] Border and divider color inside the picker.
  ///
  /// [🇹🇷] Seçici içindeki kenarlık ve ayırıcı çizgi rengidir.
  ///
  /// [🇮🇳] पिकर के भीतर बॉर्डर और विभाजक रंग है।
  final Color? outlineColor;
  /// [🇬🇧] Color used for invalid input messages.
  ///
  /// [🇹🇷] Geçersiz giriş iletileri için kullanılan renktir.
  ///
  /// [🇮🇳] अमान्य इनपुट संदेशों के लिए रंग है।
  final Color? errorColor;
  /// [🇬🇧] Backdrop overlay color behind the open picker.
  ///
  /// [🇹🇷] Açık seçicinin arkasındaki karartma katmanı rengidir.
  ///
  /// [🇮🇳] खुले पिकर के पीछे ओवरले का रंग है।
  final Color? scrimColor;
  /// [🇬🇧] Light tile color of the color picker transparency checkerboard.
  ///
  /// [🇹🇷] Renk seçici şeffaflık damalı arka planının açık kare rengidir.
  ///
  /// [🇮🇳] रंग पिकर पारदर्शिता चेकबोर्ड का हल्का रंग है।
  final Color? checkerLightColor;
  /// [🇬🇧] Dark tile color of the color picker transparency checkerboard.
  ///
  /// [🇹🇷] Renk seçici şeffaflık damalı arka planının koyu kare rengidir.
  ///
  /// [🇮🇳] रंग पिकर पारदर्शिता चेकबोर्ड का गहरा रंग है।
  final Color? checkerDarkColor;
  /// [🇬🇧] Track color for the red RGB slider.
  ///
  /// [🇹🇷] Kırmızı RGB kaydırıcısının çubuk rengidir.
  ///
  /// [🇮🇳] लाल RGB स्लाइडर का रंग है।
  final Color? redSliderColor;
  /// [🇬🇧] Track color for the green RGB slider.
  ///
  /// [🇹🇷] Yeşil RGB kaydırıcısının çubuk rengidir.
  ///
  /// [🇮🇳] हरे RGB स्लाइडर का रंग है।
  final Color? greenSliderColor;
  /// [🇬🇧] Track color for the blue RGB slider.
  ///
  /// [🇹🇷] Mavi RGB kaydırıcısının çubuk rengidir.
  ///
  /// [🇮🇳] नीले RGB स्लाइडर का रंग है।
  final Color? blueSliderColor;
  /// [🇬🇧] Accent color for the alpha opacity slider.
  ///
  /// [🇹🇷] Opaklık (alpha) kaydırıcısının vurgu rengidir.
  ///
  /// [🇮🇳] अल्फा अपारदर्शिता स्लाइडर का रंग है।
  final Color? alphaSliderColor;
  /// [🇬🇧] Background highlight color when hovering selectable items.
  ///
  /// [🇹🇷] Seçilebilir öğelerin üzerine gelindiğindeki vurgu rengidir.
  ///
  /// [🇮🇳] आइटम पर होवर करने का हाइलाइट रंग है।
  final Color? hoverColor;
  /// [🇬🇧] Highlight color marking today's date in calendar pickers.
  ///
  /// [🇹🇷] Takvim seçicilerinde bugünün tarihini işaretleyen renktir.
  ///
  /// [🇮🇳] कैलेंडर में आज की तारीख दिखाने वाला रंग है।
  final Color? todayColor;
  /// [🇬🇧] Highlight color filling dates inside a selected [DateTimeRange].
  ///
  /// [🇹🇷] Seçilen [DateTimeRange] içindeki günleri dolduran vurgulu renktir.
  ///
  /// [🇮🇳] चुने गए [DateTimeRange] के दिनों का बैकग्राउंड रंग है।
  final Color? rangeColor;
  /// [🇬🇧] Dial surface color of the analog clock face in time pickers.
  ///
  /// [🇹🇷] Saat seçicilerdeki analog saat kadranı yüzey rengidir.
  ///
  /// [🇮🇳] टाइम पिकर में घड़ी के डायल का रंग है।
  final Color? clockColor;
  /// [🇬🇧] Background color of editable text inputs inside pickers.
  ///
  /// [🇹🇷] Seçiciler içindeki metin giriş alanlarının arka plan rengidir.
  ///
  /// [🇮🇳] पिकर के इनपुट बॉक्स का बैकग्राउंड रंग है।
  final Color? inputBackgroundColor;
  /// [🇬🇧] Quick-select preset color swatches shown in [showColorPicker].
  ///
  /// [🇹🇷] [showColorPicker] içinde gösterilen hazır renk paleti listesidir.
  ///
  /// [🇮🇳] [showColorPicker] में दिखने वाले प्रीसेट रंग स्वैच की सूची है।
  final List<Color>? palette;
  /// [🇬🇧] Font family name applied inside picker dialogs.
  ///
  /// [🇹🇷] Seçici pencerelerinde kullanılan yazı tipi adıdır.
  ///
  /// [🇮🇳] पिकर डायलॉग के अंदर उपयोग होने वाला फ़ॉन्ट नाम है।
  final String? fontFamily;
  /// [🇬🇧] Base body font size in pixels inside the picker.
  ///
  /// [🇹🇷] Seçici içindeki temel metin yazı boyutudur (px).
  ///
  /// [🇮🇳] पिकर के भीतर बेस फ़ॉन्ट आकार (px) है।
  final double? fontSize;
  /// [🇬🇧] Font size in pixels for picker titles.
  ///
  /// [🇹🇷] Seçici başlıklarının yazı boyutudur (px).
  ///
  /// [🇮🇳] पिकर शीर्षकों का फ़ॉन्ट आकार (px) है।
  final double? titleFontSize;
  /// [🇬🇧] Font size in pixels for large value headlines (e.g. selected time).
  ///
  /// [🇹🇷] Büyük değer başlıklarının (örn. seçili saat) yazı boyutudur (px).
  ///
  /// [🇮🇳] बड़े मान शीर्षकों का फ़ॉन्ट आकार (px) है।
  final double? headlineFontSize;
  /// [🇬🇧] Font size in pixels for small field labels.
  ///
  /// [🇹🇷] Küçük alan etiketlerinin yazı boyutudur (px).
  ///
  /// [🇮🇳] छोटे फ़ील्ड लेबल्स का फ़ॉन्ट आकार (px) है।
  final double? labelFontSize;
  /// [🇬🇧] Font size in pixels for picker action buttons.
  ///
  /// [🇹🇷] Seçici işlem düğmelerinin yazı boyutudur (px).
  ///
  /// [🇮🇳] पिकर बटन का फ़ॉन्ट आकार (px) है।
  final double? buttonFontSize;
  /// [🇬🇧] Font size in pixels for validation error messages.
  ///
  /// [🇹🇷] Doğrulama hata iletilerinin yazı boyutudur (px).
  ///
  /// [🇮🇳] त्रुटि संदेशों का फ़ॉन्ट आकार (px) है।
  final double? errorFontSize;
  /// [🇬🇧] Outer corner radius in pixels of the picker container.
  ///
  /// [🇹🇷] Seçici dış kutusunun köşe yarıçapıdır (px).
  ///
  /// [🇮🇳] पिकर बॉक्स की बाहरी कोने की गोलाई (px) है।
  final double? borderRadius;
  /// [🇬🇧] Corner radius in pixels for picker buttons.
  ///
  /// [🇹🇷] Seçici düğmelerinin köşe yarıçapıdır (px).
  ///
  /// [🇮🇳] पिकर बटन की कोने की गोलाई (px) है।
  final double? buttonBorderRadius;
  /// [🇬🇧] Corner radius in pixels for picker text inputs.
  ///
  /// [🇹🇷] Seçici metin girişlerinin köşe yarıçapıdır (px).
  ///
  /// [🇮🇳] पिकर टेक्स्ट इनपुट की कोने की गोलाई (px) है।
  final double? inputBorderRadius;
  /// [🇬🇧] Corner radius in pixels for calendar day cells.
  ///
  /// [🇹🇷] Takvim gün hücrelerinin köşe yarıçapıdır (px).
  ///
  /// [🇮🇳] कैलेंडर दिन कोशिकाओं की कोने की गोलाई (px) है।
  final double? dayBorderRadius;
  /// [🇬🇧] Corner radius in pixels for the analog clock face.
  ///
  /// [🇹🇷] Analog saat kadranının köşe yarıçapıdır (px).
  ///
  /// [🇮🇳] घड़ी डायल की कोने की गोलाई (px) है।
  final double? clockBorderRadius;
  /// [🇬🇧] Corner radius in pixels for color palette swatches.
  ///
  /// [🇹🇷] Renk paleti kutucuklarının köşe yarıçapıdır (px).
  ///
  /// [🇮🇳] रंग पैलेट स्वैच की कोने की गोलाई (px) है।
  final double? swatchBorderRadius;
  /// [🇬🇧] Corner radius in pixels for the selected color preview box.
  ///
  /// [🇹🇷] Seçilen renk önizleme kutusunun köşe yarıçapıdır (px).
  ///
  /// [🇮🇳] चयनित रंग पूर्वावलोकन बॉक्स की कोने की गोलाई (px) है।
  final double? previewBorderRadius;
  /// [🇬🇧] Corner radius in pixels for items in item pickers.
  ///
  /// [🇹🇷] Öğe seçicideki satırların köşe yarıçapıdır (px).
  ///
  /// [🇮🇳] आइटम पिकर पंक्तियों की कोने की गोलाई (px) है।
  final double? listItemBorderRadius;
  /// [🇬🇧] Border thickness in pixels used inside picker elements.
  ///
  /// [🇹🇷] Seçici öğelerinde kullanılan kenarlık kalınlığıdır (px).
  ///
  /// [🇮🇳] पिकर तत्वों में बॉर्डर की मोटाई (px) है।
  final double? borderWidth;
  /// [🇬🇧] Inner padding in pixels of the picker panel.
  ///
  /// [🇹🇷] Seçici penceresinin iç boşluğudur (px).
  ///
  /// [🇮🇳] पिकर पैनल की आंतरिक पैडिंग (px) है।
  final double? padding;
  /// [🇬🇧] Spacing gap in pixels between picker sections and controls.
  ///
  /// [🇹🇷] Seçici bölümleri ve denetimleri arasındaki boşluktur (px).
  ///
  /// [🇮🇳] पिकर अनुभागों और नियंत्रणों के बीच की दूरी (px) है।
  final double? gap;
  /// [🇬🇧] Target width in pixels of the picker dialog.
  ///
  /// [🇹🇷] Seçici penceresinin hedef genişliğidir (px).
  ///
  /// [🇮🇳] पिकर डायलॉग की लक्ष्य चौड़ाई (px) है।
  final double? width;
  /// [🇬🇧] Height in pixels of picker action buttons.
  ///
  /// [🇹🇷] Seçici işlem düğmelerinin yüksekliğidir (px).
  ///
  /// [🇮🇳] पिकर बटन की ऊँचाई (px) है।
  final double? buttonHeight;
  /// [🇬🇧] Size in pixels of each calendar day cell.
  ///
  /// [🇹🇷] Her takvim gün hücresinin boyutudur (px).
  ///
  /// [🇮🇳] प्रत्येक कैलेंडर दिन सेल का आकार (px) है।
  final double? daySize;
  /// [🇬🇧] Diameter in pixels of the clock face in time pickers.
  ///
  /// [🇹🇷] Saat seçicilerdeki saat kadranının çapıdır (px).
  ///
  /// [🇮🇳] टाइम पिकर में घड़ी डायल का व्यास (px) है।
  final double? clockSize;
  /// [🇬🇧] Inner horizontal/vertical padding in pixels for picker inputs.
  ///
  /// [🇹🇷] Seçici giriş alanlarının iç boşluğudur (px).
  ///
  /// [🇮🇳] पिकर इनपुट की आंतरिक पैडिंग (px) है।
  final double? inputPadding;
  /// [🇬🇧] Starting scale factor when the picker opens.
  ///
  /// [🇹🇷] Seçici açılırken kullanılan başlangıç ölçek oranıdır.
  ///
  /// [🇮🇳] पिकर खुलते समय प्रारंभिक स्केल मान है।
  final double? initialScale;
  /// [🇬🇧] Open and close transition duration for the picker dialog.
  ///
  /// [🇹🇷] Seçici penceresinin açılma ve kapanma animasyon süresidir.
  ///
  /// [🇮🇳] पिकर डायलॉग के खुलने और बंद होने की एनीमेशन अवधि है।
  final Duration? animationDuration;
  /// [🇬🇧] Per-part raw CSS override map keyed by internal picker part name.
  ///
  /// [🇹🇷] Dahili seçici parça adına göre ham CSS stil ezme haritasıdır.
  ///
  /// [🇮🇳] आंतरिक पिकर भाग के नाम से CSS ओवरराइड मैप है।
  final Map<String, Map<String, String>> styles;
  const PickerTheme({
    this.backgroundColor,
    this.textColor,
    this.primaryColor,
    this.onPrimaryColor,
    this.containerColor,
    this.outlineColor,
    this.errorColor,
    this.scrimColor,
    this.checkerLightColor,
    this.checkerDarkColor,
    this.redSliderColor,
    this.greenSliderColor,
    this.blueSliderColor,
    this.alphaSliderColor,
    this.hoverColor,
    this.todayColor,
    this.rangeColor,
    this.clockColor,
    this.inputBackgroundColor,
    this.palette,
    this.fontFamily,
    this.fontSize,
    this.titleFontSize,
    this.headlineFontSize,
    this.labelFontSize,
    this.buttonFontSize,
    this.errorFontSize,
    this.borderRadius,
    this.buttonBorderRadius,
    this.inputBorderRadius,
    this.dayBorderRadius,
    this.clockBorderRadius,
    this.swatchBorderRadius,
    this.previewBorderRadius,
    this.listItemBorderRadius,
    this.borderWidth,
    this.padding,
    this.gap,
    this.width,
    this.buttonHeight,
    this.daySize,
    this.clockSize,
    this.inputPadding,
    this.initialScale,
    this.animationDuration,
    this.styles = const {},
  });
}

# Toast, Modal और Dialog

उपयोगकर्ता को किसी कार्य का परिणाम दिखाने, नीचे से विकल्प मेनू खोलने या पृष्ठ के बीच में पुष्टि विंडो दिखाने के लिए आपको पृष्ठ के लेआउट को बदलने की आवश्यकता नहीं है। Tutisella!, इन्हें पृष्ठ के ऊपर तैरती हुई परतों (floating layers) के रूप में प्रस्तुत करता है।

| टूल | कब उपयोग किया जाता है? |
|---|---|
| `showToast` | संक्षिप्त जानकारी, सफलता या त्रुटि सूचना दिखाने के लिए। |
| `showModal` | स्क्रीन के नीचे से खुलने वाला बटन या क्रिया सूची दिखाने के लिए। |
| `showDialog` | स्क्रीन के बीच में कस्टम सामग्री वाली पुष्टि या जानकारी विंडो खोलने के लिए। |

ये तीनों संरचनाएं `setState()` कॉल होने पर गायब नहीं होती हैं और वर्तमान पृष्ठ पर अपनी स्थिति बनाए रखती हैं। अंदर के ब्लॉकों को `id` देकर आप `State` के साथ अपडेट भी कर सकते हैं।

## 1. Toast सूचनाएं

त्वरित संदेशों के लिए आप तैयार सहायक फ़ंक्शन का उपयोग कर सकते हैं।

```dart
.button(
  text: 'Kaydet',
  onClick: (details) {
    showSuccessToast('Değişiklikler kaydedildi.');
  },
)
```

चार तैयार सूचना प्रकार हैं। प्रत्येक बाएँ किनारे पर एक रंगीन पट्टी के साथ दिखाई देता है।

| फ़ंक्शन | रंग | उपयोग |
|---|---|---|
| `showSuccessToast` | हरा | सफल कार्य |
| `showErrorToast` | लाल | त्रुटि स्थिति |
| `showWarningToast` | नारंगी | चेतावनी |
| `showInfoToast` | नीला | सामान्य जानकारी |

ये सभी `position` और `duration` पैरामीटर लेते हैं।

```dart
showErrorToast(
  'Bağlantı kurulamadı.',
  position: .topRight,
  duration: Duration(seconds: 3),
);
```

### कस्टम सामग्री वाला Toast

टेक्स्ट के बजाय कोई भी `Block` दिखाने या सभी सेटिंग्स को प्रबंधित करने के लिए `showToast` का उपयोग करें।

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

| पैरामीटर | डिफ़ॉल्ट | विवरण |
|---|---|---|
| `content` | अनिवार्य | सूचना के अंदर दिखने वाला ब्लॉक। |
| `position` | `bottomCenter` | स्क्रीन पर स्थिति। |
| `duration` | 5 सेकंड | स्वचालित बंद होने की अवधि। |
| `animationDuration` | 400 ms | खुलने और बंद होने की अवधि। |
| `autoDismiss` | `true` | समय पूरा होने पर क्या अपने आप बंद हो? |
| `swipeToDismiss` | `true` | क्या बगल में स्वाइप करके बंद किया जा सके? |
| `pauseOnHover` | `true` | क्या माउस ऊपर आने पर समय रुक जाए? |
| `showCloseButton` | `true` | क्या दाईं ओर बंद करने का बटन दिखे? |
| `decoration` | `null` | सूचना बॉक्स के अतिरिक्त CSS गुण। |
| `onTap` | `null` | सूचना पर क्लिक करने पर चलता है। |
| `onClose` | `null` | सूचना पूरी तरह बंद होने पर चलता है। |

### सूचना की स्थितियां (ToastPosition)

| मान | स्थिति |
|---|---|
| `ToastPosition.topLeft` | ऊपर बाएँ |
| `ToastPosition.topCenter` | ऊपर मध्य |
| `ToastPosition.topRight` | ऊपर दाएँ |
| `ToastPosition.bottomLeft` | नीचे बाएँ |
| `ToastPosition.bottomCenter` | नीचे मध्य |
| `ToastPosition.bottomRight` | नीचे दाएँ |

### कोड से सूचना बंद करना

`showToast` और तैयार सहायक फ़ंक्शन सूचना की आईडी (`String?`) लौटाते हैं। इस आईडी से आप किसी भी समय सूचना को बंद कर सकते हैं।

```dart
final toastId = showInfoToast(
  'Yükleniyor...',
  duration: Duration(seconds: 30),
);

removeToast(toastId);
```

पृष्ठ की सभी सूचनाओं को एक साथ बंद करने के लिए `removeAllToasts()` का उपयोग किया जाता है।

## 2. Modal (निचला मेनू)

`showModal`, स्क्रीन के नीचे से ऊपर की ओर स्लाइड होकर खुलने वाला एक विकल्प मेनू है। यह विशेष रूप से क्रिया सूचियों के लिए उपयुक्त है।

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

`showModal` एक `Future` लौटाता है। जिस बटन पर क्लिक किया जाता है, उस बटन का `result` मान लौटता है। यदि उपयोगकर्ता बाहर क्लिक करके या `Esc` कुंजी से बंद करता है, तो `null` लौटता है।

### modalButton

`modalButton`, modal के अंदर फिट होने वाला एक तैयार बटन बनाता है। क्लिक करने पर यह modal को `result` मान के साथ बंद करता है और यदि `onTap` फ़ंक्शन मौजूद है तो उसे चलाता है।

| पैरामीटर | प्रकार | विवरण |
|---|---|---|
| `text` | `String` | बटन का टेक्स्ट। अनिवार्य है। |
| `icon` | `Block?` | टेक्स्ट के बाईं ओर दिखने वाला आइकन या ब्लॉक। |
| `decoration` | `Decoration?` | अतिरिक्त दृश्य सेटिंग्स। |
| `onTap` | `Function?` | क्लिक करने पर चलने वाला अतिरिक्त कार्य। |
| `result` | `dynamic` | `showModal` का रिटर्न मान। |

### showModal पैरामीटर

| पैरामीटर | डिफ़ॉल्ट | विवरण |
|---|---|---|
| `title` | अनिवार्य | मेनू के ऊपर का शीर्षक। |
| `buttons` | अनिवार्य | मेनू के अंदर क्रमबद्ध किए जाने वाले ब्लॉकों की सूची। |
| `decoration` | `null` | मेनू बॉडी के अतिरिक्त CSS गुण। |
| `titleDecoration` | `null` | शीर्षक टेक्स्ट के अतिरिक्त CSS गुण। |
| `maxHeight` | `70` | मेनू की अधिकतम ऊंचाई (स्क्रीन का प्रतिशत, 10 से 100 के बीच)। |
| `dismissible` | `true` | क्या पृष्ठभूमि पर क्लिक करने पर बंद हो? |
| `closeOnEscape` | `true` | क्या `Esc` कुंजी से बंद हो? |
| `animationDuration` | 300 ms | खुलने और बंद होने की अवधि। |

यदि आप अपना कस्टम बटन उपयोग कर रहे हैं, तो modal को बंद करने के लिए `closeModal(deger)` कॉल कर सकते हैं।

```dart
closeModal('tamam');
```

## 3. Dialog (मध्य विंडो)

`showDialog`, पृष्ठ के बीच में खुलने वाली स्वतंत्र सामग्री वाली एक विंडो है। इसका उपयोग पुष्टि पूछने, चेतावनी दिखाने या अंदर फ़ॉर्म रखने के लिए किया जाता है।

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

`showDialog` भी `Future` लौटाता है। `closeDialog(deger)` के साथ भेजा गया मान `await showDialog(...)` के परिणाम में आता है। यदि उपयोगकर्ता विंडो को स्वयं बंद करता है, तो `null` लौटता है।

### showDialog पैरामीटर

| पैरामीटर | डिफ़ॉल्ट | विवरण |
|---|---|---|
| `content` | अनिवार्य | विंडो के अंदर दिखने वाला ब्लॉक। |
| `dismissible` | `true` | क्या पृष्ठभूमि पर क्लिक करने पर बंद हो? |
| `closeOnEscape` | `true` | क्या `Esc` कुंजी से बंद हो? |
| `animationDuration` | 200 ms | खुलने और बंद होने की अवधि। |
| `label` | `'Dialog'` | स्क्रीन रीडर के लिए एक्सेसिबिलिटी लेबल। |

> Modal या Dialog खुले रहने पर पिछले पृष्ठ की स्क्रॉलिंग स्वचालित रूप से लॉक हो जाती है। विंडो बंद होने पर लॉक हट जाता है।

## 4. थीम के साथ साझा स्टाइलिंग

`TutisellaTheme` के माध्यम से आप सभी सूचनाओं, modals और dialogs की डिफ़ॉल्ट स्टाइल को एक ही स्थान से निर्धारित कर सकते हैं।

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

## 5. कम गति (Reduced Motion) और पृष्ठ ट्रांज़िशन

- यदि उपयोगकर्ता के ऑपरेटिंग सिस्टम में कम गति (reduced motion) सेटिंग चालू है, तो Modal और Dialog खुलने के एनिमेशन शून्य समय में पूरे होते हैं।
- `Navigator` के साथ किसी दूसरे पृष्ठ पर जाने पर खुले हुए सभी Toast, Modal और Dialog विंडो स्वचालित रूप से बंद हो जाते हैं।

## 6. सर्वर और क्लाइंट

ये विंडो और सूचनाएं केवल ब्राउज़र में काम करती हैं।

- यदि सर्वर साइड पर `showToast`, `showModal` और `showDialog` कॉल किए जाते हैं, तो चेतावनी लॉग लिखा जाता है और `null` लौटता है।
- `removeToast`, `removeAllToasts`, `closeModal` और `closeDialog` सर्वर पर कुछ भी नहीं करते हैं।

इसलिए इन फ़ंक्शन का उपयोग केवल क्लिक, फ़ॉर्म सबमिट या `pageStarted` जैसी ब्राउज़र-साइड घटनाओं में करें।

## 7. सामान्य गलतियां

**मैंने `showDialog` या `showModal` कॉल किया लेकिन विंडो बंद होने से पहले ही अगली पंक्ति चल गई।**
परिणाम की प्रतीक्षा करने के लिए कॉल के आगे `await` और इवेंट फ़ंक्शन के आगे `async` जोड़ना होगा।

**`showToast` के अंदर बंद करने के बटन के बजाय पूरी सूचना पर क्लिक इवेंट भी ट्रिगर हो गया।**
बिल्ट-इन बंद करने का बटन इवेंट प्रसार को स्वयं रोकता है। यदि आपने `content` के अंदर अपना खुद का बटन रखा है और `onTap` परिभाषित है, तो बटन के अंदर `details.stopPropagation()` कॉल करें।

**मैं नहीं चाहता कि उपयोगकर्ता द्वारा विंडो के बाहर क्लिक करने पर यह बंद हो।**
अनिवार्य पुष्टि विंडो में `dismissible: false` और `closeOnEscape: false` दें। बंद करने को केवल अपने बटनों के माध्यम से `closeDialog(...)` या `closeModal(...)` द्वारा प्रबंधित करें।

**मैंने इसे `builder` के अंदर कॉल किया लेकिन कुछ भी दिखाई नहीं दिया।**
`builder` सर्वर पर और रेंडरिंग के दौरान चलता है। सूचना या विंडो दिखाने के लिए इवेंट फ़ंक्शन या `pageStarted` लाइफसाइकल का उपयोग करें।

## सारांश

| आवश्यकता | उपयोग करें |
|---|---|
| त्वरित स्थिति सूचना | `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| कस्टमाइज़ करने योग्य सूचना | `showToast`, `removeToast`, `removeAllToasts` |
| नीचे से खुलने वाला विकल्प मेनू | `showModal`, `modalButton`, `closeModal` |
| बीच में खुलने वाली कस्टम विंडो | `showDialog`, `closeDialog` |
| थीम के साथ सामान्य स्टाइल देना | `TutisellaTheme(toast: ..., modal: ..., dialog: ...)` |

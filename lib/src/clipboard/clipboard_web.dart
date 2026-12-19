import 'dart:js_interop';

import 'package:web/web.dart' as web;

import '../utils/helpers/print.dart' as log;

/// [🇬🇧] Provides browser clipboard copy, paste, and clear helpers on the client.
///
/// [🇹🇷] İstemci tarafında tarayıcı panosuna kopyalama, okuma ve temizleme işlemleri sunar.
///
/// [🇮🇳] क्लाइंट पर ब्राउज़र क्लिपबोर्ड में कॉपी, पेस्ट और साफ़ करने की सुविधा देता है।
///
/// Example:
/// ```dart
/// await Clipboard.copy("Hello");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Clipboard {
  Clipboard._();
  static Future<bool> copy(String text) async {
    try {
      await web.window.navigator.clipboard.writeText(text).toDart;
      return true;
    } catch (e) {
      log.warning("Metin kopyalanamadı.", sender: "CLIPBOARD");
      return false;
    }
  }

  static Future<String?> paste() async {
    try {
      final text = await web.window.navigator.clipboard.readText().toDart;
      return text.toDart;
    } catch (e) {
      log.warning("Pano okunamadı.", sender: "CLIPBOARD");
      return null;
    }
  }

  static Future<bool> clear() => copy("");
}

import 'dart:js_interop';

import 'package:web/web.dart' as web;

import '../utils/helpers/print.dart' as log;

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

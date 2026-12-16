import '../utils/helpers/print.dart' as log;

class Clipboard {
  Clipboard._();
  static Future<bool> copy(String text) async {
    log.warning("Pano yalnızca istemcide kullanılabilir.", sender: "CLIPBOARD");
    return false;
  }

  static Future<String?> paste() async {
    log.warning("Pano yalnızca istemcide kullanılabilir.", sender: "CLIPBOARD");
    return null;
  }

  static Future<bool> clear() => copy("");
}

import '../helpers/print.dart' as log;

/// [🇬🇧] Manages client-side page navigation, preloading, caching, and browser history.
///
/// [🇹🇷] İstemci tarafı sayfa geçişlerini, ön yüklemeyi, önbelleği ve tarayıcı geçmişini yönetir.
///
/// [🇮🇳] क्लाइंट-साइड पेज नेविगेशन, प्रीलोडिंग, कैशिंग और ब्राउज़र हिस्ट्री को प्रबंधित करता है।
///
/// Example:
/// ```dart
/// await Navigator.goPage("/docs");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Navigator {
  Navigator._();
  static bool get isNavigating => false;
  static int get cacheCount => 0;
  static Future<bool> goPage(String path) async => _unavailable();
  static Future<bool> replacePage(String path) async => _unavailable();
  static Future<bool> preloadPage(String path) async => _unavailable();
  static Future<bool> reloadPage() async => _unavailable();
  static void backPage() {
    _unavailable();
  }

  static void forwardPage() {
    _unavailable();
  }

  static void clearPageCache() {}
  static bool _unavailable() {
    log.warning(
      "Navigator yalnızca tarayıcıda kullanılabilir.",
      sender: "NAVIGATOR",
    );
    return false;
  }
}
